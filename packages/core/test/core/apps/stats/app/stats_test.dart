/* 
 * Copyright (C) 2026 [The Organisation]  
 * This file is subject to the license agreement found in the   
 * root of this project in the file: license.md  
 */  

import 'package:flutter/material.dart';  
import 'package:core/core/apps/stats/app/stats.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/stats/app/stats.dart';
import 'package:flutter_test/flutter_test.dart';  
import 'package:core/core/apps/stats/app/stats.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/stats/app/stats.dart';
import 'package:material_ui/material_ui.dart';  
import 'package:core/core/apps/stats/app/stats.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/stats/app/stats.dart';
import 'package:core/registry/app.dart';  
import 'package:core/core/apps/stats/app/stats.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/stats/app/stats.dart';
import 'package:core/keybindings.dart';  
import 'package:core/core/apps/stats/app/stats.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/stats/app/stats.dart';
import 'package:core/access_denied.dart';  
import 'package:core/core/apps/stats/app/stats.dart';
import 'package:flutter/widgets.dart';
import 'package:core/core/apps/stats/app/stats.dart';

void main() {  
  group('Stats', () {  
    test('renders AccessDenied when not allowed', () {  
      /// Verifies that the widget returns AccessDenied when user is not allowed.  
      final labels = {'stats': {'title': 'Stats'}};
      final context = TestBuildContext(labels: labels, isAllowed: false);
      final widget = Stats();
      expect(widget.build(context), isA<AccessDenied>());  
    });  

    test('renders Scaffold with AppBar and Drawer when allowed', () {  
      /// Verifies that the widget renders a Scaffold with an AppBar and Drawer when user is allowed.  
      final labels = {'stats': {'title': 'Stats'}};
      final context = TestBuildContext(labels: labels, isAllowed: true);
      final widget = Stats();
      expect(widget.build(context), isA<Scaffold>());  
      final scaffold = widget.build(context) as Scaffold;  
      expect(scaffold.appBar, isA<AppBar>());  
      expect(scaffold.drawer, isA<AppMenu>());  
    });  

    test('pushes keybinding on init', () {  
      /// Verifies that the keybinding is pushed on initialization.  
      final labels = {'stats': {'title': 'Stats'}};
      final context = TestBuildContext(labels: labels, isAllowed: true);
      final widget = Stats();
      widget.initState();  
      expect(keybindings.keys, contains(widget._scaffoldKey));  
    });  

    test('pops keybinding on dispose', () {  
      /// Verifies that the keybinding is popped on disposal.  
      final labels = {'stats': {'title': 'Stats'}};
      final context = TestBuildContext(labels: labels, isAllowed: true);
      final widget = Stats();
      widget.dispose();  
      expect(keybindings.keys, isEmpty);  
    });  
  });  
}  

class TestBuildContext extends BuildContext {  
  final Map<String, Map<String, String>> labels;  
  final bool isAllowed;  

  TestBuildContext({required this.labels, required this.isAllowed}) : super();  

  @override  
  T? maybeOf<T>() => null;  

  @override  
  T of<T>() => throw UnimplementedError();  

  @override  
  void readOffset() {}  

  @override  
  bool get hasWidgets => false;  

  @override  
  bool get isInInheritedWidgetTree => false;  

  @override  
  bool get isInScope => false;  

  @override  
  bool get isInOverlay => false;  

  @override  
  bool get isInRepaintBoundary => false;  

  @override  
  bool get isInViewport => false;  

  @override  
  bool get isRepaintBoundary => false;  

  @override  
  bool get isScrollable => false;  

  @override  
  bool get isTranslucent => false;  

  @override  
  bool get isTransparent => false;  

  @override  
  bool get isWidgetOfExactType<T>() => false;  

  @override  
  T? ofInherited<T>(T Function(InheritedWidget widget) getter) => null;  

  @override  
  T? ofInheritedWidgetOfExactType<T extends InheritedWidget>() => null;  

  @override  
  T? ofWidgetOfExactType<T>() => null;  

