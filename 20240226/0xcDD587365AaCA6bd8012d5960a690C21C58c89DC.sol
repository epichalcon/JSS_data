// SPDX-License-Identifier: MIT
pragma solidity ^0.8.9;

/*
ANDROVERSE @

                                                                                        ...................................................................................................................................                                                                                 
                                                                                       ..................................................................''''''''''''''.....................................................                                                                                
                                                                                  ......................................................''''''''''''''''''''''''''''''''...'''................................................                                                                              
                                                                                  .............................................''''''''''''''''''''''''''''''''''',;;,''''''''''''..............................................                                                                            
                                                                                 ..........................................'''''''''''''''''''',,'',,,,,,,,,,,,,,,,::;,,,''''''''''''''.........................................                                                                            
                                                                ..             .......................................''''''''''''''''''',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'''''''''''''.......................................                                                                           
                                                          .........          .......................................'''''''''''',,,,,,,,,,,,,,,,,,,,;;;;;,;;;;;;;;;;;,,,,,,,,,,,,,''''''''''.......................................                                                                         
                                                        ...':c;.................................................''''''''''',,,,,,,,,,,,,;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;,,,,,,,,'''''''''''''.....................................                                                                     
                                     .....              ...,cl:'.............................................'''''''''''',,,,,,,,,,;;;;;;;;;;;;;::::::::::::::::::::::cloolc:;;;;;,,,,,,,,''''''''''.......................................         ........                                                
                                    ..,:;..             .......... ........................................''''''''''',,,,,,,,,;;;;;;;;;::::::::::::::::::::::::ccccccokOOkoc:;;;;;;,,,,,,,,''''''''''..........................................    ...;;....                                               
                                     ........               .............................................''''''''',,,,,,,,,;;;;;;:::::::cccccccccccllllllllllllllllllldxOOkdlc:::;;;;;;;,,,,,,'''''''''....................................................                                                 
                                                              ..........................................''''''',,,,,,,,,;;;;;::::::ccccclllooddddddxxxxxxxxxxxxddddddddddddolccc::::;;;;;;;,,,,,,'''''''..................................................  ..  ..    .                                     
                                                              .......................................'''''''',,,,,,;;;;;;::::cccllllooddxxkkOOOOOOOOOOO0000OOOOOOOOOOOOkkkxxdolllcc:::::;;;;,,,,,,,''''''''........................................................  ...                   .....            
                                                            .......................................'''''''',,,,,,,;;;;::::ccclloddxkkOOO000000000000000000000000000000000000Okkxddolccc::::;;;,,,,,,,''''''''...........................................................''..              ...........       
                                                           ... ...................................'''''''',,,,,,;;;;::::cclodxkkOO0000000000KK00000000000000000000000K0000000000OOkxxdolccc:::;;;,,,,,,'''''''.........................................................'::'....          ....;llc,....      
                                                              ...................................'''''''',,,,;;;;;:::cclodxkOO0000000000000KKKKKKKKKKKKKKKKKKKKKKKKKKKKK000KKK0000000Okxdolcc:::;;;;;,,,,,''''''................................................''............          ....;oO0kc'...      
 ..                           ...........                     .................................''''''',,,,,;;;;:::cclodkOO00000KKKKKK00KKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKK0000000Oxdolcc:::;;;;,,,,'''''''............................................;ldo;...........          ....':odl;....      
..........                   .....,::,....            .. .. ..................................'''''',,,,,,;;::::clodxOO000KKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKK000Oxdolc::;;;;,,,,'''''''.......................................,;:cloddl;..........          .............       
'''.....................    ......,::'....     ..    ......................................'''''''',,,,,,;;::ccloxkO00KKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKXKKKKKKKKKK0Okxolc::;;;;,,,,'''''''....................................;oxdollcldo:'........            .........         
llllcccc::;;;,,,,,,,,'....................   .....   .....................................'''''''',,,;;;;;::cldxO00KKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKXXKKKKKK00kxolc::;,,,,,,'''''''...................................:llccl:',cddc,.......                              
oollooooooddddddddxkdl;'................. ...   .........................................''''''',,,,,;;;;::coxO0KKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKK0kxoc::;;;,,,,'''''''.................................'::,;:;'..'cddl;.......                             
olccccccccloodxxxxxkxlc:;;;;;cc:,.............  ........................................''''''',,,,,;;;::cldk0KKKKKKKKKKKKKKKKKKKKKKKXXXXXXXKKKXXXXXXKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKK0kdlc:;;;;,,,'''''''................................,:;,::'....':ddo:,..... ..                          
;:lloolllllllcc:;;;cl:,''',;:oxdl;'....................................................''''''',,,,,;;::cldk0KKKKKKKXXKKXXXKKKKKKKKKXXXXXXXXXXXXXXXXXXXXXXXXKKKKKKXXXXXXXXXXXXXXXXXXXXXXXXXXXKKKKKKKKKKOxoc::;;;,,,,'''''''.............................,:::;;,......,lxxdl:;'........                       
.';lk00Odl:;,''....,:c;......,:lc:;;;,'''.....';;'.....................................'''''',,,,;;;;:clxOKKXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXKKXXXKK0kdl::;;;,,,,'''''''...........................':lccc;'......,lkOxxxdc,........                      
.';ldkOxl;'.........,cc'......,c:,.',:cool:;;:lddc'...................................''''''',,,;;;;:coxOKKXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXKKXKOxlc:;;;,,,,'''''''.........................':ldolc,.......,cxkxdxkxl;'......                      
':llccll:'...........cc,..  ...;:;'...,loc;''',cdl,..................................''''''',,,,;;;:cok0KKXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXK0xoc:;;,,,,,''''''.........................;ldxxo:'.......;cloddodkkdc;'.....               ......
llc;'';c:,...........'::'.. ....;c,....';;'....':lc,.................................'''''',,,,,;::cdk0KXXKXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXKKKK0xoc:;;,,,,,'''''........................,cdxkxl,.......::;,:ddolokOko:,......            ....;ll
l:'...';:;............':;.......';,.....';,.....,loc,...............................'''''',,,,,;;:cdk0KKKKKKKKKKKKKKKKXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXKKKKKXXXXXXXXXXXXXXKKKKKKKKKKKKKKKKKKKKKK0koc:;;,,,'''''''......................':okOko:'......,:,..,ldollodkkdl;,.....            ..'cdx
'......,::'.....  .. ..;;'.......',,.....;;'.....:ooc,.............................'''''',,,,,;;;cok0KKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKK0xo:;;,,,,'''''''.....................,lxkOxc'......,;'....;cllllodO0kdc,........        ...','
........;:;'....  .....';,........,;.....';:'....,cddc,'..........................''''''',,,,;;::lxOKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKK0Oxl:;,,,,,''''''....................';okkxl;'....',,'......;lllodxkOOkdl;'.........       ....
........':c,....   .. ..;;...... .';,.....,:;....':oddoc;'........................''''''',,,,;;:lxO0KKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKKK00000KKK00kdc;;;,,,,''''....................',cxOko;'.....,;'.......,ccclooddxxxdoc;'........          
.........;c;'..    .   .,;,.. .....,;,.....,;;....,cdxOxc,.......................''''''',,,,,;;cdk00000K000000KKKKKKKK00000KKKKKKKKKKKKKKKKKKKKKK00KKKKKKKKKKKKKKKKK000000000KKK000000KKKKKKKKKKK000000000000000kl:;;,,,,''''''.................',cxkkdc,.....,;,.........;::;cllodxddddo:,.........        
 .........,c:..        ..,c;.  .....:;......;;'...';lxkdl;'......................''''''',,,,;;:lxO00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000Odc:;;,,,''''''''...............';oOkdl;'...',:;..........,::,;:cloddoooddoc;'........      
....... ...cc'....    ...'cc'.......,:;.....';,'...'cdkxo:'...'''...............''''''',,,,;;;cdkO00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000Okoc;;,,,,''''''''.............',cdkko:,'..';:,...........':c;,,:clodocldkOxl;'........     
... .......,:;....   ... .,::'.......;c,.....,;,...';lxkxl;''',,'.............''''''''',,,,;;:ldkOOOOOOOOOO0000000000000000000000000000OOO00000000000000000000000000000000000000000000000000000000000000OO0OO00000kl:;,,,,,''''''''''.......''',:dxxdl;'..',;,.............;c:,,;clddocclxxxdc,'.........   
...   ......,:,...  .... ..,:,.......';;'....';;'...';okkdc,''''..........'''''''''''',,,,,;;:ldxkkkkkkkkkOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO0OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOkkkkkkkkkkkkOOOOxl:;;,,,,,'''''''''......''',;lxkko;'...,;,..............':c:,,;coddl::clodoc,............
...        .':;.. ..   .. ..;,........';;.....,:;'..',cdxkd:'''..'',,''''''''''''''''',,,,,;;coxkkOOkkkkkkOOOOOOOOOOOOOOOOOOOOOOOOOOOOO0OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOkkkkOOkxdoc:;,,,,,''''''''''.''''''';ldkkxc,'.';:;'..............':oo:,,;codo:;;;coxdc,...........
           ..;:;. ..   .....';,.. .....,;'....':c,..'';lxkxo:,''',;cc:,,'''''''''',',,,,,,;;:ldkOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO0000OOOOOOOOOOOOOOOOOOOOOOOOOOOOOO0OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO0Odolol:;;,,,,''''''',,'..'''',;cxOOdc,''',::'...............'ckOd:,';cddl;,,;cdxdc,..........
           ..':c'....      ..;;'.......',,.....,c:,..',:oxxxdc;,,,;::;,,,,,,,,,,,,,,,,,,,;;;:lxOO0OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO0OOOOOOOOOOO0OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOxocldoc:;,,,,''''''',;,''''',;lxOOkl,''':c:'...............';cldoc,'';lddc,'',:oxdc,.........
          ....;c;..  ..    ..,;'........';,.....,::,..';ldxkxl:,',;;,,'',,;;:llc:,,,,,,,;;;:coxkO00OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOkdlcldol:;,,,''''''''''''''',;lxOOkd:,',;::'...............';;,,;cc;'.';ldo;'..';ldoc,........
..        .....;c;.  ..     ..,:,........:;'.....:c;'.',:oxxxdc;,;:;,''''',;cxOxl;,,,;;:::::cldxkkkkkxxxddxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxkxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxdddddddxxkOxlcclllc:;;,,,''''''''''''',;ldOOOxl:,,;:;'...............,;;'...;::'..';odo;'..';cooc,.....  
...        ....'cc'..  ..  ...'c:........,::'....,::,'.',cdxxxdllllc;,,,,,,;:oxxl::::clolc:::loxkxdxxddoooddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddoooodxkxoccllcccc::;,,,'''''''''',,;ldxO00xoc:cc:,..............,;,......'::,...':dko;'..';cdxl,..... 
.....      .....;:;..      .. .;:;........;l;....',:;''',:lxkkxdoolc:::::;;:lddolcc::lolc:;:codddddkOkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkOOxocccc::ccc:cc:;,,,,,'''''',;cdxkOKK0Oxxkd:'............',,.........,::,...,cooc,...';ldo:'.... 
.....       .  ..;:,...... .. ..;c'.......'::,....,::,''',:dkxxxdl;,,',,;;:cooc:;:::ldxo::cllloooodxOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOO0Odlcccc::clc::lolc::;,,,,,,,:ldxkOOkOkxdool:,..........';;'...........;cc,...';cc;'...',:ll:'....
.......        ..,:;........   .':;........';:,....,cc,''',ldxxkko;,''''',,:c:,,;;:lodxdolccccllclddkO0OOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOkocccc:::colc:codoolc:,,,,;:lxOOkxdolc:;,,;:;'........,;,.............':l:;'..':cc;'....,cll;'...
...  .          ..;:,. ...  .....';,........,:,'...':l:''',;ldxkOx:,''''',;:c;,,;cddlcldxoc:clolclooxOOkkkOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOkdlccc::;:clc:::ldxddlc::::coxkkxol:;,'''..';:;'.....';,'...............'coc,...,::::,....;ccc:,''
,....     ....  ..'::...   .......;;........';;,....,:c:,'',:odxkxl:,'''',;::;,;coxdl::lddlcoddlccloxkkxxxxkOkkkkxxxxxxxxxxkkkxxxxxxxxkxxxkxxkkkkkkkkkkxxxkkkkkkkxkkkkxxxxxxxxxxxxxxxxxxxxxxxxxxxxkkxxxxkkxoccc::;:ccccc;;:ldxxxdolodxkxdl:;,'........';c;'..,;;'..................;cc,...',;;;;,'..,;:clc;'
o,....   .....  ...;c,..  ........,;'........,;,.....,cc;'',;codxxdl;,''',::;,;coxdlc:::lddoodoc::clodkkxdddxdoooooooooooooooooloooooooooodoooooooooooooooooooooooodoooooooooooooooooooooooolloodoollloodxocll:;;::c::clc;;:coxkOOOkxdlc;,'''..........';c:;::;....................';c:,...,:;',;;,'',:::cc:
d:'............ ...':c,...........',,'.......';;,....';c:,'',:oxddxo:,,,',::;,:oxxl:cc::coxkdllcc::clokOxooooooooooooooooooodddooooooooooddddddddddddddooodddddddodddoooooooooooooooooooooooooodddoollldxdlclc:;;:c:;;coolc:cldxO0Oxo:;,,''............':oxdc,......................;ldl;'.'::,',;;,',;;,:lo
:c:.................,lc'.... ......':;........,::,...',;:;,'',ldddddl:,,,;c:;:lddl:;:ccc:cdkdlcllc:clodxxolllodxkkkkkkkkkkkkkkkkkkxdddxxxkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkxxxxxxkkkkxxkkkxxxkkxxxxxdollodxolcc:;::::;;:lodl:coxOkdolll:,''''.......',;;;;:lod:'.....................,coxxo;'',::,',;:;,;:;;:l
'cc,.................cl;.....  .....:c,........:l;....';c:,'',:ldxdxdc;,;;c::codo:;;;;:cc:ldxdlcccccloodxdlloodxkOOOOOOO000OkOOkkxooodxkOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOkkxddxkOOOOOOOOOOOOOOOkxdolllllllll:;;:c:;;;:clolcldkxl:;;:cc:;,,''',,;:::;;,'''',:;'...................',:::;:cc:;,:l:'.';:;,:c;''
.;c:'................':c,...........':c,.......,::;'..',:c:,'',:dxddxoc;;:ccloxxo:,,,,;:c::cdxdlccccclodxkdoooddxkOOOOOOOOOOOkkxdddoooxkOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOkxooooxkOOOOOOOOOOOOOkxollolc::cooc:;;:c:;,:c:coddddl:;,,,,;lodlc:::;;;,''........,:;'................',,,'....';:cccc:;'.';;;:c:,.
.';c,.................,c;............;l;........':c,...',:c;'',;ldddxxo::ccoxkkko:,,,,;::c::ldxolcccccldxkkxddoooxkOOOOOOOOkxdooddddoddkOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOkdoloooxkkkOkkkxxxkOOxollolc:::looc:;:::;;;:cclxxdl:;,,,'',:oxko:,,''..............;:;.............',;,'.........';:lllc;,'',;:cc:'
..,c:,................';:,...........';:,........;:;'...';c:;,,;:lddxkxolodxxxxolc:,,,,;;cc:clxxdlclcclodkOkxdooodkkkkOOkkkdoooooddxxddxkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkOOxdddoooddxkOkddooodxxoooolc:ccclccc::cc;;:clldxxo:;,,,',,;:ccclc;,'.................,:;..........';;,..............,cdkkdc;'',;clc,
..';lc'................,::'...........'::'.......';;,'..',;lc;,,;coddxkOkkkxddocccc:;,,,;:ccccokkdollccldkOkxddoooddddxxdddolllolodxxxddddddddddddddddddddddddddddddddxxxxdxxolooodxkxoloollloodolccccc::::cccc:;:coxxxoc;,,,',,:cc:,,',cl;'..................;:,......',;,'...............';clddollc:;;:cc;
...'co:................':c,............;:,........,:;''''',cl:,,,:lddxxO00kddol:;;:c:;,,,;:lccldkkxollclodkkkxdoollooooollllcccllldxxxddoooodddooooooooooooooooooooooddxxxxxdllllllodolloolcloddlcllc::;;;:lll:;:lxkkoc;,,,,,;cc:;''''.';c:,..................';c;..',;;'.................,::;;,,,;:cclc::::
....,cc;................,::,...........,;;'.......';;,'..',;:c:,,;cdxxkO00kdllc:;,;:::,,,,;:clcldkkxoollloxOOxddoollooolccloollllloddxxxxxxxxxxxxdddxxxdddddxxddxddooddxkkxdoolllllodollodolllloollc:;;;;:colllldxkdl:;,,,;:cc:;'...'..'';::'..................;loc::;,................',::;'.......',;;;;;:
.....,lc'................;c:............,:,........,::'..''';llc:coxO0OO00Oxol:;,,,;:::;,,,;:ccclxOkxoollodOOkxxdodooooooddxxdolllllodxxxkkOkkkkOOOkkkkkkkkkkkkOOkxdddxxxxxdoolllodddlccloolcclool::;;;;:codddxOOkoc;;,;:ccc;,''.........,::,'...........'',,,;cokxl;'..............',;;,'.............',:lo
......:c;'...............'cc;...........'::'........:c;''',;cdkkdodxkkO00KK0kl:;,,,,,:c::;,,;clccok0OxdooodxOkxxxxxddoodxxxxddolllllloodxxkOOOkOOOOOOOOOOOOOOOO0Okxxxxxxxxxddollodxdlcclodlccllolc:;;;::cloxk000Oxoc::cllc;,'''..........';cc:,''',,,,,;;;;;;;,,;cll:,............';:;,................';lkO
......':c,...........  ...,cc,...........;c:'.......;lllccccloddoolcclodkO00Odc:;,,,,,;:c:;;;:clloxO0OxdooddkOkxxkxdooodddddollllllollloddxxkOkkkOO0OOOOOOOOO00OOkxxxxxkkkxddxdodddlccllollclccccc:;::cccldkOkxoodxxdolc;,'''...........',:okxl:;;;;,,''..........';c:;'.......',;:;'...............',;:clc:
 ......,c:'........ . .....;c;............:l;......';okOxl:,,',,;:clllcclldxxxxdl:;,,,,;:cc:;;coxxdddxkxxxxk00OkxxkxoloodddddollooooooooooddxxxkkkOO00000000O00OOkxxxkOOOkdddxdddddoloollllc::::ccc:cclloxkkdlcclokOxo:,'''''.........',;:clodo:,'..................,:c:,...';::;,................',;:c:,'..
.......':c;.......  .......'::,...........,cc,....';cooooc:,''''.',;:lllccclodxxxxdl::;;;clcc:coddoollodxkOOOOkkkOOkdollooooddooodooodxxdoddxxxkkOOO00KKKKKKKK0OOkOOOOOkkxddddxxxxkkxxxolcc:::::loolcloxkkdlccclooolll:,'''''''..'',;:::;,''';cc;....................,:lolcccc;,................',;::;'.....
........,cl,................,::'...........,cc,',;cc:;'',;;::;,'..''',:ccllllllodxkxdolc::clllollcllllloodkkkkkkO00OOxddddoodxkxxxdxxkxxxxxxxxxkkO00KKXXNNNNXXXKK0000OkkkkxxxkkkkkkkkOkdlc::::ccodoooxkkdoccclllc:;;clc;,''''',,;;;;;;,'.....',::;'...............',;:coxkxdl:,'..............,;::;'........
.........;cc,.......  ......'::,...........'collll:,.......',;::;'..''',,:cloolllodxxkkxdolloxxocc:::cloooodxkkOOOO00OkxddodxkOOkkkkkkkxxxxxxxxkOO0KKXNNNWWWNNXXXK000OOOOkkkkkkxkkkxxxdoc:cccllcldxkkkxolcllllc:;,,,:cc:;,,,;:c::;,'...........,:c:,'.....'',,;;:::cc::::cccccc::;;;,'.....',:::,...........
...  .....;lc'....... .......,::,..........,lxOko;'...........,;::;,'''''',;:loooooodxkOO0OkkOkxollcc:ccllooddkO0000OO0OOkkkOOkxxxxxxxxxkkkkkkO000KXNNNNNWWWWNNNXKKK0OOkOkkkkOOOkkxdolooolllllcloxOkxollllll:;,,,,,,;:odocccc:;,'..............':oddl::;;:::::::;;;,''..'''',;;:cldo:,'.',;::;'...........';
 .........'cl;................;l:.........':oxxxo:,.............',;:::;,'''',;:clodxxxkO0KKKKK0OkkxdollllclodxO00000000000000OxddddxdddxxkO0000KKXNNNNNNNWWNNNNNXXKKK000OOOOOOOkxdollldxxolllloxkkxdollool:;;,,,,,,,;cdkkdc;,'..............'',:coxxxdlc;;,,''''',''..''''',,,,,,;;;,,,;::;,'............;cc
...........;c:'...............,cl;.......,col:;;:cc;'..............';cc:;,,,,,,;;cok00OOkkOOO000KK0kdoodoolodkkkkkkO0KKK0OOOOOkxxxkkkkkkkOO0000KXXNNNNNNNNNNNNNNNXXXXXXXKK000OxdoooooodxdoodxkOOkxoooooc;;;,,,,,,;:clllldo:;'''........''',;cc:;;;;::cllc::;;,,,;;;,,,;;,,,;;::;;,,,;:c:;'.............,cc:,
...........';c;'...............;cc,....';cc:,....';::;,'.............',;:c::;,,,;codxxxxxxxxxkkO00000OkxxxxkOkkxxxxkkOO00000OOOOO0KKK00KKKKKKKXXNNNXXXNXNNNNNNNNNNNNNXXXKKK00OkxddoooloddxO0KK0Oxdddol:;;,,,,;::ccc:;;,,;cc:,'...'',,;;;;;;,''......',;coxkxollcccllc:;;;,,;;::c::ccc:;'.............,:cc;''
............'::;...............':l:'.',cc:,.........';::;'.............'';:cllcloolc:::clodxxxxxkkOO000000000OkkkkxxxxkkO0000K0000KXXKXXXXNNNNNNNNNXXXXXNNNXXXNNNNNXXKK0000000OxxdooodxkOO0KKKK0Oxolc:;;;;;:clcc:;,''''',;cll:;;;:::;;,,'..........',:cloddoolooodkOkdlc::;;:lloolc:,'.............':cc:,,'.
.............,cc,...............,cc:;:ll:'.............,::;'..............',cdkOkoc;;;;;;::lodxxxxxkkkO00KKK0000OOOkkkkkkkO0KXXKKKXXKKKKKXXXNNNNNXXXXXXXNNNXXXXXXXXXXKKK0000KK0OkxxxkOO00OOOOOO0Okoc::::ccllc:;,,,''''',,;cxkkdlc:,'...........'';:ccllc:;;;;:clodxxdollllloxO0Odc;'..............;clc;'''''
.............':c;'..............,:oddol;'................';::;'...........'';lxxolccc:;,,;;;;cloddxxxxkkOO000KKKKKKKK000OO0KXKKKKKKKKKKXXXXXNNNXXXXXXXXXXNNXXXXXXXXXXXXXXKKXXXXKK00000OOOOkkkxxxxkxolllllc:;,,,'''',,;;::ccldxdl;'........',,;;;;;;,,;;;:::cccc:;;;,,,,;:codxkkxdl:,'...........,clc:,,''''.
..............,:l:'.............,cx0Od:,....................,;:;,.........',clc;,;;cllc:;;,,;;:::codxxkkkkOO00KXXXXNNXXXXXXXXKK000000KKKXNNNNNXXXXXXXXXXXNNXKXXKKXXXNNNXXXXXXXXXKK00OOOOkkxddddddk00koc::;;,,,,;;;:ccc:;,,,,,;clc:;,'',;::c:;,,,''''',;clllc;,'''...',;:llc::;;;:looc;,.......,:ll:;,,,,''..
......... .....,ll;............':oxkxdc;'.....................,;::;'.....';cl:,'''',,;cllcc::;;;;;:clodxkkkO0KKXKKK00KKXXNNNNXXXXXKKKKKKXXNNXKKXXXXXXXXXXNNXKKKKKKXXXXNNXXKKKKKKK00OOkkkxdoodddxxkOOkoc:;;;::::cccc:;,,''''''';cdxxdllcc:;,'''.'',,;;:cc:,'......'';:ccc:,'.....'';:lllc;;,,;cool:;,,,,'''''
................:lc,..........,:loc:::cc:;'.....................';:c:;'',:ll:,'''..'''',;:ccllc:;;:::cllox0KK00OOOOO0000KKKKXXXXXNNXXXXXNNXXKKKKKKKKKKKXXNNKKKKKKKKKKXXXNNNXXK000OOkkxdddxxxxdddooodxxdolllccc::;,,'''''''',;:cldxkkxo:;,,'''',;::::;,,'.......';:cc:;,'...........',:clodxxxdoc:;;;,,,'''''
................':l:'.......';clc,'...';:cc;'.....................',:lloodo:,'...''''''''',;:clollc:::ccoxkkkxkkkkkkOOO0000000KKKKXXXNNNNXXKKKKKKKKXXXXXXNNKKKKKKKKKKKKKKXXNXK0OOkxxdxxkxxddooolllodk00kolc:;;,,,,,,,,,,;::ccc:;;;:clolc::;;:ccc:;,'........',;ccc;'................',;:ok0KOkdlc:::;,,'''''
.................,cc;'.....,:ll:,.......',;:c;,.....................';lk0Odc;,'...'''''''''',,;:clllllloxxdollooddxkkkkOOOO000000KKXXNNXXKKKKKKKKKKKKKXXXNNKKKKKKKKKKKKK00KXXK0Okkxxxxxxddoooooodddddxkxoc;;;,;;;;:::::::;;,,''...',;cdxkkxoc:;,'........',;cc:;,...................,;:cloooooooooolc:;,,'',
:'...............,:cc,'''';clc;'...........',:cc;'..................',cdxdllcc:;,'.'''''''''',,,;;:cldkOOkdollllllooddxxkOOOOOO000KXNXKK0KKKK000KKKKKKKXXNXKKKKK00000000000KKXK0Okxxdddddxxdddoollccclodddlc::ccccc:;,,,''''''...',:cloxkkkdc;'.......';:cc:;,'..................';:clc:,,',,,',;:clooolc:;,
d:'..............';cl:;,;col:,'...............,:cc:,................,:ll:,,,,;:cc:;;,,'''''''''',,;;:lkOkddddooololllloodxxkkkOO00KXXK00000000000000KKKKXNXK0000000000OOO00KKXXKOkxxxxxxxdollccc:cccclldkOOxdolc:;,,''''''''',,;;:ccc:;;::lool:;;;,,;:clc;'...................',;clc:,'...........'',:codl:;
ol:'.............',:lolclol:'...................';:::;'............':ol;'......',;;:::::;,,''',,,;;:codocccclloooooodddooooddxxk0XXKK000000OOOO000000KKKXNXKK00000000000000000KX0Okxxdollllccllloooooooodkkxl:;;,,,''''',,;:::::;;,'.....'';coddddoolc:,...................',;:cc:,'................',:loooo
;ll;'...........'',:okOkdl;,'.....................',:cc:,'........':lc;'............',;:clc:;;,,,;;cool:;;;:::::ccclloodddddddxk0KK0OOOOOOOO00000000000KKXK000O00000000000OOOO0KKOxdoolloodddddooolllcccccodoc;;,,'',;:ccc:;;,'...........',:ldOKKko:,'..................';clc;,...................,;cldxOKK
'coc;''.......''',:ldO00xl:;''.......................,:cc:;'.....';ll;.................',;::ccc::clddlc;;;;;;;;;;::::cclloodxxO0KK0OOOkkkkkOOOOOOOOOO000KXXK000000OOOOOOOOOOkOO0KK0kxxddddoollccc:::;;;:::clxxolc::cccc:;''...........'',;:cloodxkxoc;,'.............',;:cc:,'...................'',;:ldOKXX
';loc,'''..'',,:cllloooolllcc;,'.......................';:cc:;,,,:ll:,....................',,;:cldk0kdlllcc::::;;;:::::ccclloxO0K0OOkkkkOOOOOOOOOOOOO000KXX00OOOOOOOOOOOOOOOOOO0KKKOxdolllccc::::::::cclllook00Odlc:;,''...........',;:clcc::;;;:clool:,'..........,:ccc:;'......................'',;coxkkkx
',col:;,,,,;:clolc:;;;;;,;;:cllc;,'......................',:lllloddl;'.....................''',;cdkkxooooooooolllllllllllllodxOOOkkkkxxxxkkkkkkkkkOOO000KXX00OOOOOOOkkkkkkkkkkkkO00OxdoollllllloooooodddddoodkOkdc;,'''.''....'',;:cllc:;,'....''',:looc;,''...',;clc:,'........................',:coddolc:;
c:clddlcccllllc:,,'''''''''',;:cccc:;,'...................',;cdk0Oxoc:;,,'...............'''',,:ldolc:::::cccllooooooooddddxO0K0OOkkOOkkkkkkkkkOOOOOOO00KXK0OOOOOOOOkkOOOOOOkkOOO0KK0Okxxxddoodddooollcc:::::coddo:,''''',,;;:::ccc:,''...........',;:looc:;;;:cclc;'........................'';cloool:;,,,,
loodk00kxolc:;,,''''...........'',;:ccc:,'................',;cdkOxdolllolccc::;;,'''...'''',,;codl:;;;;;;;:::::::ccclllooddk0KK0OOkkkkkkkkkkkkkkkOOOO000KXK0OOOOOOOkkkkOOOOOkkkOO00KK0kxddoolllcccc:::::::::;;:codol:;;;;clllc:;,'................'',;:ldxxxdolc:,'........................',:lodoc:;,,,,,,,
::cldk00kdlc:;;,,'''''.............'',:ccc:;,''.........'',;clollc:::clcc:::ccccccccc::::::clxkxdc:::ccccccccccclllllooodxk0K0OOkkkkkkkkkkkkkkkkkkkkOOO0KKK0OOkkkkkkkkkkkkkkkkkkkkOO000kxddooolllllllllcccccccccoxOOkxddolc;,,'................'',;::clox0K0koc;,'......................',:codol:;,,,,,,,,;;
:;;;:cclloooolllc;,,''.................',;:ccc:;,'''''',,;cool:;;;;;;:::;,,,;;,,,;;;:::ccloxO00OxdddddddddddddddxxxxxxkkO0XXK0OOOkkOOOOOOOOOOOOOOOOOO00KXXXK0OOOOOOOOOOOOOkOOOOOOOOO0XXK0Okkkkxxxxxxxxxddddddddxxk0KK0xoc;,''''........'',;;::ccllllllllodxxxdoc;'..................',;:lodolc:;,,,,,,,;;;;;
dlc:;;;;;;::lloooolc:;,,''................',,:cclc:;;:::loolc:;;;;;;;;;;;,,,,,,,',,;;::clodxkkxooooooodxxddxxxxxxxxxkkkO0000OkkkkkxxxxxxxkkkkkkkkkkkkOOOKKK0OkkkkkkkkxxxxxxxxxkkkkkkOO0KKOkkkkkkxxxxxdddoooooodooddxkkxdoc::;,,,,,;;:ccllllllllccc:::;;;:::cccodoc;'...............,:ldddoc:;;,,,,,,;;,;;;:c
oddolc:;;,;;:::::ccloollc:;,''''.......'....'',;:cllodxkkxocccccc:::c::cc:::::::::ccldxOOkkxdoollllloddxxxxxxxxxxxxkkO0KKK0OOOkkkkkkkkkkkkkkkkkkkkkkkOO0KXK0OOkkkkkkkkkkkkkkxkkkkkkkkOO0KK0OkkkkkkkxxddddooooooooodddxkkOOkxdollllloollcc:;;,,,,,,,,,,,,,,,,,,;clooc;'.........',;codddl:;,,;;;;;;;;;;;::ldx
:codxdol:;;;::;;,,,,;:cclloolc:;,''''''''''',,,,;;coxO00kdooooooooooolooolllllooooddxO0K0kxddoooooddddxxkkkkkkkkkOkkO0XXXK0OOOOkkOOkkkkkkkkkOOOOOkOOO00KXXK0OOOOOOkkkkOOkkkkkkkkkOOOOOO0KXXK0OkOOkkkkkkxxxxddddddddxxxxkO0K0kxolcc:;;,,''''''''''',,,,,,,,,,,,,,;:llc;,''.''',;clddolc:;;;;;;;;;;;;;;:coxkxd
:clooddddolc::;,,''''',,,;:clooooc::;,,,,,,;;;;:cloddooolcc:::ccccccccccccccccllllodxkxdolcc::::::cccloodddddxxxxxkkO0K0OkxxxxxxxxxxxxxxxxxxxxxxxxxkkkOO0K0OkkkxxxxxxxxxxxxxxxxxxxxxxxkkO00K0Okkkxxxddddooolllcccccclloodxkkkxdoc::;,,''.....''',,,,,,;;::;,,,,,;:::::;,',,;:ldxdlc:;;;;;;;;;;;;::::ldkkxo:,
cclcccccodddoc:;,,,'''''''',,;:cllooollllloooloooolc:::::::::;;:::::::cccccclodxxddddollc:::;;;;::::cclooodddddxxkk00K0kxxddxdddddddddddddddddddxxxxxkkO0K0OkxxxxxdddddddddddddddddddxxxxkO000OOkxxdddoooollccc:::::cclloooddxxxxddoc:,,'',,,,;;;::cccccllc:;;;;:loooc:;:clddddlc:;;;;;;;;::;;::cloxxxdl;'..
olcc:::::cloddol:;,,,,'',,,,,,,,;;::clodk0KKOkxxdoooooooooooooooooooooddddddkOKKKOkxdddddddooooodddddxxkkkkkkkOOO0KXXK0OOOOOOOOkkkkkkkkkkOOOOkkOOOOO00KKXNX0OOOkOOkkkkkkkkkkkkOOOkkkOOOkOOO0XNXK0OOkkkkkkkxxxxdddddddddxxxxxxxkO0KK0koc:::ccccccccclllcccclcc:clloxxxdddxxxdlc::::;;::::;;::::cldkkxl:,.....
xdoccccc::::cldddoc:;;,,,,,,,,,,;;;:clodkOOkxdollllllllllllllloooooooooddddxkO00OxxdddooooooooooooodddxxxkkkkkOO00KKK0OOOkkkkkkkkkkkkkkkkkkkkkkkkkkOO00KXXX0OOkkkkkkkkkkkkkkkkkkkkkkkkkkkkOO0KXK0OkkkkkkkxxxxxddddooooddddoooddxkO00Oxocccccllccc:cccccc:cllllooodxkOOOkxolc:::::::::::::::cloxkkdl;'.......
dxxxxxxdolc:::clodddol::;;;;;;;;:clooooolllcc:::;;;;;;;;;;;;;;;;::::cccllodxxddoollcc::;;;;,,,,;;;:::ccloooodddxO00Okxxddddddoooooooooooooooooddddddxxkk000kxxddddddddddooooooooooooooddddxxxkOOOkxxdddooolcccc::::;;;;;;;;::::cclodxxxxollllllccccccccclllloooodxkOOkdolcccccc::::::::cccodkkxoc,'.........
xxkOKKXKOxolllccclodxxdolllccccloddolcc::::::;;;;;;;;;;;;;;;;;;:::clllodxxdoolllcccc::;,,,,'',,,;;;:::cllooodxkO00kxddooooooooooooooooooooooooddddddxxkkO00kxdddddooooooooooooooooooooodddddddxkOOOkxddoollcccc:::;;;;,,,,,,;;;;;::ccldxkxxdddoolccccclooddddddxkkxdolllccccccc:::::cccldxkkdl:'............
llodxkO0OOkkxxxxdddddxkkkOOOkkxxddollllllllllcclcccccccllllllllloodkOOOOkdoollollllllcccc:::::::ccclllooddxxO0XXK0kkxxddddddddddddddddddddddxxxxxxxxkOO0KXK0kxxxxxxxxxxxddddddddddddddxdxxxxxxxk0KXK0kxxddooooolllcccc:::::::::cccccclodxkO000OxdooooodxkO00OOOkxdolllllccllllccccccloxkkkdc;'..............
,,;;:cclllloodxxkkkkxkxxkO0000OkkkxxxxxxxxxxxxxxxxxxxxkkkkkkkkkkOO0KXK0kxddodddddoooooooooooooooooddddxxxkkOKXNXKOOkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkO00KXNX0OkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkO0KXNXKOkkkkkxxxxxddddooooolloooooooooddddxO0000OkkkkkkO0KXXXK0Okdoolllllllllllllllodkkkxl:,.................
''',,,,,;;;;;::clloddxxxxxxxdddddddddooooddoooooodddddddxxkkkxxkkOOOkxdllcccccc:::::::::::;;;;;;::ccclloodxk0K0OkxdddddddddddddddddddddddddddddddddxxkOOKK0OxxxxddddddddddddddddddddddoddddddddxxkO0KKOkkxxxxxddooollllccccccc:::cccccllloddxxxkkkkkkkkkkOOkkkkkkkxxdddooooddxxxxxkOkdl;'...................
''''''''',,,,,,;;;;::cllooodddddoooollccccc::::cccccccllloddddxxxdoollc::;;;;,,,,,,,,'''''''.''',,;;:::cloxOOkxdoollllllllllllllllllllllllllllllooooodxkO0OxddooollllllllllllllllllllllllllloooooodxO00kxxxxddooolccc:::::::::::cccllooddxxxxxxxddollcccccccccclloddxkkkkkOOKKXK00kdl;,'....................
:;,''''''''',,,,,,,,,,;;;::ccloooddddddoollcc:::cccccccclodxxxxdlcc::::;;;;,,'''''''''........''',,;;:cclxOOkdolllllccccccccccccccccllllllllllllloooodxxO0Oxdooollllllllllllllcccclllllllllllllllloodk00Okxdddoolllcccccccllooddxxxxxxxxdddoooollc::;;;;,,,,,,,,,;;:clodxk0XNNNNKkoc;,'.....................
dolc:;,''''''''''',,,,,,,,,;;;;;::clloddxxdddoolllllllooddxkxdlc:::::;;;;,,,,'''''''''''.....'''',;;:lodxOOkollccccccccccccccccccccccccllllllllllooodxxkO0Oxdooollllllllllllllccccccccccccllccclllllodk00Okkxdddooooodddxxxkkkkxxddoolllllccccccc:::;;;;,,,'''',,;:cloodxkkO00000kdc:,'.....................
:clooolc:;,'''''''''''''',,,,,,,,,,,;;::cclodddxxxxxkO0000kxollccccccccc::::::::::::::::::;;;;::::cldk0KKKOxdooooooooooooooooooooooooooooooddddddddxkO00XXK0kxxdddddddooooooooooooooooooooooooooooddddk0XXXK0Okkkkkkkkxxxddoooollllccccccccccc:::::::;;,,,,,;:ccloddddoolllclloodxxxoc;,'...................
..',:coddolc:;,,'''''''''''''''''''''''',,,;;:clodxOKXXXKOkxddddxxdddddddddddddddddddddddddddddxxxkk0KNNNX0OkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkOOkOOOkOO0KKXNNNX0OkkkkOOOOkkkkkkkkkkkkkkkkkkkkkkkkkkkkOOOOOKXNNNK0kkxddooooolllcccccccccc::ccccc:::cc:::::::cloodxxddol::;,,,,,,,;;;;:ldxxdc;'..................
.....',;clodoolc:;,''''''.............'''',,,,;:loxOOOkkdollcccccccccccc::::::::::::::::::::::ccllldk0K0OxddolloooooooooooooooooooooooooooooddddddddxkOOKXKOkxddddddddddddddddooooooooooooooooooodddddxxkO0KKOxdooollllllccccccccc:::cc::cccccccllloodxxxddooc:;,''.............'',;codxdl:,'...............
.........',;cloddol:;,'''...........''''',,,;:ldxkxdolcc::;;,;;,,,,,,'''''''''''''''........''',,,:okkxolc:::;;;;;;;;;;;:::::::::::::::::ccccccccclloodxO0Oxdoollllllcccccccccccccccccccccccccccc:cccccllodk0Okdoollcclcccccccccc::::ccccccloodxxkxxddoc:;,'........................',:ldxdoc;'.............
.............',:lodddoc:;,''''''''''',,,,;:codkkdlc:;;;;,,,,,,'''''''.........................'',;lxxdc:;;;;;,,,,,,;;;;;;;;;;;;;;;;;;;::::::::::ccccloodO0Odoollcccccccccccc:::::::::::::::::::::::::::::ccoxO0kxollccccccccccccccccclloodxxkkkxdlc;,'.................................';codxdl:,...........
................',;cloddol:;,,,''',,,,;:cldxxxol:;,,,,,,,,'''''''............................'',:oxxo:;,,,,,,,,,,,,,,,,,;;;;;;;;;;;;;;;;;;:::::::cccclodO0Odollccc::::cc::::::::::::::::::::;;;;;;;:::::::::ldkOOxollllllcccccllloddxxkkkxdolc;,'........................................',:ldxdo:,''.......
....................',;clodddlcc:cclllldxxxol:;,,''''''''''''''''.......................'''',;;cokko:,'''''''''',,,,,,,,,,,,,,,,;;;;;;;;;;;;;;;:::ccclodk0Odllllcc:::::::::::::::::::::::::;;;;;;;;;;;;;;;;;:cokOOkxdddoolooodxxkkkkxdlc:;,''..............   .............................',;cdxxdl:,'''''.
.......................',;cldxxkkO0000Okxdlc:;;,,,,,,,,,'''''''''''...................'',,;:cloxkxo:,'''''''''''''''',,,,,,,,,,,,,,,;;;;;;;;;;;:::cccodxO0Oxolccccc::::::::::::::::::::::::::;;;;;;;;;;;;;;:::cdOKKK0OOkxxkkkkxdolc;,,'...................      ..   .........................';codxdlc:;;,,
..........................',:cox0XNNNX0kxdooolllllllllccccccc:::::::::;;;;;;;;;;;;;,;;;;:cldkO00Oxl:;,''',,,,,,,,,,,,,,;;;;;;;;;:::::::::::::::ccclloxkOKXKOkdollllllllllllllllllllllllllllllllllllooooooooooodxOKNNNXKOkxoolc;,''...................   ..            ..........................';codxxdoooo
..........................'',;cdk0K0OkxdoooooooooooooooooooooooddddddddddddddddoddooodoodxOKXNNXKkddoollllooooooooooooooooddddddddddddddddddxxxxxxxkO0KXNNNX0Okkkkkkkkkkkkkkkkkkkkkkkkkkkkxxxxxxxxxxxxxddddddddxk0KXXKOdl;,'''......................                 ...   ......................',;coxOKKKK
..........................';:lddxdollc:;;,,,,,,,,,,,,,,;;;;;;;;;;;;;:::::::ccccccllllloodxkKXXK0Oxdddooooooooooooodddddddddddddddxxxxxxxxxxxxxxxxxxkk00KXXXKOkxxxxxdddddddooooooollllllcccccccc:::::;;;;;;;,;;;:cldxOOko:,.........................                .............................'',;:lxOXNNN
........................';:oddoc:;,,,''''.........................................''',;;:ldOOkxol:;;,'''''''''''',,,,,,,,,,,,,,;;;;;;;;;;;;;;::::::clodk00Oxocc:::;;;;;;;,,,,,,,,,,,''''''''''.................'',;:oxkxl;'......................               ...........................''',;cloodxkO0KXX
......................';coxdl:,''....................................................'',:oxkdc:;,'..............................''''''''''''',,,,,,;;:lokOkoc;;,,,''''''''''''......................................,cdxxl;'....................              ........................',,;:cloddxxxddoooodxx
....................,:lodoc;,'........................................................,:oxxo:,'.............................................'''''',,,;:okOxl;,,''''..................................................':oxxl;..................            .   .................',,;:cllodddddoolcc:;;,,,;;;:
...... ..........';codol:,'.......................................          .........':oxdl;'....................................................'''';:lkOdc,'''.......................................................;oxxl;................             ...............'',:clodddddddolc:;,,''.........'''
...............';ldddl;'...............................                      .......'cdxdc,......  ................................................'',;lkOd:,'..........................................................,lxxo;'...........               .........'',;:cloodxxxddolc:;,'....................
............',coddl:,'.............................                          ......,cdkdc,.....      ................................................';lkOd:,............................................................,cdxdc'.....           ............',;:clloddddddolc:;,''..........................
........'',:ldddl;'...................                                        ....,cdxd:'...          ..  ...........................................';ckOd:'................................................. ...    ....,cdkdc,..... .      .......'',;clloddddddolc:;,''.................................
,'''',;;::coxxo:,...........                                                  ...':dxdc,...                         .................................',cxkd;'..........................................   ..           ....,lxkd:'........  ......',:clodxkkkxdol:;,'..................... .................

*/

