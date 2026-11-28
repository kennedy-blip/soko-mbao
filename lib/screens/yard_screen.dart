import 'package:flutter/material.dart';
import '../models/yard_models.dart';
import '../storage/yard_store.dart';
import '../widgets/glass_panel.dart';

class YardScreen extends StatefulWidget {
  const YardScreen({super.key,required this.store});
  final YardStore store;
  @override State<YardScreen> createState()=>_YardScreenState();
}
class _YardScreenState extends State<YardScreen> {
  String search=''; String filter='All';
  Future<void> _add() async {
    final species=ValueNotifier(timberSpecies.first), section=ValueNotifier(timberSections.first), seasoning=ValueNotifier(seasoningStages.first);
    final length=TextEditingController(text:'12'), qty=TextEditingController(text:'20');
    final ok=await showDialog<bool>(context:context,builder:(ctx)=>AlertDialog(title:const Text('Receive timber stack'),content:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[
      ValueListenableBuilder(valueListenable:species,builder:(_,v,__)=>DropdownButtonFormField<String>(value:v,decoration:const InputDecoration(labelText:'Wood species'),items:timberSpecies.map((s)=>DropdownMenuItem(value:s,child:Text(s))).toList(),onChanged:(x)=>species.value=x!)),
      const SizedBox(height:10),ValueListenableBuilder(valueListenable:section,builder:(_,v,__)=>DropdownButtonFormField<String>(value:v,decoration:const InputDecoration(labelText:'Cross-section (inches)'),items:timberSections.map((s)=>DropdownMenuItem(value:s,child:Text(s))).toList(),onChanged:(x)=>section.value=x!)),
      const SizedBox(height:10),TextField(controller:length,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:const InputDecoration(labelText:'Plank length (feet)')),
      const SizedBox(height:10),TextField(controller:qty,keyboardType:TextInputType.number,decoration:const InputDecoration(labelText:'Number of planks')),
      const SizedBox(height:10),ValueListenableBuilder(valueListenable:seasoning,builder:(_,v,__)=>DropdownButtonFormField<String>(value:v,decoration:const InputDecoration(labelText:'Seasoning status'),items:seasoningStages.map((s)=>DropdownMenuItem(value:s,child:Text(s))).toList(),onChanged:(x)=>seasoning.value=x!))
    ])),actions:[TextButton(onPressed:()=>Navigator.pop(ctx,false),child:const Text('Cancel')),FilledButton(onPressed:()=>Navigator.pop(ctx,true),child:const Text('Save stack'))]));
    if(ok==true){final l=double.tryParse(length.text),q=int.tryParse(qty.text);if(l!=null&&l>0&&q!=null&&q>0){await widget.store.addStack(species:species.value,section:section.value,lengthFt:l,quantity:q,seasoning:seasoning.value);}}
    species.dispose();section.dispose();seasoning.dispose();length.dispose();qty.dispose();
  }
  @override Widget build(BuildContext context) {
    final store=widget.store; final rows=store.stacks.where((s)=>(filter=='All'||s.seasoning==filter)&&('${s.species} ${s.section}'.toLowerCase().contains(search.toLowerCase()))).toList();
    return ListView(padding:const EdgeInsets.all(18),children:[
      Row(children:[Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('TIMBER YARD',style:Theme.of(context).textTheme.labelMedium?.copyWith(letterSpacing:2,color:Theme.of(context).colorScheme.primary)),const SizedBox(height:5),Text('Stock & running-foot ledger',style:Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight:FontWeight.w800))])),FilledButton.icon(onPressed:_add,icon:const Icon(Icons.add),label:const Text('Receive'))]),
      const SizedBox(height:18),
      LayoutBuilder(builder:(ctx,c)=>GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:c.maxWidth>700?4:2,childAspectRatio:1.65,crossAxisSpacing:10,mainAxisSpacing:10,children:[
        _metric(context,'Running feet','${store.totalRunningFeet.toStringAsFixed(0)} ft',Icons.straighten),
        _metric(context,'Timber volume','${store.totalVolume.toStringAsFixed(3)} m³',Icons.view_in_ar),
        _metric(context,'Active stacks','${store.stacks.length}',Icons.inventory_2),
        _metric(context,'Orders balance','KES ${store.outstanding.toStringAsFixed(0)}',Icons.receipt_long),
      ])),
      const SizedBox(height:20),GlassPanel(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Row(children:[const Expanded(child:Text('Stack register',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold))),Text('${rows.length} records',style:Theme.of(context).textTheme.labelMedium)]),
        const SizedBox(height:12),TextField(onChanged:(v)=>setState(()=>search=v),decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'Search species or section',isDense:true)),
        const SizedBox(height:10),SingleChildScrollView(scrollDirection:Axis.horizontal,child:Row(children:['All',...seasoningStages].map((v)=>Padding(padding:const EdgeInsets.only(right:7),child:ChoiceChip(label:Text(v),selected:filter==v,onSelected:(_)=>setState(()=>filter=v)))).toList())),
        const SizedBox(height:8),if(rows.isEmpty) const Padding(padding:EdgeInsets.all(20),child:Center(child:Text('No timber stacks yet. Receive your first stack to begin.'))),
        ...rows.map((s)=>_stackTile(context,s,store)),
      ])),
    ]);
  }
  Widget _metric(BuildContext c,String label,String value,IconData icon)=>GlassPanel(padding:const EdgeInsets.all(14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[Icon(icon,color:Theme.of(c).colorScheme.primary),Text(value,style:Theme.of(c).textTheme.titleLarge?.copyWith(fontWeight:FontWeight.w800)),Text(label,style:Theme.of(c).textTheme.labelMedium)]));
  Widget _stackTile(BuildContext c,TimberStack s,YardStore store)=>ListTile(contentPadding:const EdgeInsets.symmetric(horizontal:4,vertical:5),leading:CircleAvatar(backgroundColor:Theme.of(c).colorScheme.primary.withValues(alpha:.16),child:const Icon(Icons.forest)),title:Text('${s.species} · ${s.section}',style:const TextStyle(fontWeight:FontWeight.w700)),subtitle:Text('${s.quantity} planks × ${s.lengthFt} ft  •  ${s.seasoning}\n${s.runningFeet.toStringAsFixed(1)} running ft  •  ${s.volumeM3.toStringAsFixed(3)} m³'),isThreeLine:true,trailing:store.isAdmin?IconButton(tooltip:'Delete stack',icon:const Icon(Icons.delete_outline),onPressed:()=>store.deleteStack(s.id)):const Icon(Icons.lock_outline,size:18));
}