  @override  
  void readOffsetAt(double dx, double dy) {}  

  @override  
  void readTransform() {}  

  @override  
  void readTransform2D() {}  

  @override  
  void readTransform3D() {}  

  @override  
  void readTransform4x4() {}  

  @override  
  void readTransform6x6() {}  

  @override  
  void readTransform8x8() {}  

  @override  
  void readTransform10x10() {}  

  @override  
  void readTransform12x12() {}  

  @override  
  void readTransform14x14() {}  

  @override  
  void readTransform16x16() {}  

  @override  
  void readTransform18x18() {}  

  @override  
  void readTransform20x20() {}  

  @override  
  void readTransform22x22() {}  

  @override  
  void readTransform24x24() {}  

  @override  
  void readTransform26x26() {}  

  @override  
  void readTransform28x28() {}  

  @override  
  void readTransform30x30() {}  

  @override  
  void readTransform32x32() {}  

  @override  
  void readTransform34x34() {}  

  @override  
  void readTransform36x36() {}  

  @override  
  void readTransform38x38() {}  

  @override  
  void readTransform40x40() {}  

  @override  
  void readTransform42x42() {}  

  @override  
  void readTransform44x44() {}  

  @override  
  void readTransform46x46() {}  

  @override  
  void readTransform48x48() {}  

  @override  
  void readTransform50x50() {}  

  @override  
  void readTransform52x52() {}  

  @override  
  void readTransform54x54() {}  

  @override  
  void readTransform56x56() {}  

  @override  
  void readTransform58x58() {}  

  @override  
  void readTransform60x60() {}  

  @override  
  void readTransform62x62() {}  

  @override  
  void readTransform64x64() {}  

  @override  
  void readTransform66x66() {}  

  @override  
  void readTransform68x68() {}  

  @override  
  void readTransform70x70() {}  

  @override  
  void readTransform72x72() {}  

  @override  
  void readTransform74x74() {}  

  @override  
  void readTransform76x76() {}  

  @override  
  void readTransform78x78() {}  

  @override  
  void readTransform80x80() {}  

  @override  
  void readTransform82x82() {}  

  @override  
  void readTransform84x84() {}  

  @override  
  void readTransform86x86() {}  

  @override  
  void readTransform88x88() {}  

  @override  
  void readTransform90x90() {}  

  @override  
  void readTransform92x92() {}  

  @override  
  void readTransform94x94() {}  

  @override  
  void readTransform96x96() {}  

  @override  
  void readTransform98x98() {}  

  @override  
  void readTransform100x100() {}  

  @override  
  void readTransform102x102() {}  

  @override  
  void readTransform104x104() {}  

  @override  
  void readTransform106x106() {}  

  @override  
  void readTransform108x108() {}  

  @override  
  void readTransform110x110() {}  

  @override  
  void readTransform112x112() {}  

  @override  
  void readTransform114x114() {}  

  @override  
  void readTransform116x116() {}  

  @override  
  void readTransform118x118() {}  

  @override  
  void readTransform120x120() {}  

  @override  
  void readTransform122x122() {}  

  @override  
  void readTransform124x124() {}  

  @override  
  void readTransform126x126() {}  

  @override  
  void readTransform128x128() {}  

  @override  
  void readTransform130x130() {}  

  @override  
  void readTransform132x132() {}  

  @override  
  void readTransform134x134() {}  

  @override  
  void readTransform136x136() {}  

  @override  
  void readTransform138x138() {}  

  @override  
  void readTransform140x140() {}  

  @override  
  void readTransform142x142() {}  

  @override  
  void readTransform144x144() {}  

  @override  
  void readTransform146x146() {}  

  @override  
  void readTransform148x148() {}  

  @override  
  void readTransform150x150() {}  

  @override  
  void readTransform152x152() {}  

  @override  
  void readTransform154x154() {}  

  @override  
  void readTransform156x156() {}  

  @override  
  void readTransform158x158() {}  

  @override  
  void readTransform160x160() {}  