// File @openzeppelin/contracts/utils/Context.sol@v4.8.1

// OpenZeppelin Contracts v4.4.1 (utils/Context.sol)

/**
 * @dev Provides information about the current execution context, including the
 * sender of the transaction and its data. While these are generally available
 * via msg.sender and msg.data, they should not be accessed in such a direct
 * manner, since when dealing with meta-transactions the account sending and
 * paying for execution may not be the actual sender (as far as an application
 * is concerned).
 *
 * This contract is only required for intermediate, library-like contracts.
 */
abstract contract Context {
    function _msgSender() internal view virtual returns (address) {
        return msg.sender;
    }

    function _msgData() internal view virtual returns (bytes calldata) {
        return msg.data;
    }
}

// File @openzeppelin/contracts/access/Ownable.sol@v4.8.1

// OpenZeppelin Contracts (last updated v4.7.0) (access/Ownable.sol)

/**
 * @dev Contract module which provides a basic access control mechanism, where
 * there is an account (an owner) that can be granted exclusive access to
 * specific functions.
 *
 * By default, the owner account will be the one that deploys the contract. This
 * can later be changed with {transferOwnership}.
 *
 * This module is used through inheritance. It will make available the modifier
 * `onlyOwner`, which can be applied to your functions to restrict their use to
 * the owner.
 */
