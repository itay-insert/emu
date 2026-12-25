
emu:     file format elf64-x86-64


Disassembly of section .init:

0000000000001000 <_init>:
    1000:	48 83 ec 08          	sub    rsp,0x8
    1004:	48 8b 05 c5 2f 00 00 	mov    rax,QWORD PTR [rip+0x2fc5]        # 3fd0 <__gmon_start__@Base>
    100b:	48 85 c0             	test   rax,rax
    100e:	74 02                	je     1012 <_init+0x12>
    1010:	ff d0                	call   rax
    1012:	48 83 c4 08          	add    rsp,0x8
    1016:	c3                   	ret

Disassembly of section .plt:

0000000000001020 <puts@plt-0x10>:
    1020:	ff 35 ca 2f 00 00    	push   QWORD PTR [rip+0x2fca]        # 3ff0 <_GLOBAL_OFFSET_TABLE_+0x8>
    1026:	ff 25 cc 2f 00 00    	jmp    QWORD PTR [rip+0x2fcc]        # 3ff8 <_GLOBAL_OFFSET_TABLE_+0x10>
    102c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000001030 <puts@plt>:
    1030:	ff 25 ca 2f 00 00    	jmp    QWORD PTR [rip+0x2fca]        # 4000 <puts@GLIBC_2.2.5>
    1036:	68 00 00 00 00       	push   0x0
    103b:	e9 e0 ff ff ff       	jmp    1020 <_init+0x20>

0000000000001040 <printf@plt>:
    1040:	ff 25 c2 2f 00 00    	jmp    QWORD PTR [rip+0x2fc2]        # 4008 <printf@GLIBC_2.2.5>
    1046:	68 01 00 00 00       	push   0x1
    104b:	e9 d0 ff ff ff       	jmp    1020 <_init+0x20>

0000000000001050 <srand@plt>:
    1050:	ff 25 ba 2f 00 00    	jmp    QWORD PTR [rip+0x2fba]        # 4010 <srand@GLIBC_2.2.5>
    1056:	68 02 00 00 00       	push   0x2
    105b:	e9 c0 ff ff ff       	jmp    1020 <_init+0x20>

0000000000001060 <time@plt>:
    1060:	ff 25 b2 2f 00 00    	jmp    QWORD PTR [rip+0x2fb2]        # 4018 <time@GLIBC_2.2.5>
    1066:	68 03 00 00 00       	push   0x3
    106b:	e9 b0 ff ff ff       	jmp    1020 <_init+0x20>

0000000000001070 <rand@plt>:
    1070:	ff 25 aa 2f 00 00    	jmp    QWORD PTR [rip+0x2faa]        # 4020 <rand@GLIBC_2.2.5>
    1076:	68 04 00 00 00       	push   0x4
    107b:	e9 a0 ff ff ff       	jmp    1020 <_init+0x20>

Disassembly of section .plt.got:

0000000000001080 <__cxa_finalize@plt>:
    1080:	ff 25 5a 2f 00 00    	jmp    QWORD PTR [rip+0x2f5a]        # 3fe0 <__cxa_finalize@GLIBC_2.2.5>
    1086:	66 90                	xchg   ax,ax

Disassembly of section .text:

0000000000001090 <main>:
    1090:	48 83 ec 08          	sub    rsp,0x8
    1094:	31 ff                	xor    edi,edi
    1096:	e8 c5 ff ff ff       	call   1060 <time@plt>
    109b:	89 c7                	mov    edi,eax
    109d:	e8 ae ff ff ff       	call   1050 <srand@plt>
    10a2:	e8 f9 01 00 00       	call   12a0 <_Z13Not_Gate_testv>
    10a7:	e8 44 02 00 00       	call   12f0 <_Z13And_gate_testv>
    10ac:	e8 df 02 00 00       	call   1390 <_Z12Or_gate_testv>
    10b1:	31 c0                	xor    eax,eax
    10b3:	48 83 c4 08          	add    rsp,0x8
    10b7:	c3                   	ret
    10b8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
    10bf:	00 