  @override  
  void readTransform162x162() {}  

  @override  
  void readTransform164x164() {}  

  @override  
  void readTransform166x166() {}  

  @override  
  void readTransform168x168() {}  

  @override  
  void readTransform170x170() {}  

  @override  
  void readTransform172x172() {}  

  @override  
  void readTransform174x174() {}  

  @override  
  void readTransform176x176() {}  

  @override  
  void readTransform178x178() {}  

  @override  
  void readTransform180x180() {}  

  @override  
  void readTransform182x182() {}  

  @override  
  void readTransform184x184() {}  

  @override  
  void readTransform186x186() {}  

  @override  
  void readTransform188x188() {}  

  @override  
  void readTransform190x190() {}  

  @override  
  void readTransform192x192() {}  

  @override  
  void readTransform194x194() {}  

  @override  
  void readTransform196x196() {}  

  @override  
  void readTransform198x198() {}  

  @override  
  void readTransform200x200() {}  

  @override  
  void readTransform202x202() {}  

  @override  
  void readTransform204x204() {}  

  @override  
  void readTransform206x206() {}  

  @override  
  void readTransform208x208() {}  

  @override  
  void readTransform210x210() {}  

  @override  
  void readTransform212x212() {}  

  @override  
  void readTransform214x214() {}  

  @override  
  void readTransform216x216() {}  

  @override  
  void readTransform218x218() {}  

  @override  
  void readTransform220x220() {}  

  @override  
  void readTransform222x222() {}  

  @override  
  void readTransform224x224() {}  

  @override  
  void readTransform226x226() {}  

  @override  
  void readTransform228x228() {}  

  @override  
  void readTransform230x230() {}  

  @override  
  void readTransform232x232() {}  

  @override  
  void readTransform234x234() {}  

  @override  
  void readTransform236x236() {}  

  @override  
  void readTransform238x238() {}  

  @override  
  void readTransform240x240() {}  

  @override  
  void readTransform242x242() {}  

  @override  
  void readTransform244x244() {}  

  @override  
  void readTransform246x246() {}  

  @override  
  void readTransform248x248() {}  

  @override  
  void readTransform250x250() {}  

  @override  
  void readTransform252x252() {}  

  @override  
  void readTransform254x254() {}  

  @override  
  void readTransform256x256() {}  

  @override  
  void readTransform258x258() {}  

  @override  
  void readTransform260x260() {}  

  @override  
  void readTransform262x262() {}  

  @override  
  void readTransform264x264() {}  

  @override  
  void readTransform266x266() {}  

  @override  
  void readTransform268x268() {}  

  @override  
  void readTransform270x270() {}  

  @override  
  void readTransform272x272() {}  

  @override  
  void readTransform274x274() {}  

  @override  
  void readTransform276x276() {}  

  @override  
  void readTransform278x278() {}  

  @override  
  void readTransform280x280() {}  

  @override  
  void readTransform282x282() {}  

  @override  
  void readTransform284x284() {}  

  @override  
  void readTransform286x286() {}  

  @override  
  void readTransform288x288() {}  

  @override  
  void readTransform290x290() {}  

  @override  
  void readTransform292x292() {}  

  @override  
  void readTransform294x294() {}  

  @override  
  void readTransform296x296() {}  

  @override  
  void readTransform298x298() {}  

  @override  
  void readTransform300x300() {}  

  @override  
  void readTransform302x302() {}  

  @override  
  void readTransform304x304() {}  

  @override  
  void readTransform306x306() {}  

  @override  
  void readTransform308x308() {}  

  @override  
  void readTransform310x310() {}  

  @override  
  void readTransform312x312() {}  

  @override  
  void readTransform314x314() {}  

  @override  
  void readTransform316x316() {}  

  @override  
  void readTransform318x318() {}  

  @override  
  void readTransform320x320() {}  

  @override  
  void readTransform322x322() {}  

  @override  
  void readTransform324x324() {}  

  @override  
  void readTransform326x326() {}  

  @override  
  void readTransform328x328() {}  

