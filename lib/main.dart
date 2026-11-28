import 'package:flutter/material.dart';
import 'storage/yard_store.dart';
import 'theme/app_theme.dart';
import 'screens/yard_screen.dart';
import 'screens/optimizer_screen.dart';
import 'screens/dispatches_screen.dart';
import 'screens/settings_screen.dart';

void main(){WidgetsFlutterBinding.ensureInitialized();runApp(const SokoMbaoApp());}
class SokoMbaoApp extends StatefulWidget {const SokoMbaoApp({super.key});@override State<SokoMbaoApp> createState()=>_SokoMbaoAppState();}
class _SokoMbaoAppState extends State<SokoMbaoApp>{
 final store=YardStore(); int index=0;
 @override void initState(){super.initState();store.load();}
 @override void dispose(){store.dispose();super.dispose();}
 @override Widget build(BuildContext context)=>AnimatedBuilder(animation:store,builder:(context,_){
  final pages=[YardScreen(store:store),OptimizerScreen(store:store),DispatchesScreen(store:store),SettingsScreen(store:store)];
  final theme=AppTheme.build(store.themeMode);
  return MaterialApp(debugShowCheckedModeBanner:false,title:'SokoMbao',theme:theme,home:!store.loaded?const _LoadingScreen():LayoutBuilder(builder:(context,constraints){
   final wide=constraints.maxWidth>=900;
   return Scaffold(
    appBar:AppBar(title:Row(children:[Container(width:34,height:34,decoration:BoxDecoration(color:theme.colorScheme.primary.withValues(alpha:.18),borderRadius:BorderRadius.circular(11)),child:Icon(Icons.forest,color:theme.colorScheme.primary)),const SizedBox(width:10),const Text('SokoMbao',style:TextStyle(fontWeight:FontWeight.w800,letterSpacing:-.5))]),actions:[if(wide)Padding(padding:const EdgeInsets.only(right:18),child:Center(child:Chip(avatar:const Icon(Icons.person_outline,size:16),label:Text(store.role=='Owner'?'Yard Owner':'Yard Clerk'))))]),
    body:Row(children:[if(wide)NavigationRail(selectedIndex:index,onDestinationSelected:(v)=>setState(()=>index=v),labelType:NavigationRailLabelType.all,leading:const Padding(padding:EdgeInsets.symmetric(vertical:18),child:Icon(Icons.forest,size:30)),destinations:const [NavigationRailDestination(icon:Icon(Icons.inventory_2_outlined),selectedIcon:Icon(Icons.inventory_2),label:Text('Timber Yard')),NavigationRailDestination(icon:Icon(Icons.content_cut),label:Text('Cut Optimizer')),NavigationRailDestination(icon:Icon(Icons.local_shipping_outlined),selectedIcon:Icon(Icons.local_shipping),label:Text('Dispatches')),NavigationRailDestination(icon:Icon(Icons.tune),label:Text('Settings'))]),if(wide)const VerticalDivider(width:1),Expanded(child:AnimatedSwitcher(duration:const Duration(milliseconds:260),transitionBuilder:(child,animation)=>FadeTransition(opacity:animation,child:SlideTransition(position:Tween<Offset>(begin:const Offset(.025,0),end:Offset.zero).animate(animation),child:child)),child:KeyedSubtree(key:ValueKey(index),child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:1180),child:pages[index]))))]),
    bottomNavigationBar:wide?null:NavigationBar(selectedIndex:index,onDestinationSelected:(v)=>setState(()=>index=v),destinations:const [NavigationDestination(icon:Icon(Icons.inventory_2_outlined),selectedIcon:Icon(Icons.inventory_2),label:'Yard'),NavigationDestination(icon:Icon(Icons.content_cut),label:'Optimize'),NavigationDestination(icon:Icon(Icons.local_shipping_outlined),label:'Dispatch'),NavigationDestination(icon:Icon(Icons.tune),label:'Settings')]),
   );
  }));
 });
}
class _LoadingScreen extends StatelessWidget{const _LoadingScreen();@override Widget build(BuildContext context)=>const Scaffold(body:Center(child:CircularProgressIndicator()));}