00000000000010c0 <_start>:
    10c0:	31 ed                	xor    ebp,ebp
    10c2:	49 89 d1             	mov    r9,rdx
    10c5:	5e                   	pop    rsi
    10c6:	48 89 e2             	mov    rdx,rsp
    10c9:	48 83 e4 f0          	and    rsp,0xfffffffffffffff0
    10cd:	50                   	push   rax
    10ce:	54                   	push   rsp
    10cf:	45 31 c0             	xor    r8d,r8d
    10d2:	31 c9                	xor    ecx,ecx
    10d4:	48 8d 3d b5 ff ff ff 	lea    rdi,[rip+0xffffffffffffffb5]        # 1090 <main>
    10db:	ff 15 df 2e 00 00    	call   QWORD PTR [rip+0x2edf]        # 3fc0 <__libc_start_main@GLIBC_2.34>
    10e1:	f4                   	hlt
    10e2:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    10e9:	00 00 00 
    10ec:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

00000000000010f0 <deregister_tm_clones>:
    10f0:	48 8d 3d 41 2f 00 00 	lea    rdi,[rip+0x2f41]        # 4038 <__TMC_END__>
    10f7:	48 8d 05 3a 2f 00 00 	lea    rax,[rip+0x2f3a]        # 4038 <__TMC_END__>
    10fe:	48 39 f8             	cmp    rax,rdi
    1101:	74 15                	je     1118 <deregister_tm_clones+0x28>
    1103:	48 8b 05 be 2e 00 00 	mov    rax,QWORD PTR [rip+0x2ebe]        # 3fc8 <_ITM_deregisterTMCloneTable@Base>
    110a:	48 85 c0             	test   rax,rax
    110d:	74 09                	je     1118 <deregister_tm_clones+0x28>
    110f:	ff e0                	jmp    rax
    1111:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
    1118:	c3                   	ret
    1119:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001120 <register_tm_clones>:
    1120:	48 8d 3d 11 2f 00 00 	lea    rdi,[rip+0x2f11]        # 4038 <__TMC_END__>
    1127:	48 8d 35 0a 2f 00 00 	lea    rsi,[rip+0x2f0a]        # 4038 <__TMC_END__>
    112e:	48 29 fe             	sub    rsi,rdi
    1131:	48 89 f0             	mov    rax,rsi
    1134:	48 c1 ee 3f          	shr    rsi,0x3f
    1138:	48 c1 f8 03          	sar    rax,0x3
    113c:	48 01 c6             	add    rsi,rax
    113f:	48 d1 fe             	sar    rsi,1
    1142:	74 14                	je     1158 <register_tm_clones+0x38>
    1144:	48 8b 05 8d 2e 00 00 	mov    rax,QWORD PTR [rip+0x2e8d]        # 3fd8 <_ITM_registerTMCloneTable@Base>
    114b:	48 85 c0             	test   rax,rax
    114e:	74 08                	je     1158 <register_tm_clones+0x38>
    1150:	ff e0                	jmp    rax
    1152:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
    1158:	c3                   	ret
    1159:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001160 <__do_global_dtors_aux>:
    1160:	f3 0f 1e fa          	endbr64
    1164:	80 3d d5 2e 00 00 00 	cmp    BYTE PTR [rip+0x2ed5],0x0        # 4040 <completed.0>
    116b:	75 2b                	jne    1198 <__do_global_dtors_aux+0x38>
    116d:	55                   	push   rbp
    116e:	48 83 3d 6a 2e 00 00 	cmp    QWORD PTR [rip+0x2e6a],0x0        # 3fe0 <__cxa_finalize@GLIBC_2.2.5>
    1175:	00 
    1176:	48 89 e5             	mov    rbp,rsp
    1179:	74 0c                	je     1187 <__do_global_dtors_aux+0x27>
    117b:	48 8b 3d ae 2e 00 00 	mov    rdi,QWORD PTR [rip+0x2eae]        # 4030 <__dso_handle>
    1182:	e8 f9 fe ff ff       	call   1080 <__cxa_finalize@plt>
    1187:	e8 64 ff ff ff       	call   10f0 <deregister_tm_clones>
    118c:	c6 05 ad 2e 00 00 01 	mov    BYTE PTR [rip+0x2ead],0x1        # 4040 <completed.0>
    1193:	5d                   	pop    rbp
    1194:	c3                   	ret
    1195:	0f 1f 00             	nop    DWORD PTR [rax]
    1198:	c3                   	ret
    1199:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

00000000000011a0 <frame_dummy>:
    11a0:	f3 0f 1e fa          	endbr64
    11a4:	e9 77 ff ff ff       	jmp    1120 <register_tm_clones>
    11a9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

00000000000011b0 <_Z10transistorhh>:
    11b0:	89 f0                	mov    eax,esi
    11b2:	31 d2                	xor    edx,edx
    11b4:	29 f8                	sub    eax,edi
    11b6:	c0 e8 07             	shr    al,0x7
    11b9:	40 38 f7             	cmp    dil,sil
    11bc:	0f 43 c2             	cmovae eax,edx
    11bf:	c3                   	ret