abstract contract Ownable is Context {
    address private _owner;

    event OwnershipTransferred(
        address indexed previousOwner,
        address indexed newOwner
    );

    /**
     * @dev Initializes the contract setting the deployer as the initial owner.
     */
    constructor() {
        _transferOwnership(_msgSender());
    }

    /**
     * @dev Throws if called by any account other than the owner.
     */
    modifier onlyOwner() {
        _checkOwner();
        _;
    }

    /**
     * @dev Returns the address of the current owner.
     */
    function owner() public view virtual returns (address) {
        return _owner;
    }

    /**
     * @dev Throws if the sender is not the owner.
     */
    function _checkOwner() internal view virtual {
        require(owner() == _msgSender(), "Ownable: caller is not the owner");
    }

    /**
     * @dev Leaves the contract without owner. It will not be possible to call
     * `onlyOwner` functions anymore. Can only be called by the current owner.
     *
     * NOTE: Renouncing ownership will leave the contract without an owner,
     * thereby removing any functionality that is only available to the owner.
     */
    function renounceOwnership() public virtual onlyOwner {
        _transferOwnership(address(0));
    }

    /**
     * @dev Transfers ownership of the contract to a new account (`newOwner`).
     * Can only be called by the current owner.
     */
    function transferOwnership(address newOwner) public virtual onlyOwner {
        require(
            newOwner != address(0),
            "Ownable: new owner is the zero address"
        );
        _transferOwnership(newOwner);
    }

    /**
     * @dev Transfers ownership of the contract to a new account (`newOwner`).
     * Internal function without access restriction.
     */
    function _transferOwnership(address newOwner) internal virtual {
        address oldOwner = _owner;
        _owner = newOwner;
        emit OwnershipTransferred(oldOwner, newOwner);
    }
}

