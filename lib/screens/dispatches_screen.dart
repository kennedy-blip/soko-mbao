import 'package:flutter/material.dart';
import '../models/yard_models.dart';
import '../storage/yard_store.dart';
import '../widgets/glass_panel.dart';

class DispatchesScreen extends StatefulWidget {const DispatchesScreen({super.key,required this.store});final YardStore store;@override State<DispatchesScreen> createState()=>_DispatchesScreenState();}
class _DispatchesScreenState extends State<DispatchesScreen>{
 String filter='All',search='';
 @override Widget build(BuildContext context){final orders=widget.store.orders.where((o)=>(filter=='All'||o.status==filter)&&('${o.client} ${o.reference}'.toLowerCase().contains(search.toLowerCase()))).toList();
 return ListView(padding:const EdgeInsets.all(18),children:[
  Text('WORKSHOP & GATE PASS',style:Theme.of(context).textTheme.labelMedium?.copyWith(letterSpacing:2,color:Theme.of(context).colorScheme.primary)),const SizedBox(height:5),Text('Dispatch book',style:Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight:FontWeight.w800)),const SizedBox(height:16),
  GlassPanel(child:Column(children:[Row(children:[Expanded(child:Text('Outstanding balances',style:Theme.of(context).textTheme.titleMedium)),Text('KES ${widget.store.outstanding.toStringAsFixed(0)}',style:Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight:FontWeight.bold,color:Theme.of(context).colorScheme.primary))]),const SizedBox(height:12),TextField(onChanged:(v)=>setState(()=>search=v),decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'Search client or gate-pass ref')),const SizedBox(height:10),SingleChildScrollView(scrollDirection:Axis.horizontal,child:Row(children:['All',...dispatchStatuses].map((s)=>Padding(padding:const EdgeInsets.only(right:6),child:ChoiceChip(label:Text(s),selected:filter==s,onSelected:(_)=>setState(()=>filter=s)))).toList()))])),
  const SizedBox(height:12),if(orders.isEmpty)const GlassPanel(child:Center(child:Padding(padding:EdgeInsets.all(20),child:Text('No workshop orders yet. Save a cut plan to create one.')))),
  ...orders.map((o)=>Padding(padding:const EdgeInsets.only(bottom:10),child:GlassPanel(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   Row(children:[Expanded(child:Text(o.client,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:16))),_status(o.status)]),const SizedBox(height:4),Text('${o.reference} · ${o.summary}',style:Theme.of(context).textTheme.bodySmall),const Divider(height:20),
   Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[Text('Total  KES ${o.total.toStringAsFixed(0)}'),Text('Deposit  KES ${o.deposit.toStringAsFixed(0)}')]),const SizedBox(height:4),Text('Balance due  KES ${o.balance.toStringAsFixed(0)}',style:const TextStyle(fontWeight:FontWeight.bold)),
   const SizedBox(height:8),DropdownButtonFormField<String>(value:o.status,decoration:const InputDecoration(labelText:'Update order status',isDense:true),items:dispatchStatuses.map((s)=>DropdownMenuItem(value:s,child:Text(s))).toList(),onChanged:(v){if(v!=null)widget.store.updateStatus(o.id,v);})
  ]))))
 ]);}
 Widget _status(String s){final c=s=='Dispatched'?Colors.green:s=='Ready for Pickup'?Colors.orange:Colors.blue;return Chip(label:Text(s,style:TextStyle(color:c,fontSize:11)),side:BorderSide(color:c.withValues(alpha:.35)),backgroundColor:c.withValues(alpha:.10),visualDensity:VisualDensity.compact);}
}