00000000000011c0 <_Z8inverterbh>:
    11c0:	83 f7 01             	xor    edi,0x1
    11c3:	40 c0 ee 07          	shr    sil,0x7
    11c7:	89 f8                	mov    eax,edi
    11c9:	21 f0                	and    eax,esi
    11cb:	c3                   	ret
    11cc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

00000000000011d0 <_Z8not_gateb>:
    11d0:	89 f8                	mov    eax,edi
    11d2:	83 f0 01             	xor    eax,0x1
    11d5:	c3                   	ret
    11d6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    11dd:	00 00 00 

00000000000011e0 <_Z8and_gatebb>:
    11e0:	89 f0                	mov    eax,esi
    11e2:	21 f8                	and    eax,edi
    11e4:	c3                   	ret
    11e5:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    11ec:	00 00 00 00 

00000000000011f0 <_Z9nand_gatebb>:
    11f0:	21 fe                	and    esi,edi
    11f2:	89 f0                	mov    eax,esi
    11f4:	83 f0 01             	xor    eax,0x1
    11f7:	c3                   	ret
    11f8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
    11ff:	00 

0000000000001200 <_Z7or_gatebb>:
    1200:	89 f0                	mov    eax,esi
    1202:	09 f8                	or     eax,edi
    1204:	c3                   	ret
    1205:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    120c:	00 00 00 00 

0000000000001210 <_Z8nor_gatebb>:
    1210:	40 0f b6 f6          	movzx  esi,sil
    1214:	40 0f b6 ff          	movzx  edi,dil
    1218:	e8 e3 ff ff ff       	call   1200 <_Z7or_gatebb>
    121d:	83 f0 01             	xor    eax,0x1
    1220:	c3                   	ret
    1221:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1228:	00 00 00 00 
    122c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000001230 <_Z8xor_gatebb>:
    1230:	89 f9                	mov    ecx,edi
    1232:	89 f2                	mov    edx,esi
    1234:	40 0f b6 ff          	movzx  edi,dil
    1238:	40 0f b6 f6          	movzx  esi,sil
    123c:	e8 bf ff ff ff       	call   1200 <_Z7or_gatebb>
    1241:	21 ca                	and    edx,ecx
    1243:	83 f2 01             	xor    edx,0x1
    1246:	21 d0                	and    eax,edx
    1248:	c3                   	ret
    1249:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001250 <_Z9xnor_gatebb>:
    1250:	89 f9                	mov    ecx,edi
    1252:	89 f2                	mov    edx,esi
    1254:	40 0f b6 ff          	movzx  edi,dil
    1258:	40 0f b6 f6          	movzx  esi,sil
    125c:	e8 9f ff ff ff       	call   1200 <_Z7or_gatebb>
    1261:	21 ca                	and    edx,ecx
    1263:	83 f0 01             	xor    eax,0x1
    1266:	09 d0                	or     eax,edx
    1268:	c3                   	ret
    1269:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]

0000000000001270 <_Z9not_gate8h>:
    1270:	31 c0                	xor    eax,eax
    1272:	c3                   	ret
    1273:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    127a:	00 00 00 
    127d:	0f 1f 00             	nop    DWORD PTR [rax]

0000000000001280 <random>:
    1280:	53                   	push   rbx
    1281:	e8 ea fd ff ff       	call   1070 <rand@plt>
    1286:	89 c3                	mov    ebx,eax
    1288:	e8 e3 fd ff ff       	call   1070 <rand@plt>
    128d:	48 c1 e3 20          	shl    rbx,0x20
    1291:	89 c0                	mov    eax,eax
    1293:	48 09 d8             	or     rax,rbx
    1296:	5b                   	pop    rbx
    1297:	c3                   	ret
    1298:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
    129f:	00 