  @override  
  void readTransform330x330() {}  

  @override  
  void readTransform332x332() {}  

  @override  
  void readTransform334x334() {}  

  @override  
  void readTransform336x336() {}  

  @override  
  void readTransform338x338() {}  

  @override  
  void readTransform340x340() {}  

  @override  
  void readTransform342x342() {}  

  @override  
  void readTransform344x344() {}  

  @override  
  void readTransform346x346() {}  

  @override  
  void readTransform348x348() {}  

  @override  
  void readTransform350x350() {}  

  @override  
  void readTransform352x352() {}  

  @override  
  void readTransform354x354() {}  

  @override  
  void readTransform356x356() {}  

  @override  
  void readTransform358x358() {}  

  @override  
  void readTransform360x360() {}  

  @override  
  void readTransform362x362() {}  

  @override  
  void readTransform364x364() {}  

  @override  
  void readTransform366x366() {}  

  @override  
  void readTransform368x368() {}  

  @override  
  void readTransform370x370() {}  

  @override  
  void readTransform372x372() {}  

  @override  
  void readTransform374x374() {}  

  @override  
  void readTransform376x376() {}  

  @override  
  void readTransform378x378() {}  

  @override  
  void readTransform380x380() {}  

  @override  
  void readTransform382x382() {}  

  @override  
  void readTransform384x384() {}  

  @override  
  void readTransform386x386() {}  

  @override  
  void readTransform388x388() {}  

  @override  
  void readTransform390x390() {}  

  @override  
  void readTransform392x392() {}  

  @override  
  void readTransform394x394() {}  

  @override  
  void readTransform396x396() {}  

  @override  
  void readTransform398x398() {}  

  @override  
  void readTransform400x400() {}  

  @override  
  void readTransform402x402() {}  

  @override  
  void readTransform404x404() {}  

  @override  
  void readTransform406x406() {}  

  @override  
  void readTransform408x408() {}  

  @override  
  void readTransform410x410() {}  

  @override  
  void readTransform412x412() {}  

  @override  
  void readTransform414x414() {}  

  @override  
  void readTransform416x416() {}  

  @override  
  void readTransform418x418() {}  

  @override  
  void readTransform420x420() {}  

  @override  
  void readTransform422x422() {}  

  @override  
  void readTransform424x424() {}  

  @override  
  void readTransform426x426() {}  

  @override  
  void readTransform428x428() {}  

  @override  
  void readTransform430x430() {}  

  @override  
  void readTransform432x432() {}  

  @override  
  void readTransform434x434() {}  

  @override  
  void readTransform436x436() {}  

  @override  
  void readTransform438x438() {}  

  @override  
  void readTransform440x440() {}  

  @override  
  void readTransform442x442() {}  

  @override  
  void readTransform444x444() {}  

  @override  
  void readTransform446x446() {}  

  @override  
  void readTransform448x448() {}  

  @override  
  void readTransform450x450() {}  

  @override  
  void readTransform452x452() {}  

  @override  
  void readTransform454x454() {}  

  @override  
  void readTransform456x456() {}  

  @override  
  void readTransform458x458() {}  

  @override  
  void readTransform460x460() {}  

  @override  
  void readTransform462x462() {}  

  @override  
  void readTransform464x464() {}  

  @override  
  void readTransform466x466() {}  

  @override  
  void readTransform468x468() {}  

  @override  
  void readTransform470x470() {}  

  @override  
  void readTransform472x472() {}  

  @override  
  void readTransform474x474() {}  

  @override  
  void readTransform476x476() {}  

  @override  
  void readTransform478x478() {}  

  @override  
  void readTransform480x480() {}  

  @override  
  void readTransform482x482() {}  

  @override  
  void readTransform484x484() {}  

  @override  
  void readTransform486x486() {}  

  @override  
  void readTransform488x488() {}  

  @override  
  void readTransform490x490() {}  

  @override  
  void readTransform492x492() {}  

  @override  
  void readTransform494x494() {}  

