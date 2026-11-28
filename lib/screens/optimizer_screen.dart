import 'package:flutter/material.dart';
import '../models/yard_models.dart';
import '../storage/yard_store.dart';
import '../widgets/glass_panel.dart';

class OptimizerScreen extends StatefulWidget {
  const OptimizerScreen({super.key,required this.store}); final YardStore store;
  @override State<OptimizerScreen> createState()=>_OptimizerScreenState();
}
class _OptimizerScreenState extends State<OptimizerScreen>{
 final client=TextEditingController(),label=TextEditingController(text:'Cut piece'),length=TextEditingController(text:'6'),qty=TextEditingController(text:'4'),stock=TextEditingController(text:'12'),price=TextEditingController(text:'180');
 final List<CutItem> items=[]; CutPlan? plan;
 @override void dispose(){client.dispose();label.dispose();length.dispose();qty.dispose();stock.dispose();price.dispose();super.dispose();}
 void calculate(){final stockFt=double.tryParse(stock.text)??12;setState(()=>plan=CutPlan.calculate(items,stockFt));}
 Future<void> save(){final p=plan; if(p==null||items.isEmpty)return Future.value();final total=p.totalStock*(double.tryParse(price.text)??0);return widget.store.addOrder(client:client.text.trim().isEmpty?'Walk-in client':client.text.trim(),summary:'${items.length} cut lines · ${p.boards.length} stock planks · ${p.wastePercent.toStringAsFixed(1)}% waste',total:total,deposit:0);}
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[
  Text('CUT OPTIMIZER',style:Theme.of(context).textTheme.labelMedium?.copyWith(letterSpacing:2,color:Theme.of(context).colorScheme.primary)),const SizedBox(height:5),Text('Plan every plank',style:Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight:FontWeight.w800)),const SizedBox(height:16),
  GlassPanel(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   const Text('Cut-list inputs',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold)),const SizedBox(height:12),
   TextField(controller:client,decoration:const InputDecoration(labelText:'Client / project name',prefixIcon:Icon(Icons.person_outline))),
   const SizedBox(height:10),Row(children:[Expanded(child:TextField(controller:label,decoration:const InputDecoration(labelText:'Cut description'))),const SizedBox(width:8),SizedBox(width:100,child:TextField(controller:length,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:const InputDecoration(labelText:'Length ft')))]),
   const SizedBox(height:10),Row(children:[Expanded(child:TextField(controller:qty,keyboardType:TextInputType.number,decoration:const InputDecoration(labelText:'Quantity'))),const SizedBox(width:8),Expanded(child:TextField(controller:stock,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:const InputDecoration(labelText:'Stock length ft')))]),
   const SizedBox(height:12),Row(children:[Expanded(child:OutlinedButton.icon(onPressed:(){final l=double.tryParse(length.text),q=int.tryParse(qty.text);if(l!=null&&q!=null&&l>0&&q>0){setState(()=>items.add(CutItem(label:label.text.trim().isEmpty?'Cut piece':label.text.trim(),lengthFt:l,quantity:q)));}} ,icon:const Icon(Icons.add),label:const Text('Add cut line'))),const SizedBox(width:8),Expanded(child:FilledButton.icon(onPressed:calculate,icon:const Icon(Icons.auto_awesome),label:const Text('Optimize')))]),
   if(items.isNotEmpty)...[const Divider(height:24),...items.asMap().entries.map((e)=>ListTile(dense:true,title:Text(e.value.label),subtitle:Text('${e.value.quantity} × ${e.value.lengthFt} ft'),trailing:IconButton(icon:const Icon(Icons.close),onPressed:()=>setState(()=>items.removeAt(e.key))))),Align(alignment:Alignment.centerRight,child:TextButton(onPressed:()=>setState(()=>items.clear()),child:const Text('Clear list')))]
  ])),
  if(plan!=null)...[const SizedBox(height:16),GlassPanel(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   const Text('Optimization result',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold)),const SizedBox(height:12),
   Wrap(spacing:20,runSpacing:12,children:[_stat('Stock planks','${plan!.boards.length}'),_stat('Required','${plan!.totalRequired.toStringAsFixed(1)} ft'),_stat('Off-cut / waste','${plan!.waste.toStringAsFixed(1)} ft'),_stat('Waste ratio','${plan!.wastePercent.toStringAsFixed(1)}%')]),
   const Divider(height:24),...plan!.boards.asMap().entries.map((e)=>Padding(padding:const EdgeInsets.symmetric(vertical:5),child:Row(children:[CircleAvatar(radius:13,child:Text('${e.key+1}',style:const TextStyle(fontSize:11))),const SizedBox(width:10),Expanded(child:Text('Stock plank ${e.key+1} · used ${e.value.used.toStringAsFixed(2)} ft')),Text('off-cut ${e.value.offcut.toStringAsFixed(2)} ft',style:Theme.of(context).textTheme.labelMedium)]))),
   const SizedBox(height:12),TextField(controller:price,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:const InputDecoration(labelText:'Selling rate per running foot (KES)')),const SizedBox(height:8),Text('Estimated material price: KES ${(plan!.totalStock*(double.tryParse(price.text)??0)).toStringAsFixed(0)}'),const SizedBox(height:12),FilledButton.icon(onPressed:save,icon:const Icon(Icons.save),label:const Text('Save as workshop order'))
  ]))],
  const SizedBox(height:12),Text('Packing uses a first-fit-decreasing estimate. Add your saw kerf and trimming allowance in workshop practice before approving a final cut.',style:Theme.of(context).textTheme.bodySmall)
 ]);
 Widget _stat(String a,String b)=>SizedBox(width:130,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(b,style:Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight:FontWeight.bold)),Text(a,style:Theme.of(context).textTheme.labelMedium)]));
}