00000000000012a0 <_Z13Not_Gate_testv>:
    12a0:	53                   	push   rbx
    12a1:	48 8d 3d 5c 0d 00 00 	lea    rdi,[rip+0xd5c]        # 2004 <_IO_stdin_used+0x4>
    12a8:	48 8d 1d 64 0d 00 00 	lea    rbx,[rip+0xd64]        # 2013 <_IO_stdin_used+0x13>
    12af:	e8 7c fd ff ff       	call   1030 <puts@plt>
    12b4:	31 ff                	xor    edi,edi
    12b6:	e8 15 ff ff ff       	call   11d0 <_Z8not_gateb>
    12bb:	31 f6                	xor    esi,esi
    12bd:	48 89 df             	mov    rdi,rbx
    12c0:	0f b6 d0             	movzx  edx,al
    12c3:	31 c0                	xor    eax,eax
    12c5:	e8 76 fd ff ff       	call   1040 <printf@plt>
    12ca:	bf 01 00 00 00       	mov    edi,0x1
    12cf:	e8 fc fe ff ff       	call   11d0 <_Z8not_gateb>
    12d4:	48 89 df             	mov    rdi,rbx
    12d7:	be 01 00 00 00       	mov    esi,0x1
    12dc:	5b                   	pop    rbx
    12dd:	0f b6 d0             	movzx  edx,al
    12e0:	31 c0                	xor    eax,eax
    12e2:	e9 59 fd ff ff       	jmp    1040 <printf@plt>
    12e7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
    12ee:	00 00 

00000000000012f0 <_Z13And_gate_testv>:
    12f0:	53                   	push   rbx
    12f1:	48 8d 3d 31 0d 00 00 	lea    rdi,[rip+0xd31]        # 2029 <_IO_stdin_used+0x29>
    12f8:	48 8d 1d 39 0d 00 00 	lea    rbx,[rip+0xd39]        # 2038 <_IO_stdin_used+0x38>
    12ff:	e8 2c fd ff ff       	call   1030 <puts@plt>
    1304:	31 f6                	xor    esi,esi
    1306:	31 ff                	xor    edi,edi
    1308:	e8 d3 fe ff ff       	call   11e0 <_Z8and_gatebb>
    130d:	31 d2                	xor    edx,edx
    130f:	48 89 df             	mov    rdi,rbx
    1312:	31 f6                	xor    esi,esi
    1314:	0f b6 c8             	movzx  ecx,al
    1317:	31 c0                	xor    eax,eax
    1319:	e8 22 fd ff ff       	call   1040 <printf@plt>
    131e:	31 f6                	xor    esi,esi
    1320:	bf 01 00 00 00       	mov    edi,0x1
    1325:	e8 b6 fe ff ff       	call   11e0 <_Z8and_gatebb>
    132a:	31 d2                	xor    edx,edx
    132c:	48 89 df             	mov    rdi,rbx
    132f:	be 01 00 00 00       	mov    esi,0x1
    1334:	0f b6 c8             	movzx  ecx,al
    1337:	31 c0                	xor    eax,eax
    1339:	e8 02 fd ff ff       	call   1040 <printf@plt>
    133e:	be 01 00 00 00       	mov    esi,0x1
    1343:	31 ff                	xor    edi,edi
    1345:	e8 96 fe ff ff       	call   11e0 <_Z8and_gatebb>
    134a:	ba 01 00 00 00       	mov    edx,0x1
    134f:	48 89 df             	mov    rdi,rbx
    1352:	31 f6                	xor    esi,esi
    1354:	0f b6 c8             	movzx  ecx,al
    1357:	31 c0                	xor    eax,eax
    1359:	e8 e2 fc ff ff       	call   1040 <printf@plt>
    135e:	be 01 00 00 00       	mov    esi,0x1
    1363:	bf 01 00 00 00       	mov    edi,0x1
    1368:	e8 73 fe ff ff       	call   11e0 <_Z8and_gatebb>
    136d:	48 89 df             	mov    rdi,rbx
    1370:	ba 01 00 00 00       	mov    edx,0x1
    1375:	5b                   	pop    rbx
    1376:	0f b6 c8             	movzx  ecx,al
    1379:	be 01 00 00 00       	mov    esi,0x1
    137e:	31 c0                	xor    eax,eax
    1380:	e9 bb fc ff ff       	jmp    1040 <printf@plt>
    1385:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    138c:	00 00 00 00 