// File @openzeppelin/contracts/token/ERC20/IERC20.sol@v4.8.1

// OpenZeppelin Contracts (last updated v4.6.0) (token/ERC20/IERC20.sol)

/**
 * @dev Interface of the ERC20 standard as defined in the EIP.
 */
interface IERC20 {
    /**
     * @dev Emitted when `value` tokens are moved from one account (`from`) to
     * another (`to`).
     *
     * Note that `value` may be zero.
     */
    event Transfer(address indexed from, address indexed to, uint256 value);

    /**
     * @dev Emitted when the allowance of a `spender` for an `owner` is set by
     * a call to {approve}. `value` is the new allowance.
     */
    event Approval(
        address indexed owner,
        address indexed spender,
        uint256 value
    );

    /**
     * @dev Returns the amount of tokens in existence.
     */
    function totalSupply() external view returns (uint256);

    /**
     * @dev Returns the amount of tokens owned by `account`.
     */
    function balanceOf(address account) external view returns (uint256);

    /**
     * @dev Moves `amount` tokens from the caller's account to `to`.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transfer(address to, uint256 amount) external returns (bool);

    /**
     * @dev Returns the remaining number of tokens that `spender` will be
     * allowed to spend on behalf of `owner` through {transferFrom}. This is
     * zero by default.
     *
     * This value changes when {approve} or {transferFrom} are called.
     */
    function allowance(
        address owner,
        address spender
    ) external view returns (uint256);