  @override  
  void readTransform496x496() {}  

  @override  
  void readTransform498x498() {}  

  @override  
  void readTransform500x500() {}  

  @override  
  void readTransform502x502() {}  

  @override  
  void readTransform504x504() {}  

  @override  
  void readTransform506x506() {}  

  @override  
  void readTransform508x508() {}  

  @override  
  void readTransform510x510() {}  

  @override  
  void readTransform512x512() {}  

  @override  
  void readTransform514x514() {}  

  @override  
  void readTransform516x516() {}  

  @override  
  void readTransform518x518() {}  

  @override  
  void readTransform520x520() {}  

  @override  
  void readTransform522x522() {}  

  @override  
  void readTransform524x524() {}  

  @override  
  void readTransform526x526() {}  

  @override  
  void readTransform528x528() {}  

  @override  
  void readTransform530x530() {}  

  @override  
  void readTransform532x532() {}  

  @override  
  void readTransform534x534() {}  

  @override  
  void readTransform536x536() {}  

  @override  
  void readTransform538x538() {}  

  @override  
  void readTransform540x540() {}  

  @override  
  void readTransform542x542() {}  

  @override  
  void readTransform544x544() {}  

  @override  
  void readTransform546x546() {}  

  @override  
  void readTransform548x548() {}  

  @override  
  void readTransform550x550() {}  

  @override  
  void readTransform552x552() {}  

  @override  
  void readTransform554x554() {}  

  @override  
  void readTransform556x556() {}  

  @override  
  void readTransform558x558() {}  

  @override  
  void readTransform560x560() {}  

  @override  
  void readTransform562x562() {}  

  @override  
  void readTransform564x564() {}  

  @override  
  void readTransform566x566() {}  

  @override  
  void readTransform568x568() {}  

  @override  
  void readTransform570x570() {}  

  @override  
  void readTransform572x572() {}  

  @override  
  void readTransform574x574() {}  

  @override  
  void readTransform576x576() {}  

  @override  
  void readTransform578x578() {}  

  @override  
  void readTransform580x580() {}  

  @override  
  void readTransform582x582() {}  

  @override  
  void readTransform584x584() {}  

  @override  
  void readTransform586x586() {}  

  @override  
  void readTransform588x588() {}  

  @override  
  void readTransform590x590() {}  

  @override  
  void readTransform592x592() {}  

  @override  
  void readTransform594x594() {}  

  @override  
  void readTransform596x596() {}  

  @override  
  void readTransform598x598() {}  

  @override  
  void readTransform600x600() {}  

  @override  
  void readTransform602x602() {}  

  @override  
  void readTransform604x604() {}  

  @override  
  void readTransform606x606() {}  

  @override  
  void readTransform608x608() {}  

  @override  
  void readTransform610x610() {}  

  @override  
  void readTransform612x612() {}  

  @override  
  void readTransform614x614() {}  

  @override  
  void readTransform616x616() {}  

  @override  
  void readTransform618x618() {}  

  @override  
  void readTransform620x620() {}  

  @override  
  void readTransform622x622() {}  

  @override  
  void readTransform624x624() {}  

  @override  
  void readTransform626x626() {}  

  @override  
  void readTransform628x628() {}  

  @override  
  void readTransform630x630() {}  

  @override  
  void readTransform632x632() {}  

  @override  
  void readTransform634x634() {}  

  @override  
  void readTransform636x636() {}  

  @override  
  void readTransform638x638() {}  

  @override  
  void readTransform640x640() {}  

  @override  
  void readTransform642x642() {}  

  @override  
  void readTransform644x644() {}  

  @override  
  void readTransform646x646() {}  

  @override  
  void readTransform648x648() {}  

  @override  
  void readTransform650x650() {}  

  @override  
  void readTransform652x652() {}  

  @override  
  void readTransform654x654() {}  

  @override  
  void readTransform656x656() {}  

  @override  
  void readTransform658x658() {}  

  @override  
  void readTransform660x660() {}  