0000000000001390 <_Z12Or_gate_testv>:
    1390:	53                   	push   rbx
    1391:	48 8d 3d b5 0c 00 00 	lea    rdi,[rip+0xcb5]        # 204d <_IO_stdin_used+0x4d>
    1398:	48 8d 1d 99 0c 00 00 	lea    rbx,[rip+0xc99]        # 2038 <_IO_stdin_used+0x38>
    139f:	e8 8c fc ff ff       	call   1030 <puts@plt>
    13a4:	31 f6                	xor    esi,esi
    13a6:	31 ff                	xor    edi,edi
    13a8:	e8 53 fe ff ff       	call   1200 <_Z7or_gatebb>
    13ad:	31 d2                	xor    edx,edx
    13af:	48 89 df             	mov    rdi,rbx
    13b2:	31 f6                	xor    esi,esi
    13b4:	0f b6 c8             	movzx  ecx,al
    13b7:	31 c0                	xor    eax,eax
    13b9:	e8 82 fc ff ff       	call   1040 <printf@plt>
    13be:	31 f6                	xor    esi,esi
    13c0:	bf 01 00 00 00       	mov    edi,0x1
    13c5:	e8 36 fe ff ff       	call   1200 <_Z7or_gatebb>
    13ca:	31 d2                	xor    edx,edx
    13cc:	48 89 df             	mov    rdi,rbx
    13cf:	be 01 00 00 00       	mov    esi,0x1
    13d4:	0f b6 c8             	movzx  ecx,al
    13d7:	31 c0                	xor    eax,eax
    13d9:	e8 62 fc ff ff       	call   1040 <printf@plt>
    13de:	be 01 00 00 00       	mov    esi,0x1
    13e3:	31 ff                	xor    edi,edi
    13e5:	e8 16 fe ff ff       	call   1200 <_Z7or_gatebb>
    13ea:	ba 01 00 00 00       	mov    edx,0x1
    13ef:	48 89 df             	mov    rdi,rbx
    13f2:	31 f6                	xor    esi,esi
    13f4:	0f b6 c8             	movzx  ecx,al
    13f7:	31 c0                	xor    eax,eax
    13f9:	e8 42 fc ff ff       	call   1040 <printf@plt>
    13fe:	be 01 00 00 00       	mov    esi,0x1
    1403:	bf 01 00 00 00       	mov    edi,0x1
    1408:	e8 f3 fd ff ff       	call   1200 <_Z7or_gatebb>
    140d:	48 89 df             	mov    rdi,rbx
    1410:	ba 01 00 00 00       	mov    edx,0x1
    1415:	5b                   	pop    rbx
    1416:	0f b6 c8             	movzx  ecx,al
    1419:	be 01 00 00 00       	mov    esi,0x1
    141e:	31 c0                	xor    eax,eax
    1420:	e9 1b fc ff ff       	jmp    1040 <printf@plt>
    1425:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
    142c:	00 00 00 
    142f:	90                   	nop

0000000000001430 <_Z9splitter4h>:
    1430:	89 f8                	mov    eax,edi
    1432:	83 e0 01             	and    eax,0x1
    1435:	88 05 25 2c 00 00    	mov    BYTE PTR [rip+0x2c25],al        # 4060 <wires>
    143b:	89 f8                	mov    eax,edi
    143d:	d0 e8                	shr    al,1
    143f:	83 e0 01             	and    eax,0x1
    1442:	88 05 19 2c 00 00    	mov    BYTE PTR [rip+0x2c19],al        # 4061 <wires+0x1>
    1448:	89 f8                	mov    eax,edi
    144a:	40 c0 ef 03          	shr    dil,0x3
    144e:	c0 e8 02             	shr    al,0x2
    1451:	83 e7 01             	and    edi,0x1
    1454:	83 e0 01             	and    eax,0x1
    1457:	40 88 3d 05 2c 00 00 	mov    BYTE PTR [rip+0x2c05],dil        # 4063 <wires+0x3>
    145e:	88 05 fe 2b 00 00    	mov    BYTE PTR [rip+0x2bfe],al        # 4062 <wires+0x2>
    1464:	48 8d 05 f5 2b 00 00 	lea    rax,[rip+0x2bf5]        # 4060 <wires>
    146b:	c3                   	ret
    146c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000001470 <_Z9combiner4Pb>:
    1470:	0f b6 47 01          	movzx  eax,BYTE PTR [rdi+0x1]
    1474:	0f b6 4f 02          	movzx  ecx,BYTE PTR [rdi+0x2]
    1478:	01 c0                	add    eax,eax
    147a:	8d 14 8d 00 00 00 00 	lea    edx,[rcx*4+0x0]
    1481:	09 d0                	or     eax,edx
    1483:	0f b6 57 03          	movzx  edx,BYTE PTR [rdi+0x3]
    1487:	0a 07                	or     al,BYTE PTR [rdi]
    1489:	c1 e2 03             	shl    edx,0x3
    148c:	09 d0                	or     eax,edx
    148e:	c3                   	ret
    148f:	90                   	nop