    /**
     * @dev Sets `amount` as the allowance of `spender` over the caller's tokens.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * IMPORTANT: Beware that changing an allowance with this method brings the risk
     * that someone may use both the old and the new allowance by unfortunate
     * transaction ordering. One possible solution to mitigate this race
     * condition is to first reduce the spender's allowance to 0 and set the
     * desired value afterwards:
     * https://github.com/ethereum/EIPs/issues/20#issuecomment-263524729
     *
     * Emits an {Approval} event.
     */
    function approve(address spender, uint256 amount) external returns (bool);

    /**
     * @dev Moves `amount` tokens from `from` to `to` using the
     * allowance mechanism. `amount` is then deducted from the caller's
     * allowance.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transferFrom(
        address from,
        address to,
        uint256 amount
    ) external returns (bool);
}

// File @openzeppelin/contracts/token/ERC20/extensions/IERC20Metadata.sol@v4.8.1

// OpenZeppelin Contracts v4.4.1 (token/ERC20/extensions/IERC20Metadata.sol)

/**
 * @dev Interface for the optional metadata functions from the ERC20 standard.
 *
 * _Available since v4.1._
 */
interface IERC20Metadata is IERC20 {
    /**
     * @dev Returns the name of the token.
     */
    function name() external view returns (string memory);