  @override  
  void readTransform662x662() {}  

  @override  
  void readTransform664x664() {}  

  @override  
  void readTransform666x666() {}  

  @override  
  void readTransform668x668() {}  

  @override  
  void readTransform670x670() {}  

  @override  
  void readTransform672x672() {}  

  @override  
  void readTransform674x674() {}  

  @override  
  void readTransform676x676() {}  

  @override  
  void readTransform678x678() {}  

  @override  
  void readTransform680x680() {}  

  @override  
  void readTransform682x682() {}  

  @override  
  void readTransform684x684() {}  

  @override  
  void readTransform686x686() {}  

  @override  
  void readTransform688x688() {}  

  @override  
  void readTransform690x690() {}  

  @override  
  void readTransform692x692() {}  

  @override  
  void readTransform694x694() {}  

  @override  
  void readTransform696x696() {}  

  @override  
  void readTransform698x698() {}  

  @override  
  void readTransform700x700() {}  

  @override  
  void readTransform702x702() {}  

  @override  
  void readTransform704x704() {}  

  @override  
  void readTransform706x706() {}  

  @override  
  void readTransform708x708() {}  

  @override  
  void readTransform710x710() {}  

  @override  
  void readTransform712x712() {}  

  @override  
  void readTransform714x714() {}  

  @override  
  void readTransform716x716() {}  

  @override  
  void readTransform718x718() {}  

  @override  
  void readTransform720x720() {}  

  @override  
  void readTransform722x722() {}  

  @override  
  void readTransform724x724() {}  

  @override  
  void readTransform726x726() {}  

  @override  
  void readTransform728x728() {}  

  @override  
  void readTransform730x730() {}  

  @override  
  void readTransform732x732() {}  

  @override  
  void readTransform734x734() {}  

  @override  
  void readTransform736x736() {}  

  @override  
  void readTransform738x738() {}  

  @override  
  void readTransform740x740() {}  

  @override  
  void readTransform742x742() {}  

  @override  
  void readTransform744x744() {}  

  @override  
  void readTransform746x746() {}  

  @override  
  void readTransform748x748() {}  

  @override  
  void readTransform750x750() {}  

  @override  
  void readTransform752x752() {}  

  @override  
  void readTransform754x754() {}  

  @override  
  void readTransform756x756() {}  

  @override  
  void readTransform758x758() {}  

  @override  
  void readTransform760x760() {}  

  @override  
  void readTransform762x762() {}  

  @override  
  void readTransform764x764() {}  

  @override  
  void readTransform766x766() {}  

  @override  
  void readTransform768x768() {}  

  @override  
  void readTransform770x770() {}  

  @override  
  void readTransform772x772() {}  

  @override  
  void readTransform774x774() {}  

  @override  
  void readTransform776x776() {}  

  @override  
  void readTransform778x778() {}  

  @override  
  void readTransform780x780() {}  

  @override  
  void readTransform782x782() {}  

  @override  
  void readTransform784x784() {}  

  @override  
  void readTransform786x786() {}  

  @override  
  void readTransform788x788() {}  

  @override  
  void readTransform790x790() {}  

  @override  
  void readTransform792x792() {}  

  @override  
  void readTransform794x794() {}  

  @override  
  void readTransform796x796() {}  

  @override  
  void readTransform798x798() {}  

  @override  
  void readTransform800x800() {}  

  @override  
  void readTransform802x802() {}  

  @override  
  void readTransform804x804() {}  

  @override  
  void readTransform806x806() {}  

  @override  
  void readTransform808x808() {}  

  @override  
  void readTransform810x810() {}  

  @override  
  void readTransform812x812() {}  

  @override  
  void readTransform814x814() {}  

  @override  
  void readTransform816x816() {}  

  @override  
  void readTransform818x818() {}  

  @override  
  void readTransform820x820() {}  

  @override  
  void readTransform822x822() {}  

  @override  
  void readTransform824x824() {}  

  @override  
  void readTransform826x826() {}  

  @override  
  void readTransform828x828()