0000000000001490 <_Z9splitter8h>:
    1490:	89 f8                	mov    eax,edi
    1492:	83 e0 01             	and    eax,0x1
    1495:	88 05 c5 2b 00 00    	mov    BYTE PTR [rip+0x2bc5],al        # 4060 <wires>
    149b:	89 f8                	mov    eax,edi
    149d:	d0 e8                	shr    al,1
    149f:	83 e0 01             	and    eax,0x1
    14a2:	88 05 b9 2b 00 00    	mov    BYTE PTR [rip+0x2bb9],al        # 4061 <wires+0x1>
    14a8:	89 f8                	mov    eax,edi
    14aa:	c0 e8 02             	shr    al,0x2
    14ad:	83 e0 01             	and    eax,0x1
    14b0:	88 05 ac 2b 00 00    	mov    BYTE PTR [rip+0x2bac],al        # 4062 <wires+0x2>
    14b6:	89 f8                	mov    eax,edi
    14b8:	c0 e8 03             	shr    al,0x3
    14bb:	83 e0 01             	and    eax,0x1
    14be:	88 05 9f 2b 00 00    	mov    BYTE PTR [rip+0x2b9f],al        # 4063 <wires+0x3>
    14c4:	89 f8                	mov    eax,edi
    14c6:	c0 e8 04             	shr    al,0x4
    14c9:	83 e0 01             	and    eax,0x1
    14cc:	88 05 92 2b 00 00    	mov    BYTE PTR [rip+0x2b92],al        # 4064 <wires+0x4>
    14d2:	89 f8                	mov    eax,edi
    14d4:	c0 e8 05             	shr    al,0x5
    14d7:	83 e0 01             	and    eax,0x1
    14da:	88 05 85 2b 00 00    	mov    BYTE PTR [rip+0x2b85],al        # 4065 <wires+0x5>
    14e0:	89 f8                	mov    eax,edi
    14e2:	40 c0 ef 07          	shr    dil,0x7
    14e6:	c0 e8 06             	shr    al,0x6
    14e9:	40 88 3d 77 2b 00 00 	mov    BYTE PTR [rip+0x2b77],dil        # 4067 <wires+0x7>
    14f0:	83 e0 01             	and    eax,0x1
    14f3:	88 05 6d 2b 00 00    	mov    BYTE PTR [rip+0x2b6d],al        # 4066 <wires+0x6>
    14f9:	48 8d 05 60 2b 00 00 	lea    rax,[rip+0x2b60]        # 4060 <wires>
    1500:	c3                   	ret
    1501:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
    1508:	00 00 00 00 
    150c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

0000000000001510 <_Z9combiner8Pb>:
    1510:	0f b6 47 01          	movzx  eax,BYTE PTR [rdi+0x1]
    1514:	0f b6 4f 02          	movzx  ecx,BYTE PTR [rdi+0x2]
    1518:	0f b6 77 03          	movzx  esi,BYTE PTR [rdi+0x3]
    151c:	8d 14 8d 00 00 00 00 	lea    edx,[rcx*4+0x0]
    1523:	01 c0                	add    eax,eax
    1525:	09 d0                	or     eax,edx
    1527:	8d 14 f5 00 00 00 00 	lea    edx,[rsi*8+0x0]
    152e:	0a 07                	or     al,BYTE PTR [rdi]
    1530:	09 d0                	or     eax,edx
    1532:	0f b6 57 04          	movzx  edx,BYTE PTR [rdi+0x4]
    1536:	c1 e2 04             	shl    edx,0x4
    1539:	09 d0                	or     eax,edx
    153b:	0f b6 57 05          	movzx  edx,BYTE PTR [rdi+0x5]
    153f:	c1 e2 05             	shl    edx,0x5
    1542:	09 d0                	or     eax,edx
    1544:	0f b6 57 06          	movzx  edx,BYTE PTR [rdi+0x6]
    1548:	c1 e2 06             	shl    edx,0x6
    154b:	09 d0                	or     eax,edx
    154d:	0f b6 57 07          	movzx  edx,BYTE PTR [rdi+0x7]
    1551:	c1 e2 07             	shl    edx,0x7
    1554:	09 d0                	or     eax,edx
    1556:	c3                   	ret

Disassembly of section .fini:

0000000000001558 <_fini>:
    1558:	48 83 ec 08          	sub    rsp,0x8
    155c:	48 83 c4 08          	add    rsp,0x8
    1560:	c3                   	ret