    /**
     * @dev Returns the symbol of the token.
     */
    function symbol() external view returns (string memory);

    /**
     * @dev Returns the decimals places of the token.
     */
    function decimals() external view returns (uint8);
}

// File @openzeppelin/contracts/token/ERC20/ERC20.sol@v4.8.1

// OpenZeppelin Contracts (last updated v4.8.0) (token/ERC20/ERC20.sol)

/**
 * @dev Implementation of the {IERC20} interface.
 *
 * This implementation is agnostic to the way tokens are created. This means
 * that a supply mechanism has to be added in a derived contract using {_mint}.
 * For a generic mechanism see {ERC20PresetMinterPauser}.
 *
 * TIP: For a detailed writeup see our guide
 * https://forum.openzeppelin.com/t/how-to-implement-erc20-supply-mechanisms/226[How
 * to implement supply mechanisms].
 *
 * We have followed general OpenZeppelin Contracts guidelines: functions revert
 * instead returning `false` on failure. This behavior is nonetheless
 * conventional and does not conflict with the expectations of ERC20
 * applications.
 *
 * Additionally, an {Approval} event is emitted on calls to {transferFrom}.
 * This allows applications to reconstruct the allowance for all accounts just
 * by listening to said events. Other implementations of the EIP may not emit
 * these events, as it isn't required by the specification.
 *
 * Finally, the non-standard {decreaseAllowance} and {increaseAllowance}
 * functions have been added to mitigate the well-known issues around setting
 * allowances. See {IERC20-approve}.
 */
contract ERC20 is Context, IERC20, IERC20Metadata {
    mapping(address => uint256) private _balances;

    mapping(address => mapping(address => uint256)) private _allowances;

    uint256 private _totalSupply;

    string private _name;
    string private _symbol;

    /**
     * @dev Sets the values for {name} and {symbol}.
     *
     * The default value of {decimals} is 18. To select a different value for
     * {decimals} you should overload it.
     *
     * All two of these values are immutable: they can only be set once during
     * construction.
     */
    constructor(string memory name_, string memory symbol_) {
        _name = name_;
        _symbol = symbol_;
    }

    /**
     * @dev Returns the name of the token.
     */
    function name() public view virtual override returns (string memory) {
        return _name;
    }

    /**
     * @dev Returns the symbol of the token, usually a shorter version of the
     * name.
     */
    function symbol() public view virtual override returns (string memory) {
        return _symbol;
    }

    /**
     * @dev Returns the number of decimals used to get its user representation.
     * For example, if `decimals` equals `2`, a balance of `505` tokens should
     * be displayed to a user as `5.05` (`505 / 10 ** 2`).
     *
     * Tokens usually opt for a value of 18, imitating the relationship between
     * Ether and Wei. This is the value {ERC20} uses, unless this function is
     * overridden;
     *
     * NOTE: This information is only used for _display_ purposes: it in
     * no way affects any of the arithmetic of the contract, including
     * {IERC20-balanceOf} and {IERC20-transfer}.
     */
    function decimals() public view virtual override returns (uint8) {
        return 18;
    }

    /**
     * @dev See {IERC20-totalSupply}.
     */
    function totalSupply() public view virtual override returns (uint256) {
        return _totalSupply;
    }

    /**
     * @dev See {IERC20-balanceOf}.
     */
    function balanceOf(
        address account
    ) public view virtual override returns (uint256) {
        return _balances[account];
    }

    /**
     * @dev See {IERC20-transfer}.
     *
     * Requirements:
     *
     * - `to` cannot be the zero address.
     * - the caller must have a balance of at least `amount`.
     */
    function transfer(
        address to,
        uint256 amount
    ) public virtual override returns (bool) {
        address owner = _msgSender();
        _transfer(owner, to, amount);
        return true;
    }

    /**
     * @dev See {IERC20-allowance}.
     */
    function allowance(
        address owner,
        address spender
    ) public view virtual override returns (uint256) {
        return _allowances[owner][spender];
    }

    /**
     * @dev See {IERC20-approve}.
     *
     * NOTE: If `amount` is the maximum `uint256`, the allowance is not updated on
     * `transferFrom`. This is semantically equivalent to an infinite approval.
     *
     * Requirements:
     *
     * - `spender` cannot be the zero address.
     */
    function approve(
        address spender,
        uint256 amount
    ) public virtual override returns (bool) {
        address owner = _msgSender();
        _approve(owner, spender, amount);
        return true;
    }

    /**
     * @dev See {IERC20-transferFrom}.
     *
     * Emits an {Approval} event indicating the updated allowance. This is not
     * required by the EIP. See the note at the beginning of {ERC20}.
     *
     * NOTE: Does not update the allowance if the current allowance
     * is the maximum `uint256`.
     *
     * Requirements:
     *
     * - `from` and `to` cannot be the zero address.
     * - `from` must have a balance of at least `amount`.
     * - the caller must have allowance for ``from``'s tokens of at least
     * `amount`.
     */
    function transferFrom(
        address from,
        address to,
        uint256 amount
    ) public virtual override returns (bool) {
        address spender = _msgSender();
        _spendAllowance(from, spender, amount);
        _transfer(from, to, amount);
        return true;
    }

    /**
     * @dev Atomically increases the allowance granted to `spender` by the caller.
     *
     * This is an alternative to {approve} that can be used as a mitigation for
     * problems described in {IERC20-approve}.
     *
     * Emits an {Approval} event indicating the updated allowance.
     *
     * Requirements:
     *
     * - `spender` cannot be the zero address.
     */
    function increaseAllowance(
        address spender,
        uint256 addedValue
    ) public virtual returns (bool) {
        address owner = _msgSender();
        _approve(owner, spender, allowance(owner, spender) + addedValue);
        return true;
    }

    /**
     * @dev Atomically decreases the allowance granted to `spender` by the caller.
     *
     * This is an alternative to {approve} that can be used as a mitigation for
     * problems described in {IERC20-approve}.
     *
     * Emits an {Approval} event indicating the updated allowance.
     *
     * Requirements:
     *
     * - `spender` cannot be the zero address.
     * - `spender` must have allowance for the caller of at least
     * `subtractedValue`.
     */
    function decreaseAllowance(
        address spender,
        uint256 subtractedValue
    ) public virtual returns (bool) {
        address owner = _msgSender();
        uint256 currentAllowance = allowance(owner, spender);
        require(
            currentAllowance >= subtractedValue,
            "ERC20: decreased allowance below zero"
        );
        unchecked {
            _approve(owner, spender, currentAllowance - subtractedValue);
        }

        return true;
    }

    /**
     * @dev Moves `amount` of tokens from `from` to `to`.
     *
     * This internal function is equivalent to {transfer}, and can be used to
     * e.g. implement automatic token fees, slashing mechanisms, etc.
     *
     * Emits a {Transfer} event.
     *
     * Requirements:
     *
     * - `from` cannot be the zero address.
     * - `to` cannot be the zero address.
     * - `from` must have a balance of at least `amount`.
     */
    function _transfer(
        address from,
        address to,
        uint256 amount
    ) internal virtual {
        require(from != address(0), "ERC20: transfer from the zero address");
        require(to != address(0), "ERC20: transfer to the zero address");

        _beforeTokenTransfer(from, to, amount);

        uint256 fromBalance = _balances[from];
        require(
            fromBalance >= amount,
            "ERC20: transfer amount exceeds balance"
        );
        unchecked {
            _balances[from] = fromBalance - amount;
            // Overflow not possible: the sum of all balances is capped by totalSupply, and the sum is preserved by
            // decrementing then incrementing.
            _balances[to] += amount;
        }

        emit Transfer(from, to, amount);

        _afterTokenTransfer(from, to, amount);
    }

    /** @dev Creates `amount` tokens and assigns them to `account`, increasing
     * the total supply.
     *
     * Emits a {Transfer} event with `from` set to the zero address.
     *
     * Requirements:
     *
     * - `account` cannot be the zero address.
     */
    function _mint(address account, uint256 amount) internal virtual {
        require(account != address(0), "ERC20: mint to the zero address");

        _beforeTokenTransfer(address(0), account, amount);

        _totalSupply += amount;
        unchecked {
            // Overflow not possible: balance + amount is at most totalSupply + amount, which is checked above.
            _balances[account] += amount;
        }
        emit Transfer(address(0), account, amount);

        _afterTokenTransfer(address(0), account, amount);
    }

    /**
     * @dev Destroys `amount` tokens from `account`, reducing the
     * total supply.
     *
     * Emits a {Transfer} event with `to` set to the zero address.
     *
     * Requirements:
     *
     * - `account` cannot be the zero address.
     * - `account` must have at least `amount` tokens.
     */
    function _burn(address account, uint256 amount) internal virtual {
        require(account != address(0), "ERC20: burn from the zero address");

        _beforeTokenTransfer(account, address(0), amount);

        uint256 accountBalance = _balances[account];
        require(accountBalance >= amount, "ERC20: burn amount exceeds balance");
        unchecked {
            _balances[account] = accountBalance - amount;
            // Overflow not possible: amount <= accountBalance <= totalSupply.
            _totalSupply -= amount;
        }

        emit Transfer(account, address(0), amount);

        _afterTokenTransfer(account, address(0), amount);
    }

    /**
     * @dev Sets `amount` as the allowance of `spender` over the `owner` s tokens.
     *
     * This internal function is equivalent to `approve`, and can be used to
     * e.g. set automatic allowances for certain subsystems, etc.
     *
     * Emits an {Approval} event.
     *
     * Requirements:
     *
     * - `owner` cannot be the zero address.
     * - `spender` cannot be the zero address.
     */
    function _approve(
        address owner,
        address spender,
        uint256 amount
    ) internal virtual {
        require(owner != address(0), "ERC20: approve from the zero address");
        require(spender != address(0), "ERC20: approve to the zero address");

        _allowances[owner][spender] = amount;
        emit Approval(owner, spender, amount);
    }

    /**
     * @dev Updates `owner` s allowance for `spender` based on spent `amount`.
     *
     * Does not update the allowance amount in case of infinite allowance.
     * Revert if not enough allowance is available.
     *
     * Might emit an {Approval} event.
     */
    function _spendAllowance(
        address owner,
        address spender,
        uint256 amount
    ) internal virtual {
        uint256 currentAllowance = allowance(owner, spender);
        if (currentAllowance != type(uint256).max) {
            require(
                currentAllowance >= amount,
                "ERC20: insufficient allowance"
            );
            unchecked {
                _approve(owner, spender, currentAllowance - amount);
            }
        }
    }

    /**
     * @dev Hook that is called before any transfer of tokens. This includes
     * minting and burning.
     *
     * Calling conditions:
     *
     * - when `from` and `to` are both non-zero, `amount` of ``from``'s tokens
     * will be transferred to `to`.
     * - when `from` is zero, `amount` tokens will be minted for `to`.
     * - when `to` is zero, `amount` of ``from``'s tokens will be burned.
     * - `from` and `to` are never both zero.
     *
     * To learn more about hooks, head to xref:ROOT:extending-contracts.adoc#using-hooks[Using Hooks].
     */
    function _beforeTokenTransfer(
        address from,
        address to,
        uint256 amount
    ) internal virtual {}

    /**
     * @dev Hook that is called after any transfer of tokens. This includes
     * minting and burning.
     *
     * Calling conditions:
     *
     * - when `from` and `to` are both non-zero, `amount` of ``from``'s tokens
     * has been transferred to `to`.
     * - when `from` is zero, `amount` tokens have been minted for `to`.
     * - when `to` is zero, `amount` of ``from``'s tokens have been burned.
     * - `from` and `to` are never both zero.
     *
     * To learn more about hooks, head to xref:ROOT:extending-contracts.adoc#using-hooks[Using Hooks].
     */
    function _afterTokenTransfer(
        address from,
        address to,
        uint256 amount
    ) internal virtual {}
}

contract ANDROVERSE is ERC20, Ownable {
    constructor() ERC20("Androverse", "ANDROx") {
        _mint(msg.sender, 350000000 * 10 ** decimals());
    }
}