import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../storage/yard_store.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_panel.dart';

class SettingsScreen extends StatelessWidget {
 const SettingsScreen({super.key,required this.store}); final YardStore store;
 static const apkUrl='https://github.com/kennedy-blip/soko-mbao/releases/download/android-latest/SokoMbao.apk';
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[
  Text('CONTROL CENTRE',style:Theme.of(context).textTheme.labelMedium?.copyWith(letterSpacing:2,color:Theme.of(context).colorScheme.primary)),const SizedBox(height:5),Text('Yard settings',style:Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight:FontWeight.w800)),const SizedBox(height:16),
  GlassPanel(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   const Text('Access & role',style:TextStyle(fontSize:17,fontWeight:FontWeight.bold)),const SizedBox(height:10),DropdownButtonFormField<String>(value:store.role,decoration:const InputDecoration(labelText:'Active role'),items:const [DropdownMenuItem(value:'Owner',child:Text('Yard Owner / Master Carpenter')),DropdownMenuItem(value:'Clerk',child:Text('Yard Clerk / Sawyer'))],onChanged:(v){if(v!=null)store.setRole(v);}),const SizedBox(height:8),Text(store.isAdmin?'Owner access: tariffs, valuation and record deletion enabled.':'Clerk access: stock intake, estimates and dispatch updates. Cost margins and destructive actions are hidden.',style:Theme.of(context).textTheme.bodySmall)
  ])),
  const SizedBox(height:12),GlassPanel(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   const Text('Appearance',style:TextStyle(fontSize:17,fontWeight:FontWeight.bold)),const SizedBox(height:10),DropdownButtonFormField<String>(value:store.themeMode,decoration:const InputDecoration(labelText:'Theme mode'),items:AppTheme.modes.map((s)=>DropdownMenuItem(value:s,child:Text(s))).toList(),onChanged:(v){if(v!=null)store.setTheme(v);})
  ])),
  if(store.isAdmin)...[const SizedBox(height:12),GlassPanel(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   const Text('Species tariffs · KES / running foot',style:TextStyle(fontSize:17,fontWeight:FontWeight.bold)),const SizedBox(height:8),...store.rates.entries.map((e)=>_rate(context,e.key,e.value))
  ]))],
  const SizedBox(height:12),GlassPanel(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   const Text('Local data & APK centre',style:TextStyle(fontSize:17,fontWeight:FontWeight.bold)),const SizedBox(height:8),const ListTile(contentPadding:EdgeInsets.zero,leading:Icon(Icons.offline_pin),title:Text('Offline-first storage'),subtitle:Text('Inventory and dispatch records persist in this browser/device profile using local preferences.')),ListTile(contentPadding:EdgeInsets.zero,leading:const Icon(Icons.storage),title:const Text('Local record count'),subtitle:Text('${store.stacks.length} timber stacks · ${store.orders.length} orders')),const SizedBox(height:6),
   SizedBox(width:double.infinity,child:OutlinedButton.icon(onPressed:()async{await Clipboard.setData(ClipboardData(text:store.exportJson()));if(context.mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Yard data JSON copied to clipboard')));},icon:const Icon(Icons.copy),label:const Text('Copy data export (JSON)'))),
   const SizedBox(height:8),SizedBox(width:double.infinity,child:FilledButton.icon(onPressed:()async{await launchUrl(Uri.parse(apkUrl),mode:LaunchMode.externalApplication);},icon:const Icon(Icons.android),label:const Text('Download Android APK'))),const SizedBox(height:6),SelectableText(apkUrl,style:Theme.of(context).textTheme.bodySmall)
  ]))
 ]);
 Widget _rate(BuildContext context,String species,double current){final c=TextEditingController(text:current.toStringAsFixed(0));return Padding(padding:const EdgeInsets.symmetric(vertical:4),child:Row(children:[Expanded(child:Text(species)),SizedBox(width:112,child:TextField(controller:c,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:const InputDecoration(isDense:true,prefixText:'KES '),onSubmitted:(v){final n=double.tryParse(v);if(n!=null&&n>=0)store.setRate(species,n);})),IconButton(onPressed:(){final n=double.tryParse(c.text);if(n!=null&&n>=0)store.setRate(species,n);},icon:const Icon(Icons.check_circle_outline))]));}
}
