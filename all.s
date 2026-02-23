
target/app.exe:     file format pei-x86-64


Disassembly of section .text:

0000000140001000 <__mingw_invalidParameterHandler>:
   140001000:	55                   	push   rbp
   140001001:	48 89 e5             	mov    rbp,rsp
   140001004:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140001008:	48 89 55 18          	mov    QWORD PTR [rbp+0x18],rdx
   14000100c:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   140001010:	44 89 4d 28          	mov    DWORD PTR [rbp+0x28],r9d
   140001014:	90                   	nop
   140001015:	5d                   	pop    rbp
   140001016:	c3                   	ret

0000000140001017 <pre_c_init>:
   140001017:	55                   	push   rbp
   140001018:	48 89 e5             	mov    rbp,rsp
   14000101b:	48 83 ec 20          	sub    rsp,0x20
   14000101f:	e8 54 03 00 00       	call   140001378 <check_managed_app>
   140001024:	89 05 f6 af 00 00    	mov    DWORD PTR [rip+0xaff6],eax        # 14000c020 <managedapp>
   14000102a:	48 8b 05 ef 65 00 00 	mov    rax,QWORD PTR [rip+0x65ef]        # 140007620 <.refptr.__mingw_app_type>
   140001031:	8b 00                	mov    eax,DWORD PTR [rax]
   140001033:	85 c0                	test   eax,eax
   140001035:	74 0c                	je     140001043 <pre_c_init+0x2c>
   140001037:	b9 02 00 00 00       	mov    ecx,0x2
   14000103c:	e8 af 2d 00 00       	call   140003df0 <__set_app_type>
   140001041:	eb 0a                	jmp    14000104d <pre_c_init+0x36>
   140001043:	b9 01 00 00 00       	mov    ecx,0x1
   140001048:	e8 a3 2d 00 00       	call   140003df0 <__set_app_type>
   14000104d:	e8 1e 2d 00 00       	call   140003d70 <__p__fmode>
   140001052:	48 8b 15 a7 66 00 00 	mov    rdx,QWORD PTR [rip+0x66a7]        # 140007700 <.refptr._fmode>
   140001059:	8b 12                	mov    edx,DWORD PTR [rdx]
   14000105b:	89 10                	mov    DWORD PTR [rax],edx
   14000105d:	e8 fe 2c 00 00       	call   140003d60 <__p__commode>
   140001062:	48 8b 15 77 66 00 00 	mov    rdx,QWORD PTR [rip+0x6677]        # 1400076e0 <.refptr._commode>
   140001069:	8b 12                	mov    edx,DWORD PTR [rdx]
   14000106b:	89 10                	mov    DWORD PTR [rax],edx
   14000106d:	e8 ee 0f 00 00       	call   140002060 <_setargv>
   140001072:	48 8b 05 07 65 00 00 	mov    rax,QWORD PTR [rip+0x6507]        # 140007580 <.refptr._MINGW_INSTALL_DEBUG_MATHERR>
   140001079:	8b 00                	mov    eax,DWORD PTR [rax]
   14000107b:	83 f8 01             	cmp    eax,0x1
   14000107e:	75 0f                	jne    14000108f <pre_c_init+0x78>
   140001080:	48 8b 05 99 66 00 00 	mov    rax,QWORD PTR [rip+0x6699]        # 140007720 <.refptr._matherr>
   140001087:	48 89 c1             	mov    rcx,rax
   14000108a:	e8 2b 1b 00 00       	call   140002bba <__mingw_setusermatherr>
   14000108f:	b8 00 00 00 00       	mov    eax,0x0
   140001094:	48 83 c4 20          	add    rsp,0x20
   140001098:	5d                   	pop    rbp
   140001099:	c3                   	ret

000000014000109a <pre_cpp_init>:
   14000109a:	55                   	push   rbp
   14000109b:	48 89 e5             	mov    rbp,rsp
   14000109e:	48 83 ec 30          	sub    rsp,0x30
   1400010a2:	48 8b 05 87 66 00 00 	mov    rax,QWORD PTR [rip+0x6687]        # 140007730 <.refptr._newmode>
   1400010a9:	8b 00                	mov    eax,DWORD PTR [rax]
   1400010ab:	89 05 77 af 00 00    	mov    DWORD PTR [rip+0xaf77],eax        # 14000c028 <startinfo>
   1400010b1:	48 8b 05 38 66 00 00 	mov    rax,QWORD PTR [rip+0x6638]        # 1400076f0 <.refptr._dowildcard>
   1400010b8:	8b 10                	mov    edx,DWORD PTR [rax]
   1400010ba:	48 8d 05 67 af 00 00 	lea    rax,[rip+0xaf67]        # 14000c028 <startinfo>
   1400010c1:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   1400010c6:	41 89 d1             	mov    r9d,edx
   1400010c9:	4c 8d 05 40 af 00 00 	lea    r8,[rip+0xaf40]        # 14000c010 <envp>
   1400010d0:	48 8d 05 31 af 00 00 	lea    rax,[rip+0xaf31]        # 14000c008 <argv>
   1400010d7:	48 89 c2             	mov    rdx,rax
   1400010da:	48 8d 05 23 af 00 00 	lea    rax,[rip+0xaf23]        # 14000c004 <argc>
   1400010e1:	48 89 c1             	mov    rcx,rax
   1400010e4:	e8 f7 29 00 00       	call   140003ae0 <__getmainargs>
   1400010e9:	89 05 29 af 00 00    	mov    DWORD PTR [rip+0xaf29],eax        # 14000c018 <argret>
   1400010ef:	90                   	nop
   1400010f0:	48 83 c4 30          	add    rsp,0x30
   1400010f4:	5d                   	pop    rbp
   1400010f5:	c3                   	ret

00000001400010f6 <WinMainCRTStartup>:
   1400010f6:	55                   	push   rbp
   1400010f7:	48 89 e5             	mov    rbp,rsp
   1400010fa:	48 83 ec 30          	sub    rsp,0x30
   1400010fe:	c7 45 fc ff 00 00 00 	mov    DWORD PTR [rbp-0x4],0xff

0000000140001105 <.l_startw>:
   140001105:	48 8b 05 14 65 00 00 	mov    rax,QWORD PTR [rip+0x6514]        # 140007620 <.refptr.__mingw_app_type>
   14000110c:	c7 00 01 00 00 00    	mov    DWORD PTR [rax],0x1
   140001112:	e8 3d 00 00 00       	call   140001154 <__tmainCRTStartup>
   140001117:	89 45 fc             	mov    DWORD PTR [rbp-0x4],eax
   14000111a:	90                   	nop

000000014000111b <.l_endw>:
   14000111b:	90                   	nop
   14000111c:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   14000111f:	48 83 c4 30          	add    rsp,0x30
   140001123:	5d                   	pop    rbp
   140001124:	c3                   	ret

0000000140001125 <mainCRTStartup>:
   140001125:	55                   	push   rbp
   140001126:	48 89 e5             	mov    rbp,rsp
   140001129:	48 83 ec 30          	sub    rsp,0x30
   14000112d:	c7 45 fc ff 00 00 00 	mov    DWORD PTR [rbp-0x4],0xff

0000000140001134 <.l_start>:
   140001134:	48 8b 05 e5 64 00 00 	mov    rax,QWORD PTR [rip+0x64e5]        # 140007620 <.refptr.__mingw_app_type>
   14000113b:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140001141:	e8 0e 00 00 00       	call   140001154 <__tmainCRTStartup>
   140001146:	89 45 fc             	mov    DWORD PTR [rbp-0x4],eax
   140001149:	90                   	nop

000000014000114a <.l_end>:
   14000114a:	90                   	nop
   14000114b:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   14000114e:	48 83 c4 30          	add    rsp,0x30
   140001152:	5d                   	pop    rbp
   140001153:	c3                   	ret

0000000140001154 <__tmainCRTStartup>:
   140001154:	55                   	push   rbp
   140001155:	48 89 e5             	mov    rbp,rsp
   140001158:	48 83 ec 70          	sub    rsp,0x70
   14000115c:	48 c7 45 f0 00 00 00 	mov    QWORD PTR [rbp-0x10],0x0
   140001163:	00 
   140001164:	c7 45 e4 30 00 00 00 	mov    DWORD PTR [rbp-0x1c],0x30
   14000116b:	8b 45 e4             	mov    eax,DWORD PTR [rbp-0x1c]
   14000116e:	65 48 8b 00          	mov    rax,QWORD PTR gs:[rax]
   140001172:	48 89 45 d8          	mov    QWORD PTR [rbp-0x28],rax
   140001176:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
   14000117a:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
   14000117e:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   140001182:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [rbp-0x4],0x0
   140001189:	eb 21                	jmp    1400011ac <__tmainCRTStartup+0x58>
   14000118b:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   14000118f:	48 3b 45 e8          	cmp    rax,QWORD PTR [rbp-0x18]
   140001193:	75 09                	jne    14000119e <__tmainCRTStartup+0x4a>
   140001195:	c7 45 fc 01 00 00 00 	mov    DWORD PTR [rbp-0x4],0x1
   14000119c:	eb 45                	jmp    1400011e3 <__tmainCRTStartup+0x8f>
   14000119e:	b9 e8 03 00 00       	mov    ecx,0x3e8
   1400011a3:	48 8b 05 b6 c2 00 00 	mov    rax,QWORD PTR [rip+0xc2b6]        # 14000d460 <__imp_Sleep>
   1400011aa:	ff d0                	call   rax
   1400011ac:	48 8b 05 cd 64 00 00 	mov    rax,QWORD PTR [rip+0x64cd]        # 140007680 <.refptr.__native_startup_lock>
   1400011b3:	48 89 45 d0          	mov    QWORD PTR [rbp-0x30],rax
   1400011b7:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   1400011bb:	48 89 45 c8          	mov    QWORD PTR [rbp-0x38],rax
   1400011bf:	48 c7 45 c0 00 00 00 	mov    QWORD PTR [rbp-0x40],0x0
   1400011c6:	00 
   1400011c7:	48 8b 4d c8          	mov    rcx,QWORD PTR [rbp-0x38]
   1400011cb:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
   1400011cf:	48 8b 55 d0          	mov    rdx,QWORD PTR [rbp-0x30]
   1400011d3:	f0 48 0f b1 0a       	lock cmpxchg QWORD PTR [rdx],rcx
   1400011d8:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   1400011dc:	48 83 7d f0 00       	cmp    QWORD PTR [rbp-0x10],0x0
   1400011e1:	75 a8                	jne    14000118b <__tmainCRTStartup+0x37>
   1400011e3:	48 8b 05 a6 64 00 00 	mov    rax,QWORD PTR [rip+0x64a6]        # 140007690 <.refptr.__native_startup_state>
   1400011ea:	8b 00                	mov    eax,DWORD PTR [rax]
   1400011ec:	83 f8 01             	cmp    eax,0x1
   1400011ef:	75 0c                	jne    1400011fd <__tmainCRTStartup+0xa9>
   1400011f1:	b9 1f 00 00 00       	mov    ecx,0x1f
   1400011f6:	e8 45 2a 00 00       	call   140003c40 <_amsg_exit>
   1400011fb:	eb 3f                	jmp    14000123c <__tmainCRTStartup+0xe8>
   1400011fd:	48 8b 05 8c 64 00 00 	mov    rax,QWORD PTR [rip+0x648c]        # 140007690 <.refptr.__native_startup_state>
   140001204:	8b 00                	mov    eax,DWORD PTR [rax]
   140001206:	85 c0                	test   eax,eax
   140001208:	75 28                	jne    140001232 <__tmainCRTStartup+0xde>
   14000120a:	48 8b 05 7f 64 00 00 	mov    rax,QWORD PTR [rip+0x647f]        # 140007690 <.refptr.__native_startup_state>
   140001211:	c7 00 01 00 00 00    	mov    DWORD PTR [rax],0x1
   140001217:	48 8b 05 b2 64 00 00 	mov    rax,QWORD PTR [rip+0x64b2]        # 1400076d0 <.refptr.__xi_z>
   14000121e:	48 89 c2             	mov    rdx,rax
   140001221:	48 8b 05 98 64 00 00 	mov    rax,QWORD PTR [rip+0x6498]        # 1400076c0 <.refptr.__xi_a>
   140001228:	48 89 c1             	mov    rcx,rax
   14000122b:	e8 b8 2b 00 00       	call   140003de8 <_initterm>
   140001230:	eb 0a                	jmp    14000123c <__tmainCRTStartup+0xe8>
   140001232:	c7 05 e8 ad 00 00 01 	mov    DWORD PTR [rip+0xade8],0x1        # 14000c024 <has_cctor>
   140001239:	00 00 00 
   14000123c:	48 8b 05 4d 64 00 00 	mov    rax,QWORD PTR [rip+0x644d]        # 140007690 <.refptr.__native_startup_state>
   140001243:	8b 00                	mov    eax,DWORD PTR [rax]
   140001245:	83 f8 01             	cmp    eax,0x1
   140001248:	75 26                	jne    140001270 <__tmainCRTStartup+0x11c>
   14000124a:	48 8b 05 5f 64 00 00 	mov    rax,QWORD PTR [rip+0x645f]        # 1400076b0 <.refptr.__xc_z>
   140001251:	48 89 c2             	mov    rdx,rax
   140001254:	48 8b 05 45 64 00 00 	mov    rax,QWORD PTR [rip+0x6445]        # 1400076a0 <.refptr.__xc_a>
   14000125b:	48 89 c1             	mov    rcx,rax
   14000125e:	e8 85 2b 00 00       	call   140003de8 <_initterm>
   140001263:	48 8b 05 26 64 00 00 	mov    rax,QWORD PTR [rip+0x6426]        # 140007690 <.refptr.__native_startup_state>
   14000126a:	c7 00 02 00 00 00    	mov    DWORD PTR [rax],0x2
   140001270:	83 7d fc 00          	cmp    DWORD PTR [rbp-0x4],0x0
   140001274:	75 1e                	jne    140001294 <__tmainCRTStartup+0x140>
   140001276:	48 8b 05 03 64 00 00 	mov    rax,QWORD PTR [rip+0x6403]        # 140007680 <.refptr.__native_startup_lock>
   14000127d:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
   140001281:	48 c7 45 b0 00 00 00 	mov    QWORD PTR [rbp-0x50],0x0
   140001288:	00 
   140001289:	48 8b 55 b0          	mov    rdx,QWORD PTR [rbp-0x50]
   14000128d:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
   140001291:	48 87 10             	xchg   QWORD PTR [rax],rdx
   140001294:	48 8b 05 35 63 00 00 	mov    rax,QWORD PTR [rip+0x6335]        # 1400075d0 <.refptr.__dyn_tls_init_callback>
   14000129b:	48 8b 00             	mov    rax,QWORD PTR [rax]
   14000129e:	48 85 c0             	test   rax,rax
   1400012a1:	74 1c                	je     1400012bf <__tmainCRTStartup+0x16b>
   1400012a3:	48 8b 05 26 63 00 00 	mov    rax,QWORD PTR [rip+0x6326]        # 1400075d0 <.refptr.__dyn_tls_init_callback>
   1400012aa:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1400012ad:	41 b8 00 00 00 00    	mov    r8d,0x0
   1400012b3:	ba 02 00 00 00       	mov    edx,0x2
   1400012b8:	b9 00 00 00 00       	mov    ecx,0x0
   1400012bd:	ff d0                	call   rax
   1400012bf:	e8 e4 17 00 00       	call   140002aa8 <_pei386_runtime_relocator>
   1400012c4:	48 8b 05 45 64 00 00 	mov    rax,QWORD PTR [rip+0x6445]        # 140007710 <.refptr._gnu_exception_handler>
   1400012cb:	48 89 c1             	mov    rcx,rax
   1400012ce:	48 8b 05 83 c1 00 00 	mov    rax,QWORD PTR [rip+0xc183]        # 14000d458 <__imp_SetUnhandledExceptionFilter>
   1400012d5:	ff d0                	call   rax
   1400012d7:	48 8b 15 92 63 00 00 	mov    rdx,QWORD PTR [rip+0x6392]        # 140007670 <.refptr.__mingw_oldexcpt_handler>
   1400012de:	48 89 02             	mov    QWORD PTR [rdx],rax
   1400012e1:	48 8d 05 18 fd ff ff 	lea    rax,[rip+0xfffffffffffffd18]        # 140001000 <__mingw_invalidParameterHandler>
   1400012e8:	48 89 c1             	mov    rcx,rax
   1400012eb:	e8 08 2b 00 00       	call   140003df8 <_set_invalid_parameter_handler>
   1400012f0:	e8 ab 0f 00 00       	call   1400022a0 <_fpreset>
   1400012f5:	8b 05 09 ad 00 00    	mov    eax,DWORD PTR [rip+0xad09]        # 14000c004 <argc>
   1400012fb:	48 8d 15 06 ad 00 00 	lea    rdx,[rip+0xad06]        # 14000c008 <argv>
   140001302:	89 c1                	mov    ecx,eax
   140001304:	e8 73 01 00 00       	call   14000147c <duplicate_ppstrings>
   140001309:	e8 29 0d 00 00       	call   140002037 <__main>
   14000130e:	48 8b 05 eb 62 00 00 	mov    rax,QWORD PTR [rip+0x62eb]        # 140007600 <.refptr.__imp___initenv>
   140001315:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140001318:	48 8b 15 f1 ac 00 00 	mov    rdx,QWORD PTR [rip+0xacf1]        # 14000c010 <envp>
   14000131f:	48 89 10             	mov    QWORD PTR [rax],rdx
   140001322:	48 8b 0d e7 ac 00 00 	mov    rcx,QWORD PTR [rip+0xace7]        # 14000c010 <envp>
   140001329:	48 8b 15 d8 ac 00 00 	mov    rdx,QWORD PTR [rip+0xacd8]        # 14000c008 <argv>
   140001330:	8b 05 ce ac 00 00    	mov    eax,DWORD PTR [rip+0xacce]        # 14000c004 <argc>
   140001336:	49 89 c8             	mov    r8,rcx
   140001339:	89 c1                	mov    ecx,eax
   14000133b:	e8 10 47 00 00       	call   140005a50 <main>
   140001340:	89 05 d6 ac 00 00    	mov    DWORD PTR [rip+0xacd6],eax        # 14000c01c <mainret>
   140001346:	8b 05 d4 ac 00 00    	mov    eax,DWORD PTR [rip+0xacd4]        # 14000c020 <managedapp>
   14000134c:	85 c0                	test   eax,eax
   14000134e:	75 0d                	jne    14000135d <__tmainCRTStartup+0x209>
   140001350:	8b 05 c6 ac 00 00    	mov    eax,DWORD PTR [rip+0xacc6]        # 14000c01c <mainret>
   140001356:	89 c1                	mov    ecx,eax
   140001358:	e8 bb 2a 00 00       	call   140003e18 <exit>
   14000135d:	8b 05 c1 ac 00 00    	mov    eax,DWORD PTR [rip+0xacc1]        # 14000c024 <has_cctor>
   140001363:	85 c0                	test   eax,eax
   140001365:	75 05                	jne    14000136c <__tmainCRTStartup+0x218>
   140001367:	e8 3c 2a 00 00       	call   140003da8 <_cexit>
   14000136c:	8b 05 aa ac 00 00    	mov    eax,DWORD PTR [rip+0xacaa]        # 14000c01c <mainret>
   140001372:	48 83 c4 70          	add    rsp,0x70
   140001376:	5d                   	pop    rbp
   140001377:	c3                   	ret

0000000140001378 <check_managed_app>:
   140001378:	55                   	push   rbp
   140001379:	48 89 e5             	mov    rbp,rsp
   14000137c:	48 83 ec 20          	sub    rsp,0x20
   140001380:	48 8b 05 a9 62 00 00 	mov    rax,QWORD PTR [rip+0x62a9]        # 140007630 <.refptr.__mingw_initltsdrot_force>
   140001387:	c7 00 01 00 00 00    	mov    DWORD PTR [rax],0x1
   14000138d:	48 8b 05 ac 62 00 00 	mov    rax,QWORD PTR [rip+0x62ac]        # 140007640 <.refptr.__mingw_initltsdyn_force>
   140001394:	c7 00 01 00 00 00    	mov    DWORD PTR [rax],0x1
   14000139a:	48 8b 05 af 62 00 00 	mov    rax,QWORD PTR [rip+0x62af]        # 140007650 <.refptr.__mingw_initltssuo_force>
   1400013a1:	c7 00 01 00 00 00    	mov    DWORD PTR [rax],0x1
   1400013a7:	48 8b 05 42 62 00 00 	mov    rax,QWORD PTR [rip+0x6242]        # 1400075f0 <.refptr.__image_base__>
   1400013ae:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400013b2:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400013b6:	0f b7 00             	movzx  eax,WORD PTR [rax]
   1400013b9:	66 3d 4d 5a          	cmp    ax,0x5a4d
   1400013bd:	74 0a                	je     1400013c9 <check_managed_app+0x51>
   1400013bf:	b8 00 00 00 00       	mov    eax,0x0
   1400013c4:	e9 ad 00 00 00       	jmp    140001476 <check_managed_app+0xfe>
   1400013c9:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400013cd:	8b 40 3c             	mov    eax,DWORD PTR [rax+0x3c]
   1400013d0:	48 63 d0             	movsxd rdx,eax
   1400013d3:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400013d7:	48 01 d0             	add    rax,rdx
   1400013da:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   1400013de:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   1400013e2:	8b 00                	mov    eax,DWORD PTR [rax]
   1400013e4:	3d 50 45 00 00       	cmp    eax,0x4550
   1400013e9:	74 0a                	je     1400013f5 <check_managed_app+0x7d>
   1400013eb:	b8 00 00 00 00       	mov    eax,0x0
   1400013f0:	e9 81 00 00 00       	jmp    140001476 <check_managed_app+0xfe>
   1400013f5:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   1400013f9:	48 83 c0 18          	add    rax,0x18
   1400013fd:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   140001401:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140001405:	0f b7 00             	movzx  eax,WORD PTR [rax]
   140001408:	0f b7 c0             	movzx  eax,ax
   14000140b:	3d 0b 01 00 00       	cmp    eax,0x10b
   140001410:	74 09                	je     14000141b <check_managed_app+0xa3>
   140001412:	3d 0b 02 00 00       	cmp    eax,0x20b
   140001417:	74 29                	je     140001442 <check_managed_app+0xca>
   140001419:	eb 56                	jmp    140001471 <check_managed_app+0xf9>
   14000141b:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   14000141f:	8b 40 5c             	mov    eax,DWORD PTR [rax+0x5c]
   140001422:	83 f8 0e             	cmp    eax,0xe
   140001425:	77 07                	ja     14000142e <check_managed_app+0xb6>
   140001427:	b8 00 00 00 00       	mov    eax,0x0
   14000142c:	eb 48                	jmp    140001476 <check_managed_app+0xfe>
   14000142e:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140001432:	8b 80 d0 00 00 00    	mov    eax,DWORD PTR [rax+0xd0]
   140001438:	85 c0                	test   eax,eax
   14000143a:	0f 95 c0             	setne  al
   14000143d:	0f b6 c0             	movzx  eax,al
   140001440:	eb 34                	jmp    140001476 <check_managed_app+0xfe>
   140001442:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140001446:	48 89 45 e0          	mov    QWORD PTR [rbp-0x20],rax
   14000144a:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   14000144e:	8b 40 6c             	mov    eax,DWORD PTR [rax+0x6c]
   140001451:	83 f8 0e             	cmp    eax,0xe
   140001454:	77 07                	ja     14000145d <check_managed_app+0xe5>
   140001456:	b8 00 00 00 00       	mov    eax,0x0
   14000145b:	eb 19                	jmp    140001476 <check_managed_app+0xfe>
   14000145d:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   140001461:	8b 80 e0 00 00 00    	mov    eax,DWORD PTR [rax+0xe0]
   140001467:	85 c0                	test   eax,eax
   140001469:	0f 95 c0             	setne  al
   14000146c:	0f b6 c0             	movzx  eax,al
   14000146f:	eb 05                	jmp    140001476 <check_managed_app+0xfe>
   140001471:	b8 00 00 00 00       	mov    eax,0x0
   140001476:	48 83 c4 20          	add    rsp,0x20
   14000147a:	5d                   	pop    rbp
   14000147b:	c3                   	ret

000000014000147c <duplicate_ppstrings>:
   14000147c:	55                   	push   rbp
   14000147d:	53                   	push   rbx
   14000147e:	48 83 ec 48          	sub    rsp,0x48
   140001482:	48 8d 6c 24 40       	lea    rbp,[rsp+0x40]
   140001487:	89 4d 20             	mov    DWORD PTR [rbp+0x20],ecx
   14000148a:	48 89 55 28          	mov    QWORD PTR [rbp+0x28],rdx
   14000148e:	8b 45 20             	mov    eax,DWORD PTR [rbp+0x20]
   140001491:	83 c0 01             	add    eax,0x1
   140001494:	48 98                	cdqe
   140001496:	48 c1 e0 03          	shl    rax,0x3
   14000149a:	48 89 c1             	mov    rcx,rax
   14000149d:	e8 8e 29 00 00       	call   140003e30 <malloc>
   1400014a2:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   1400014a6:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   1400014aa:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1400014ad:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   1400014b1:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [rbp-0x4],0x0
   1400014b8:	e9 8c 00 00 00       	jmp    140001549 <duplicate_ppstrings+0xcd>
   1400014bd:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   1400014c0:	48 98                	cdqe
   1400014c2:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   1400014c9:	00 
   1400014ca:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   1400014ce:	48 01 d0             	add    rax,rdx
   1400014d1:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1400014d4:	48 89 c1             	mov    rcx,rax
   1400014d7:	e8 74 29 00 00       	call   140003e50 <strlen>
   1400014dc:	48 83 c0 01          	add    rax,0x1
   1400014e0:	48 89 45 e0          	mov    QWORD PTR [rbp-0x20],rax
   1400014e4:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   1400014e7:	48 98                	cdqe
   1400014e9:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   1400014f0:	00 
   1400014f1:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   1400014f5:	48 8d 1c 02          	lea    rbx,[rdx+rax*1]
   1400014f9:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   1400014fd:	48 89 c1             	mov    rcx,rax
   140001500:	e8 2b 29 00 00       	call   140003e30 <malloc>
   140001505:	48 89 03             	mov    QWORD PTR [rbx],rax
   140001508:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   14000150b:	48 98                	cdqe
   14000150d:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   140001514:	00 
   140001515:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140001519:	48 01 d0             	add    rax,rdx
   14000151c:	48 8b 10             	mov    rdx,QWORD PTR [rax]
   14000151f:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140001522:	48 98                	cdqe
   140001524:	48 8d 0c c5 00 00 00 	lea    rcx,[rax*8+0x0]
   14000152b:	00 
   14000152c:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140001530:	48 01 c8             	add    rax,rcx
   140001533:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140001536:	48 8b 4d e0          	mov    rcx,QWORD PTR [rbp-0x20]
   14000153a:	49 89 c8             	mov    r8,rcx
   14000153d:	48 89 c1             	mov    rcx,rax
   140001540:	e8 f3 28 00 00       	call   140003e38 <memcpy>
   140001545:	83 45 fc 01          	add    DWORD PTR [rbp-0x4],0x1
   140001549:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   14000154c:	3b 45 20             	cmp    eax,DWORD PTR [rbp+0x20]
   14000154f:	0f 8c 68 ff ff ff    	jl     1400014bd <duplicate_ppstrings+0x41>
   140001555:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140001558:	48 98                	cdqe
   14000155a:	48 8d 14 c5 00 00 00 	lea    rdx,[rax*8+0x0]
   140001561:	00 
   140001562:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140001566:	48 01 d0             	add    rax,rdx
   140001569:	48 c7 00 00 00 00 00 	mov    QWORD PTR [rax],0x0
   140001570:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   140001574:	48 8b 55 f0          	mov    rdx,QWORD PTR [rbp-0x10]
   140001578:	48 89 10             	mov    QWORD PTR [rax],rdx
   14000157b:	90                   	nop
   14000157c:	48 83 c4 48          	add    rsp,0x48
   140001580:	5b                   	pop    rbx
   140001581:	5d                   	pop    rbp
   140001582:	c3                   	ret

0000000140001583 <atexit>:
   140001583:	55                   	push   rbp
   140001584:	48 89 e5             	mov    rbp,rsp
   140001587:	48 83 ec 20          	sub    rsp,0x20
   14000158b:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   14000158f:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140001593:	48 89 c1             	mov    rcx,rax
   140001596:	e8 45 26 00 00       	call   140003be0 <_onexit>
   14000159b:	48 85 c0             	test   rax,rax
   14000159e:	74 07                	je     1400015a7 <atexit+0x24>
   1400015a0:	b8 00 00 00 00       	mov    eax,0x0
   1400015a5:	eb 05                	jmp    1400015ac <atexit+0x29>
   1400015a7:	b8 ff ff ff ff       	mov    eax,0xffffffff
   1400015ac:	48 83 c4 20          	add    rsp,0x20
   1400015b0:	5d                   	pop    rbp
   1400015b1:	c3                   	ret
   1400015b2:	90                   	nop
   1400015b3:	90                   	nop
   1400015b4:	90                   	nop
   1400015b5:	90                   	nop
   1400015b6:	90                   	nop
   1400015b7:	90                   	nop
   1400015b8:	90                   	nop
   1400015b9:	90                   	nop
   1400015ba:	90                   	nop
   1400015bb:	90                   	nop
   1400015bc:	90                   	nop
   1400015bd:	90                   	nop
   1400015be:	90                   	nop
   1400015bf:	90                   	nop

00000001400015c0 <.weak.__register_frame_info.hmod_libgcc>:
   1400015c0:	c3                   	ret
   1400015c1:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400015c8:	00 00 00 00 
   1400015cc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]

00000001400015d0 <.weak.__deregister_frame_info.hmod_libgcc>:
   1400015d0:	31 c0                	xor    eax,eax
   1400015d2:	c3                   	ret
   1400015d3:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   1400015da:	00 00 00 00 
   1400015de:	66 90                	xchg   ax,ax

00000001400015e0 <__gcc_register_frame>:
   1400015e0:	55                   	push   rbp
   1400015e1:	57                   	push   rdi
   1400015e2:	56                   	push   rsi
   1400015e3:	53                   	push   rbx
   1400015e4:	48 83 ec 28          	sub    rsp,0x28
   1400015e8:	48 8d 6c 24 20       	lea    rbp,[rsp+0x20]
   1400015ed:	48 8d 35 0c 5a 00 00 	lea    rsi,[rip+0x5a0c]        # 140007000 <.rdata>
   1400015f4:	48 89 f1             	mov    rcx,rsi
   1400015f7:	ff 15 33 be 00 00    	call   QWORD PTR [rip+0xbe33]        # 14000d430 <__imp_GetModuleHandleA>
   1400015fd:	48 89 c3             	mov    rbx,rax
   140001600:	48 85 c0             	test   rax,rax
   140001603:	74 6b                	je     140001670 <__gcc_register_frame+0x90>
   140001605:	48 89 f1             	mov    rcx,rsi
   140001608:	ff 15 42 be 00 00    	call   QWORD PTR [rip+0xbe42]        # 14000d450 <__imp_LoadLibraryA>
   14000160e:	48 8b 3d 23 be 00 00 	mov    rdi,QWORD PTR [rip+0xbe23]        # 14000d438 <__imp_GetProcAddress>
   140001615:	48 8d 15 f7 59 00 00 	lea    rdx,[rip+0x59f7]        # 140007013 <.rdata+0x13>
   14000161c:	48 89 d9             	mov    rcx,rbx
   14000161f:	48 89 05 1a aa 00 00 	mov    QWORD PTR [rip+0xaa1a],rax        # 14000c040 <hmod_libgcc>
   140001626:	ff d7                	call   rdi
   140001628:	48 8d 15 fa 59 00 00 	lea    rdx,[rip+0x59fa]        # 140007029 <.rdata+0x29>
   14000162f:	48 89 d9             	mov    rcx,rbx
   140001632:	48 89 c6             	mov    rsi,rax
   140001635:	ff d7                	call   rdi
   140001637:	48 89 05 c2 49 00 00 	mov    QWORD PTR [rip+0x49c2],rax        # 140006000 <__data_start__>
   14000163e:	48 85 f6             	test   rsi,rsi
   140001641:	74 10                	je     140001653 <__gcc_register_frame+0x73>
   140001643:	48 8d 15 16 aa 00 00 	lea    rdx,[rip+0xaa16]        # 14000c060 <obj>
   14000164a:	48 8d 0d af 79 00 00 	lea    rcx,[rip+0x79af]        # 140009000 <__EH_FRAME_BEGIN__>
   140001651:	ff d6                	call   rsi
   140001653:	48 8d 0d 36 00 00 00 	lea    rcx,[rip+0x36]        # 140001690 <__gcc_deregister_frame>
   14000165a:	48 83 c4 28          	add    rsp,0x28
   14000165e:	5b                   	pop    rbx
   14000165f:	5e                   	pop    rsi
   140001660:	5f                   	pop    rdi
   140001661:	5d                   	pop    rbp
   140001662:	e9 1c ff ff ff       	jmp    140001583 <atexit>
   140001667:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000166e:	00 00 
   140001670:	48 8d 05 59 ff ff ff 	lea    rax,[rip+0xffffffffffffff59]        # 1400015d0 <.weak.__deregister_frame_info.hmod_libgcc>
   140001677:	48 8d 35 42 ff ff ff 	lea    rsi,[rip+0xffffffffffffff42]        # 1400015c0 <.weak.__register_frame_info.hmod_libgcc>
   14000167e:	48 89 05 7b 49 00 00 	mov    QWORD PTR [rip+0x497b],rax        # 140006000 <__data_start__>
   140001685:	eb bc                	jmp    140001643 <__gcc_register_frame+0x63>
   140001687:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000168e:	00 00 

0000000140001690 <__gcc_deregister_frame>:
   140001690:	55                   	push   rbp
   140001691:	48 89 e5             	mov    rbp,rsp
   140001694:	48 83 ec 20          	sub    rsp,0x20
   140001698:	48 8b 05 61 49 00 00 	mov    rax,QWORD PTR [rip+0x4961]        # 140006000 <__data_start__>
   14000169f:	48 85 c0             	test   rax,rax
   1400016a2:	74 09                	je     1400016ad <__gcc_deregister_frame+0x1d>
   1400016a4:	48 8d 0d 55 79 00 00 	lea    rcx,[rip+0x7955]        # 140009000 <__EH_FRAME_BEGIN__>
   1400016ab:	ff d0                	call   rax
   1400016ad:	48 8b 0d 8c a9 00 00 	mov    rcx,QWORD PTR [rip+0xa98c]        # 14000c040 <hmod_libgcc>
   1400016b4:	48 85 c9             	test   rcx,rcx
   1400016b7:	74 0f                	je     1400016c8 <__gcc_deregister_frame+0x38>
   1400016b9:	48 83 c4 20          	add    rsp,0x20
   1400016bd:	5d                   	pop    rbp
   1400016be:	48 ff 25 5b bd 00 00 	rex.W jmp QWORD PTR [rip+0xbd5b]        # 14000d420 <__imp_FreeLibrary>
   1400016c5:	0f 1f 00             	nop    DWORD PTR [rax]
   1400016c8:	48 83 c4 20          	add    rsp,0x20
   1400016cc:	5d                   	pop    rbp
   1400016cd:	c3                   	ret
   1400016ce:	90                   	nop
   1400016cf:	90                   	nop

00000001400016d0 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_manager(std::_Any_data&, std::_Any_data const&, std::_Manager_operation)>:
   1400016d0:	45 85 c0             	test   r8d,r8d
   1400016d3:	74 1b                	je     1400016f0 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_manager(std::_Any_data&, std::_Any_data const&, std::_Manager_operation)+0x20>
   1400016d5:	41 83 f8 01          	cmp    r8d,0x1
   1400016d9:	74 05                	je     1400016e0 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_manager(std::_Any_data&, std::_Any_data const&, std::_Manager_operation)+0x10>
   1400016db:	31 c0                	xor    eax,eax
   1400016dd:	c3                   	ret
   1400016de:	66 90                	xchg   ax,ax
   1400016e0:	31 c0                	xor    eax,eax
   1400016e2:	48 89 11             	mov    QWORD PTR [rcx],rdx
   1400016e5:	c3                   	ret
   1400016e6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   1400016ed:	00 00 00 
   1400016f0:	48 8d 05 e1 59 00 00 	lea    rax,[rip+0x59e1]        # 1400070d8 <__fu0__ZTVN10__cxxabiv117__class_type_infoE>
   1400016f7:	48 89 01             	mov    QWORD PTR [rcx],rax
   1400016fa:	31 c0                	xor    eax,eax
   1400016fc:	c3                   	ret
   1400016fd:	90                   	nop
   1400016fe:	66 90                	xchg   ax,ax

0000000140001700 <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]>:
   140001700:	41 54                	push   r12
   140001702:	55                   	push   rbp
   140001703:	57                   	push   rdi
   140001704:	56                   	push   rsi
   140001705:	53                   	push   rbx
   140001706:	48 83 ec 20          	sub    rsp,0x20
   14000170a:	48 89 ce             	mov    rsi,rcx
   14000170d:	48 89 d5             	mov    rbp,rdx
   140001710:	48 39 ca             	cmp    rdx,rcx
   140001713:	0f 84 85 00 00 00    	je     14000179e <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x9e>
   140001719:	48 8b 7a 08          	mov    rdi,QWORD PTR [rdx+0x8]
   14000171d:	48 8b 1a             	mov    rbx,QWORD PTR [rdx]
   140001720:	48 8b 09             	mov    rcx,QWORD PTR [rcx]
   140001723:	48 8b 46 10          	mov    rax,QWORD PTR [rsi+0x10]
   140001727:	49 89 fc             	mov    r12,rdi
   14000172a:	49 29 dc             	sub    r12,rbx
   14000172d:	48 29 c8             	sub    rax,rcx
   140001730:	4c 39 e0             	cmp    rax,r12
   140001733:	72 7b                	jb     1400017b0 <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0xb0>
   140001735:	48 8b 46 08          	mov    rax,QWORD PTR [rsi+0x8]
   140001739:	49 89 c0             	mov    r8,rax
   14000173c:	49 29 c8             	sub    r8,rcx
   14000173f:	4d 39 e0             	cmp    r8,r12
   140001742:	0f 83 e0 00 00 00    	jae    140001828 <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x128>
   140001748:	49 83 f8 0c          	cmp    r8,0xc
   14000174c:	0f 8e f3 00 00 00    	jle    140001845 <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x145>
   140001752:	48 89 da             	mov    rdx,rbx
   140001755:	e8 e6 26 00 00       	call   140003e40 <memmove>
   14000175a:	48 8b 46 08          	mov    rax,QWORD PTR [rsi+0x8]
   14000175e:	48 8b 0e             	mov    rcx,QWORD PTR [rsi]
   140001761:	48 8b 7d 08          	mov    rdi,QWORD PTR [rbp+0x8]
   140001765:	48 8b 5d 00          	mov    rbx,QWORD PTR [rbp+0x0]
   140001769:	49 89 c0             	mov    r8,rax
   14000176c:	49 29 c8             	sub    r8,rcx
   14000176f:	4a 8d 14 03          	lea    rdx,[rbx+r8*1]
   140001773:	49 01 cc             	add    r12,rcx
   140001776:	48 39 fa             	cmp    rdx,rdi
   140001779:	74 1f                	je     14000179a <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x9a>
   14000177b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001780:	48 8b 0a             	mov    rcx,QWORD PTR [rdx]
   140001783:	48 83 c2 0c          	add    rdx,0xc
   140001787:	48 83 c0 0c          	add    rax,0xc
   14000178b:	48 89 48 f4          	mov    QWORD PTR [rax-0xc],rcx
   14000178f:	8b 4a fc             	mov    ecx,DWORD PTR [rdx-0x4]
   140001792:	89 48 fc             	mov    DWORD PTR [rax-0x4],ecx
   140001795:	48 39 fa             	cmp    rdx,rdi
   140001798:	75 e6                	jne    140001780 <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x80>
   14000179a:	4c 89 66 08          	mov    QWORD PTR [rsi+0x8],r12
   14000179e:	48 83 c4 20          	add    rsp,0x20
   1400017a2:	5b                   	pop    rbx
   1400017a3:	5e                   	pop    rsi
   1400017a4:	5f                   	pop    rdi
   1400017a5:	5d                   	pop    rbp
   1400017a6:	41 5c                	pop    r12
   1400017a8:	c3                   	ret
   1400017a9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400017b0:	48 b8 f8 ff ff ff ff 	movabs rax,0x7ffffffffffffff8
   1400017b7:	ff ff 7f 
   1400017ba:	4c 39 e0             	cmp    rax,r12
   1400017bd:	0f 82 af 00 00 00    	jb     140001872 <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x172>
   1400017c3:	4c 89 e1             	mov    rcx,r12
   1400017c6:	e8 c5 1e 00 00       	call   140003690 <operator new(unsigned long long)>
   1400017cb:	48 89 da             	mov    rdx,rbx
   1400017ce:	48 89 c5             	mov    rbp,rax
   1400017d1:	48 89 c1             	mov    rcx,rax
   1400017d4:	48 39 df             	cmp    rdi,rbx
   1400017d7:	74 23                	je     1400017fc <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0xfc>
   1400017d9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400017e0:	4c 8b 02             	mov    r8,QWORD PTR [rdx]
   1400017e3:	48 83 c2 0c          	add    rdx,0xc
   1400017e7:	48 83 c1 0c          	add    rcx,0xc
   1400017eb:	4c 89 41 f4          	mov    QWORD PTR [rcx-0xc],r8
   1400017ef:	44 8b 42 fc          	mov    r8d,DWORD PTR [rdx-0x4]
   1400017f3:	44 89 41 fc          	mov    DWORD PTR [rcx-0x4],r8d
   1400017f7:	48 39 d7             	cmp    rdi,rdx
   1400017fa:	75 e4                	jne    1400017e0 <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0xe0>
   1400017fc:	48 8b 0e             	mov    rcx,QWORD PTR [rsi]
   1400017ff:	48 85 c9             	test   rcx,rcx
   140001802:	74 0c                	je     140001810 <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x110>
   140001804:	48 8b 56 10          	mov    rdx,QWORD PTR [rsi+0x10]
   140001808:	48 29 ca             	sub    rdx,rcx
   14000180b:	e8 88 1e 00 00       	call   140003698 <operator delete(void*, unsigned long long)>
   140001810:	49 01 ec             	add    r12,rbp
   140001813:	48 89 2e             	mov    QWORD PTR [rsi],rbp
   140001816:	4c 89 66 10          	mov    QWORD PTR [rsi+0x10],r12
   14000181a:	4c 89 66 08          	mov    QWORD PTR [rsi+0x8],r12
   14000181e:	e9 7b ff ff ff       	jmp    14000179e <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x9e>
   140001823:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001828:	49 83 fc 0c          	cmp    r12,0xc
   14000182c:	7e 2e                	jle    14000185c <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x15c>
   14000182e:	4d 89 e0             	mov    r8,r12
   140001831:	48 89 da             	mov    rdx,rbx
   140001834:	e8 07 26 00 00       	call   140003e40 <memmove>
   140001839:	4c 03 26             	add    r12,QWORD PTR [rsi]
   14000183c:	4c 89 66 08          	mov    QWORD PTR [rsi+0x8],r12
   140001840:	e9 59 ff ff ff       	jmp    14000179e <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x9e>
   140001845:	0f 85 24 ff ff ff    	jne    14000176f <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x6f>
   14000184b:	48 8b 13             	mov    rdx,QWORD PTR [rbx]
   14000184e:	48 89 11             	mov    QWORD PTR [rcx],rdx
   140001851:	8b 53 08             	mov    edx,DWORD PTR [rbx+0x8]
   140001854:	89 51 08             	mov    DWORD PTR [rcx+0x8],edx
   140001857:	e9 13 ff ff ff       	jmp    14000176f <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x6f>
   14000185c:	75 0c                	jne    14000186a <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x16a>
   14000185e:	48 8b 03             	mov    rax,QWORD PTR [rbx]
   140001861:	48 89 01             	mov    QWORD PTR [rcx],rax
   140001864:	8b 43 08             	mov    eax,DWORD PTR [rbx+0x8]
   140001867:	89 41 08             	mov    DWORD PTR [rcx+0x8],eax
   14000186a:	49 01 cc             	add    r12,rcx
   14000186d:	e9 28 ff ff ff       	jmp    14000179a <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]+0x9a>
   140001872:	e8 29 1e 00 00       	call   1400036a0 <std::__throw_bad_array_new_length()>
   140001877:	90                   	nop
   140001878:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000187f:	00 

0000000140001880 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)>:
   140001880:	41 57                	push   r15
   140001882:	41 56                	push   r14
   140001884:	41 55                	push   r13
   140001886:	41 54                	push   r12
   140001888:	55                   	push   rbp
   140001889:	57                   	push   rdi
   14000188a:	56                   	push   rsi
   14000188b:	53                   	push   rbx
   14000188c:	48 81 ec e8 00 00 00 	sub    rsp,0xe8
   140001893:	0f 29 74 24 60       	movaps XMMWORD PTR [rsp+0x60],xmm6
   140001898:	0f 29 7c 24 70       	movaps XMMWORD PTR [rsp+0x70],xmm7
   14000189d:	44 0f 29 84 24 80 00 	movaps XMMWORD PTR [rsp+0x80],xmm8
   1400018a4:	00 00 
   1400018a6:	44 0f 29 8c 24 90 00 	movaps XMMWORD PTR [rsp+0x90],xmm9
   1400018ad:	00 00 
   1400018af:	44 0f 29 94 24 a0 00 	movaps XMMWORD PTR [rsp+0xa0],xmm10
   1400018b6:	00 00 
   1400018b8:	44 0f 29 9c 24 b0 00 	movaps XMMWORD PTR [rsp+0xb0],xmm11
   1400018bf:	00 00 
   1400018c1:	44 0f 29 a4 24 c0 00 	movaps XMMWORD PTR [rsp+0xc0],xmm12
   1400018c8:	00 00 
   1400018ca:	44 0f 29 ac 24 d0 00 	movaps XMMWORD PTR [rsp+0xd0],xmm13
   1400018d1:	00 00 
   1400018d3:	49 8b 49 58          	mov    rcx,QWORD PTR [r9+0x58]
   1400018d7:	48 8b 01             	mov    rax,QWORD PTR [rcx]
   1400018da:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   1400018de:	48 89 d6             	mov    rsi,rdx
   1400018e1:	4c 89 c3             	mov    rbx,r8
   1400018e4:	4d 89 cf             	mov    r15,r9
   1400018e7:	48 8d 15 42 36 00 00 	lea    rdx,[rip+0x3642]        # 140004f30 <SdlTimer::now() const>
   1400018ee:	48 39 d0             	cmp    rax,rdx
   1400018f1:	0f 85 f7 05 00 00    	jne    140001eee <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x66e>
   1400018f7:	e8 24 1d 00 00       	call   140003620 <SDL_GetPerformanceCounter>
   1400018fc:	48 85 c0             	test   rax,rax
   1400018ff:	0f 88 ff 03 00 00    	js     140001d04 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x484>
   140001905:	66 0f ef f6          	pxor   xmm6,xmm6
   140001909:	f2 48 0f 2a f0       	cvtsi2sd xmm6,rax
   14000190e:	e8 05 1d 00 00       	call   140003618 <SDL_GetPerformanceFrequency>
   140001913:	48 85 c0             	test   rax,rax
   140001916:	0f 88 13 04 00 00    	js     140001d2f <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x4af>
   14000191c:	66 0f ef c9          	pxor   xmm1,xmm1
   140001920:	f2 48 0f 2a c8       	cvtsi2sd xmm1,rax
   140001925:	f2 0f 5e f1          	divsd  xmm6,xmm1
   140001929:	66 0f 28 c6          	movapd xmm0,xmm6
   14000192d:	f3 41 0f 10 7f 34    	movss  xmm7,DWORD PTR [r15+0x34]
   140001933:	66 0f 28 f0          	movapd xmm6,xmm0
   140001937:	f2 41 0f 5c 77 60    	subsd  xmm6,QWORD PTR [r15+0x60]
   14000193d:	f3 0f 10 2d eb 57 00 	movss  xmm5,DWORD PTR [rip+0x57eb]        # 140007130 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x30>
   140001944:	00 
   140001945:	80 3b 00             	cmp    BYTE PTR [rbx],0x0
   140001948:	f3 41 0f 10 5f 38    	movss  xmm3,DWORD PTR [r15+0x38]
   14000194e:	f2 41 0f 11 47 60    	movsd  QWORD PTR [r15+0x60],xmm0
   140001954:	44 0f 28 c7          	movaps xmm8,xmm7
   140001958:	f3 41 0f 10 57 30    	movss  xmm2,DWORD PTR [r15+0x30]
   14000195e:	0f b6 4b 01          	movzx  ecx,BYTE PTR [rbx+0x1]
   140001962:	0f b6 53 02          	movzx  edx,BYTE PTR [rbx+0x2]
   140001966:	0f b6 43 03          	movzx  eax,BYTE PTR [rbx+0x3]
   14000196a:	44 0f 57 c5          	xorps  xmm8,xmm5
   14000196e:	f2 0f 5a f6          	cvtsd2ss xmm6,xmm6
   140001972:	f3 45 0f 10 4f 28    	movss  xmm9,DWORD PTR [r15+0x28]
   140001978:	f3 41 0f 10 67 2c    	movss  xmm4,DWORD PTR [r15+0x2c]
   14000197e:	0f 84 f6 03 00 00    	je     140001d7a <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x4fa>
   140001984:	0f 28 cb             	movaps xmm1,xmm3
   140001987:	0f 28 c3             	movaps xmm0,xmm3
   14000198a:	f3 0f 59 ca          	mulss  xmm1,xmm2
   14000198e:	f3 0f 59 c7          	mulss  xmm0,xmm7
   140001992:	f3 0f 59 ce          	mulss  xmm1,xmm6
   140001996:	f3 0f 59 c6          	mulss  xmm0,xmm6
   14000199a:	f3 41 0f 58 c9       	addss  xmm1,xmm9
   14000199f:	f3 0f 58 c4          	addss  xmm0,xmm4
   1400019a3:	84 c9                	test   cl,cl
   1400019a5:	74 26                	je     1400019cd <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x14d>
   1400019a7:	44 0f 28 d3          	movaps xmm10,xmm3
   1400019ab:	f3 44 0f 59 d2       	mulss  xmm10,xmm2
   1400019b0:	f3 44 0f 59 d6       	mulss  xmm10,xmm6
   1400019b5:	f3 41 0f 5c ca       	subss  xmm1,xmm10
   1400019ba:	44 0f 28 d3          	movaps xmm10,xmm3
   1400019be:	f3 44 0f 59 d7       	mulss  xmm10,xmm7
   1400019c3:	f3 44 0f 59 d6       	mulss  xmm10,xmm6
   1400019c8:	f3 41 0f 5c c2       	subss  xmm0,xmm10
   1400019cd:	84 d2                	test   dl,dl
   1400019cf:	74 26                	je     1400019f7 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x177>
   1400019d1:	44 0f 28 d3          	movaps xmm10,xmm3
   1400019d5:	f3 45 0f 59 d0       	mulss  xmm10,xmm8
   1400019da:	f3 44 0f 59 d6       	mulss  xmm10,xmm6
   1400019df:	f3 41 0f 5c ca       	subss  xmm1,xmm10
   1400019e4:	44 0f 28 d3          	movaps xmm10,xmm3
   1400019e8:	f3 44 0f 59 d2       	mulss  xmm10,xmm2
   1400019ed:	f3 44 0f 59 d6       	mulss  xmm10,xmm6
   1400019f2:	f3 41 0f 5c c2       	subss  xmm0,xmm10
   1400019f7:	84 c0                	test   al,al
   1400019f9:	74 1b                	je     140001a16 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x196>
   1400019fb:	f3 44 0f 59 c3       	mulss  xmm8,xmm3
   140001a00:	f3 0f 59 da          	mulss  xmm3,xmm2
   140001a04:	f3 44 0f 59 c6       	mulss  xmm8,xmm6
   140001a09:	f3 0f 59 de          	mulss  xmm3,xmm6
   140001a0d:	f3 41 0f 58 c8       	addss  xmm1,xmm8
   140001a12:	f3 0f 58 c3          	addss  xmm0,xmm3
   140001a16:	f3 41 0f 10 5f 08    	movss  xmm3,DWORD PTR [r15+0x8]
   140001a1c:	41 8b 7f 04          	mov    edi,DWORD PTR [r15+0x4]
   140001a20:	f3 0f 5e e3          	divss  xmm4,xmm3
   140001a24:	f3 0f 2c d4          	cvttss2si edx,xmm4
   140001a28:	0f 28 e1             	movaps xmm4,xmm1
   140001a2b:	f3 0f 5e e3          	divss  xmm4,xmm3
   140001a2f:	41 89 d2             	mov    r10d,edx
   140001a32:	f3 0f 2c c4          	cvttss2si eax,xmm4
   140001a36:	0f 28 e0             	movaps xmm4,xmm0
   140001a39:	f3 0f 5e e3          	divss  xmm4,xmm3
   140001a3d:	41 09 c2             	or     r10d,eax
   140001a40:	f3 0f 2c cc          	cvttss2si ecx,xmm4
   140001a44:	78 12                	js     140001a58 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x1d8>
   140001a46:	41 3b 07             	cmp    eax,DWORD PTR [r15]
   140001a49:	7d 0d                	jge    140001a58 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x1d8>
   140001a4b:	39 fa                	cmp    edx,edi
   140001a4d:	0f 8c 2d 04 00 00    	jl     140001e80 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x600>
   140001a53:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140001a58:	f3 44 0f 5e cb       	divss  xmm9,xmm3
   140001a5d:	f3 41 0f 2c c1       	cvttss2si eax,xmm9
   140001a62:	89 c2                	mov    edx,eax
   140001a64:	09 ca                	or     edx,ecx
   140001a66:	78 10                	js     140001a78 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x1f8>
   140001a68:	41 3b 07             	cmp    eax,DWORD PTR [r15]
   140001a6b:	0f 8c 45 04 00 00    	jl     140001eb6 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x636>
   140001a71:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001a78:	80 7b 05 00          	cmp    BYTE PTR [rbx+0x5],0x0
   140001a7c:	f3 45 0f 10 4f 3c    	movss  xmm9,DWORD PTR [r15+0x3c]
   140001a82:	0f b6 6b 06          	movzx  ebp,BYTE PTR [rbx+0x6]
   140001a86:	0f 85 77 03 00 00    	jne    140001e03 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x583>
   140001a8c:	40 84 ed             	test   bpl,bpl
   140001a8f:	0f 85 f1 02 00 00    	jne    140001d86 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x506>
   140001a95:	48 8d 2d 74 25 00 00 	lea    rbp,[rip+0x2574]        # 140004010 <SdlRenderer::setDrawColor(int, int, int, int)>
   140001a9c:	85 ff                	test   edi,edi
   140001a9e:	0f 8e 0c 01 00 00    	jle    140001bb0 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x330>
   140001aa4:	41 8b 07             	mov    eax,DWORD PTR [r15]
   140001aa7:	4c 8d 25 b2 25 00 00 	lea    r12,[rip+0x25b2]        # 140004060 <SdlRenderer::drawRect(float, float, float, float)>
   140001aae:	4c 8d 6c 24 50       	lea    r13,[rsp+0x50]
   140001ab3:	48 c7 44 24 38 00 00 	mov    QWORD PTR [rsp+0x38],0x0
   140001aba:	00 00 
   140001abc:	8b 7c 24 38          	mov    edi,DWORD PTR [rsp+0x38]
   140001ac0:	89 7c 24 34          	mov    DWORD PTR [rsp+0x34],edi
   140001ac4:	85 c0                	test   eax,eax
   140001ac6:	0f 8e e4 00 00 00    	jle    140001bb0 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x330>
   140001acc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001ad0:	66 0f ef f6          	pxor   xmm6,xmm6
   140001ad4:	48 8b 44 24 38       	mov    rax,QWORD PTR [rsp+0x38]
   140001ad9:	31 db                	xor    ebx,ebx
   140001adb:	f3 0f 2a 74 24 34    	cvtsi2ss xmm6,DWORD PTR [rsp+0x34]
   140001ae1:	48 8d 3c 40          	lea    rdi,[rax+rax*2]
   140001ae5:	48 c1 e7 03          	shl    rdi,0x3
   140001ae9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140001af0:	49 8b 57 10          	mov    rdx,QWORD PTR [r15+0x10]
   140001af4:	48 8d 04 5b          	lea    rax,[rbx+rbx*2]
   140001af8:	41 89 de             	mov    r14d,ebx
   140001afb:	48 8b 14 3a          	mov    rdx,QWORD PTR [rdx+rdi*1]
   140001aff:	48 8d 14 82          	lea    rdx,[rdx+rax*4]
   140001b03:	48 8b 06             	mov    rax,QWORD PTR [rsi]
   140001b06:	0f b6 4a 04          	movzx  ecx,BYTE PTR [rdx+0x4]
   140001b0a:	44 0f b6 4a 03       	movzx  r9d,BYTE PTR [rdx+0x3]
   140001b0f:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   140001b13:	44 0f b6 42 02       	movzx  r8d,BYTE PTR [rdx+0x2]
   140001b18:	0f b6 52 01          	movzx  edx,BYTE PTR [rdx+0x1]
   140001b1c:	89 4c 24 20          	mov    DWORD PTR [rsp+0x20],ecx
   140001b20:	48 39 e8             	cmp    rax,rbp
   140001b23:	0f 85 47 02 00 00    	jne    140001d70 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x4f0>
   140001b29:	48 8b 4e 08          	mov    rcx,QWORD PTR [rsi+0x8]
   140001b2d:	e8 9e 1a 00 00       	call   1400035d0 <SDL_SetRenderDrawColor>
   140001b32:	66 0f ef c9          	pxor   xmm1,xmm1
   140001b36:	f3 41 0f 10 5f 08    	movss  xmm3,DWORD PTR [r15+0x8]
   140001b3c:	0f 28 d6             	movaps xmm2,xmm6
   140001b3f:	48 8b 06             	mov    rax,QWORD PTR [rsi]
   140001b42:	f3 41 0f 2a ce       	cvtsi2ss xmm1,r14d
   140001b47:	f3 0f 59 d3          	mulss  xmm2,xmm3
   140001b4b:	0f 28 e3             	movaps xmm4,xmm3
   140001b4e:	48 8b 40 28          	mov    rax,QWORD PTR [rax+0x28]
   140001b52:	0f 14 e3             	unpcklps xmm4,xmm3
   140001b55:	f3 0f 59 cb          	mulss  xmm1,xmm3
   140001b59:	0f 28 c1             	movaps xmm0,xmm1
   140001b5c:	0f 14 c2             	unpcklps xmm0,xmm2
   140001b5f:	0f 16 c4             	movlhps xmm0,xmm4
   140001b62:	4c 39 e0             	cmp    rax,r12
   140001b65:	0f 85 e5 01 00 00    	jne    140001d50 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x4d0>
   140001b6b:	48 8b 4e 08          	mov    rcx,QWORD PTR [rsi+0x8]
   140001b6f:	4c 89 ea             	mov    rdx,r13
   140001b72:	0f 29 44 24 50       	movaps XMMWORD PTR [rsp+0x50],xmm0
   140001b77:	48 83 c3 01          	add    rbx,0x1
   140001b7b:	e8 70 1a 00 00       	call   1400035f0 <SDL_RenderFillRect>
   140001b80:	41 8b 07             	mov    eax,DWORD PTR [r15]
   140001b83:	39 d8                	cmp    eax,ebx
   140001b85:	0f 8f 65 ff ff ff    	jg     140001af0 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x270>
   140001b8b:	44 8b 74 24 34       	mov    r14d,DWORD PTR [rsp+0x34]
   140001b90:	41 83 c6 01          	add    r14d,0x1
   140001b94:	45 3b 77 04          	cmp    r14d,DWORD PTR [r15+0x4]
   140001b98:	7d 16                	jge    140001bb0 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x330>
   140001b9a:	48 83 44 24 38 01    	add    QWORD PTR [rsp+0x38],0x1
   140001ba0:	8b 7c 24 38          	mov    edi,DWORD PTR [rsp+0x38]
   140001ba4:	89 7c 24 34          	mov    DWORD PTR [rsp+0x34],edi
   140001ba8:	85 c0                	test   eax,eax
   140001baa:	0f 8f 20 ff ff ff    	jg     140001ad0 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x250>
   140001bb0:	49 8d 4f 40          	lea    rcx,[r15+0x40]
   140001bb4:	4d 89 f9             	mov    r9,r15
   140001bb7:	4d 8d 47 28          	lea    r8,[r15+0x28]
   140001bbb:	48 89 f2             	mov    rdx,rsi
   140001bbe:	e8 9d 2c 00 00       	call   140004860 <Camera::render(Renderer*, Player const&, Map const&) const>
   140001bc3:	48 8b 06             	mov    rax,QWORD PTR [rsi]
   140001bc6:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   140001bca:	48 39 e8             	cmp    rax,rbp
   140001bcd:	0f 85 8b 03 00 00    	jne    140001f5e <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x6de>
   140001bd3:	48 8b 4e 08          	mov    rcx,QWORD PTR [rsi+0x8]
   140001bd7:	45 31 c9             	xor    r9d,r9d
   140001bda:	45 31 c0             	xor    r8d,r8d
   140001bdd:	ba ff 00 00 00       	mov    edx,0xff
   140001be2:	c7 44 24 20 ff 00 00 	mov    DWORD PTR [rsp+0x20],0xff
   140001be9:	00 
   140001bea:	e8 e1 19 00 00       	call   1400035d0 <SDL_SetRenderDrawColor>
   140001bef:	48 8b 06             	mov    rax,QWORD PTR [rsi]
   140001bf2:	48 8d 15 d7 22 00 00 	lea    rdx,[rip+0x22d7]        # 140003ed0 <SdlRenderer::fillCircle(float, float, float)>
   140001bf9:	f3 45 0f 10 67 2c    	movss  xmm12,DWORD PTR [r15+0x2c]
   140001bff:	f3 45 0f 10 5f 28    	movss  xmm11,DWORD PTR [r15+0x28]
   140001c05:	48 8b 40 38          	mov    rax,QWORD PTR [rax+0x38]
   140001c09:	48 39 d0             	cmp    rax,rdx
   140001c0c:	0f 85 e3 02 00 00    	jne    140001ef5 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x675>
   140001c12:	f3 44 0f 10 2d 4d 55 	movss  xmm13,DWORD PTR [rip+0x554d]        # 140007168 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x68>
   140001c19:	00 00 
   140001c1b:	f3 0f 10 3d d5 55 00 	movss  xmm7,DWORD PTR [rip+0x55d5]        # 1400071f8 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0xf8>
   140001c22:	00 
   140001c23:	bf 29 00 00 00       	mov    edi,0x29
   140001c28:	f3 44 0f 10 0d 3b 55 	movss  xmm9,DWORD PTR [rip+0x553b]        # 14000716c <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x6c>
   140001c2f:	00 00 
   140001c31:	45 0f 28 d5          	movaps xmm10,xmm13
   140001c35:	0f 1f 00             	nop    DWORD PTR [rax]
   140001c38:	45 0f 28 c2          	movaps xmm8,xmm10
   140001c3c:	bb 29 00 00 00       	mov    ebx,0x29
   140001c41:	41 0f 28 f5          	movaps xmm6,xmm13
   140001c45:	f3 45 0f 59 c2       	mulss  xmm8,xmm10
   140001c4a:	eb 0d                	jmp    140001c59 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x3d9>
   140001c4c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140001c50:	f3 0f 58 f7          	addss  xmm6,xmm7
   140001c54:	83 eb 01             	sub    ebx,0x1
   140001c57:	74 4d                	je     140001ca6 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x426>
   140001c59:	0f 28 c6             	movaps xmm0,xmm6
   140001c5c:	f3 0f 59 c6          	mulss  xmm0,xmm6
   140001c60:	f3 41 0f 58 c0       	addss  xmm0,xmm8
   140001c65:	44 0f 2f c8          	comiss xmm9,xmm0
   140001c69:	72 e5                	jb     140001c50 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x3d0>
   140001c6b:	41 0f 28 c4          	movaps xmm0,xmm12
   140001c6f:	66 0f ef d2          	pxor   xmm2,xmm2
   140001c73:	66 0f ef c9          	pxor   xmm1,xmm1
   140001c77:	48 8b 4e 08          	mov    rcx,QWORD PTR [rsi+0x8]
   140001c7b:	f3 41 0f 58 c2       	addss  xmm0,xmm10
   140001c80:	f3 0f 2c d0          	cvttss2si edx,xmm0
   140001c84:	41 0f 28 c3          	movaps xmm0,xmm11
   140001c88:	f3 0f 58 c6          	addss  xmm0,xmm6
   140001c8c:	f3 0f 2c c0          	cvttss2si eax,xmm0
   140001c90:	f3 0f 2a d2          	cvtsi2ss xmm2,edx
   140001c94:	f3 0f 2a c8          	cvtsi2ss xmm1,eax
   140001c98:	e8 43 19 00 00       	call   1400035e0 <SDL_RenderPoint>
   140001c9d:	f3 0f 58 f7          	addss  xmm6,xmm7
   140001ca1:	83 eb 01             	sub    ebx,0x1
   140001ca4:	75 b3                	jne    140001c59 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x3d9>
   140001ca6:	f3 44 0f 58 d7       	addss  xmm10,xmm7
   140001cab:	83 ef 01             	sub    edi,0x1
   140001cae:	75 88                	jne    140001c38 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x3b8>
   140001cb0:	0f 28 74 24 60       	movaps xmm6,XMMWORD PTR [rsp+0x60]
   140001cb5:	0f 28 7c 24 70       	movaps xmm7,XMMWORD PTR [rsp+0x70]
   140001cba:	44 0f 28 84 24 80 00 	movaps xmm8,XMMWORD PTR [rsp+0x80]
   140001cc1:	00 00 
   140001cc3:	44 0f 28 8c 24 90 00 	movaps xmm9,XMMWORD PTR [rsp+0x90]
   140001cca:	00 00 
   140001ccc:	44 0f 28 94 24 a0 00 	movaps xmm10,XMMWORD PTR [rsp+0xa0]
   140001cd3:	00 00 
   140001cd5:	44 0f 28 9c 24 b0 00 	movaps xmm11,XMMWORD PTR [rsp+0xb0]
   140001cdc:	00 00 
   140001cde:	44 0f 28 a4 24 c0 00 	movaps xmm12,XMMWORD PTR [rsp+0xc0]
   140001ce5:	00 00 
   140001ce7:	44 0f 28 ac 24 d0 00 	movaps xmm13,XMMWORD PTR [rsp+0xd0]
   140001cee:	00 00 
   140001cf0:	48 81 c4 e8 00 00 00 	add    rsp,0xe8
   140001cf7:	5b                   	pop    rbx
   140001cf8:	5e                   	pop    rsi
   140001cf9:	5f                   	pop    rdi
   140001cfa:	5d                   	pop    rbp
   140001cfb:	41 5c                	pop    r12
   140001cfd:	41 5d                	pop    r13
   140001cff:	41 5e                	pop    r14
   140001d01:	41 5f                	pop    r15
   140001d03:	c3                   	ret
   140001d04:	48 89 c2             	mov    rdx,rax
   140001d07:	83 e0 01             	and    eax,0x1
   140001d0a:	66 0f ef c0          	pxor   xmm0,xmm0
   140001d0e:	48 d1 ea             	shr    rdx,1
   140001d11:	48 09 c2             	or     rdx,rax
   140001d14:	f2 48 0f 2a c2       	cvtsi2sd xmm0,rdx
   140001d19:	66 0f 28 f0          	movapd xmm6,xmm0
   140001d1d:	f2 0f 58 f0          	addsd  xmm6,xmm0
   140001d21:	e8 f2 18 00 00       	call   140003618 <SDL_GetPerformanceFrequency>
   140001d26:	48 85 c0             	test   rax,rax
   140001d29:	0f 89 ed fb ff ff    	jns    14000191c <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x9c>
   140001d2f:	48 89 c2             	mov    rdx,rax
   140001d32:	83 e0 01             	and    eax,0x1
   140001d35:	66 0f ef c9          	pxor   xmm1,xmm1
   140001d39:	48 d1 ea             	shr    rdx,1
   140001d3c:	48 09 c2             	or     rdx,rax
   140001d3f:	f2 48 0f 2a ca       	cvtsi2sd xmm1,rdx
   140001d44:	f2 0f 58 c9          	addsd  xmm1,xmm1
   140001d48:	e9 d8 fb ff ff       	jmp    140001925 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0xa5>
   140001d4d:	0f 1f 00             	nop    DWORD PTR [rax]
   140001d50:	f3 0f 11 5c 24 20    	movss  DWORD PTR [rsp+0x20],xmm3
   140001d56:	48 89 f1             	mov    rcx,rsi
   140001d59:	48 83 c3 01          	add    rbx,0x1
   140001d5d:	ff d0                	call   rax
   140001d5f:	41 8b 07             	mov    eax,DWORD PTR [r15]
   140001d62:	39 d8                	cmp    eax,ebx
   140001d64:	0f 8f 86 fd ff ff    	jg     140001af0 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x270>
   140001d6a:	e9 1c fe ff ff       	jmp    140001b8b <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x30b>
   140001d6f:	90                   	nop
   140001d70:	48 89 f1             	mov    rcx,rsi
   140001d73:	ff d0                	call   rax
   140001d75:	e9 b8 fd ff ff       	jmp    140001b32 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x2b2>
   140001d7a:	0f 28 c4             	movaps xmm0,xmm4
   140001d7d:	41 0f 28 c9          	movaps xmm1,xmm9
   140001d81:	e9 1d fc ff ff       	jmp    1400019a3 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x123>
   140001d86:	f3 41 0f 59 f1       	mulss  xmm6,xmm9
   140001d8b:	66 45 0f ef c0       	pxor   xmm8,xmm8
   140001d90:	48 8d 54 24 48       	lea    rdx,[rsp+0x48]
   140001d95:	66 0f ef c0          	pxor   xmm0,xmm0
   140001d99:	4c 8d 44 24 40       	lea    r8,[rsp+0x40]
   140001d9e:	f3 44 0f 5a c2       	cvtss2sd xmm8,xmm2
   140001da3:	f3 0f 5a c6          	cvtss2sd xmm0,xmm6
   140001da7:	e8 74 19 00 00       	call   140003720 <sincos>
   140001dac:	f2 0f 10 64 24 48    	movsd  xmm4,QWORD PTR [rsp+0x48]
   140001db2:	f2 0f 10 4c 24 40    	movsd  xmm1,QWORD PTR [rsp+0x40]
   140001db8:	66 0f ef c0          	pxor   xmm0,xmm0
   140001dbc:	66 41 0f 28 d0       	movapd xmm2,xmm8
   140001dc1:	66 0f 28 dc          	movapd xmm3,xmm4
   140001dc5:	f3 0f 5a c7          	cvtss2sd xmm0,xmm7
   140001dc9:	66 0f 14 c0          	unpcklpd xmm0,xmm0
   140001dcd:	66 0f 14 d2          	unpcklpd xmm2,xmm2
   140001dd1:	66 0f 14 d9          	unpcklpd xmm3,xmm1
   140001dd5:	66 0f 59 d8          	mulpd  xmm3,xmm0
   140001dd9:	66 0f 28 c1          	movapd xmm0,xmm1
   140001ddd:	66 0f 14 c4          	unpcklpd xmm0,xmm4
   140001de1:	66 0f 59 c2          	mulpd  xmm0,xmm2
   140001de5:	66 0f 28 c8          	movapd xmm1,xmm0
   140001de9:	66 0f 58 c3          	addpd  xmm0,xmm3
   140001ded:	66 0f 5c cb          	subpd  xmm1,xmm3
   140001df1:	f2 0f 10 c1          	movsd  xmm0,xmm1
   140001df5:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
   140001df9:	41 0f 13 47 30       	movlps QWORD PTR [r15+0x30],xmm0
   140001dfe:	e9 92 fc ff ff       	jmp    140001a95 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x215>
   140001e03:	41 0f 57 e9          	xorps  xmm5,xmm9
   140001e07:	66 45 0f ef c0       	pxor   xmm8,xmm8
   140001e0c:	48 8d 54 24 48       	lea    rdx,[rsp+0x48]
   140001e11:	0f 28 c5             	movaps xmm0,xmm5
   140001e14:	4c 8d 44 24 40       	lea    r8,[rsp+0x40]
   140001e19:	f3 44 0f 5a c2       	cvtss2sd xmm8,xmm2
   140001e1e:	f3 0f 59 c6          	mulss  xmm0,xmm6
   140001e22:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   140001e26:	e8 f5 18 00 00       	call   140003720 <sincos>
   140001e2b:	f2 0f 10 4c 24 40    	movsd  xmm1,QWORD PTR [rsp+0x40]
   140001e31:	f2 0f 10 5c 24 48    	movsd  xmm3,QWORD PTR [rsp+0x48]
   140001e37:	66 0f ef c0          	pxor   xmm0,xmm0
   140001e3b:	66 41 0f 28 d0       	movapd xmm2,xmm8
   140001e40:	f3 0f 5a c7          	cvtss2sd xmm0,xmm7
   140001e44:	66 0f 28 e0          	movapd xmm4,xmm0
   140001e48:	66 0f ef ff          	pxor   xmm7,xmm7
   140001e4c:	f2 0f 59 d1          	mulsd  xmm2,xmm1
   140001e50:	f2 0f 59 e3          	mulsd  xmm4,xmm3
   140001e54:	f2 44 0f 59 c3       	mulsd  xmm8,xmm3
   140001e59:	f2 0f 59 c8          	mulsd  xmm1,xmm0
   140001e5d:	f2 0f 5c d4          	subsd  xmm2,xmm4
   140001e61:	f2 44 0f 58 c1       	addsd  xmm8,xmm1
   140001e66:	f2 0f 5a d2          	cvtsd2ss xmm2,xmm2
   140001e6a:	f3 41 0f 11 57 30    	movss  DWORD PTR [r15+0x30],xmm2
   140001e70:	f2 41 0f 5a f8       	cvtsd2ss xmm7,xmm8
   140001e75:	f3 41 0f 11 7f 34    	movss  DWORD PTR [r15+0x34],xmm7
   140001e7b:	e9 0c fc ff ff       	jmp    140001a8c <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x20c>
   140001e80:	48 63 d2             	movsxd rdx,edx
   140001e83:	4d 8b 4f 10          	mov    r9,QWORD PTR [r15+0x10]
   140001e87:	4c 8d 04 52          	lea    r8,[rdx+rdx*2]
   140001e8b:	48 63 d0             	movsxd rdx,eax
   140001e8e:	4f 8d 04 c1          	lea    r8,[r9+r8*8]
   140001e92:	48 8d 14 52          	lea    rdx,[rdx+rdx*2]
   140001e96:	4d 8b 10             	mov    r10,QWORD PTR [r8]
   140001e99:	49 8d 14 92          	lea    rdx,[r10+rdx*4]
   140001e9d:	80 3a 00             	cmp    BYTE PTR [rdx],0x0
   140001ea0:	0f 85 b2 fb ff ff    	jne    140001a58 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x1d8>
   140001ea6:	89 c2                	mov    edx,eax
   140001ea8:	f3 41 0f 11 4f 28    	movss  DWORD PTR [r15+0x28],xmm1
   140001eae:	09 ca                	or     edx,ecx
   140001eb0:	0f 88 c2 fb ff ff    	js     140001a78 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x1f8>
   140001eb6:	39 cf                	cmp    edi,ecx
   140001eb8:	0f 8e ba fb ff ff    	jle    140001a78 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x1f8>
   140001ebe:	48 63 c9             	movsxd rcx,ecx
   140001ec1:	48 98                	cdqe
   140001ec3:	48 8d 14 49          	lea    rdx,[rcx+rcx*2]
   140001ec7:	49 8b 4f 10          	mov    rcx,QWORD PTR [r15+0x10]
   140001ecb:	48 8d 04 40          	lea    rax,[rax+rax*2]
   140001ecf:	48 8d 14 d1          	lea    rdx,[rcx+rdx*8]
   140001ed3:	4c 8b 02             	mov    r8,QWORD PTR [rdx]
   140001ed6:	49 8d 04 80          	lea    rax,[r8+rax*4]
   140001eda:	80 38 00             	cmp    BYTE PTR [rax],0x0
   140001edd:	0f 85 95 fb ff ff    	jne    140001a78 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x1f8>
   140001ee3:	f3 41 0f 11 47 2c    	movss  DWORD PTR [r15+0x2c],xmm0
   140001ee9:	e9 8a fb ff ff       	jmp    140001a78 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x1f8>
   140001eee:	ff d0                	call   rax
   140001ef0:	e9 38 fa ff ff       	jmp    14000192d <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0xad>
   140001ef5:	41 0f 28 d4          	movaps xmm2,xmm12
   140001ef9:	41 0f 28 cb          	movaps xmm1,xmm11
   140001efd:	0f 28 74 24 60       	movaps xmm6,XMMWORD PTR [rsp+0x60]
   140001f02:	48 89 f1             	mov    rcx,rsi
   140001f05:	f3 0f 10 1d 63 52 00 	movss  xmm3,DWORD PTR [rip+0x5263]        # 140007170 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x70>
   140001f0c:	00 
   140001f0d:	0f 28 7c 24 70       	movaps xmm7,XMMWORD PTR [rsp+0x70]
   140001f12:	44 0f 28 84 24 80 00 	movaps xmm8,XMMWORD PTR [rsp+0x80]
   140001f19:	00 00 
   140001f1b:	44 0f 28 8c 24 90 00 	movaps xmm9,XMMWORD PTR [rsp+0x90]
   140001f22:	00 00 
   140001f24:	44 0f 28 94 24 a0 00 	movaps xmm10,XMMWORD PTR [rsp+0xa0]
   140001f2b:	00 00 
   140001f2d:	44 0f 28 9c 24 b0 00 	movaps xmm11,XMMWORD PTR [rsp+0xb0]
   140001f34:	00 00 
   140001f36:	44 0f 28 a4 24 c0 00 	movaps xmm12,XMMWORD PTR [rsp+0xc0]
   140001f3d:	00 00 
   140001f3f:	44 0f 28 ac 24 d0 00 	movaps xmm13,XMMWORD PTR [rsp+0xd0]
   140001f46:	00 00 
   140001f48:	48 81 c4 e8 00 00 00 	add    rsp,0xe8
   140001f4f:	5b                   	pop    rbx
   140001f50:	5e                   	pop    rsi
   140001f51:	5f                   	pop    rdi
   140001f52:	5d                   	pop    rbp
   140001f53:	41 5c                	pop    r12
   140001f55:	41 5d                	pop    r13
   140001f57:	41 5e                	pop    r14
   140001f59:	41 5f                	pop    r15
   140001f5b:	48 ff e0             	rex.W jmp rax
   140001f5e:	45 31 c9             	xor    r9d,r9d
   140001f61:	45 31 c0             	xor    r8d,r8d
   140001f64:	ba ff 00 00 00       	mov    edx,0xff
   140001f69:	48 89 f1             	mov    rcx,rsi
   140001f6c:	c7 44 24 20 ff 00 00 	mov    DWORD PTR [rsp+0x20],0xff
   140001f73:	00 
   140001f74:	ff d0                	call   rax
   140001f76:	e9 74 fc ff ff       	jmp    140001bef <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)+0x36f>
   140001f7b:	90                   	nop
   140001f7c:	90                   	nop
   140001f7d:	90                   	nop
   140001f7e:	90                   	nop
   140001f7f:	90                   	nop

0000000140001f80 <__do_global_dtors>:
   140001f80:	55                   	push   rbp
   140001f81:	48 89 e5             	mov    rbp,rsp
   140001f84:	48 83 ec 20          	sub    rsp,0x20
   140001f88:	eb 1e                	jmp    140001fa8 <__do_global_dtors+0x28>
   140001f8a:	48 8b 05 7f 40 00 00 	mov    rax,QWORD PTR [rip+0x407f]        # 140006010 <p.0>
   140001f91:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140001f94:	ff d0                	call   rax
   140001f96:	48 8b 05 73 40 00 00 	mov    rax,QWORD PTR [rip+0x4073]        # 140006010 <p.0>
   140001f9d:	48 83 c0 08          	add    rax,0x8
   140001fa1:	48 89 05 68 40 00 00 	mov    QWORD PTR [rip+0x4068],rax        # 140006010 <p.0>
   140001fa8:	48 8b 05 61 40 00 00 	mov    rax,QWORD PTR [rip+0x4061]        # 140006010 <p.0>
   140001faf:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140001fb2:	48 85 c0             	test   rax,rax
   140001fb5:	75 d3                	jne    140001f8a <__do_global_dtors+0xa>
   140001fb7:	90                   	nop
   140001fb8:	90                   	nop
   140001fb9:	48 83 c4 20          	add    rsp,0x20
   140001fbd:	5d                   	pop    rbp
   140001fbe:	c3                   	ret

0000000140001fbf <__do_global_ctors>:
   140001fbf:	55                   	push   rbp
   140001fc0:	48 89 e5             	mov    rbp,rsp
   140001fc3:	48 83 ec 30          	sub    rsp,0x30
   140001fc7:	48 8b 05 d2 55 00 00 	mov    rax,QWORD PTR [rip+0x55d2]        # 1400075a0 <.refptr.__CTOR_LIST__>
   140001fce:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140001fd1:	89 45 fc             	mov    DWORD PTR [rbp-0x4],eax
   140001fd4:	83 7d fc ff          	cmp    DWORD PTR [rbp-0x4],0xffffffff
   140001fd8:	75 25                	jne    140001fff <__do_global_ctors+0x40>
   140001fda:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [rbp-0x4],0x0
   140001fe1:	eb 04                	jmp    140001fe7 <__do_global_ctors+0x28>
   140001fe3:	83 45 fc 01          	add    DWORD PTR [rbp-0x4],0x1
   140001fe7:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140001fea:	8d 50 01             	lea    edx,[rax+0x1]
   140001fed:	48 8b 05 ac 55 00 00 	mov    rax,QWORD PTR [rip+0x55ac]        # 1400075a0 <.refptr.__CTOR_LIST__>
   140001ff4:	89 d2                	mov    edx,edx
   140001ff6:	48 8b 04 d0          	mov    rax,QWORD PTR [rax+rdx*8]
   140001ffa:	48 85 c0             	test   rax,rax
   140001ffd:	75 e4                	jne    140001fe3 <__do_global_ctors+0x24>
   140001fff:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140002002:	89 45 f8             	mov    DWORD PTR [rbp-0x8],eax
   140002005:	eb 14                	jmp    14000201b <__do_global_ctors+0x5c>
   140002007:	48 8b 05 92 55 00 00 	mov    rax,QWORD PTR [rip+0x5592]        # 1400075a0 <.refptr.__CTOR_LIST__>
   14000200e:	8b 55 f8             	mov    edx,DWORD PTR [rbp-0x8]
   140002011:	48 8b 04 d0          	mov    rax,QWORD PTR [rax+rdx*8]
   140002015:	ff d0                	call   rax
   140002017:	83 6d f8 01          	sub    DWORD PTR [rbp-0x8],0x1
   14000201b:	83 7d f8 00          	cmp    DWORD PTR [rbp-0x8],0x0
   14000201f:	75 e6                	jne    140002007 <__do_global_ctors+0x48>
   140002021:	48 8d 05 58 ff ff ff 	lea    rax,[rip+0xffffffffffffff58]        # 140001f80 <__do_global_dtors>
   140002028:	48 89 c1             	mov    rcx,rax
   14000202b:	e8 53 f5 ff ff       	call   140001583 <atexit>
   140002030:	90                   	nop
   140002031:	48 83 c4 30          	add    rsp,0x30
   140002035:	5d                   	pop    rbp
   140002036:	c3                   	ret

0000000140002037 <__main>:
   140002037:	55                   	push   rbp
   140002038:	48 89 e5             	mov    rbp,rsp
   14000203b:	48 83 ec 20          	sub    rsp,0x20
   14000203f:	8b 05 5b a0 00 00    	mov    eax,DWORD PTR [rip+0xa05b]        # 14000c0a0 <initialized>
   140002045:	85 c0                	test   eax,eax
   140002047:	75 0f                	jne    140002058 <__main+0x21>
   140002049:	c7 05 4d a0 00 00 01 	mov    DWORD PTR [rip+0xa04d],0x1        # 14000c0a0 <initialized>
   140002050:	00 00 00 
   140002053:	e8 67 ff ff ff       	call   140001fbf <__do_global_ctors>
   140002058:	90                   	nop
   140002059:	48 83 c4 20          	add    rsp,0x20
   14000205d:	5d                   	pop    rbp
   14000205e:	c3                   	ret
   14000205f:	90                   	nop

0000000140002060 <_setargv>:
   140002060:	55                   	push   rbp
   140002061:	48 89 e5             	mov    rbp,rsp
   140002064:	b8 00 00 00 00       	mov    eax,0x0
   140002069:	5d                   	pop    rbp
   14000206a:	c3                   	ret
   14000206b:	90                   	nop
   14000206c:	90                   	nop
   14000206d:	90                   	nop
   14000206e:	90                   	nop
   14000206f:	90                   	nop

0000000140002070 <__dyn_tls_init>:
   140002070:	55                   	push   rbp
   140002071:	48 89 e5             	mov    rbp,rsp
   140002074:	48 83 ec 30          	sub    rsp,0x30
   140002078:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   14000207c:	89 55 18             	mov    DWORD PTR [rbp+0x18],edx
   14000207f:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   140002083:	48 8b 05 e6 54 00 00 	mov    rax,QWORD PTR [rip+0x54e6]        # 140007570 <.refptr._CRT_MT>
   14000208a:	8b 00                	mov    eax,DWORD PTR [rax]
   14000208c:	83 f8 02             	cmp    eax,0x2
   14000208f:	74 0d                	je     14000209e <__dyn_tls_init+0x2e>
   140002091:	48 8b 05 d8 54 00 00 	mov    rax,QWORD PTR [rip+0x54d8]        # 140007570 <.refptr._CRT_MT>
   140002098:	c7 00 02 00 00 00    	mov    DWORD PTR [rax],0x2
   14000209e:	83 7d 18 02          	cmp    DWORD PTR [rbp+0x18],0x2
   1400020a2:	74 23                	je     1400020c7 <__dyn_tls_init+0x57>
   1400020a4:	83 7d 18 01          	cmp    DWORD PTR [rbp+0x18],0x1
   1400020a8:	75 16                	jne    1400020c0 <__dyn_tls_init+0x50>
   1400020aa:	48 8b 4d 20          	mov    rcx,QWORD PTR [rbp+0x20]
   1400020ae:	8b 55 18             	mov    edx,DWORD PTR [rbp+0x18]
   1400020b1:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   1400020b5:	49 89 c8             	mov    r8,rcx
   1400020b8:	48 89 c1             	mov    rcx,rax
   1400020bb:	e8 61 0f 00 00       	call   140003021 <__mingw_TLScallback>
   1400020c0:	b8 01 00 00 00       	mov    eax,0x1
   1400020c5:	eb 46                	jmp    14000210d <__dyn_tls_init+0x9d>
   1400020c7:	48 8d 05 82 bf 00 00 	lea    rax,[rip+0xbf82]        # 14000e050 <___crt_xp_end__>
   1400020ce:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400020d2:	48 83 45 f8 08       	add    QWORD PTR [rbp-0x8],0x8
   1400020d7:	eb 22                	jmp    1400020fb <__dyn_tls_init+0x8b>
   1400020d9:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400020dd:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   1400020e1:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   1400020e5:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1400020e8:	48 85 c0             	test   rax,rax
   1400020eb:	74 09                	je     1400020f6 <__dyn_tls_init+0x86>
   1400020ed:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   1400020f1:	48 8b 00             	mov    rax,QWORD PTR [rax]
   1400020f4:	ff d0                	call   rax
   1400020f6:	48 83 45 f8 08       	add    QWORD PTR [rbp-0x8],0x8
   1400020fb:	48 8d 05 56 bf 00 00 	lea    rax,[rip+0xbf56]        # 14000e058 <__xd_z>
   140002102:	48 39 45 f8          	cmp    QWORD PTR [rbp-0x8],rax
   140002106:	75 d1                	jne    1400020d9 <__dyn_tls_init+0x69>
   140002108:	b8 01 00 00 00       	mov    eax,0x1
   14000210d:	48 83 c4 30          	add    rsp,0x30
   140002111:	5d                   	pop    rbp
   140002112:	c3                   	ret

0000000140002113 <__tlregdtor>:
   140002113:	55                   	push   rbp
   140002114:	48 89 e5             	mov    rbp,rsp
   140002117:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   14000211b:	48 83 7d 10 00       	cmp    QWORD PTR [rbp+0x10],0x0
   140002120:	75 07                	jne    140002129 <__tlregdtor+0x16>
   140002122:	b8 00 00 00 00       	mov    eax,0x0
   140002127:	eb 05                	jmp    14000212e <__tlregdtor+0x1b>
   140002129:	b8 00 00 00 00       	mov    eax,0x0
   14000212e:	5d                   	pop    rbp
   14000212f:	c3                   	ret

0000000140002130 <__dyn_tls_dtor>:
   140002130:	55                   	push   rbp
   140002131:	48 89 e5             	mov    rbp,rsp
   140002134:	48 83 ec 20          	sub    rsp,0x20
   140002138:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   14000213c:	89 55 18             	mov    DWORD PTR [rbp+0x18],edx
   14000213f:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   140002143:	83 7d 18 03          	cmp    DWORD PTR [rbp+0x18],0x3
   140002147:	74 0d                	je     140002156 <__dyn_tls_dtor+0x26>
   140002149:	83 7d 18 00          	cmp    DWORD PTR [rbp+0x18],0x0
   14000214d:	74 07                	je     140002156 <__dyn_tls_dtor+0x26>
   14000214f:	b8 01 00 00 00       	mov    eax,0x1
   140002154:	eb 1b                	jmp    140002171 <__dyn_tls_dtor+0x41>
   140002156:	48 8b 4d 20          	mov    rcx,QWORD PTR [rbp+0x20]
   14000215a:	8b 55 18             	mov    edx,DWORD PTR [rbp+0x18]
   14000215d:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140002161:	49 89 c8             	mov    r8,rcx
   140002164:	48 89 c1             	mov    rcx,rax
   140002167:	e8 b5 0e 00 00       	call   140003021 <__mingw_TLScallback>
   14000216c:	b8 01 00 00 00       	mov    eax,0x1
   140002171:	48 83 c4 20          	add    rsp,0x20
   140002175:	5d                   	pop    rbp
   140002176:	c3                   	ret
   140002177:	90                   	nop
   140002178:	90                   	nop
   140002179:	90                   	nop
   14000217a:	90                   	nop
   14000217b:	90                   	nop
   14000217c:	90                   	nop
   14000217d:	90                   	nop
   14000217e:	90                   	nop
   14000217f:	90                   	nop

0000000140002180 <_matherr>:
   140002180:	55                   	push   rbp
   140002181:	53                   	push   rbx
   140002182:	48 81 ec 88 00 00 00 	sub    rsp,0x88
   140002189:	48 8d 6c 24 50       	lea    rbp,[rsp+0x50]
   14000218e:	0f 29 75 00          	movaps XMMWORD PTR [rbp+0x0],xmm6
   140002192:	0f 29 7d 10          	movaps XMMWORD PTR [rbp+0x10],xmm7
   140002196:	44 0f 29 45 20       	movaps XMMWORD PTR [rbp+0x20],xmm8
   14000219b:	48 89 4d 50          	mov    QWORD PTR [rbp+0x50],rcx
   14000219f:	48 8b 45 50          	mov    rax,QWORD PTR [rbp+0x50]
   1400021a3:	8b 00                	mov    eax,DWORD PTR [rax]
   1400021a5:	83 f8 06             	cmp    eax,0x6
   1400021a8:	77 70                	ja     14000221a <_matherr+0x9a>
   1400021aa:	89 c0                	mov    eax,eax
   1400021ac:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
   1400021b3:	00 
   1400021b4:	48 8d 05 c9 51 00 00 	lea    rax,[rip+0x51c9]        # 140007384 <.rdata+0x124>
   1400021bb:	8b 04 02             	mov    eax,DWORD PTR [rdx+rax*1]
   1400021be:	48 98                	cdqe
   1400021c0:	48 8d 15 bd 51 00 00 	lea    rdx,[rip+0x51bd]        # 140007384 <.rdata+0x124>
   1400021c7:	48 01 d0             	add    rax,rdx
   1400021ca:	ff e0                	jmp    rax
   1400021cc:	48 8d 05 8d 50 00 00 	lea    rax,[rip+0x508d]        # 140007260 <.rdata>
   1400021d3:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400021d7:	eb 4d                	jmp    140002226 <_matherr+0xa6>
   1400021d9:	48 8d 05 9f 50 00 00 	lea    rax,[rip+0x509f]        # 14000727f <.rdata+0x1f>
   1400021e0:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400021e4:	eb 40                	jmp    140002226 <_matherr+0xa6>
   1400021e6:	48 8d 05 b3 50 00 00 	lea    rax,[rip+0x50b3]        # 1400072a0 <.rdata+0x40>
   1400021ed:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400021f1:	eb 33                	jmp    140002226 <_matherr+0xa6>
   1400021f3:	48 8d 05 c6 50 00 00 	lea    rax,[rip+0x50c6]        # 1400072c0 <.rdata+0x60>
   1400021fa:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400021fe:	eb 26                	jmp    140002226 <_matherr+0xa6>
   140002200:	48 8d 05 e1 50 00 00 	lea    rax,[rip+0x50e1]        # 1400072e8 <.rdata+0x88>
   140002207:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   14000220b:	eb 19                	jmp    140002226 <_matherr+0xa6>
   14000220d:	48 8d 05 fc 50 00 00 	lea    rax,[rip+0x50fc]        # 140007310 <.rdata+0xb0>
   140002214:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140002218:	eb 0c                	jmp    140002226 <_matherr+0xa6>
   14000221a:	48 8d 05 25 51 00 00 	lea    rax,[rip+0x5125]        # 140007346 <.rdata+0xe6>
   140002221:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140002225:	90                   	nop
   140002226:	48 8b 45 50          	mov    rax,QWORD PTR [rbp+0x50]
   14000222a:	f2 44 0f 10 40 20    	movsd  xmm8,QWORD PTR [rax+0x20]
   140002230:	48 8b 45 50          	mov    rax,QWORD PTR [rbp+0x50]
   140002234:	f2 0f 10 78 18       	movsd  xmm7,QWORD PTR [rax+0x18]
   140002239:	48 8b 45 50          	mov    rax,QWORD PTR [rbp+0x50]
   14000223d:	f2 0f 10 70 10       	movsd  xmm6,QWORD PTR [rax+0x10]
   140002242:	48 8b 45 50          	mov    rax,QWORD PTR [rbp+0x50]
   140002246:	48 8b 58 08          	mov    rbx,QWORD PTR [rax+0x8]
   14000224a:	b9 02 00 00 00       	mov    ecx,0x2
   14000224f:	e8 e4 1a 00 00       	call   140003d38 <__acrt_iob_func>
   140002254:	48 89 c1             	mov    rcx,rax
   140002257:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   14000225b:	f2 44 0f 11 44 24 30 	movsd  QWORD PTR [rsp+0x30],xmm8
   140002262:	f2 0f 11 7c 24 28    	movsd  QWORD PTR [rsp+0x28],xmm7
   140002268:	f2 0f 11 74 24 20    	movsd  QWORD PTR [rsp+0x20],xmm6
   14000226e:	49 89 d9             	mov    r9,rbx
   140002271:	49 89 c0             	mov    r8,rax
   140002274:	48 8d 05 dd 50 00 00 	lea    rax,[rip+0x50dd]        # 140007358 <.rdata+0xf8>
   14000227b:	48 89 c2             	mov    rdx,rax
   14000227e:	e8 fd 17 00 00       	call   140003a80 <fprintf>
   140002283:	b8 00 00 00 00       	mov    eax,0x0
   140002288:	0f 28 75 00          	movaps xmm6,XMMWORD PTR [rbp+0x0]
   14000228c:	0f 28 7d 10          	movaps xmm7,XMMWORD PTR [rbp+0x10]
   140002290:	44 0f 28 45 20       	movaps xmm8,XMMWORD PTR [rbp+0x20]
   140002295:	48 81 c4 88 00 00 00 	add    rsp,0x88
   14000229c:	5b                   	pop    rbx
   14000229d:	5d                   	pop    rbp
   14000229e:	c3                   	ret
   14000229f:	90                   	nop

00000001400022a0 <_fpreset>:
   1400022a0:	55                   	push   rbp
   1400022a1:	48 89 e5             	mov    rbp,rsp
   1400022a4:	db e3                	fninit
   1400022a6:	90                   	nop
   1400022a7:	5d                   	pop    rbp
   1400022a8:	c3                   	ret
   1400022a9:	90                   	nop
   1400022aa:	90                   	nop
   1400022ab:	90                   	nop
   1400022ac:	90                   	nop
   1400022ad:	90                   	nop
   1400022ae:	90                   	nop
   1400022af:	90                   	nop

00000001400022b0 <__report_error>:
   1400022b0:	55                   	push   rbp
   1400022b1:	53                   	push   rbx
   1400022b2:	48 83 ec 38          	sub    rsp,0x38
   1400022b6:	48 8d 6c 24 30       	lea    rbp,[rsp+0x30]
   1400022bb:	48 89 4d 20          	mov    QWORD PTR [rbp+0x20],rcx
   1400022bf:	48 89 55 28          	mov    QWORD PTR [rbp+0x28],rdx
   1400022c3:	4c 89 45 30          	mov    QWORD PTR [rbp+0x30],r8
   1400022c7:	4c 89 4d 38          	mov    QWORD PTR [rbp+0x38],r9
   1400022cb:	48 8d 45 28          	lea    rax,[rbp+0x28]
   1400022cf:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400022d3:	b9 02 00 00 00       	mov    ecx,0x2
   1400022d8:	e8 5b 1a 00 00       	call   140003d38 <__acrt_iob_func>
   1400022dd:	49 89 c1             	mov    r9,rax
   1400022e0:	41 b8 1b 00 00 00    	mov    r8d,0x1b
   1400022e6:	ba 01 00 00 00       	mov    edx,0x1
   1400022eb:	48 8d 05 ae 50 00 00 	lea    rax,[rip+0x50ae]        # 1400073a0 <.rdata>
   1400022f2:	48 89 c1             	mov    rcx,rax
   1400022f5:	e8 2e 1b 00 00       	call   140003e28 <fwrite>
   1400022fa:	48 8b 5d f8          	mov    rbx,QWORD PTR [rbp-0x8]
   1400022fe:	b9 02 00 00 00       	mov    ecx,0x2
   140002303:	e8 30 1a 00 00       	call   140003d38 <__acrt_iob_func>
   140002308:	48 89 c1             	mov    rcx,rax
   14000230b:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   14000230f:	49 89 d8             	mov    r8,rbx
   140002312:	48 89 c2             	mov    rdx,rax
   140002315:	e8 16 17 00 00       	call   140003a30 <vfprintf>
   14000231a:	e8 e9 1a 00 00       	call   140003e08 <abort>
   14000231f:	90                   	nop

0000000140002320 <mark_section_writable>:
   140002320:	55                   	push   rbp
   140002321:	48 89 e5             	mov    rbp,rsp
   140002324:	48 83 ec 60          	sub    rsp,0x60
   140002328:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   14000232c:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [rbp-0x4],0x0
   140002333:	e9 82 00 00 00       	jmp    1400023ba <mark_section_writable+0x9a>
   140002338:	48 8b 0d b1 9d 00 00 	mov    rcx,QWORD PTR [rip+0x9db1]        # 14000c0f0 <the_secs>
   14000233f:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140002342:	48 63 d0             	movsxd rdx,eax
   140002345:	48 89 d0             	mov    rax,rdx
   140002348:	48 c1 e0 02          	shl    rax,0x2
   14000234c:	48 01 d0             	add    rax,rdx
   14000234f:	48 c1 e0 03          	shl    rax,0x3
   140002353:	48 01 c8             	add    rax,rcx
   140002356:	48 8b 40 18          	mov    rax,QWORD PTR [rax+0x18]
   14000235a:	48 39 45 10          	cmp    QWORD PTR [rbp+0x10],rax
   14000235e:	72 56                	jb     1400023b6 <mark_section_writable+0x96>
   140002360:	48 8b 0d 89 9d 00 00 	mov    rcx,QWORD PTR [rip+0x9d89]        # 14000c0f0 <the_secs>
   140002367:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   14000236a:	48 63 d0             	movsxd rdx,eax
   14000236d:	48 89 d0             	mov    rax,rdx
   140002370:	48 c1 e0 02          	shl    rax,0x2
   140002374:	48 01 d0             	add    rax,rdx
   140002377:	48 c1 e0 03          	shl    rax,0x3
   14000237b:	48 01 c8             	add    rax,rcx
   14000237e:	48 8b 48 18          	mov    rcx,QWORD PTR [rax+0x18]
   140002382:	4c 8b 05 67 9d 00 00 	mov    r8,QWORD PTR [rip+0x9d67]        # 14000c0f0 <the_secs>
   140002389:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   14000238c:	48 63 d0             	movsxd rdx,eax
   14000238f:	48 89 d0             	mov    rax,rdx
   140002392:	48 c1 e0 02          	shl    rax,0x2
   140002396:	48 01 d0             	add    rax,rdx
   140002399:	48 c1 e0 03          	shl    rax,0x3
   14000239d:	4c 01 c0             	add    rax,r8
   1400023a0:	48 8b 40 20          	mov    rax,QWORD PTR [rax+0x20]
   1400023a4:	8b 40 08             	mov    eax,DWORD PTR [rax+0x8]
   1400023a7:	89 c0                	mov    eax,eax
   1400023a9:	48 01 c8             	add    rax,rcx
   1400023ac:	48 39 45 10          	cmp    QWORD PTR [rbp+0x10],rax
   1400023b0:	0f 82 42 02 00 00    	jb     1400025f8 <mark_section_writable+0x2d8>
   1400023b6:	83 45 fc 01          	add    DWORD PTR [rbp-0x4],0x1
   1400023ba:	8b 05 38 9d 00 00    	mov    eax,DWORD PTR [rip+0x9d38]        # 14000c0f8 <maxSections>
   1400023c0:	39 45 fc             	cmp    DWORD PTR [rbp-0x4],eax
   1400023c3:	0f 8c 6f ff ff ff    	jl     140002338 <mark_section_writable+0x18>
   1400023c9:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   1400023cd:	48 89 c1             	mov    rcx,rax
   1400023d0:	e8 26 0f 00 00       	call   1400032fb <__mingw_GetSectionForAddress>
   1400023d5:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   1400023d9:	48 83 7d f0 00       	cmp    QWORD PTR [rbp-0x10],0x0
   1400023de:	75 16                	jne    1400023f6 <mark_section_writable+0xd6>
   1400023e0:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   1400023e4:	48 89 c2             	mov    rdx,rax
   1400023e7:	48 8d 05 d2 4f 00 00 	lea    rax,[rip+0x4fd2]        # 1400073c0 <.rdata+0x20>
   1400023ee:	48 89 c1             	mov    rcx,rax
   1400023f1:	e8 ba fe ff ff       	call   1400022b0 <__report_error>
   1400023f6:	48 8b 0d f3 9c 00 00 	mov    rcx,QWORD PTR [rip+0x9cf3]        # 14000c0f0 <the_secs>
   1400023fd:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140002400:	48 63 d0             	movsxd rdx,eax
   140002403:	48 89 d0             	mov    rax,rdx
   140002406:	48 c1 e0 02          	shl    rax,0x2
   14000240a:	48 01 d0             	add    rax,rdx
   14000240d:	48 c1 e0 03          	shl    rax,0x3
   140002411:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
   140002415:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002419:	48 89 42 20          	mov    QWORD PTR [rdx+0x20],rax
   14000241d:	48 8b 0d cc 9c 00 00 	mov    rcx,QWORD PTR [rip+0x9ccc]        # 14000c0f0 <the_secs>
   140002424:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140002427:	48 63 d0             	movsxd rdx,eax
   14000242a:	48 89 d0             	mov    rax,rdx
   14000242d:	48 c1 e0 02          	shl    rax,0x2
   140002431:	48 01 d0             	add    rax,rdx
   140002434:	48 c1 e0 03          	shl    rax,0x3
   140002438:	48 01 c8             	add    rax,rcx
   14000243b:	c7 00 00 00 00 00    	mov    DWORD PTR [rax],0x0
   140002441:	e8 01 10 00 00       	call   140003447 <_GetPEImageBase>
   140002446:	48 89 c1             	mov    rcx,rax
   140002449:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   14000244d:	8b 40 0c             	mov    eax,DWORD PTR [rax+0xc]
   140002450:	41 89 c1             	mov    r9d,eax
   140002453:	4c 8b 05 96 9c 00 00 	mov    r8,QWORD PTR [rip+0x9c96]        # 14000c0f0 <the_secs>
   14000245a:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   14000245d:	48 63 d0             	movsxd rdx,eax
   140002460:	48 89 d0             	mov    rax,rdx
   140002463:	48 c1 e0 02          	shl    rax,0x2
   140002467:	48 01 d0             	add    rax,rdx
   14000246a:	48 c1 e0 03          	shl    rax,0x3
   14000246e:	4c 01 c0             	add    rax,r8
   140002471:	4a 8d 14 09          	lea    rdx,[rcx+r9*1]
   140002475:	48 89 50 18          	mov    QWORD PTR [rax+0x18],rdx
   140002479:	48 8b 0d 70 9c 00 00 	mov    rcx,QWORD PTR [rip+0x9c70]        # 14000c0f0 <the_secs>
   140002480:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140002483:	48 63 d0             	movsxd rdx,eax
   140002486:	48 89 d0             	mov    rax,rdx
   140002489:	48 c1 e0 02          	shl    rax,0x2
   14000248d:	48 01 d0             	add    rax,rdx
   140002490:	48 c1 e0 03          	shl    rax,0x3
   140002494:	48 01 c8             	add    rax,rcx
   140002497:	48 8b 40 18          	mov    rax,QWORD PTR [rax+0x18]
   14000249b:	48 8d 55 c0          	lea    rdx,[rbp-0x40]
   14000249f:	41 b8 30 00 00 00    	mov    r8d,0x30
   1400024a5:	48 89 c1             	mov    rcx,rax
   1400024a8:	48 8b 05 c9 af 00 00 	mov    rax,QWORD PTR [rip+0xafc9]        # 14000d478 <__imp_VirtualQuery>
   1400024af:	ff d0                	call   rax
   1400024b1:	48 85 c0             	test   rax,rax
   1400024b4:	75 3d                	jne    1400024f3 <mark_section_writable+0x1d3>
   1400024b6:	48 8b 0d 33 9c 00 00 	mov    rcx,QWORD PTR [rip+0x9c33]        # 14000c0f0 <the_secs>
   1400024bd:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   1400024c0:	48 63 d0             	movsxd rdx,eax
   1400024c3:	48 89 d0             	mov    rax,rdx
   1400024c6:	48 c1 e0 02          	shl    rax,0x2
   1400024ca:	48 01 d0             	add    rax,rdx
   1400024cd:	48 c1 e0 03          	shl    rax,0x3
   1400024d1:	48 01 c8             	add    rax,rcx
   1400024d4:	48 8b 50 18          	mov    rdx,QWORD PTR [rax+0x18]
   1400024d8:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   1400024dc:	8b 40 08             	mov    eax,DWORD PTR [rax+0x8]
   1400024df:	49 89 d0             	mov    r8,rdx
   1400024e2:	89 c2                	mov    edx,eax
   1400024e4:	48 8d 05 f5 4e 00 00 	lea    rax,[rip+0x4ef5]        # 1400073e0 <.rdata+0x40>
   1400024eb:	48 89 c1             	mov    rcx,rax
   1400024ee:	e8 bd fd ff ff       	call   1400022b0 <__report_error>
   1400024f3:	8b 45 e4             	mov    eax,DWORD PTR [rbp-0x1c]
   1400024f6:	83 f8 40             	cmp    eax,0x40
   1400024f9:	0f 84 e8 00 00 00    	je     1400025e7 <mark_section_writable+0x2c7>
   1400024ff:	8b 45 e4             	mov    eax,DWORD PTR [rbp-0x1c]
   140002502:	83 f8 04             	cmp    eax,0x4
   140002505:	0f 84 dc 00 00 00    	je     1400025e7 <mark_section_writable+0x2c7>
   14000250b:	8b 45 e4             	mov    eax,DWORD PTR [rbp-0x1c]
   14000250e:	3d 80 00 00 00       	cmp    eax,0x80
   140002513:	0f 84 ce 00 00 00    	je     1400025e7 <mark_section_writable+0x2c7>
   140002519:	8b 45 e4             	mov    eax,DWORD PTR [rbp-0x1c]
   14000251c:	83 f8 08             	cmp    eax,0x8
   14000251f:	0f 84 c2 00 00 00    	je     1400025e7 <mark_section_writable+0x2c7>
   140002525:	8b 45 e4             	mov    eax,DWORD PTR [rbp-0x1c]
   140002528:	83 f8 02             	cmp    eax,0x2
   14000252b:	75 09                	jne    140002536 <mark_section_writable+0x216>
   14000252d:	c7 45 f8 04 00 00 00 	mov    DWORD PTR [rbp-0x8],0x4
   140002534:	eb 07                	jmp    14000253d <mark_section_writable+0x21d>
   140002536:	c7 45 f8 40 00 00 00 	mov    DWORD PTR [rbp-0x8],0x40
   14000253d:	48 8b 0d ac 9b 00 00 	mov    rcx,QWORD PTR [rip+0x9bac]        # 14000c0f0 <the_secs>
   140002544:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140002547:	48 63 d0             	movsxd rdx,eax
   14000254a:	48 89 d0             	mov    rax,rdx
   14000254d:	48 c1 e0 02          	shl    rax,0x2
   140002551:	48 01 d0             	add    rax,rdx
   140002554:	48 c1 e0 03          	shl    rax,0x3
   140002558:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
   14000255c:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
   140002560:	48 89 42 08          	mov    QWORD PTR [rdx+0x8],rax
   140002564:	48 8b 0d 85 9b 00 00 	mov    rcx,QWORD PTR [rip+0x9b85]        # 14000c0f0 <the_secs>
   14000256b:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   14000256e:	48 63 d0             	movsxd rdx,eax
   140002571:	48 89 d0             	mov    rax,rdx
   140002574:	48 c1 e0 02          	shl    rax,0x2
   140002578:	48 01 d0             	add    rax,rdx
   14000257b:	48 c1 e0 03          	shl    rax,0x3
   14000257f:	48 8d 14 01          	lea    rdx,[rcx+rax*1]
   140002583:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
   140002587:	48 89 42 10          	mov    QWORD PTR [rdx+0x10],rax
   14000258b:	48 8b 0d 5e 9b 00 00 	mov    rcx,QWORD PTR [rip+0x9b5e]        # 14000c0f0 <the_secs>
   140002592:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140002595:	48 63 d0             	movsxd rdx,eax
   140002598:	48 89 d0             	mov    rax,rdx
   14000259b:	48 c1 e0 02          	shl    rax,0x2
   14000259f:	48 01 d0             	add    rax,rdx
   1400025a2:	48 c1 e0 03          	shl    rax,0x3
   1400025a6:	48 01 c8             	add    rax,rcx
   1400025a9:	49 89 c0             	mov    r8,rax
   1400025ac:	48 8b 55 d8          	mov    rdx,QWORD PTR [rbp-0x28]
   1400025b0:	48 8b 45 c0          	mov    rax,QWORD PTR [rbp-0x40]
   1400025b4:	8b 4d f8             	mov    ecx,DWORD PTR [rbp-0x8]
   1400025b7:	4d 89 c1             	mov    r9,r8
   1400025ba:	41 89 c8             	mov    r8d,ecx
   1400025bd:	48 89 c1             	mov    rcx,rax
   1400025c0:	48 8b 05 a9 ae 00 00 	mov    rax,QWORD PTR [rip+0xaea9]        # 14000d470 <__imp_VirtualProtect>
   1400025c7:	ff d0                	call   rax
   1400025c9:	85 c0                	test   eax,eax
   1400025cb:	75 1a                	jne    1400025e7 <mark_section_writable+0x2c7>
   1400025cd:	48 8b 05 54 ae 00 00 	mov    rax,QWORD PTR [rip+0xae54]        # 14000d428 <__imp_GetLastError>
   1400025d4:	ff d0                	call   rax
   1400025d6:	89 c2                	mov    edx,eax
   1400025d8:	48 8d 05 39 4e 00 00 	lea    rax,[rip+0x4e39]        # 140007418 <.rdata+0x78>
   1400025df:	48 89 c1             	mov    rcx,rax
   1400025e2:	e8 c9 fc ff ff       	call   1400022b0 <__report_error>
   1400025e7:	8b 05 0b 9b 00 00    	mov    eax,DWORD PTR [rip+0x9b0b]        # 14000c0f8 <maxSections>
   1400025ed:	83 c0 01             	add    eax,0x1
   1400025f0:	89 05 02 9b 00 00    	mov    DWORD PTR [rip+0x9b02],eax        # 14000c0f8 <maxSections>
   1400025f6:	eb 01                	jmp    1400025f9 <mark_section_writable+0x2d9>
   1400025f8:	90                   	nop
   1400025f9:	48 83 c4 60          	add    rsp,0x60
   1400025fd:	5d                   	pop    rbp
   1400025fe:	c3                   	ret

00000001400025ff <restore_modified_sections>:
   1400025ff:	55                   	push   rbp
   140002600:	48 89 e5             	mov    rbp,rsp
   140002603:	48 83 ec 30          	sub    rsp,0x30
   140002607:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [rbp-0x4],0x0
   14000260e:	e9 ad 00 00 00       	jmp    1400026c0 <restore_modified_sections+0xc1>
   140002613:	48 8b 0d d6 9a 00 00 	mov    rcx,QWORD PTR [rip+0x9ad6]        # 14000c0f0 <the_secs>
   14000261a:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   14000261d:	48 63 d0             	movsxd rdx,eax
   140002620:	48 89 d0             	mov    rax,rdx
   140002623:	48 c1 e0 02          	shl    rax,0x2
   140002627:	48 01 d0             	add    rax,rdx
   14000262a:	48 c1 e0 03          	shl    rax,0x3
   14000262e:	48 01 c8             	add    rax,rcx
   140002631:	8b 00                	mov    eax,DWORD PTR [rax]
   140002633:	85 c0                	test   eax,eax
   140002635:	0f 84 80 00 00 00    	je     1400026bb <restore_modified_sections+0xbc>
   14000263b:	48 8b 0d ae 9a 00 00 	mov    rcx,QWORD PTR [rip+0x9aae]        # 14000c0f0 <the_secs>
   140002642:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140002645:	48 63 d0             	movsxd rdx,eax
   140002648:	48 89 d0             	mov    rax,rdx
   14000264b:	48 c1 e0 02          	shl    rax,0x2
   14000264f:	48 01 d0             	add    rax,rdx
   140002652:	48 c1 e0 03          	shl    rax,0x3
   140002656:	48 01 c8             	add    rax,rcx
   140002659:	44 8b 10             	mov    r10d,DWORD PTR [rax]
   14000265c:	48 8b 0d 8d 9a 00 00 	mov    rcx,QWORD PTR [rip+0x9a8d]        # 14000c0f0 <the_secs>
   140002663:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140002666:	48 63 d0             	movsxd rdx,eax
   140002669:	48 89 d0             	mov    rax,rdx
   14000266c:	48 c1 e0 02          	shl    rax,0x2
   140002670:	48 01 d0             	add    rax,rdx
   140002673:	48 c1 e0 03          	shl    rax,0x3
   140002677:	48 01 c8             	add    rax,rcx
   14000267a:	48 8b 48 10          	mov    rcx,QWORD PTR [rax+0x10]
   14000267e:	4c 8b 05 6b 9a 00 00 	mov    r8,QWORD PTR [rip+0x9a6b]        # 14000c0f0 <the_secs>
   140002685:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140002688:	48 63 d0             	movsxd rdx,eax
   14000268b:	48 89 d0             	mov    rax,rdx
   14000268e:	48 c1 e0 02          	shl    rax,0x2
   140002692:	48 01 d0             	add    rax,rdx
   140002695:	48 c1 e0 03          	shl    rax,0x3
   140002699:	4c 01 c0             	add    rax,r8
   14000269c:	48 8b 40 08          	mov    rax,QWORD PTR [rax+0x8]
   1400026a0:	48 8d 55 f8          	lea    rdx,[rbp-0x8]
   1400026a4:	49 89 d1             	mov    r9,rdx
   1400026a7:	45 89 d0             	mov    r8d,r10d
   1400026aa:	48 89 ca             	mov    rdx,rcx
   1400026ad:	48 89 c1             	mov    rcx,rax
   1400026b0:	48 8b 05 b9 ad 00 00 	mov    rax,QWORD PTR [rip+0xadb9]        # 14000d470 <__imp_VirtualProtect>
   1400026b7:	ff d0                	call   rax
   1400026b9:	eb 01                	jmp    1400026bc <restore_modified_sections+0xbd>
   1400026bb:	90                   	nop
   1400026bc:	83 45 fc 01          	add    DWORD PTR [rbp-0x4],0x1
   1400026c0:	8b 05 32 9a 00 00    	mov    eax,DWORD PTR [rip+0x9a32]        # 14000c0f8 <maxSections>
   1400026c6:	39 45 fc             	cmp    DWORD PTR [rbp-0x4],eax
   1400026c9:	0f 8c 44 ff ff ff    	jl     140002613 <restore_modified_sections+0x14>
   1400026cf:	90                   	nop
   1400026d0:	90                   	nop
   1400026d1:	48 83 c4 30          	add    rsp,0x30
   1400026d5:	5d                   	pop    rbp
   1400026d6:	c3                   	ret

00000001400026d7 <__write_memory>:
   1400026d7:	55                   	push   rbp
   1400026d8:	48 89 e5             	mov    rbp,rsp
   1400026db:	48 83 ec 20          	sub    rsp,0x20
   1400026df:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   1400026e3:	48 89 55 18          	mov    QWORD PTR [rbp+0x18],rdx
   1400026e7:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   1400026eb:	48 83 7d 20 00       	cmp    QWORD PTR [rbp+0x20],0x0
   1400026f0:	74 25                	je     140002717 <__write_memory+0x40>
   1400026f2:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   1400026f6:	48 89 c1             	mov    rcx,rax
   1400026f9:	e8 22 fc ff ff       	call   140002320 <mark_section_writable>
   1400026fe:	48 8b 4d 20          	mov    rcx,QWORD PTR [rbp+0x20]
   140002702:	48 8b 55 18          	mov    rdx,QWORD PTR [rbp+0x18]
   140002706:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   14000270a:	49 89 c8             	mov    r8,rcx
   14000270d:	48 89 c1             	mov    rcx,rax
   140002710:	e8 23 17 00 00       	call   140003e38 <memcpy>
   140002715:	eb 01                	jmp    140002718 <__write_memory+0x41>
   140002717:	90                   	nop
   140002718:	48 83 c4 20          	add    rsp,0x20
   14000271c:	5d                   	pop    rbp
   14000271d:	c3                   	ret

000000014000271e <do_pseudo_reloc>:
   14000271e:	55                   	push   rbp
   14000271f:	48 89 e5             	mov    rbp,rsp
   140002722:	48 83 c4 80          	add    rsp,0xffffffffffffff80
   140002726:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   14000272a:	48 89 55 18          	mov    QWORD PTR [rbp+0x18],rdx
   14000272e:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   140002732:	48 8b 45 18          	mov    rax,QWORD PTR [rbp+0x18]
   140002736:	48 2b 45 10          	sub    rax,QWORD PTR [rbp+0x10]
   14000273a:	48 89 45 e0          	mov    QWORD PTR [rbp-0x20],rax
   14000273e:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140002742:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140002746:	48 83 7d e0 07       	cmp    QWORD PTR [rbp-0x20],0x7
   14000274b:	0f 8e 50 03 00 00    	jle    140002aa1 <do_pseudo_reloc+0x383>
   140002751:	48 83 7d e0 0b       	cmp    QWORD PTR [rbp-0x20],0xb
   140002756:	7e 25                	jle    14000277d <do_pseudo_reloc+0x5f>
   140002758:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   14000275c:	8b 00                	mov    eax,DWORD PTR [rax]
   14000275e:	85 c0                	test   eax,eax
   140002760:	75 1b                	jne    14000277d <do_pseudo_reloc+0x5f>
   140002762:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002766:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   140002769:	85 c0                	test   eax,eax
   14000276b:	75 10                	jne    14000277d <do_pseudo_reloc+0x5f>
   14000276d:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002771:	8b 40 08             	mov    eax,DWORD PTR [rax+0x8]
   140002774:	85 c0                	test   eax,eax
   140002776:	75 05                	jne    14000277d <do_pseudo_reloc+0x5f>
   140002778:	48 83 45 f8 0c       	add    QWORD PTR [rbp-0x8],0xc
   14000277d:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002781:	8b 00                	mov    eax,DWORD PTR [rax]
   140002783:	85 c0                	test   eax,eax
   140002785:	75 0b                	jne    140002792 <do_pseudo_reloc+0x74>
   140002787:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   14000278b:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   14000278e:	85 c0                	test   eax,eax
   140002790:	74 59                	je     1400027eb <do_pseudo_reloc+0xcd>
   140002792:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002796:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   14000279a:	eb 40                	jmp    1400027dc <do_pseudo_reloc+0xbe>
   14000279c:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   1400027a0:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   1400027a3:	89 c2                	mov    edx,eax
   1400027a5:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   1400027a9:	48 01 d0             	add    rax,rdx
   1400027ac:	48 89 45 e0          	mov    QWORD PTR [rbp-0x20],rax
   1400027b0:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   1400027b4:	8b 10                	mov    edx,DWORD PTR [rax]
   1400027b6:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   1400027ba:	8b 00                	mov    eax,DWORD PTR [rax]
   1400027bc:	01 d0                	add    eax,edx
   1400027be:	89 45 b4             	mov    DWORD PTR [rbp-0x4c],eax
   1400027c1:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   1400027c5:	48 8d 55 b4          	lea    rdx,[rbp-0x4c]
   1400027c9:	41 b8 04 00 00 00    	mov    r8d,0x4
   1400027cf:	48 89 c1             	mov    rcx,rax
   1400027d2:	e8 00 ff ff ff       	call   1400026d7 <__write_memory>
   1400027d7:	48 83 45 e8 08       	add    QWORD PTR [rbp-0x18],0x8
   1400027dc:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   1400027e0:	48 3b 45 18          	cmp    rax,QWORD PTR [rbp+0x18]
   1400027e4:	72 b6                	jb     14000279c <do_pseudo_reloc+0x7e>
   1400027e6:	e9 b7 02 00 00       	jmp    140002aa2 <do_pseudo_reloc+0x384>
   1400027eb:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400027ef:	8b 40 08             	mov    eax,DWORD PTR [rax+0x8]
   1400027f2:	83 f8 01             	cmp    eax,0x1
   1400027f5:	74 18                	je     14000280f <do_pseudo_reloc+0xf1>
   1400027f7:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400027fb:	8b 40 08             	mov    eax,DWORD PTR [rax+0x8]
   1400027fe:	89 c2                	mov    edx,eax
   140002800:	48 8d 05 39 4c 00 00 	lea    rax,[rip+0x4c39]        # 140007440 <.rdata+0xa0>
   140002807:	48 89 c1             	mov    rcx,rax
   14000280a:	e8 a1 fa ff ff       	call   1400022b0 <__report_error>
   14000280f:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002813:	48 83 c0 0c          	add    rax,0xc
   140002817:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   14000281b:	e9 71 02 00 00       	jmp    140002a91 <do_pseudo_reloc+0x373>
   140002820:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002824:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   140002827:	89 c2                	mov    edx,eax
   140002829:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   14000282d:	48 01 d0             	add    rax,rdx
   140002830:	48 89 45 e0          	mov    QWORD PTR [rbp-0x20],rax
   140002834:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002838:	8b 00                	mov    eax,DWORD PTR [rax]
   14000283a:	89 c2                	mov    edx,eax
   14000283c:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   140002840:	48 01 d0             	add    rax,rdx
   140002843:	48 89 45 d8          	mov    QWORD PTR [rbp-0x28],rax
   140002847:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
   14000284b:	48 8b 00             	mov    rax,QWORD PTR [rax]
   14000284e:	48 89 45 d8          	mov    QWORD PTR [rbp-0x28],rax
   140002852:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002856:	8b 40 08             	mov    eax,DWORD PTR [rax+0x8]
   140002859:	0f b6 c0             	movzx  eax,al
   14000285c:	83 f8 40             	cmp    eax,0x40
   14000285f:	0f 84 b6 00 00 00    	je     14000291b <do_pseudo_reloc+0x1fd>
   140002865:	83 f8 40             	cmp    eax,0x40
   140002868:	0f 87 ba 00 00 00    	ja     140002928 <do_pseudo_reloc+0x20a>
   14000286e:	83 f8 20             	cmp    eax,0x20
   140002871:	74 77                	je     1400028ea <do_pseudo_reloc+0x1cc>
   140002873:	83 f8 20             	cmp    eax,0x20
   140002876:	0f 87 ac 00 00 00    	ja     140002928 <do_pseudo_reloc+0x20a>
   14000287c:	83 f8 08             	cmp    eax,0x8
   14000287f:	74 0a                	je     14000288b <do_pseudo_reloc+0x16d>
   140002881:	83 f8 10             	cmp    eax,0x10
   140002884:	74 38                	je     1400028be <do_pseudo_reloc+0x1a0>
   140002886:	e9 9d 00 00 00       	jmp    140002928 <do_pseudo_reloc+0x20a>
   14000288b:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   14000288f:	0f b6 00             	movzx  eax,BYTE PTR [rax]
   140002892:	0f b6 c0             	movzx  eax,al
   140002895:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
   140002899:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
   14000289d:	25 80 00 00 00       	and    eax,0x80
   1400028a2:	48 85 c0             	test   rax,rax
   1400028a5:	0f 84 a0 00 00 00    	je     14000294b <do_pseudo_reloc+0x22d>
   1400028ab:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
   1400028af:	48 0d 00 ff ff ff    	or     rax,0xffffffffffffff00
   1400028b5:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
   1400028b9:	e9 8d 00 00 00       	jmp    14000294b <do_pseudo_reloc+0x22d>
   1400028be:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   1400028c2:	0f b7 00             	movzx  eax,WORD PTR [rax]
   1400028c5:	0f b7 c0             	movzx  eax,ax
   1400028c8:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
   1400028cc:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
   1400028d0:	25 00 80 00 00       	and    eax,0x8000
   1400028d5:	48 85 c0             	test   rax,rax
   1400028d8:	74 74                	je     14000294e <do_pseudo_reloc+0x230>
   1400028da:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
   1400028de:	48 0d 00 00 ff ff    	or     rax,0xffffffffffff0000
   1400028e4:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
   1400028e8:	eb 64                	jmp    14000294e <do_pseudo_reloc+0x230>
   1400028ea:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   1400028ee:	8b 00                	mov    eax,DWORD PTR [rax]
   1400028f0:	89 c0                	mov    eax,eax
   1400028f2:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
   1400028f6:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
   1400028fa:	25 00 00 00 80       	and    eax,0x80000000
   1400028ff:	48 85 c0             	test   rax,rax
   140002902:	74 4d                	je     140002951 <do_pseudo_reloc+0x233>
   140002904:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
   140002908:	48 ba 00 00 00 00 ff 	movabs rdx,0xffffffff00000000
   14000290f:	ff ff ff 
   140002912:	48 09 d0             	or     rax,rdx
   140002915:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
   140002919:	eb 36                	jmp    140002951 <do_pseudo_reloc+0x233>
   14000291b:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   14000291f:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140002922:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
   140002926:	eb 2a                	jmp    140002952 <do_pseudo_reloc+0x234>
   140002928:	48 c7 45 b8 00 00 00 	mov    QWORD PTR [rbp-0x48],0x0
   14000292f:	00 
   140002930:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002934:	8b 40 08             	mov    eax,DWORD PTR [rax+0x8]
   140002937:	0f b6 c0             	movzx  eax,al
   14000293a:	89 c2                	mov    edx,eax
   14000293c:	48 8d 05 35 4b 00 00 	lea    rax,[rip+0x4b35]        # 140007478 <.rdata+0xd8>
   140002943:	48 89 c1             	mov    rcx,rax
   140002946:	e8 65 f9 ff ff       	call   1400022b0 <__report_error>
   14000294b:	90                   	nop
   14000294c:	eb 04                	jmp    140002952 <do_pseudo_reloc+0x234>
   14000294e:	90                   	nop
   14000294f:	eb 01                	jmp    140002952 <do_pseudo_reloc+0x234>
   140002951:	90                   	nop
   140002952:	48 8b 4d b8          	mov    rcx,QWORD PTR [rbp-0x48]
   140002956:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   14000295a:	8b 00                	mov    eax,DWORD PTR [rax]
   14000295c:	89 c2                	mov    edx,eax
   14000295e:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   140002962:	48 01 c2             	add    rdx,rax
   140002965:	48 89 c8             	mov    rax,rcx
   140002968:	48 29 d0             	sub    rax,rdx
   14000296b:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
   14000296f:	48 8b 55 b8          	mov    rdx,QWORD PTR [rbp-0x48]
   140002973:	48 8b 45 d8          	mov    rax,QWORD PTR [rbp-0x28]
   140002977:	48 01 d0             	add    rax,rdx
   14000297a:	48 89 45 b8          	mov    QWORD PTR [rbp-0x48],rax
   14000297e:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002982:	8b 40 08             	mov    eax,DWORD PTR [rax+0x8]
   140002985:	25 ff 00 00 00       	and    eax,0xff
   14000298a:	89 45 d4             	mov    DWORD PTR [rbp-0x2c],eax
   14000298d:	83 7d d4 3f          	cmp    DWORD PTR [rbp-0x2c],0x3f
   140002991:	77 70                	ja     140002a03 <do_pseudo_reloc+0x2e5>
   140002993:	8b 45 d4             	mov    eax,DWORD PTR [rbp-0x2c]
   140002996:	ba 01 00 00 00       	mov    edx,0x1
   14000299b:	89 c1                	mov    ecx,eax
   14000299d:	48 d3 e2             	shl    rdx,cl
   1400029a0:	48 89 d0             	mov    rax,rdx
   1400029a3:	48 83 e8 01          	sub    rax,0x1
   1400029a7:	48 89 45 c8          	mov    QWORD PTR [rbp-0x38],rax
   1400029ab:	8b 45 d4             	mov    eax,DWORD PTR [rbp-0x2c]
   1400029ae:	83 e8 01             	sub    eax,0x1
   1400029b1:	48 c7 c2 ff ff ff ff 	mov    rdx,0xffffffffffffffff
   1400029b8:	89 c1                	mov    ecx,eax
   1400029ba:	48 d3 e2             	shl    rdx,cl
   1400029bd:	48 89 d0             	mov    rax,rdx
   1400029c0:	48 89 45 c0          	mov    QWORD PTR [rbp-0x40],rax
   1400029c4:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
   1400029c8:	48 39 45 c8          	cmp    QWORD PTR [rbp-0x38],rax
   1400029cc:	7c 0a                	jl     1400029d8 <do_pseudo_reloc+0x2ba>
   1400029ce:	48 8b 45 b8          	mov    rax,QWORD PTR [rbp-0x48]
   1400029d2:	48 39 45 c0          	cmp    QWORD PTR [rbp-0x40],rax
   1400029d6:	7e 2b                	jle    140002a03 <do_pseudo_reloc+0x2e5>
   1400029d8:	48 8b 55 b8          	mov    rdx,QWORD PTR [rbp-0x48]
   1400029dc:	4c 8b 45 d8          	mov    r8,QWORD PTR [rbp-0x28]
   1400029e0:	48 8b 4d e0          	mov    rcx,QWORD PTR [rbp-0x20]
   1400029e4:	8b 45 d4             	mov    eax,DWORD PTR [rbp-0x2c]
   1400029e7:	48 89 54 24 20       	mov    QWORD PTR [rsp+0x20],rdx
   1400029ec:	4d 89 c1             	mov    r9,r8
   1400029ef:	49 89 c8             	mov    r8,rcx
   1400029f2:	89 c2                	mov    edx,eax
   1400029f4:	48 8d 05 ad 4a 00 00 	lea    rax,[rip+0x4aad]        # 1400074a8 <.rdata+0x108>
   1400029fb:	48 89 c1             	mov    rcx,rax
   1400029fe:	e8 ad f8 ff ff       	call   1400022b0 <__report_error>
   140002a03:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002a07:	8b 40 08             	mov    eax,DWORD PTR [rax+0x8]
   140002a0a:	0f b6 c0             	movzx  eax,al
   140002a0d:	83 f8 40             	cmp    eax,0x40
   140002a10:	74 63                	je     140002a75 <do_pseudo_reloc+0x357>
   140002a12:	83 f8 40             	cmp    eax,0x40
   140002a15:	77 75                	ja     140002a8c <do_pseudo_reloc+0x36e>
   140002a17:	83 f8 20             	cmp    eax,0x20
   140002a1a:	74 41                	je     140002a5d <do_pseudo_reloc+0x33f>
   140002a1c:	83 f8 20             	cmp    eax,0x20
   140002a1f:	77 6b                	ja     140002a8c <do_pseudo_reloc+0x36e>
   140002a21:	83 f8 08             	cmp    eax,0x8
   140002a24:	74 07                	je     140002a2d <do_pseudo_reloc+0x30f>
   140002a26:	83 f8 10             	cmp    eax,0x10
   140002a29:	74 1a                	je     140002a45 <do_pseudo_reloc+0x327>
   140002a2b:	eb 5f                	jmp    140002a8c <do_pseudo_reloc+0x36e>
   140002a2d:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   140002a31:	48 8d 55 b8          	lea    rdx,[rbp-0x48]
   140002a35:	41 b8 01 00 00 00    	mov    r8d,0x1
   140002a3b:	48 89 c1             	mov    rcx,rax
   140002a3e:	e8 94 fc ff ff       	call   1400026d7 <__write_memory>
   140002a43:	eb 47                	jmp    140002a8c <do_pseudo_reloc+0x36e>
   140002a45:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   140002a49:	48 8d 55 b8          	lea    rdx,[rbp-0x48]
   140002a4d:	41 b8 02 00 00 00    	mov    r8d,0x2
   140002a53:	48 89 c1             	mov    rcx,rax
   140002a56:	e8 7c fc ff ff       	call   1400026d7 <__write_memory>
   140002a5b:	eb 2f                	jmp    140002a8c <do_pseudo_reloc+0x36e>
   140002a5d:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   140002a61:	48 8d 55 b8          	lea    rdx,[rbp-0x48]
   140002a65:	41 b8 04 00 00 00    	mov    r8d,0x4
   140002a6b:	48 89 c1             	mov    rcx,rax
   140002a6e:	e8 64 fc ff ff       	call   1400026d7 <__write_memory>
   140002a73:	eb 17                	jmp    140002a8c <do_pseudo_reloc+0x36e>
   140002a75:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   140002a79:	48 8d 55 b8          	lea    rdx,[rbp-0x48]
   140002a7d:	41 b8 08 00 00 00    	mov    r8d,0x8
   140002a83:	48 89 c1             	mov    rcx,rax
   140002a86:	e8 4c fc ff ff       	call   1400026d7 <__write_memory>
   140002a8b:	90                   	nop
   140002a8c:	48 83 45 f0 0c       	add    QWORD PTR [rbp-0x10],0xc
   140002a91:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002a95:	48 3b 45 18          	cmp    rax,QWORD PTR [rbp+0x18]
   140002a99:	0f 82 81 fd ff ff    	jb     140002820 <do_pseudo_reloc+0x102>
   140002a9f:	eb 01                	jmp    140002aa2 <do_pseudo_reloc+0x384>
   140002aa1:	90                   	nop
   140002aa2:	48 83 ec 80          	sub    rsp,0xffffffffffffff80
   140002aa6:	5d                   	pop    rbp
   140002aa7:	c3                   	ret

0000000140002aa8 <_pei386_runtime_relocator>:
   140002aa8:	55                   	push   rbp
   140002aa9:	48 89 e5             	mov    rbp,rsp
   140002aac:	48 83 ec 30          	sub    rsp,0x30
   140002ab0:	8b 05 46 96 00 00    	mov    eax,DWORD PTR [rip+0x9646]        # 14000c0fc <was_init.0>
   140002ab6:	85 c0                	test   eax,eax
   140002ab8:	0f 85 88 00 00 00    	jne    140002b46 <_pei386_runtime_relocator+0x9e>
   140002abe:	8b 05 38 96 00 00    	mov    eax,DWORD PTR [rip+0x9638]        # 14000c0fc <was_init.0>
   140002ac4:	83 c0 01             	add    eax,0x1
   140002ac7:	89 05 2f 96 00 00    	mov    DWORD PTR [rip+0x962f],eax        # 14000c0fc <was_init.0>
   140002acd:	e8 79 08 00 00       	call   14000334b <__mingw_GetSectionCount>
   140002ad2:	89 45 fc             	mov    DWORD PTR [rbp-0x4],eax
   140002ad5:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140002ad8:	48 63 d0             	movsxd rdx,eax
   140002adb:	48 89 d0             	mov    rax,rdx
   140002ade:	48 c1 e0 02          	shl    rax,0x2
   140002ae2:	48 01 d0             	add    rax,rdx
   140002ae5:	48 c1 e0 03          	shl    rax,0x3
   140002ae9:	48 83 c0 0f          	add    rax,0xf
   140002aed:	48 c1 e8 04          	shr    rax,0x4
   140002af1:	48 c1 e0 04          	shl    rax,0x4
   140002af5:	e8 e6 0b 00 00       	call   1400036e0 <___chkstk_ms>
   140002afa:	48 29 c4             	sub    rsp,rax
   140002afd:	48 8d 44 24 20       	lea    rax,[rsp+0x20]
   140002b02:	48 83 c0 0f          	add    rax,0xf
   140002b06:	48 c1 e8 04          	shr    rax,0x4
   140002b0a:	48 c1 e0 04          	shl    rax,0x4
   140002b0e:	48 89 05 db 95 00 00 	mov    QWORD PTR [rip+0x95db],rax        # 14000c0f0 <the_secs>
   140002b15:	c7 05 d9 95 00 00 00 	mov    DWORD PTR [rip+0x95d9],0x0        # 14000c0f8 <maxSections>
   140002b1c:	00 00 00 
   140002b1f:	4c 8b 05 ca 4a 00 00 	mov    r8,QWORD PTR [rip+0x4aca]        # 1400075f0 <.refptr.__image_base__>
   140002b26:	48 8b 05 83 4a 00 00 	mov    rax,QWORD PTR [rip+0x4a83]        # 1400075b0 <.refptr.__RUNTIME_PSEUDO_RELOC_LIST_END__>
   140002b2d:	48 89 c2             	mov    rdx,rax
   140002b30:	48 8b 05 89 4a 00 00 	mov    rax,QWORD PTR [rip+0x4a89]        # 1400075c0 <.refptr.__RUNTIME_PSEUDO_RELOC_LIST__>
   140002b37:	48 89 c1             	mov    rcx,rax
   140002b3a:	e8 df fb ff ff       	call   14000271e <do_pseudo_reloc>
   140002b3f:	e8 bb fa ff ff       	call   1400025ff <restore_modified_sections>
   140002b44:	eb 01                	jmp    140002b47 <_pei386_runtime_relocator+0x9f>
   140002b46:	90                   	nop
   140002b47:	48 89 ec             	mov    rsp,rbp
   140002b4a:	5d                   	pop    rbp
   140002b4b:	c3                   	ret
   140002b4c:	90                   	nop
   140002b4d:	90                   	nop
   140002b4e:	90                   	nop
   140002b4f:	90                   	nop

0000000140002b50 <__mingw_raise_matherr>:
   140002b50:	55                   	push   rbp
   140002b51:	48 89 e5             	mov    rbp,rsp
   140002b54:	48 83 ec 50          	sub    rsp,0x50
   140002b58:	89 4d 10             	mov    DWORD PTR [rbp+0x10],ecx
   140002b5b:	48 89 55 18          	mov    QWORD PTR [rbp+0x18],rdx
   140002b5f:	f2 0f 11 55 20       	movsd  QWORD PTR [rbp+0x20],xmm2
   140002b64:	f2 0f 11 5d 28       	movsd  QWORD PTR [rbp+0x28],xmm3
   140002b69:	48 8b 05 90 95 00 00 	mov    rax,QWORD PTR [rip+0x9590]        # 14000c100 <stUserMathErr>
   140002b70:	48 85 c0             	test   rax,rax
   140002b73:	74 3e                	je     140002bb3 <__mingw_raise_matherr+0x63>
   140002b75:	8b 45 10             	mov    eax,DWORD PTR [rbp+0x10]
   140002b78:	89 45 d0             	mov    DWORD PTR [rbp-0x30],eax
   140002b7b:	48 8b 45 18          	mov    rax,QWORD PTR [rbp+0x18]
   140002b7f:	48 89 45 d8          	mov    QWORD PTR [rbp-0x28],rax
   140002b83:	f2 0f 10 45 20       	movsd  xmm0,QWORD PTR [rbp+0x20]
   140002b88:	f2 0f 11 45 e0       	movsd  QWORD PTR [rbp-0x20],xmm0
   140002b8d:	f2 0f 10 45 28       	movsd  xmm0,QWORD PTR [rbp+0x28]
   140002b92:	f2 0f 11 45 e8       	movsd  QWORD PTR [rbp-0x18],xmm0
   140002b97:	f2 0f 10 45 30       	movsd  xmm0,QWORD PTR [rbp+0x30]
   140002b9c:	f2 0f 11 45 f0       	movsd  QWORD PTR [rbp-0x10],xmm0
   140002ba1:	48 8b 15 58 95 00 00 	mov    rdx,QWORD PTR [rip+0x9558]        # 14000c100 <stUserMathErr>
   140002ba8:	48 8d 45 d0          	lea    rax,[rbp-0x30]
   140002bac:	48 89 c1             	mov    rcx,rax
   140002baf:	ff d2                	call   rdx
   140002bb1:	eb 01                	jmp    140002bb4 <__mingw_raise_matherr+0x64>
   140002bb3:	90                   	nop
   140002bb4:	48 83 c4 50          	add    rsp,0x50
   140002bb8:	5d                   	pop    rbp
   140002bb9:	c3                   	ret

0000000140002bba <__mingw_setusermatherr>:
   140002bba:	55                   	push   rbp
   140002bbb:	48 89 e5             	mov    rbp,rsp
   140002bbe:	48 83 ec 20          	sub    rsp,0x20
   140002bc2:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140002bc6:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140002bca:	48 89 05 2f 95 00 00 	mov    QWORD PTR [rip+0x952f],rax        # 14000c100 <stUserMathErr>
   140002bd1:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140002bd5:	48 89 c1             	mov    rcx,rax
   140002bd8:	e8 a3 11 00 00       	call   140003d80 <__setusermatherr>
   140002bdd:	90                   	nop
   140002bde:	48 83 c4 20          	add    rsp,0x20
   140002be2:	5d                   	pop    rbp
   140002be3:	c3                   	ret
   140002be4:	90                   	nop
   140002be5:	90                   	nop
   140002be6:	90                   	nop
   140002be7:	90                   	nop
   140002be8:	90                   	nop
   140002be9:	90                   	nop
   140002bea:	90                   	nop
   140002beb:	90                   	nop
   140002bec:	90                   	nop
   140002bed:	90                   	nop
   140002bee:	90                   	nop
   140002bef:	90                   	nop

0000000140002bf0 <_gnu_exception_handler>:
   140002bf0:	55                   	push   rbp
   140002bf1:	48 89 e5             	mov    rbp,rsp
   140002bf4:	48 83 ec 30          	sub    rsp,0x30
   140002bf8:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140002bfc:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [rbp-0x4],0x0
   140002c03:	c7 45 f8 00 00 00 00 	mov    DWORD PTR [rbp-0x8],0x0
   140002c0a:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140002c0e:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140002c11:	8b 00                	mov    eax,DWORD PTR [rax]
   140002c13:	25 ff ff ff 20       	and    eax,0x20ffffff
   140002c18:	3d 43 43 47 20       	cmp    eax,0x20474343
   140002c1d:	75 1b                	jne    140002c3a <_gnu_exception_handler+0x4a>
   140002c1f:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140002c23:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140002c26:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   140002c29:	83 e0 01             	and    eax,0x1
   140002c2c:	85 c0                	test   eax,eax
   140002c2e:	75 0a                	jne    140002c3a <_gnu_exception_handler+0x4a>
   140002c30:	b8 ff ff ff ff       	mov    eax,0xffffffff
   140002c35:	e9 d3 01 00 00       	jmp    140002e0d <_gnu_exception_handler+0x21d>
   140002c3a:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140002c3e:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140002c41:	8b 00                	mov    eax,DWORD PTR [rax]
   140002c43:	3d 96 00 00 c0       	cmp    eax,0xc0000096
   140002c48:	0f 87 8d 01 00 00    	ja     140002ddb <_gnu_exception_handler+0x1eb>
   140002c4e:	3d 8c 00 00 c0       	cmp    eax,0xc000008c
   140002c53:	73 43                	jae    140002c98 <_gnu_exception_handler+0xa8>
   140002c55:	3d 1d 00 00 c0       	cmp    eax,0xc000001d
   140002c5a:	0f 84 bf 00 00 00    	je     140002d1f <_gnu_exception_handler+0x12f>
   140002c60:	3d 1d 00 00 c0       	cmp    eax,0xc000001d
   140002c65:	0f 87 70 01 00 00    	ja     140002ddb <_gnu_exception_handler+0x1eb>
   140002c6b:	3d 08 00 00 c0       	cmp    eax,0xc0000008
   140002c70:	0f 84 5c 01 00 00    	je     140002dd2 <_gnu_exception_handler+0x1e2>
   140002c76:	3d 08 00 00 c0       	cmp    eax,0xc0000008
   140002c7b:	0f 87 5a 01 00 00    	ja     140002ddb <_gnu_exception_handler+0x1eb>
   140002c81:	3d 02 00 00 80       	cmp    eax,0x80000002
   140002c86:	0f 84 46 01 00 00    	je     140002dd2 <_gnu_exception_handler+0x1e2>
   140002c8c:	3d 05 00 00 c0       	cmp    eax,0xc0000005
   140002c91:	74 35                	je     140002cc8 <_gnu_exception_handler+0xd8>
   140002c93:	e9 43 01 00 00       	jmp    140002ddb <_gnu_exception_handler+0x1eb>
   140002c98:	05 74 ff ff 3f       	add    eax,0x3fffff74
   140002c9d:	83 f8 0a             	cmp    eax,0xa
   140002ca0:	0f 87 35 01 00 00    	ja     140002ddb <_gnu_exception_handler+0x1eb>
   140002ca6:	89 c0                	mov    eax,eax
   140002ca8:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
   140002caf:	00 
   140002cb0:	48 8d 05 49 48 00 00 	lea    rax,[rip+0x4849]        # 140007500 <.rdata>
   140002cb7:	8b 04 02             	mov    eax,DWORD PTR [rdx+rax*1]
   140002cba:	48 98                	cdqe
   140002cbc:	48 8d 15 3d 48 00 00 	lea    rdx,[rip+0x483d]        # 140007500 <.rdata>
   140002cc3:	48 01 d0             	add    rax,rdx
   140002cc6:	ff e0                	jmp    rax
   140002cc8:	ba 00 00 00 00       	mov    edx,0x0
   140002ccd:	b9 0b 00 00 00       	mov    ecx,0xb
   140002cd2:	e8 71 11 00 00       	call   140003e48 <signal>
   140002cd7:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   140002cdb:	48 83 7d f0 01       	cmp    QWORD PTR [rbp-0x10],0x1
   140002ce0:	75 1b                	jne    140002cfd <_gnu_exception_handler+0x10d>
   140002ce2:	ba 01 00 00 00       	mov    edx,0x1
   140002ce7:	b9 0b 00 00 00       	mov    ecx,0xb
   140002cec:	e8 57 11 00 00       	call   140003e48 <signal>
   140002cf1:	c7 45 fc ff ff ff ff 	mov    DWORD PTR [rbp-0x4],0xffffffff
   140002cf8:	e9 e1 00 00 00       	jmp    140002dde <_gnu_exception_handler+0x1ee>
   140002cfd:	48 83 7d f0 00       	cmp    QWORD PTR [rbp-0x10],0x0
   140002d02:	0f 84 d6 00 00 00    	je     140002dde <_gnu_exception_handler+0x1ee>
   140002d08:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002d0c:	b9 0b 00 00 00       	mov    ecx,0xb
   140002d11:	ff d0                	call   rax
   140002d13:	c7 45 fc ff ff ff ff 	mov    DWORD PTR [rbp-0x4],0xffffffff
   140002d1a:	e9 bf 00 00 00       	jmp    140002dde <_gnu_exception_handler+0x1ee>
   140002d1f:	ba 00 00 00 00       	mov    edx,0x0
   140002d24:	b9 04 00 00 00       	mov    ecx,0x4
   140002d29:	e8 1a 11 00 00       	call   140003e48 <signal>
   140002d2e:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   140002d32:	48 83 7d f0 01       	cmp    QWORD PTR [rbp-0x10],0x1
   140002d37:	75 1b                	jne    140002d54 <_gnu_exception_handler+0x164>
   140002d39:	ba 01 00 00 00       	mov    edx,0x1
   140002d3e:	b9 04 00 00 00       	mov    ecx,0x4
   140002d43:	e8 00 11 00 00       	call   140003e48 <signal>
   140002d48:	c7 45 fc ff ff ff ff 	mov    DWORD PTR [rbp-0x4],0xffffffff
   140002d4f:	e9 8d 00 00 00       	jmp    140002de1 <_gnu_exception_handler+0x1f1>
   140002d54:	48 83 7d f0 00       	cmp    QWORD PTR [rbp-0x10],0x0
   140002d59:	0f 84 82 00 00 00    	je     140002de1 <_gnu_exception_handler+0x1f1>
   140002d5f:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002d63:	b9 04 00 00 00       	mov    ecx,0x4
   140002d68:	ff d0                	call   rax
   140002d6a:	c7 45 fc ff ff ff ff 	mov    DWORD PTR [rbp-0x4],0xffffffff
   140002d71:	eb 6e                	jmp    140002de1 <_gnu_exception_handler+0x1f1>
   140002d73:	c7 45 f8 01 00 00 00 	mov    DWORD PTR [rbp-0x8],0x1
   140002d7a:	ba 00 00 00 00       	mov    edx,0x0
   140002d7f:	b9 08 00 00 00       	mov    ecx,0x8
   140002d84:	e8 bf 10 00 00       	call   140003e48 <signal>
   140002d89:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   140002d8d:	48 83 7d f0 01       	cmp    QWORD PTR [rbp-0x10],0x1
   140002d92:	75 23                	jne    140002db7 <_gnu_exception_handler+0x1c7>
   140002d94:	ba 01 00 00 00       	mov    edx,0x1
   140002d99:	b9 08 00 00 00       	mov    ecx,0x8
   140002d9e:	e8 a5 10 00 00       	call   140003e48 <signal>
   140002da3:	83 7d f8 00          	cmp    DWORD PTR [rbp-0x8],0x0
   140002da7:	74 05                	je     140002dae <_gnu_exception_handler+0x1be>
   140002da9:	e8 f2 f4 ff ff       	call   1400022a0 <_fpreset>
   140002dae:	c7 45 fc ff ff ff ff 	mov    DWORD PTR [rbp-0x4],0xffffffff
   140002db5:	eb 2d                	jmp    140002de4 <_gnu_exception_handler+0x1f4>
   140002db7:	48 83 7d f0 00       	cmp    QWORD PTR [rbp-0x10],0x0
   140002dbc:	74 26                	je     140002de4 <_gnu_exception_handler+0x1f4>
   140002dbe:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002dc2:	b9 08 00 00 00       	mov    ecx,0x8
   140002dc7:	ff d0                	call   rax
   140002dc9:	c7 45 fc ff ff ff ff 	mov    DWORD PTR [rbp-0x4],0xffffffff
   140002dd0:	eb 12                	jmp    140002de4 <_gnu_exception_handler+0x1f4>
   140002dd2:	c7 45 fc ff ff ff ff 	mov    DWORD PTR [rbp-0x4],0xffffffff
   140002dd9:	eb 0a                	jmp    140002de5 <_gnu_exception_handler+0x1f5>
   140002ddb:	90                   	nop
   140002ddc:	eb 07                	jmp    140002de5 <_gnu_exception_handler+0x1f5>
   140002dde:	90                   	nop
   140002ddf:	eb 04                	jmp    140002de5 <_gnu_exception_handler+0x1f5>
   140002de1:	90                   	nop
   140002de2:	eb 01                	jmp    140002de5 <_gnu_exception_handler+0x1f5>
   140002de4:	90                   	nop
   140002de5:	83 7d fc 00          	cmp    DWORD PTR [rbp-0x4],0x0
   140002de9:	75 1f                	jne    140002e0a <_gnu_exception_handler+0x21a>
   140002deb:	48 8b 05 2e 93 00 00 	mov    rax,QWORD PTR [rip+0x932e]        # 14000c120 <__mingw_oldexcpt_handler>
   140002df2:	48 85 c0             	test   rax,rax
   140002df5:	74 13                	je     140002e0a <_gnu_exception_handler+0x21a>
   140002df7:	48 8b 15 22 93 00 00 	mov    rdx,QWORD PTR [rip+0x9322]        # 14000c120 <__mingw_oldexcpt_handler>
   140002dfe:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140002e02:	48 89 c1             	mov    rcx,rax
   140002e05:	ff d2                	call   rdx
   140002e07:	89 45 fc             	mov    DWORD PTR [rbp-0x4],eax
   140002e0a:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140002e0d:	48 83 c4 30          	add    rsp,0x30
   140002e11:	5d                   	pop    rbp
   140002e12:	c3                   	ret
   140002e13:	90                   	nop
   140002e14:	90                   	nop
   140002e15:	90                   	nop
   140002e16:	90                   	nop
   140002e17:	90                   	nop
   140002e18:	90                   	nop
   140002e19:	90                   	nop
   140002e1a:	90                   	nop
   140002e1b:	90                   	nop
   140002e1c:	90                   	nop
   140002e1d:	90                   	nop
   140002e1e:	90                   	nop
   140002e1f:	90                   	nop

0000000140002e20 <___w64_mingwthr_add_key_dtor>:
   140002e20:	55                   	push   rbp
   140002e21:	48 89 e5             	mov    rbp,rsp
   140002e24:	48 83 ec 30          	sub    rsp,0x30
   140002e28:	89 4d 10             	mov    DWORD PTR [rbp+0x10],ecx
   140002e2b:	48 89 55 18          	mov    QWORD PTR [rbp+0x18],rdx
   140002e2f:	8b 05 33 93 00 00    	mov    eax,DWORD PTR [rip+0x9333]        # 14000c168 <__mingwthr_cs_init>
   140002e35:	85 c0                	test   eax,eax
   140002e37:	75 07                	jne    140002e40 <___w64_mingwthr_add_key_dtor+0x20>
   140002e39:	b8 00 00 00 00       	mov    eax,0x0
   140002e3e:	eb 7b                	jmp    140002ebb <___w64_mingwthr_add_key_dtor+0x9b>
   140002e40:	ba 18 00 00 00       	mov    edx,0x18
   140002e45:	b9 01 00 00 00       	mov    ecx,0x1
   140002e4a:	e8 c1 0f 00 00       	call   140003e10 <calloc>
   140002e4f:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140002e53:	48 83 7d f8 00       	cmp    QWORD PTR [rbp-0x8],0x0
   140002e58:	75 07                	jne    140002e61 <___w64_mingwthr_add_key_dtor+0x41>
   140002e5a:	b8 ff ff ff ff       	mov    eax,0xffffffff
   140002e5f:	eb 5a                	jmp    140002ebb <___w64_mingwthr_add_key_dtor+0x9b>
   140002e61:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002e65:	8b 55 10             	mov    edx,DWORD PTR [rbp+0x10]
   140002e68:	89 10                	mov    DWORD PTR [rax],edx
   140002e6a:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002e6e:	48 8b 55 18          	mov    rdx,QWORD PTR [rbp+0x18]
   140002e72:	48 89 50 08          	mov    QWORD PTR [rax+0x8],rdx
   140002e76:	48 8d 05 c3 92 00 00 	lea    rax,[rip+0x92c3]        # 14000c140 <__mingwthr_cs>
   140002e7d:	48 89 c1             	mov    rcx,rax
   140002e80:	48 8b 05 91 a5 00 00 	mov    rax,QWORD PTR [rip+0xa591]        # 14000d418 <__imp_EnterCriticalSection>
   140002e87:	ff d0                	call   rax
   140002e89:	48 8b 15 e0 92 00 00 	mov    rdx,QWORD PTR [rip+0x92e0]        # 14000c170 <key_dtor_list>
   140002e90:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002e94:	48 89 50 10          	mov    QWORD PTR [rax+0x10],rdx
   140002e98:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002e9c:	48 89 05 cd 92 00 00 	mov    QWORD PTR [rip+0x92cd],rax        # 14000c170 <key_dtor_list>
   140002ea3:	48 8d 05 96 92 00 00 	lea    rax,[rip+0x9296]        # 14000c140 <__mingwthr_cs>
   140002eaa:	48 89 c1             	mov    rcx,rax
   140002ead:	48 8b 05 94 a5 00 00 	mov    rax,QWORD PTR [rip+0xa594]        # 14000d448 <__imp_LeaveCriticalSection>
   140002eb4:	ff d0                	call   rax
   140002eb6:	b8 00 00 00 00       	mov    eax,0x0
   140002ebb:	48 83 c4 30          	add    rsp,0x30
   140002ebf:	5d                   	pop    rbp
   140002ec0:	c3                   	ret

0000000140002ec1 <___w64_mingwthr_remove_key_dtor>:
   140002ec1:	55                   	push   rbp
   140002ec2:	48 89 e5             	mov    rbp,rsp
   140002ec5:	48 83 ec 30          	sub    rsp,0x30
   140002ec9:	89 4d 10             	mov    DWORD PTR [rbp+0x10],ecx
   140002ecc:	8b 05 96 92 00 00    	mov    eax,DWORD PTR [rip+0x9296]        # 14000c168 <__mingwthr_cs_init>
   140002ed2:	85 c0                	test   eax,eax
   140002ed4:	75 0a                	jne    140002ee0 <___w64_mingwthr_remove_key_dtor+0x1f>
   140002ed6:	b8 00 00 00 00       	mov    eax,0x0
   140002edb:	e9 9c 00 00 00       	jmp    140002f7c <___w64_mingwthr_remove_key_dtor+0xbb>
   140002ee0:	48 8d 05 59 92 00 00 	lea    rax,[rip+0x9259]        # 14000c140 <__mingwthr_cs>
   140002ee7:	48 89 c1             	mov    rcx,rax
   140002eea:	48 8b 05 27 a5 00 00 	mov    rax,QWORD PTR [rip+0xa527]        # 14000d418 <__imp_EnterCriticalSection>
   140002ef1:	ff d0                	call   rax
   140002ef3:	48 c7 45 f8 00 00 00 	mov    QWORD PTR [rbp-0x8],0x0
   140002efa:	00 
   140002efb:	48 8b 05 6e 92 00 00 	mov    rax,QWORD PTR [rip+0x926e]        # 14000c170 <key_dtor_list>
   140002f02:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   140002f06:	eb 55                	jmp    140002f5d <___w64_mingwthr_remove_key_dtor+0x9c>
   140002f08:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002f0c:	8b 00                	mov    eax,DWORD PTR [rax]
   140002f0e:	39 45 10             	cmp    DWORD PTR [rbp+0x10],eax
   140002f11:	75 36                	jne    140002f49 <___w64_mingwthr_remove_key_dtor+0x88>
   140002f13:	48 83 7d f8 00       	cmp    QWORD PTR [rbp-0x8],0x0
   140002f18:	75 11                	jne    140002f2b <___w64_mingwthr_remove_key_dtor+0x6a>
   140002f1a:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002f1e:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   140002f22:	48 89 05 47 92 00 00 	mov    QWORD PTR [rip+0x9247],rax        # 14000c170 <key_dtor_list>
   140002f29:	eb 10                	jmp    140002f3b <___w64_mingwthr_remove_key_dtor+0x7a>
   140002f2b:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002f2f:	48 8b 50 10          	mov    rdx,QWORD PTR [rax+0x10]
   140002f33:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002f37:	48 89 50 10          	mov    QWORD PTR [rax+0x10],rdx
   140002f3b:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002f3f:	48 89 c1             	mov    rcx,rax
   140002f42:	e8 d9 0e 00 00       	call   140003e20 <free>
   140002f47:	eb 1b                	jmp    140002f64 <___w64_mingwthr_remove_key_dtor+0xa3>
   140002f49:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002f4d:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140002f51:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002f55:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   140002f59:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   140002f5d:	48 83 7d f0 00       	cmp    QWORD PTR [rbp-0x10],0x0
   140002f62:	75 a4                	jne    140002f08 <___w64_mingwthr_remove_key_dtor+0x47>
   140002f64:	48 8d 05 d5 91 00 00 	lea    rax,[rip+0x91d5]        # 14000c140 <__mingwthr_cs>
   140002f6b:	48 89 c1             	mov    rcx,rax
   140002f6e:	48 8b 05 d3 a4 00 00 	mov    rax,QWORD PTR [rip+0xa4d3]        # 14000d448 <__imp_LeaveCriticalSection>
   140002f75:	ff d0                	call   rax
   140002f77:	b8 00 00 00 00       	mov    eax,0x0
   140002f7c:	48 83 c4 30          	add    rsp,0x30
   140002f80:	5d                   	pop    rbp
   140002f81:	c3                   	ret

0000000140002f82 <__mingwthr_run_key_dtors>:
   140002f82:	55                   	push   rbp
   140002f83:	48 89 e5             	mov    rbp,rsp
   140002f86:	48 83 ec 30          	sub    rsp,0x30
   140002f8a:	8b 05 d8 91 00 00    	mov    eax,DWORD PTR [rip+0x91d8]        # 14000c168 <__mingwthr_cs_init>
   140002f90:	85 c0                	test   eax,eax
   140002f92:	0f 84 82 00 00 00    	je     14000301a <__mingwthr_run_key_dtors+0x98>
   140002f98:	48 8d 05 a1 91 00 00 	lea    rax,[rip+0x91a1]        # 14000c140 <__mingwthr_cs>
   140002f9f:	48 89 c1             	mov    rcx,rax
   140002fa2:	48 8b 05 6f a4 00 00 	mov    rax,QWORD PTR [rip+0xa46f]        # 14000d418 <__imp_EnterCriticalSection>
   140002fa9:	ff d0                	call   rax
   140002fab:	48 8b 05 be 91 00 00 	mov    rax,QWORD PTR [rip+0x91be]        # 14000c170 <key_dtor_list>
   140002fb2:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140002fb6:	eb 46                	jmp    140002ffe <__mingwthr_run_key_dtors+0x7c>
   140002fb8:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002fbc:	8b 00                	mov    eax,DWORD PTR [rax]
   140002fbe:	89 c1                	mov    ecx,eax
   140002fc0:	48 8b 05 a1 a4 00 00 	mov    rax,QWORD PTR [rip+0xa4a1]        # 14000d468 <__imp_TlsGetValue>
   140002fc7:	ff d0                	call   rax
   140002fc9:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   140002fcd:	48 8b 05 54 a4 00 00 	mov    rax,QWORD PTR [rip+0xa454]        # 14000d428 <__imp_GetLastError>
   140002fd4:	ff d0                	call   rax
   140002fd6:	85 c0                	test   eax,eax
   140002fd8:	75 18                	jne    140002ff2 <__mingwthr_run_key_dtors+0x70>
   140002fda:	48 83 7d f0 00       	cmp    QWORD PTR [rbp-0x10],0x0
   140002fdf:	74 11                	je     140002ff2 <__mingwthr_run_key_dtors+0x70>
   140002fe1:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002fe5:	48 8b 50 08          	mov    rdx,QWORD PTR [rax+0x8]
   140002fe9:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140002fed:	48 89 c1             	mov    rcx,rax
   140002ff0:	ff d2                	call   rdx
   140002ff2:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140002ff6:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   140002ffa:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140002ffe:	48 83 7d f8 00       	cmp    QWORD PTR [rbp-0x8],0x0
   140003003:	75 b3                	jne    140002fb8 <__mingwthr_run_key_dtors+0x36>
   140003005:	48 8d 05 34 91 00 00 	lea    rax,[rip+0x9134]        # 14000c140 <__mingwthr_cs>
   14000300c:	48 89 c1             	mov    rcx,rax
   14000300f:	48 8b 05 32 a4 00 00 	mov    rax,QWORD PTR [rip+0xa432]        # 14000d448 <__imp_LeaveCriticalSection>
   140003016:	ff d0                	call   rax
   140003018:	eb 01                	jmp    14000301b <__mingwthr_run_key_dtors+0x99>
   14000301a:	90                   	nop
   14000301b:	48 83 c4 30          	add    rsp,0x30
   14000301f:	5d                   	pop    rbp
   140003020:	c3                   	ret

0000000140003021 <__mingw_TLScallback>:
   140003021:	55                   	push   rbp
   140003022:	48 89 e5             	mov    rbp,rsp
   140003025:	48 83 ec 30          	sub    rsp,0x30
   140003029:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   14000302d:	89 55 18             	mov    DWORD PTR [rbp+0x18],edx
   140003030:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   140003034:	83 7d 18 03          	cmp    DWORD PTR [rbp+0x18],0x3
   140003038:	0f 84 cc 00 00 00    	je     14000310a <__mingw_TLScallback+0xe9>
   14000303e:	83 7d 18 03          	cmp    DWORD PTR [rbp+0x18],0x3
   140003042:	0f 87 ca 00 00 00    	ja     140003112 <__mingw_TLScallback+0xf1>
   140003048:	83 7d 18 02          	cmp    DWORD PTR [rbp+0x18],0x2
   14000304c:	0f 84 b1 00 00 00    	je     140003103 <__mingw_TLScallback+0xe2>
   140003052:	83 7d 18 02          	cmp    DWORD PTR [rbp+0x18],0x2
   140003056:	0f 87 b6 00 00 00    	ja     140003112 <__mingw_TLScallback+0xf1>
   14000305c:	83 7d 18 00          	cmp    DWORD PTR [rbp+0x18],0x0
   140003060:	74 33                	je     140003095 <__mingw_TLScallback+0x74>
   140003062:	83 7d 18 01          	cmp    DWORD PTR [rbp+0x18],0x1
   140003066:	0f 85 a6 00 00 00    	jne    140003112 <__mingw_TLScallback+0xf1>
   14000306c:	8b 05 f6 90 00 00    	mov    eax,DWORD PTR [rip+0x90f6]        # 14000c168 <__mingwthr_cs_init>
   140003072:	85 c0                	test   eax,eax
   140003074:	75 13                	jne    140003089 <__mingw_TLScallback+0x68>
   140003076:	48 8d 05 c3 90 00 00 	lea    rax,[rip+0x90c3]        # 14000c140 <__mingwthr_cs>
   14000307d:	48 89 c1             	mov    rcx,rax
   140003080:	48 8b 05 b9 a3 00 00 	mov    rax,QWORD PTR [rip+0xa3b9]        # 14000d440 <__imp_InitializeCriticalSection>
   140003087:	ff d0                	call   rax
   140003089:	c7 05 d5 90 00 00 01 	mov    DWORD PTR [rip+0x90d5],0x1        # 14000c168 <__mingwthr_cs_init>
   140003090:	00 00 00 
   140003093:	eb 7d                	jmp    140003112 <__mingw_TLScallback+0xf1>
   140003095:	e8 e8 fe ff ff       	call   140002f82 <__mingwthr_run_key_dtors>
   14000309a:	8b 05 c8 90 00 00    	mov    eax,DWORD PTR [rip+0x90c8]        # 14000c168 <__mingwthr_cs_init>
   1400030a0:	83 f8 01             	cmp    eax,0x1
   1400030a3:	75 6c                	jne    140003111 <__mingw_TLScallback+0xf0>
   1400030a5:	48 8b 05 c4 90 00 00 	mov    rax,QWORD PTR [rip+0x90c4]        # 14000c170 <key_dtor_list>
   1400030ac:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400030b0:	eb 20                	jmp    1400030d2 <__mingw_TLScallback+0xb1>
   1400030b2:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400030b6:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   1400030ba:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   1400030be:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400030c2:	48 89 c1             	mov    rcx,rax
   1400030c5:	e8 56 0d 00 00       	call   140003e20 <free>
   1400030ca:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   1400030ce:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400030d2:	48 83 7d f8 00       	cmp    QWORD PTR [rbp-0x8],0x0
   1400030d7:	75 d9                	jne    1400030b2 <__mingw_TLScallback+0x91>
   1400030d9:	48 c7 05 8c 90 00 00 	mov    QWORD PTR [rip+0x908c],0x0        # 14000c170 <key_dtor_list>
   1400030e0:	00 00 00 00 
   1400030e4:	c7 05 7a 90 00 00 00 	mov    DWORD PTR [rip+0x907a],0x0        # 14000c168 <__mingwthr_cs_init>
   1400030eb:	00 00 00 
   1400030ee:	48 8d 05 4b 90 00 00 	lea    rax,[rip+0x904b]        # 14000c140 <__mingwthr_cs>
   1400030f5:	48 89 c1             	mov    rcx,rax
   1400030f8:	48 8b 05 11 a3 00 00 	mov    rax,QWORD PTR [rip+0xa311]        # 14000d410 <__imp_DeleteCriticalSection>
   1400030ff:	ff d0                	call   rax
   140003101:	eb 0e                	jmp    140003111 <__mingw_TLScallback+0xf0>
   140003103:	e8 98 f1 ff ff       	call   1400022a0 <_fpreset>
   140003108:	eb 08                	jmp    140003112 <__mingw_TLScallback+0xf1>
   14000310a:	e8 73 fe ff ff       	call   140002f82 <__mingwthr_run_key_dtors>
   14000310f:	eb 01                	jmp    140003112 <__mingw_TLScallback+0xf1>
   140003111:	90                   	nop
   140003112:	b8 01 00 00 00       	mov    eax,0x1
   140003117:	48 83 c4 30          	add    rsp,0x30
   14000311b:	5d                   	pop    rbp
   14000311c:	c3                   	ret
   14000311d:	90                   	nop
   14000311e:	90                   	nop
   14000311f:	90                   	nop

0000000140003120 <_ValidateImageBase>:
   140003120:	55                   	push   rbp
   140003121:	48 89 e5             	mov    rbp,rsp
   140003124:	48 83 ec 20          	sub    rsp,0x20
   140003128:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   14000312c:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140003130:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140003134:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140003138:	0f b7 00             	movzx  eax,WORD PTR [rax]
   14000313b:	66 3d 4d 5a          	cmp    ax,0x5a4d
   14000313f:	74 07                	je     140003148 <_ValidateImageBase+0x28>
   140003141:	b8 00 00 00 00       	mov    eax,0x0
   140003146:	eb 4e                	jmp    140003196 <_ValidateImageBase+0x76>
   140003148:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   14000314c:	8b 40 3c             	mov    eax,DWORD PTR [rax+0x3c]
   14000314f:	48 63 d0             	movsxd rdx,eax
   140003152:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140003156:	48 01 d0             	add    rax,rdx
   140003159:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   14000315d:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140003161:	8b 00                	mov    eax,DWORD PTR [rax]
   140003163:	3d 50 45 00 00       	cmp    eax,0x4550
   140003168:	74 07                	je     140003171 <_ValidateImageBase+0x51>
   14000316a:	b8 00 00 00 00       	mov    eax,0x0
   14000316f:	eb 25                	jmp    140003196 <_ValidateImageBase+0x76>
   140003171:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140003175:	48 83 c0 18          	add    rax,0x18
   140003179:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   14000317d:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140003181:	0f b7 00             	movzx  eax,WORD PTR [rax]
   140003184:	66 3d 0b 02          	cmp    ax,0x20b
   140003188:	74 07                	je     140003191 <_ValidateImageBase+0x71>
   14000318a:	b8 00 00 00 00       	mov    eax,0x0
   14000318f:	eb 05                	jmp    140003196 <_ValidateImageBase+0x76>
   140003191:	b8 01 00 00 00       	mov    eax,0x1
   140003196:	48 83 c4 20          	add    rsp,0x20
   14000319a:	5d                   	pop    rbp
   14000319b:	c3                   	ret

000000014000319c <_FindPESection>:
   14000319c:	55                   	push   rbp
   14000319d:	48 89 e5             	mov    rbp,rsp
   1400031a0:	48 83 ec 20          	sub    rsp,0x20
   1400031a4:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   1400031a8:	48 89 55 18          	mov    QWORD PTR [rbp+0x18],rdx
   1400031ac:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   1400031b0:	8b 40 3c             	mov    eax,DWORD PTR [rax+0x3c]
   1400031b3:	48 63 d0             	movsxd rdx,eax
   1400031b6:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   1400031ba:	48 01 d0             	add    rax,rdx
   1400031bd:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   1400031c1:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [rbp-0xc],0x0
   1400031c8:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   1400031cc:	0f b7 40 14          	movzx  eax,WORD PTR [rax+0x14]
   1400031d0:	0f b7 d0             	movzx  edx,ax
   1400031d3:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   1400031d7:	48 01 d0             	add    rax,rdx
   1400031da:	48 83 c0 18          	add    rax,0x18
   1400031de:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400031e2:	eb 36                	jmp    14000321a <_FindPESection+0x7e>
   1400031e4:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400031e8:	8b 40 0c             	mov    eax,DWORD PTR [rax+0xc]
   1400031eb:	89 c0                	mov    eax,eax
   1400031ed:	48 39 45 18          	cmp    QWORD PTR [rbp+0x18],rax
   1400031f1:	72 1e                	jb     140003211 <_FindPESection+0x75>
   1400031f3:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400031f7:	8b 50 0c             	mov    edx,DWORD PTR [rax+0xc]
   1400031fa:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400031fe:	8b 40 08             	mov    eax,DWORD PTR [rax+0x8]
   140003201:	01 d0                	add    eax,edx
   140003203:	89 c0                	mov    eax,eax
   140003205:	48 39 45 18          	cmp    QWORD PTR [rbp+0x18],rax
   140003209:	73 06                	jae    140003211 <_FindPESection+0x75>
   14000320b:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   14000320f:	eb 1e                	jmp    14000322f <_FindPESection+0x93>
   140003211:	83 45 f4 01          	add    DWORD PTR [rbp-0xc],0x1
   140003215:	48 83 45 f8 28       	add    QWORD PTR [rbp-0x8],0x28
   14000321a:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   14000321e:	0f b7 40 06          	movzx  eax,WORD PTR [rax+0x6]
   140003222:	0f b7 c0             	movzx  eax,ax
   140003225:	39 45 f4             	cmp    DWORD PTR [rbp-0xc],eax
   140003228:	72 ba                	jb     1400031e4 <_FindPESection+0x48>
   14000322a:	b8 00 00 00 00       	mov    eax,0x0
   14000322f:	48 83 c4 20          	add    rsp,0x20
   140003233:	5d                   	pop    rbp
   140003234:	c3                   	ret

0000000140003235 <_FindPESectionByName>:
   140003235:	55                   	push   rbp
   140003236:	48 89 e5             	mov    rbp,rsp
   140003239:	48 83 ec 40          	sub    rsp,0x40
   14000323d:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140003241:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140003245:	48 89 c1             	mov    rcx,rax
   140003248:	e8 03 0c 00 00       	call   140003e50 <strlen>
   14000324d:	48 83 f8 08          	cmp    rax,0x8
   140003251:	76 0a                	jbe    14000325d <_FindPESectionByName+0x28>
   140003253:	b8 00 00 00 00       	mov    eax,0x0
   140003258:	e9 98 00 00 00       	jmp    1400032f5 <_FindPESectionByName+0xc0>
   14000325d:	48 8b 05 8c 43 00 00 	mov    rax,QWORD PTR [rip+0x438c]        # 1400075f0 <.refptr.__image_base__>
   140003264:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   140003268:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   14000326c:	48 89 c1             	mov    rcx,rax
   14000326f:	e8 ac fe ff ff       	call   140003120 <_ValidateImageBase>
   140003274:	85 c0                	test   eax,eax
   140003276:	75 07                	jne    14000327f <_FindPESectionByName+0x4a>
   140003278:	b8 00 00 00 00       	mov    eax,0x0
   14000327d:	eb 76                	jmp    1400032f5 <_FindPESectionByName+0xc0>
   14000327f:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140003283:	8b 40 3c             	mov    eax,DWORD PTR [rax+0x3c]
   140003286:	48 63 d0             	movsxd rdx,eax
   140003289:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   14000328d:	48 01 d0             	add    rax,rdx
   140003290:	48 89 45 e0          	mov    QWORD PTR [rbp-0x20],rax
   140003294:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [rbp-0xc],0x0
   14000329b:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   14000329f:	0f b7 40 14          	movzx  eax,WORD PTR [rax+0x14]
   1400032a3:	0f b7 d0             	movzx  edx,ax
   1400032a6:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   1400032aa:	48 01 d0             	add    rax,rdx
   1400032ad:	48 83 c0 18          	add    rax,0x18
   1400032b1:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400032b5:	eb 29                	jmp    1400032e0 <_FindPESectionByName+0xab>
   1400032b7:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400032bb:	48 8b 55 10          	mov    rdx,QWORD PTR [rbp+0x10]
   1400032bf:	41 b8 08 00 00 00    	mov    r8d,0x8
   1400032c5:	48 89 c1             	mov    rcx,rax
   1400032c8:	e8 8b 0b 00 00       	call   140003e58 <strncmp>
   1400032cd:	85 c0                	test   eax,eax
   1400032cf:	75 06                	jne    1400032d7 <_FindPESectionByName+0xa2>
   1400032d1:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400032d5:	eb 1e                	jmp    1400032f5 <_FindPESectionByName+0xc0>
   1400032d7:	83 45 f4 01          	add    DWORD PTR [rbp-0xc],0x1
   1400032db:	48 83 45 f8 28       	add    QWORD PTR [rbp-0x8],0x28
   1400032e0:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   1400032e4:	0f b7 40 06          	movzx  eax,WORD PTR [rax+0x6]
   1400032e8:	0f b7 c0             	movzx  eax,ax
   1400032eb:	39 45 f4             	cmp    DWORD PTR [rbp-0xc],eax
   1400032ee:	72 c7                	jb     1400032b7 <_FindPESectionByName+0x82>
   1400032f0:	b8 00 00 00 00       	mov    eax,0x0
   1400032f5:	48 83 c4 40          	add    rsp,0x40
   1400032f9:	5d                   	pop    rbp
   1400032fa:	c3                   	ret

00000001400032fb <__mingw_GetSectionForAddress>:
   1400032fb:	55                   	push   rbp
   1400032fc:	48 89 e5             	mov    rbp,rsp
   1400032ff:	48 83 ec 30          	sub    rsp,0x30
   140003303:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140003307:	48 8b 05 e2 42 00 00 	mov    rax,QWORD PTR [rip+0x42e2]        # 1400075f0 <.refptr.__image_base__>
   14000330e:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140003312:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140003316:	48 89 c1             	mov    rcx,rax
   140003319:	e8 02 fe ff ff       	call   140003120 <_ValidateImageBase>
   14000331e:	85 c0                	test   eax,eax
   140003320:	75 07                	jne    140003329 <__mingw_GetSectionForAddress+0x2e>
   140003322:	b8 00 00 00 00       	mov    eax,0x0
   140003327:	eb 1c                	jmp    140003345 <__mingw_GetSectionForAddress+0x4a>
   140003329:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   14000332d:	48 2b 45 f8          	sub    rax,QWORD PTR [rbp-0x8]
   140003331:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   140003335:	48 8b 55 f0          	mov    rdx,QWORD PTR [rbp-0x10]
   140003339:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   14000333d:	48 89 c1             	mov    rcx,rax
   140003340:	e8 57 fe ff ff       	call   14000319c <_FindPESection>
   140003345:	48 83 c4 30          	add    rsp,0x30
   140003349:	5d                   	pop    rbp
   14000334a:	c3                   	ret

000000014000334b <__mingw_GetSectionCount>:
   14000334b:	55                   	push   rbp
   14000334c:	48 89 e5             	mov    rbp,rsp
   14000334f:	48 83 ec 30          	sub    rsp,0x30
   140003353:	48 8b 05 96 42 00 00 	mov    rax,QWORD PTR [rip+0x4296]        # 1400075f0 <.refptr.__image_base__>
   14000335a:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   14000335e:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140003362:	48 89 c1             	mov    rcx,rax
   140003365:	e8 b6 fd ff ff       	call   140003120 <_ValidateImageBase>
   14000336a:	85 c0                	test   eax,eax
   14000336c:	75 07                	jne    140003375 <__mingw_GetSectionCount+0x2a>
   14000336e:	b8 00 00 00 00       	mov    eax,0x0
   140003373:	eb 20                	jmp    140003395 <__mingw_GetSectionCount+0x4a>
   140003375:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140003379:	8b 40 3c             	mov    eax,DWORD PTR [rax+0x3c]
   14000337c:	48 63 d0             	movsxd rdx,eax
   14000337f:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140003383:	48 01 d0             	add    rax,rdx
   140003386:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   14000338a:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   14000338e:	0f b7 40 06          	movzx  eax,WORD PTR [rax+0x6]
   140003392:	0f b7 c0             	movzx  eax,ax
   140003395:	48 83 c4 30          	add    rsp,0x30
   140003399:	5d                   	pop    rbp
   14000339a:	c3                   	ret

000000014000339b <_FindPESectionExec>:
   14000339b:	55                   	push   rbp
   14000339c:	48 89 e5             	mov    rbp,rsp
   14000339f:	48 83 ec 40          	sub    rsp,0x40
   1400033a3:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   1400033a7:	48 8b 05 42 42 00 00 	mov    rax,QWORD PTR [rip+0x4242]        # 1400075f0 <.refptr.__image_base__>
   1400033ae:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   1400033b2:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   1400033b6:	48 89 c1             	mov    rcx,rax
   1400033b9:	e8 62 fd ff ff       	call   140003120 <_ValidateImageBase>
   1400033be:	85 c0                	test   eax,eax
   1400033c0:	75 07                	jne    1400033c9 <_FindPESectionExec+0x2e>
   1400033c2:	b8 00 00 00 00       	mov    eax,0x0
   1400033c7:	eb 78                	jmp    140003441 <_FindPESectionExec+0xa6>
   1400033c9:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   1400033cd:	8b 40 3c             	mov    eax,DWORD PTR [rax+0x3c]
   1400033d0:	48 63 d0             	movsxd rdx,eax
   1400033d3:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   1400033d7:	48 01 d0             	add    rax,rdx
   1400033da:	48 89 45 e0          	mov    QWORD PTR [rbp-0x20],rax
   1400033de:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [rbp-0xc],0x0
   1400033e5:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   1400033e9:	0f b7 40 14          	movzx  eax,WORD PTR [rax+0x14]
   1400033ed:	0f b7 d0             	movzx  edx,ax
   1400033f0:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   1400033f4:	48 01 d0             	add    rax,rdx
   1400033f7:	48 83 c0 18          	add    rax,0x18
   1400033fb:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   1400033ff:	eb 2b                	jmp    14000342c <_FindPESectionExec+0x91>
   140003401:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140003405:	8b 40 24             	mov    eax,DWORD PTR [rax+0x24]
   140003408:	25 00 00 00 20       	and    eax,0x20000000
   14000340d:	85 c0                	test   eax,eax
   14000340f:	74 12                	je     140003423 <_FindPESectionExec+0x88>
   140003411:	48 83 7d 10 00       	cmp    QWORD PTR [rbp+0x10],0x0
   140003416:	75 06                	jne    14000341e <_FindPESectionExec+0x83>
   140003418:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   14000341c:	eb 23                	jmp    140003441 <_FindPESectionExec+0xa6>
   14000341e:	48 83 6d 10 01       	sub    QWORD PTR [rbp+0x10],0x1
   140003423:	83 45 f4 01          	add    DWORD PTR [rbp-0xc],0x1
   140003427:	48 83 45 f8 28       	add    QWORD PTR [rbp-0x8],0x28
   14000342c:	48 8b 45 e0          	mov    rax,QWORD PTR [rbp-0x20]
   140003430:	0f b7 40 06          	movzx  eax,WORD PTR [rax+0x6]
   140003434:	0f b7 c0             	movzx  eax,ax
   140003437:	39 45 f4             	cmp    DWORD PTR [rbp-0xc],eax
   14000343a:	72 c5                	jb     140003401 <_FindPESectionExec+0x66>
   14000343c:	b8 00 00 00 00       	mov    eax,0x0
   140003441:	48 83 c4 40          	add    rsp,0x40
   140003445:	5d                   	pop    rbp
   140003446:	c3                   	ret

0000000140003447 <_GetPEImageBase>:
   140003447:	55                   	push   rbp
   140003448:	48 89 e5             	mov    rbp,rsp
   14000344b:	48 83 ec 30          	sub    rsp,0x30
   14000344f:	48 8b 05 9a 41 00 00 	mov    rax,QWORD PTR [rip+0x419a]        # 1400075f0 <.refptr.__image_base__>
   140003456:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   14000345a:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   14000345e:	48 89 c1             	mov    rcx,rax
   140003461:	e8 ba fc ff ff       	call   140003120 <_ValidateImageBase>
   140003466:	85 c0                	test   eax,eax
   140003468:	75 07                	jne    140003471 <_GetPEImageBase+0x2a>
   14000346a:	b8 00 00 00 00       	mov    eax,0x0
   14000346f:	eb 04                	jmp    140003475 <_GetPEImageBase+0x2e>
   140003471:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140003475:	48 83 c4 30          	add    rsp,0x30
   140003479:	5d                   	pop    rbp
   14000347a:	c3                   	ret

000000014000347b <_IsNonwritableInCurrentImage>:
   14000347b:	55                   	push   rbp
   14000347c:	48 89 e5             	mov    rbp,rsp
   14000347f:	48 83 ec 40          	sub    rsp,0x40
   140003483:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140003487:	48 8b 05 62 41 00 00 	mov    rax,QWORD PTR [rip+0x4162]        # 1400075f0 <.refptr.__image_base__>
   14000348e:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   140003492:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140003496:	48 89 c1             	mov    rcx,rax
   140003499:	e8 82 fc ff ff       	call   140003120 <_ValidateImageBase>
   14000349e:	85 c0                	test   eax,eax
   1400034a0:	75 07                	jne    1400034a9 <_IsNonwritableInCurrentImage+0x2e>
   1400034a2:	b8 00 00 00 00       	mov    eax,0x0
   1400034a7:	eb 3d                	jmp    1400034e6 <_IsNonwritableInCurrentImage+0x6b>
   1400034a9:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   1400034ad:	48 2b 45 f8          	sub    rax,QWORD PTR [rbp-0x8]
   1400034b1:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   1400034b5:	48 8b 55 f0          	mov    rdx,QWORD PTR [rbp-0x10]
   1400034b9:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400034bd:	48 89 c1             	mov    rcx,rax
   1400034c0:	e8 d7 fc ff ff       	call   14000319c <_FindPESection>
   1400034c5:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   1400034c9:	48 83 7d e8 00       	cmp    QWORD PTR [rbp-0x18],0x0
   1400034ce:	75 07                	jne    1400034d7 <_IsNonwritableInCurrentImage+0x5c>
   1400034d0:	b8 00 00 00 00       	mov    eax,0x0
   1400034d5:	eb 0f                	jmp    1400034e6 <_IsNonwritableInCurrentImage+0x6b>
   1400034d7:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   1400034db:	8b 40 24             	mov    eax,DWORD PTR [rax+0x24]
   1400034de:	f7 d0                	not    eax
   1400034e0:	c1 e8 1f             	shr    eax,0x1f
   1400034e3:	0f b6 c0             	movzx  eax,al
   1400034e6:	48 83 c4 40          	add    rsp,0x40
   1400034ea:	5d                   	pop    rbp
   1400034eb:	c3                   	ret

00000001400034ec <__mingw_enum_import_library_names>:
   1400034ec:	55                   	push   rbp
   1400034ed:	48 89 e5             	mov    rbp,rsp
   1400034f0:	48 83 ec 50          	sub    rsp,0x50
   1400034f4:	89 4d 10             	mov    DWORD PTR [rbp+0x10],ecx
   1400034f7:	48 8b 05 f2 40 00 00 	mov    rax,QWORD PTR [rip+0x40f2]        # 1400075f0 <.refptr.__image_base__>
   1400034fe:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   140003502:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140003506:	48 89 c1             	mov    rcx,rax
   140003509:	e8 12 fc ff ff       	call   140003120 <_ValidateImageBase>
   14000350e:	85 c0                	test   eax,eax
   140003510:	75 0a                	jne    14000351c <__mingw_enum_import_library_names+0x30>
   140003512:	b8 00 00 00 00       	mov    eax,0x0
   140003517:	e9 ab 00 00 00       	jmp    1400035c7 <__mingw_enum_import_library_names+0xdb>
   14000351c:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140003520:	8b 40 3c             	mov    eax,DWORD PTR [rax+0x3c]
   140003523:	48 63 d0             	movsxd rdx,eax
   140003526:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   14000352a:	48 01 d0             	add    rax,rdx
   14000352d:	48 89 45 e8          	mov    QWORD PTR [rbp-0x18],rax
   140003531:	48 8b 45 e8          	mov    rax,QWORD PTR [rbp-0x18]
   140003535:	8b 80 90 00 00 00    	mov    eax,DWORD PTR [rax+0x90]
   14000353b:	89 45 e4             	mov    DWORD PTR [rbp-0x1c],eax
   14000353e:	83 7d e4 00          	cmp    DWORD PTR [rbp-0x1c],0x0
   140003542:	75 07                	jne    14000354b <__mingw_enum_import_library_names+0x5f>
   140003544:	b8 00 00 00 00       	mov    eax,0x0
   140003549:	eb 7c                	jmp    1400035c7 <__mingw_enum_import_library_names+0xdb>
   14000354b:	8b 55 e4             	mov    edx,DWORD PTR [rbp-0x1c]
   14000354e:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140003552:	48 89 c1             	mov    rcx,rax
   140003555:	e8 42 fc ff ff       	call   14000319c <_FindPESection>
   14000355a:	48 89 45 d8          	mov    QWORD PTR [rbp-0x28],rax
   14000355e:	48 83 7d d8 00       	cmp    QWORD PTR [rbp-0x28],0x0
   140003563:	75 07                	jne    14000356c <__mingw_enum_import_library_names+0x80>
   140003565:	b8 00 00 00 00       	mov    eax,0x0
   14000356a:	eb 5b                	jmp    1400035c7 <__mingw_enum_import_library_names+0xdb>
   14000356c:	8b 55 e4             	mov    edx,DWORD PTR [rbp-0x1c]
   14000356f:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   140003573:	48 01 d0             	add    rax,rdx
   140003576:	48 89 45 f8          	mov    QWORD PTR [rbp-0x8],rax
   14000357a:	48 83 7d f8 00       	cmp    QWORD PTR [rbp-0x8],0x0
   14000357f:	75 07                	jne    140003588 <__mingw_enum_import_library_names+0x9c>
   140003581:	b8 00 00 00 00       	mov    eax,0x0
   140003586:	eb 3f                	jmp    1400035c7 <__mingw_enum_import_library_names+0xdb>
   140003588:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   14000358c:	8b 40 04             	mov    eax,DWORD PTR [rax+0x4]
   14000358f:	85 c0                	test   eax,eax
   140003591:	75 0b                	jne    14000359e <__mingw_enum_import_library_names+0xb2>
   140003593:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   140003597:	8b 40 0c             	mov    eax,DWORD PTR [rax+0xc]
   14000359a:	85 c0                	test   eax,eax
   14000359c:	74 23                	je     1400035c1 <__mingw_enum_import_library_names+0xd5>
   14000359e:	83 7d 10 00          	cmp    DWORD PTR [rbp+0x10],0x0
   1400035a2:	7f 12                	jg     1400035b6 <__mingw_enum_import_library_names+0xca>
   1400035a4:	48 8b 45 f8          	mov    rax,QWORD PTR [rbp-0x8]
   1400035a8:	8b 40 0c             	mov    eax,DWORD PTR [rax+0xc]
   1400035ab:	89 c2                	mov    edx,eax
   1400035ad:	48 8b 45 f0          	mov    rax,QWORD PTR [rbp-0x10]
   1400035b1:	48 01 d0             	add    rax,rdx
   1400035b4:	eb 11                	jmp    1400035c7 <__mingw_enum_import_library_names+0xdb>
   1400035b6:	83 6d 10 01          	sub    DWORD PTR [rbp+0x10],0x1
   1400035ba:	48 83 45 f8 14       	add    QWORD PTR [rbp-0x8],0x14
   1400035bf:	eb c7                	jmp    140003588 <__mingw_enum_import_library_names+0x9c>
   1400035c1:	90                   	nop
   1400035c2:	b8 00 00 00 00       	mov    eax,0x0
   1400035c7:	48 83 c4 50          	add    rsp,0x50
   1400035cb:	5d                   	pop    rbp
   1400035cc:	c3                   	ret
   1400035cd:	90                   	nop
   1400035ce:	90                   	nop
   1400035cf:	90                   	nop

00000001400035d0 <SDL_SetRenderDrawColor>:
   1400035d0:	ff 25 72 a0 00 00    	jmp    QWORD PTR [rip+0xa072]        # 14000d648 <__imp_SDL_SetRenderDrawColor>
   1400035d6:	90                   	nop
   1400035d7:	90                   	nop

00000001400035d8 <SDL_RenderPresent>:
   1400035d8:	ff 25 62 a0 00 00    	jmp    QWORD PTR [rip+0xa062]        # 14000d640 <__imp_SDL_RenderPresent>
   1400035de:	90                   	nop
   1400035df:	90                   	nop

00000001400035e0 <SDL_RenderPoint>:
   1400035e0:	ff 25 52 a0 00 00    	jmp    QWORD PTR [rip+0xa052]        # 14000d638 <__imp_SDL_RenderPoint>
   1400035e6:	90                   	nop
   1400035e7:	90                   	nop

00000001400035e8 <SDL_RenderLine>:
   1400035e8:	ff 25 42 a0 00 00    	jmp    QWORD PTR [rip+0xa042]        # 14000d630 <__imp_SDL_RenderLine>
   1400035ee:	90                   	nop
   1400035ef:	90                   	nop

00000001400035f0 <SDL_RenderFillRect>:
   1400035f0:	ff 25 32 a0 00 00    	jmp    QWORD PTR [rip+0xa032]        # 14000d628 <__imp_SDL_RenderFillRect>
   1400035f6:	90                   	nop
   1400035f7:	90                   	nop

00000001400035f8 <SDL_RenderClear>:
   1400035f8:	ff 25 22 a0 00 00    	jmp    QWORD PTR [rip+0xa022]        # 14000d620 <__imp_SDL_RenderClear>
   1400035fe:	90                   	nop
   1400035ff:	90                   	nop

0000000140003600 <SDL_Quit>:
   140003600:	ff 25 12 a0 00 00    	jmp    QWORD PTR [rip+0xa012]        # 14000d618 <__imp_SDL_Quit>
   140003606:	90                   	nop
   140003607:	90                   	nop

0000000140003608 <SDL_PollEvent>:
   140003608:	ff 25 02 a0 00 00    	jmp    QWORD PTR [rip+0xa002]        # 14000d610 <__imp_SDL_PollEvent>
   14000360e:	90                   	nop
   14000360f:	90                   	nop

0000000140003610 <SDL_Init>:
   140003610:	ff 25 f2 9f 00 00    	jmp    QWORD PTR [rip+0x9ff2]        # 14000d608 <__imp_SDL_Init>
   140003616:	90                   	nop
   140003617:	90                   	nop

0000000140003618 <SDL_GetPerformanceFrequency>:
   140003618:	ff 25 e2 9f 00 00    	jmp    QWORD PTR [rip+0x9fe2]        # 14000d600 <__imp_SDL_GetPerformanceFrequency>
   14000361e:	90                   	nop
   14000361f:	90                   	nop

0000000140003620 <SDL_GetPerformanceCounter>:
   140003620:	ff 25 d2 9f 00 00    	jmp    QWORD PTR [rip+0x9fd2]        # 14000d5f8 <__imp_SDL_GetPerformanceCounter>
   140003626:	90                   	nop
   140003627:	90                   	nop

0000000140003628 <SDL_GetError>:
   140003628:	ff 25 c2 9f 00 00    	jmp    QWORD PTR [rip+0x9fc2]        # 14000d5f0 <__imp_SDL_GetError>
   14000362e:	90                   	nop
   14000362f:	90                   	nop

0000000140003630 <SDL_DestroyWindow>:
   140003630:	ff 25 b2 9f 00 00    	jmp    QWORD PTR [rip+0x9fb2]        # 14000d5e8 <__imp_SDL_DestroyWindow>
   140003636:	90                   	nop
   140003637:	90                   	nop

0000000140003638 <SDL_DestroyRenderer>:
   140003638:	ff 25 a2 9f 00 00    	jmp    QWORD PTR [rip+0x9fa2]        # 14000d5e0 <__imp_SDL_DestroyRenderer>
   14000363e:	90                   	nop
   14000363f:	90                   	nop

0000000140003640 <SDL_Delay>:
   140003640:	ff 25 92 9f 00 00    	jmp    QWORD PTR [rip+0x9f92]        # 14000d5d8 <__imp_SDL_Delay>
   140003646:	90                   	nop
   140003647:	90                   	nop

0000000140003648 <SDL_CreateWindow>:
   140003648:	ff 25 82 9f 00 00    	jmp    QWORD PTR [rip+0x9f82]        # 14000d5d0 <__imp_SDL_CreateWindow>
   14000364e:	90                   	nop
   14000364f:	90                   	nop

0000000140003650 <SDL_CreateRenderer>:
   140003650:	ff 25 72 9f 00 00    	jmp    QWORD PTR [rip+0x9f72]        # 14000d5c8 <__imp_SDL_CreateRenderer>
   140003656:	90                   	nop
   140003657:	90                   	nop

0000000140003658 <__gxx_personality_seh0>:
   140003658:	ff 25 a2 9d 00 00    	jmp    QWORD PTR [rip+0x9da2]        # 14000d400 <__imp___gxx_personality_seh0>
   14000365e:	90                   	nop
   14000365f:	90                   	nop

0000000140003660 <__cxa_throw>:
   140003660:	ff 25 92 9d 00 00    	jmp    QWORD PTR [rip+0x9d92]        # 14000d3f8 <__imp___cxa_throw>
   140003666:	90                   	nop
   140003667:	90                   	nop

0000000140003668 <__cxa_rethrow>:
   140003668:	ff 25 82 9d 00 00    	jmp    QWORD PTR [rip+0x9d82]        # 14000d3f0 <__imp___cxa_rethrow>
   14000366e:	90                   	nop
   14000366f:	90                   	nop

0000000140003670 <__cxa_free_exception>:
   140003670:	ff 25 72 9d 00 00    	jmp    QWORD PTR [rip+0x9d72]        # 14000d3e8 <__imp___cxa_free_exception>
   140003676:	90                   	nop
   140003677:	90                   	nop

0000000140003678 <__cxa_end_catch>:
   140003678:	ff 25 62 9d 00 00    	jmp    QWORD PTR [rip+0x9d62]        # 14000d3e0 <__imp___cxa_end_catch>
   14000367e:	90                   	nop
   14000367f:	90                   	nop

0000000140003680 <__cxa_begin_catch>:
   140003680:	ff 25 52 9d 00 00    	jmp    QWORD PTR [rip+0x9d52]        # 14000d3d8 <__imp___cxa_begin_catch>
   140003686:	90                   	nop
   140003687:	90                   	nop

0000000140003688 <__cxa_allocate_exception>:
   140003688:	ff 25 42 9d 00 00    	jmp    QWORD PTR [rip+0x9d42]        # 14000d3d0 <__imp___cxa_allocate_exception>
   14000368e:	90                   	nop
   14000368f:	90                   	nop

0000000140003690 <operator new(unsigned long long)>:
   140003690:	ff 25 32 9d 00 00    	jmp    QWORD PTR [rip+0x9d32]        # 14000d3c8 <__imp__Znwy>
   140003696:	90                   	nop
   140003697:	90                   	nop

0000000140003698 <operator delete(void*, unsigned long long)>:
   140003698:	ff 25 22 9d 00 00    	jmp    QWORD PTR [rip+0x9d22]        # 14000d3c0 <__imp__ZdlPvy>
   14000369e:	90                   	nop
   14000369f:	90                   	nop

00000001400036a0 <std::__throw_bad_array_new_length()>:
   1400036a0:	ff 25 02 9d 00 00    	jmp    QWORD PTR [rip+0x9d02]        # 14000d3a8 <__imp__ZSt28__throw_bad_array_new_lengthv>
   1400036a6:	90                   	nop
   1400036a7:	90                   	nop

00000001400036a8 <std::__throw_bad_function_call()>:
   1400036a8:	ff 25 f2 9c 00 00    	jmp    QWORD PTR [rip+0x9cf2]        # 14000d3a0 <__imp__ZSt25__throw_bad_function_callv>
   1400036ae:	90                   	nop
   1400036af:	90                   	nop

00000001400036b0 <std::__throw_length_error(char const*)>:
   1400036b0:	ff 25 e2 9c 00 00    	jmp    QWORD PTR [rip+0x9ce2]        # 14000d398 <__imp__ZSt20__throw_length_errorPKc>
   1400036b6:	90                   	nop
   1400036b7:	90                   	nop

00000001400036b8 <std::__throw_bad_alloc()>:
   1400036b8:	ff 25 d2 9c 00 00    	jmp    QWORD PTR [rip+0x9cd2]        # 14000d390 <__imp__ZSt17__throw_bad_allocv>
   1400036be:	90                   	nop
   1400036bf:	90                   	nop

00000001400036c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_dispose()>:
   1400036c0:	ff 25 c2 9c 00 00    	jmp    QWORD PTR [rip+0x9cc2]        # 14000d388 <__imp__ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv>
   1400036c6:	90                   	nop
   1400036c7:	90                   	nop

00000001400036c8 <std::runtime_error::~runtime_error()>:
   1400036c8:	ff 25 b2 9c 00 00    	jmp    QWORD PTR [rip+0x9cb2]        # 14000d380 <__imp__ZNSt13runtime_errorD1Ev>
   1400036ce:	90                   	nop
   1400036cf:	90                   	nop

00000001400036d0 <std::runtime_error::runtime_error(char const*)>:
   1400036d0:	ff 25 a2 9c 00 00    	jmp    QWORD PTR [rip+0x9ca2]        # 14000d378 <__imp__ZNSt13runtime_errorC1EPKc>
   1400036d6:	90                   	nop
   1400036d7:	90                   	nop

00000001400036d8 <_Unwind_Resume>:
   1400036d8:	ff 25 8a 9c 00 00    	jmp    QWORD PTR [rip+0x9c8a]        # 14000d368 <__IAT_start__>
   1400036de:	90                   	nop
   1400036df:	90                   	nop

00000001400036e0 <___chkstk_ms>:
   1400036e0:	51                   	push   rcx
   1400036e1:	50                   	push   rax
   1400036e2:	48 3d 00 10 00 00    	cmp    rax,0x1000
   1400036e8:	48 8d 4c 24 18       	lea    rcx,[rsp+0x18]
   1400036ed:	72 19                	jb     140003708 <___chkstk_ms+0x28>
   1400036ef:	48 81 e9 00 10 00 00 	sub    rcx,0x1000
   1400036f6:	48 83 09 00          	or     QWORD PTR [rcx],0x0
   1400036fa:	48 2d 00 10 00 00    	sub    rax,0x1000
   140003700:	48 3d 00 10 00 00    	cmp    rax,0x1000
   140003706:	77 e7                	ja     1400036ef <___chkstk_ms+0xf>
   140003708:	48 29 c1             	sub    rcx,rax
   14000370b:	48 83 09 00          	or     QWORD PTR [rcx],0x0
   14000370f:	58                   	pop    rax
   140003710:	59                   	pop    rcx
   140003711:	c3                   	ret
   140003712:	90                   	nop
   140003713:	90                   	nop
   140003714:	90                   	nop
   140003715:	90                   	nop
   140003716:	90                   	nop
   140003717:	90                   	nop
   140003718:	90                   	nop
   140003719:	90                   	nop
   14000371a:	90                   	nop
   14000371b:	90                   	nop
   14000371c:	90                   	nop
   14000371d:	90                   	nop
   14000371e:	90                   	nop
   14000371f:	90                   	nop

0000000140003720 <sincos>:
   140003720:	55                   	push   rbp
   140003721:	48 89 e5             	mov    rbp,rsp
   140003724:	48 83 ec 30          	sub    rsp,0x30
   140003728:	f2 0f 11 45 10       	movsd  QWORD PTR [rbp+0x10],xmm0
   14000372d:	48 89 55 18          	mov    QWORD PTR [rbp+0x18],rdx
   140003731:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   140003735:	dd 45 10             	fld    QWORD PTR [rbp+0x10]
   140003738:	d9 fb                	fsincos
   14000373a:	df e0                	fnstsw ax
   14000373c:	a9 00 04 00 00       	test   eax,0x400
   140003741:	74 15                	je     140003758 <sincos+0x38>
   140003743:	d9 eb                	fldpi
   140003745:	d8 c0                	fadd   st,st(0)
   140003747:	d9 c9                	fxch   st(1)
   140003749:	d9 f5                	fprem1
   14000374b:	df e0                	fnstsw ax
   14000374d:	a9 00 04 00 00       	test   eax,0x400
   140003752:	75 f5                	jne    140003749 <sincos+0x29>
   140003754:	dd d9                	fstp   st(1)
   140003756:	d9 fb                	fsincos
   140003758:	db 7d f0             	fstp   TBYTE PTR [rbp-0x10]
   14000375b:	db 7d e0             	fstp   TBYTE PTR [rbp-0x20]
   14000375e:	db 6d e0             	fld    TBYTE PTR [rbp-0x20]
   140003761:	dd 5d d8             	fstp   QWORD PTR [rbp-0x28]
   140003764:	f2 0f 10 45 d8       	movsd  xmm0,QWORD PTR [rbp-0x28]
   140003769:	48 8b 45 18          	mov    rax,QWORD PTR [rbp+0x18]
   14000376d:	f2 0f 11 00          	movsd  QWORD PTR [rax],xmm0
   140003771:	db 6d f0             	fld    TBYTE PTR [rbp-0x10]
   140003774:	dd 5d d8             	fstp   QWORD PTR [rbp-0x28]
   140003777:	f2 0f 10 45 d8       	movsd  xmm0,QWORD PTR [rbp-0x28]
   14000377c:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   140003780:	f2 0f 11 00          	movsd  QWORD PTR [rax],xmm0
   140003784:	90                   	nop
   140003785:	48 83 c4 30          	add    rsp,0x30
   140003789:	5d                   	pop    rbp
   14000378a:	c3                   	ret

000000014000378b <sincosf>:
   14000378b:	55                   	push   rbp
   14000378c:	48 89 e5             	mov    rbp,rsp
   14000378f:	48 83 ec 30          	sub    rsp,0x30
   140003793:	f3 0f 11 45 10       	movss  DWORD PTR [rbp+0x10],xmm0
   140003798:	48 89 55 18          	mov    QWORD PTR [rbp+0x18],rdx
   14000379c:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   1400037a0:	d9 45 10             	fld    DWORD PTR [rbp+0x10]
   1400037a3:	d9 fb                	fsincos
   1400037a5:	df e0                	fnstsw ax
   1400037a7:	a9 00 04 00 00       	test   eax,0x400
   1400037ac:	74 15                	je     1400037c3 <sincosf+0x38>
   1400037ae:	d9 eb                	fldpi
   1400037b0:	d8 c0                	fadd   st,st(0)
   1400037b2:	d9 c9                	fxch   st(1)
   1400037b4:	d9 f5                	fprem1
   1400037b6:	df e0                	fnstsw ax
   1400037b8:	a9 00 04 00 00       	test   eax,0x400
   1400037bd:	75 f5                	jne    1400037b4 <sincosf+0x29>
   1400037bf:	dd d9                	fstp   st(1)
   1400037c1:	d9 fb                	fsincos
   1400037c3:	db 7d f0             	fstp   TBYTE PTR [rbp-0x10]
   1400037c6:	db 7d e0             	fstp   TBYTE PTR [rbp-0x20]
   1400037c9:	db 6d e0             	fld    TBYTE PTR [rbp-0x20]
   1400037cc:	d9 5d dc             	fstp   DWORD PTR [rbp-0x24]
   1400037cf:	f3 0f 10 45 dc       	movss  xmm0,DWORD PTR [rbp-0x24]
   1400037d4:	48 8b 45 18          	mov    rax,QWORD PTR [rbp+0x18]
   1400037d8:	f3 0f 11 00          	movss  DWORD PTR [rax],xmm0
   1400037dc:	db 6d f0             	fld    TBYTE PTR [rbp-0x10]
   1400037df:	d9 5d dc             	fstp   DWORD PTR [rbp-0x24]
   1400037e2:	f3 0f 10 45 dc       	movss  xmm0,DWORD PTR [rbp-0x24]
   1400037e7:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   1400037eb:	f3 0f 11 00          	movss  DWORD PTR [rax],xmm0
   1400037ef:	90                   	nop
   1400037f0:	48 83 c4 30          	add    rsp,0x30
   1400037f4:	5d                   	pop    rbp
   1400037f5:	c3                   	ret

00000001400037f6 <sincosl>:
   1400037f6:	55                   	push   rbp
   1400037f7:	53                   	push   rbx
   1400037f8:	48 83 ec 38          	sub    rsp,0x38
   1400037fc:	48 8d 6c 24 30       	lea    rbp,[rsp+0x30]
   140003801:	48 89 cb             	mov    rbx,rcx
   140003804:	db 2b                	fld    TBYTE PTR [rbx]
   140003806:	db 7d d0             	fstp   TBYTE PTR [rbp-0x30]
   140003809:	48 89 55 28          	mov    QWORD PTR [rbp+0x28],rdx
   14000380d:	4c 89 45 30          	mov    QWORD PTR [rbp+0x30],r8
   140003811:	db 6d d0             	fld    TBYTE PTR [rbp-0x30]
   140003814:	d9 fb                	fsincos
   140003816:	df e0                	fnstsw ax
   140003818:	a9 00 04 00 00       	test   eax,0x400
   14000381d:	74 15                	je     140003834 <sincosl+0x3e>
   14000381f:	d9 eb                	fldpi
   140003821:	d8 c0                	fadd   st,st(0)
   140003823:	d9 c9                	fxch   st(1)
   140003825:	d9 f5                	fprem1
   140003827:	df e0                	fnstsw ax
   140003829:	a9 00 04 00 00       	test   eax,0x400
   14000382e:	75 f5                	jne    140003825 <sincosl+0x2f>
   140003830:	dd d9                	fstp   st(1)
   140003832:	d9 fb                	fsincos
   140003834:	db 7d f0             	fstp   TBYTE PTR [rbp-0x10]
   140003837:	db 7d e0             	fstp   TBYTE PTR [rbp-0x20]
   14000383a:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   14000383e:	db 6d e0             	fld    TBYTE PTR [rbp-0x20]
   140003841:	db 38                	fstp   TBYTE PTR [rax]
   140003843:	48 8b 45 30          	mov    rax,QWORD PTR [rbp+0x30]
   140003847:	db 6d f0             	fld    TBYTE PTR [rbp-0x10]
   14000384a:	db 38                	fstp   TBYTE PTR [rax]
   14000384c:	90                   	nop
   14000384d:	48 83 c4 38          	add    rsp,0x38
   140003851:	5b                   	pop    rbx
   140003852:	5d                   	pop    rbp
   140003853:	c3                   	ret
   140003854:	90                   	nop
   140003855:	90                   	nop
   140003856:	90                   	nop
   140003857:	90                   	nop
   140003858:	90                   	nop
   140003859:	90                   	nop
   14000385a:	90                   	nop
   14000385b:	90                   	nop
   14000385c:	90                   	nop
   14000385d:	90                   	nop
   14000385e:	90                   	nop
   14000385f:	90                   	nop

0000000140003860 <floorf>:
   140003860:	48 83 ec 28          	sub    rsp,0x28
   140003864:	0f 14 c0             	unpcklps xmm0,xmm0
   140003867:	0f 5a c0             	cvtps2pd xmm0,xmm0
   14000386a:	e8 11 00 00 00       	call   140003880 <floor>
   14000386f:	66 0f 14 c0          	unpcklpd xmm0,xmm0
   140003873:	66 0f 5a c0          	cvtpd2ps xmm0,xmm0
   140003877:	48 83 c4 28          	add    rsp,0x28
   14000387b:	c3                   	ret
   14000387c:	90                   	nop
   14000387d:	90                   	nop
   14000387e:	90                   	nop
   14000387f:	90                   	nop

0000000140003880 <floor>:
   140003880:	53                   	push   rbx
   140003881:	48 83 ec 10          	sub    rsp,0x10
   140003885:	f2 0f 11 44 24 08    	movsd  QWORD PTR [rsp+0x8],xmm0
   14000388b:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
   140003890:	4c 89 ca             	mov    rdx,r9
   140003893:	45 89 ca             	mov    r10d,r9d
   140003896:	48 c1 ea 20          	shr    rdx,0x20
   14000389a:	89 d0                	mov    eax,edx
   14000389c:	41 89 d3             	mov    r11d,edx
   14000389f:	c1 f8 14             	sar    eax,0x14
   1400038a2:	25 ff 07 00 00       	and    eax,0x7ff
   1400038a7:	44 8d 80 01 fc ff ff 	lea    r8d,[rax-0x3ff]
   1400038ae:	41 83 f8 33          	cmp    r8d,0x33
   1400038b2:	7e 1c                	jle    1400038d0 <floor+0x50>
   1400038b4:	41 81 f8 00 04 00 00 	cmp    r8d,0x400
   1400038bb:	0f 84 d4 00 00 00    	je     140003995 <floor+0x115>
   1400038c1:	48 83 c4 10          	add    rsp,0x10
   1400038c5:	5b                   	pop    rbx
   1400038c6:	c3                   	ret
   1400038c7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   1400038ce:	00 00 
   1400038d0:	41 83 f8 13          	cmp    r8d,0x13
   1400038d4:	7f 6a                	jg     140003940 <floor+0xc0>
   1400038d6:	45 85 c0             	test   r8d,r8d
   1400038d9:	0f 88 c1 00 00 00    	js     1400039a0 <floor+0x120>
   1400038df:	b8 ff ff 0f 00       	mov    eax,0xfffff
   1400038e4:	44 89 c1             	mov    ecx,r8d
   1400038e7:	d3 e8                	shr    eax,cl
   1400038e9:	45 85 c9             	test   r9d,r9d
   1400038ec:	75 04                	jne    1400038f2 <floor+0x72>
   1400038ee:	85 d0                	test   eax,edx
   1400038f0:	74 cf                	je     1400038c1 <floor+0x41>
   1400038f2:	f2 0f 10 0d 36 3c 00 	movsd  xmm1,QWORD PTR [rip+0x3c36]        # 140007530 <.hugeval>
   1400038f9:	00 
   1400038fa:	66 0f 57 d2          	xorpd  xmm2,xmm2
   1400038fe:	f2 0f 58 c8          	addsd  xmm1,xmm0
   140003902:	66 0f 2e d1          	ucomisd xmm2,xmm1
   140003906:	73 b9                	jae    1400038c1 <floor+0x41>
   140003908:	45 31 c9             	xor    r9d,r9d
   14000390b:	85 d2                	test   edx,edx
   14000390d:	79 0c                	jns    14000391b <floor+0x9b>
   14000390f:	41 b9 00 00 10 00    	mov    r9d,0x100000
   140003915:	44 89 c1             	mov    ecx,r8d
   140003918:	41 d3 f9             	sar    r9d,cl
   14000391b:	44 01 ca             	add    edx,r9d
   14000391e:	f7 d0                	not    eax
   140003920:	21 d0                	and    eax,edx
   140003922:	48 c1 e0 20          	shl    rax,0x20
   140003926:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
   14000392b:	f2 0f 10 44 24 08    	movsd  xmm0,QWORD PTR [rsp+0x8]
   140003931:	48 83 c4 10          	add    rsp,0x10
   140003935:	5b                   	pop    rbx
   140003936:	c3                   	ret
   140003937:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   14000393e:	00 00 
   140003940:	8d 88 ed fb ff ff    	lea    ecx,[rax-0x413]
   140003946:	bb ff ff ff ff       	mov    ebx,0xffffffff
   14000394b:	d3 eb                	shr    ebx,cl
   14000394d:	44 85 cb             	test   ebx,r9d
   140003950:	0f 84 6b ff ff ff    	je     1400038c1 <floor+0x41>
   140003956:	f2 0f 10 0d d2 3b 00 	movsd  xmm1,QWORD PTR [rip+0x3bd2]        # 140007530 <.hugeval>
   14000395d:	00 
   14000395e:	66 0f 57 d2          	xorpd  xmm2,xmm2
   140003962:	f2 0f 58 c8          	addsd  xmm1,xmm0
   140003966:	66 0f 2e d1          	ucomisd xmm2,xmm1
   14000396a:	0f 83 51 ff ff ff    	jae    1400038c1 <floor+0x41>
   140003970:	85 d2                	test   edx,edx
   140003972:	0f 88 88 00 00 00    	js     140003a00 <floor+0x180>
   140003978:	f7 d3                	not    ebx
   14000397a:	49 c1 e3 20          	shl    r11,0x20
   14000397e:	41 21 da             	and    r10d,ebx
   140003981:	4d 09 d3             	or     r11,r10
   140003984:	4c 89 5c 24 08       	mov    QWORD PTR [rsp+0x8],r11
   140003989:	f2 0f 10 44 24 08    	movsd  xmm0,QWORD PTR [rsp+0x8]
   14000398f:	48 83 c4 10          	add    rsp,0x10
   140003993:	5b                   	pop    rbx
   140003994:	c3                   	ret
   140003995:	f2 0f 58 c0          	addsd  xmm0,xmm0
   140003999:	48 83 c4 10          	add    rsp,0x10
   14000399d:	5b                   	pop    rbx
   14000399e:	c3                   	ret
   14000399f:	90                   	nop
   1400039a0:	f2 0f 10 15 88 3b 00 	movsd  xmm2,QWORD PTR [rip+0x3b88]        # 140007530 <.hugeval>
   1400039a7:	00 
   1400039a8:	66 0f 57 c9          	xorpd  xmm1,xmm1
   1400039ac:	f2 0f 58 d0          	addsd  xmm2,xmm0
   1400039b0:	66 0f 2e d1          	ucomisd xmm2,xmm1
   1400039b4:	0f 86 07 ff ff ff    	jbe    1400038c1 <floor+0x41>
   1400039ba:	85 d2                	test   edx,edx
   1400039bc:	78 12                	js     1400039d0 <floor+0x150>
   1400039be:	66 0f 28 c1          	movapd xmm0,xmm1
   1400039c2:	e9 fa fe ff ff       	jmp    1400038c1 <floor+0x41>
   1400039c7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   1400039ce:	00 00 
   1400039d0:	81 e2 ff ff ff 7f    	and    edx,0x7fffffff
   1400039d6:	44 09 ca             	or     edx,r9d
   1400039d9:	0f 84 e2 fe ff ff    	je     1400038c1 <floor+0x41>
   1400039df:	48 b8 00 00 00 00 00 	movabs rax,0xbff0000000000000
   1400039e6:	00 f0 bf 
   1400039e9:	48 89 44 24 08       	mov    QWORD PTR [rsp+0x8],rax
   1400039ee:	f2 0f 10 44 24 08    	movsd  xmm0,QWORD PTR [rsp+0x8]
   1400039f4:	e9 c8 fe ff ff       	jmp    1400038c1 <floor+0x41>
   1400039f9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140003a00:	41 83 f8 14          	cmp    r8d,0x14
   140003a04:	74 19                	je     140003a1f <floor+0x19f>
   140003a06:	b9 33 04 00 00       	mov    ecx,0x433
   140003a0b:	41 ba 01 00 00 00    	mov    r10d,0x1
   140003a11:	29 c1                	sub    ecx,eax
   140003a13:	41 d3 e2             	shl    r10d,cl
   140003a16:	45 01 ca             	add    r10d,r9d
   140003a19:	0f 83 59 ff ff ff    	jae    140003978 <floor+0xf8>
   140003a1f:	44 8d 5a 01          	lea    r11d,[rdx+0x1]
   140003a23:	e9 50 ff ff ff       	jmp    140003978 <floor+0xf8>
   140003a28:	90                   	nop
   140003a29:	90                   	nop
   140003a2a:	90                   	nop
   140003a2b:	90                   	nop
   140003a2c:	90                   	nop
   140003a2d:	90                   	nop
   140003a2e:	90                   	nop
   140003a2f:	90                   	nop

0000000140003a30 <vfprintf>:
   140003a30:	55                   	push   rbp
   140003a31:	48 89 e5             	mov    rbp,rsp
   140003a34:	48 83 ec 30          	sub    rsp,0x30
   140003a38:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140003a3c:	48 89 55 18          	mov    QWORD PTR [rbp+0x18],rdx
   140003a40:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   140003a44:	48 8b 4d 18          	mov    rcx,QWORD PTR [rbp+0x18]
   140003a48:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140003a4c:	48 8b 55 20          	mov    rdx,QWORD PTR [rbp+0x20]
   140003a50:	48 89 54 24 20       	mov    QWORD PTR [rsp+0x20],rdx
   140003a55:	41 b9 00 00 00 00    	mov    r9d,0x0
   140003a5b:	49 89 c8             	mov    r8,rcx
   140003a5e:	48 89 c2             	mov    rdx,rax
   140003a61:	b9 00 00 00 00       	mov    ecx,0x0
   140003a66:	e8 1d 03 00 00       	call   140003d88 <__stdio_common_vfprintf>
   140003a6b:	48 83 c4 30          	add    rsp,0x30
   140003a6f:	5d                   	pop    rbp
   140003a70:	c3                   	ret
   140003a71:	90                   	nop
   140003a72:	90                   	nop
   140003a73:	90                   	nop
   140003a74:	90                   	nop
   140003a75:	90                   	nop
   140003a76:	90                   	nop
   140003a77:	90                   	nop
   140003a78:	90                   	nop
   140003a79:	90                   	nop
   140003a7a:	90                   	nop
   140003a7b:	90                   	nop
   140003a7c:	90                   	nop
   140003a7d:	90                   	nop
   140003a7e:	90                   	nop
   140003a7f:	90                   	nop

0000000140003a80 <fprintf>:
   140003a80:	55                   	push   rbp
   140003a81:	48 89 e5             	mov    rbp,rsp
   140003a84:	48 83 ec 40          	sub    rsp,0x40
   140003a88:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140003a8c:	48 89 55 18          	mov    QWORD PTR [rbp+0x18],rdx
   140003a90:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   140003a94:	4c 89 4d 28          	mov    QWORD PTR [rbp+0x28],r9
   140003a98:	48 8d 45 20          	lea    rax,[rbp+0x20]
   140003a9c:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   140003aa0:	48 8b 55 f0          	mov    rdx,QWORD PTR [rbp-0x10]
   140003aa4:	48 8b 4d 18          	mov    rcx,QWORD PTR [rbp+0x18]
   140003aa8:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140003aac:	48 89 54 24 20       	mov    QWORD PTR [rsp+0x20],rdx
   140003ab1:	41 b9 00 00 00 00    	mov    r9d,0x0
   140003ab7:	49 89 c8             	mov    r8,rcx
   140003aba:	48 89 c2             	mov    rdx,rax
   140003abd:	b9 00 00 00 00       	mov    ecx,0x0
   140003ac2:	e8 c1 02 00 00       	call   140003d88 <__stdio_common_vfprintf>
   140003ac7:	89 45 fc             	mov    DWORD PTR [rbp-0x4],eax
   140003aca:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140003acd:	48 83 c4 40          	add    rsp,0x40
   140003ad1:	5d                   	pop    rbp
   140003ad2:	c3                   	ret
   140003ad3:	90                   	nop
   140003ad4:	90                   	nop
   140003ad5:	90                   	nop
   140003ad6:	90                   	nop
   140003ad7:	90                   	nop
   140003ad8:	90                   	nop
   140003ad9:	90                   	nop
   140003ada:	90                   	nop
   140003adb:	90                   	nop
   140003adc:	90                   	nop
   140003add:	90                   	nop
   140003ade:	90                   	nop
   140003adf:	90                   	nop

0000000140003ae0 <__getmainargs>:
   140003ae0:	55                   	push   rbp
   140003ae1:	48 89 e5             	mov    rbp,rsp
   140003ae4:	48 83 ec 20          	sub    rsp,0x20
   140003ae8:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140003aec:	48 89 55 18          	mov    QWORD PTR [rbp+0x18],rdx
   140003af0:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   140003af4:	44 89 4d 28          	mov    DWORD PTR [rbp+0x28],r9d
   140003af8:	e8 db 02 00 00       	call   140003dd8 <_initialize_narrow_environment>
   140003afd:	83 7d 28 00          	cmp    DWORD PTR [rbp+0x28],0x0
   140003b01:	74 07                	je     140003b0a <__getmainargs+0x2a>
   140003b03:	b8 02 00 00 00       	mov    eax,0x2
   140003b08:	eb 05                	jmp    140003b0f <__getmainargs+0x2f>
   140003b0a:	b8 01 00 00 00       	mov    eax,0x1
   140003b0f:	89 c1                	mov    ecx,eax
   140003b11:	e8 9a 02 00 00       	call   140003db0 <_configure_narrow_argv>
   140003b16:	e8 2d 02 00 00       	call   140003d48 <__p___argc>
   140003b1b:	8b 10                	mov    edx,DWORD PTR [rax]
   140003b1d:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140003b21:	89 10                	mov    DWORD PTR [rax],edx
   140003b23:	e8 28 02 00 00       	call   140003d50 <__p___argv>
   140003b28:	48 8b 10             	mov    rdx,QWORD PTR [rax]
   140003b2b:	48 8b 45 18          	mov    rax,QWORD PTR [rbp+0x18]
   140003b2f:	48 89 10             	mov    QWORD PTR [rax],rdx
   140003b32:	e8 31 02 00 00       	call   140003d68 <__p__environ>
   140003b37:	48 8b 10             	mov    rdx,QWORD PTR [rax]
   140003b3a:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   140003b3e:	48 89 10             	mov    QWORD PTR [rax],rdx
   140003b41:	48 83 7d 30 00       	cmp    QWORD PTR [rbp+0x30],0x0
   140003b46:	74 0d                	je     140003b55 <__getmainargs+0x75>
   140003b48:	48 8b 45 30          	mov    rax,QWORD PTR [rbp+0x30]
   140003b4c:	8b 00                	mov    eax,DWORD PTR [rax]
   140003b4e:	89 c1                	mov    ecx,eax
   140003b50:	e8 ab 02 00 00       	call   140003e00 <_set_new_mode>
   140003b55:	b8 00 00 00 00       	mov    eax,0x0
   140003b5a:	48 83 c4 20          	add    rsp,0x20
   140003b5e:	5d                   	pop    rbp
   140003b5f:	c3                   	ret

0000000140003b60 <__wgetmainargs>:
   140003b60:	55                   	push   rbp
   140003b61:	48 89 e5             	mov    rbp,rsp
   140003b64:	48 83 ec 20          	sub    rsp,0x20
   140003b68:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140003b6c:	48 89 55 18          	mov    QWORD PTR [rbp+0x18],rdx
   140003b70:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   140003b74:	44 89 4d 28          	mov    DWORD PTR [rbp+0x28],r9d
   140003b78:	e8 63 02 00 00       	call   140003de0 <_initialize_wide_environment>
   140003b7d:	83 7d 28 00          	cmp    DWORD PTR [rbp+0x28],0x0
   140003b81:	74 07                	je     140003b8a <__wgetmainargs+0x2a>
   140003b83:	b8 02 00 00 00       	mov    eax,0x2
   140003b88:	eb 05                	jmp    140003b8f <__wgetmainargs+0x2f>
   140003b8a:	b8 01 00 00 00       	mov    eax,0x1
   140003b8f:	89 c1                	mov    ecx,eax
   140003b91:	e8 22 02 00 00       	call   140003db8 <_configure_wide_argv>
   140003b96:	e8 ad 01 00 00       	call   140003d48 <__p___argc>
   140003b9b:	8b 10                	mov    edx,DWORD PTR [rax]
   140003b9d:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140003ba1:	89 10                	mov    DWORD PTR [rax],edx
   140003ba3:	e8 b0 01 00 00       	call   140003d58 <__p___wargv>
   140003ba8:	48 8b 10             	mov    rdx,QWORD PTR [rax]
   140003bab:	48 8b 45 18          	mov    rax,QWORD PTR [rbp+0x18]
   140003baf:	48 89 10             	mov    QWORD PTR [rax],rdx
   140003bb2:	e8 c1 01 00 00       	call   140003d78 <__p__wenviron>
   140003bb7:	48 8b 10             	mov    rdx,QWORD PTR [rax]
   140003bba:	48 8b 45 20          	mov    rax,QWORD PTR [rbp+0x20]
   140003bbe:	48 89 10             	mov    QWORD PTR [rax],rdx
   140003bc1:	48 83 7d 30 00       	cmp    QWORD PTR [rbp+0x30],0x0
   140003bc6:	74 0d                	je     140003bd5 <__wgetmainargs+0x75>
   140003bc8:	48 8b 45 30          	mov    rax,QWORD PTR [rbp+0x30]
   140003bcc:	8b 00                	mov    eax,DWORD PTR [rax]
   140003bce:	89 c1                	mov    ecx,eax
   140003bd0:	e8 2b 02 00 00       	call   140003e00 <_set_new_mode>
   140003bd5:	b8 00 00 00 00       	mov    eax,0x0
   140003bda:	48 83 c4 20          	add    rsp,0x20
   140003bde:	5d                   	pop    rbp
   140003bdf:	c3                   	ret

0000000140003be0 <_onexit>:
   140003be0:	55                   	push   rbp
   140003be1:	48 89 e5             	mov    rbp,rsp
   140003be4:	48 83 ec 20          	sub    rsp,0x20
   140003be8:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140003bec:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140003bf0:	48 89 c1             	mov    rcx,rax
   140003bf3:	e8 d0 01 00 00       	call   140003dc8 <_crt_atexit>
   140003bf8:	85 c0                	test   eax,eax
   140003bfa:	75 06                	jne    140003c02 <_onexit+0x22>
   140003bfc:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140003c00:	eb 05                	jmp    140003c07 <_onexit+0x27>
   140003c02:	b8 00 00 00 00       	mov    eax,0x0
   140003c07:	48 83 c4 20          	add    rsp,0x20
   140003c0b:	5d                   	pop    rbp
   140003c0c:	c3                   	ret

0000000140003c0d <at_quick_exit>:
   140003c0d:	55                   	push   rbp
   140003c0e:	48 89 e5             	mov    rbp,rsp
   140003c11:	48 83 ec 20          	sub    rsp,0x20
   140003c15:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140003c19:	48 8b 05 40 3a 00 00 	mov    rax,QWORD PTR [rip+0x3a40]        # 140007660 <.refptr.__mingw_module_is_dll>
   140003c20:	0f b6 00             	movzx  eax,BYTE PTR [rax]
   140003c23:	84 c0                	test   al,al
   140003c25:	74 07                	je     140003c2e <at_quick_exit+0x21>
   140003c27:	b8 00 00 00 00       	mov    eax,0x0
   140003c2c:	eb 0c                	jmp    140003c3a <at_quick_exit+0x2d>
   140003c2e:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140003c32:	48 89 c1             	mov    rcx,rax
   140003c35:	e8 86 01 00 00       	call   140003dc0 <_crt_at_quick_exit>
   140003c3a:	48 83 c4 20          	add    rsp,0x20
   140003c3e:	5d                   	pop    rbp
   140003c3f:	c3                   	ret

0000000140003c40 <_amsg_exit>:
   140003c40:	55                   	push   rbp
   140003c41:	48 89 e5             	mov    rbp,rsp
   140003c44:	48 83 ec 20          	sub    rsp,0x20
   140003c48:	89 4d 10             	mov    DWORD PTR [rbp+0x10],ecx
   140003c4b:	b9 02 00 00 00       	mov    ecx,0x2
   140003c50:	e8 e3 00 00 00       	call   140003d38 <__acrt_iob_func>
   140003c55:	48 89 c1             	mov    rcx,rax
   140003c58:	8b 45 10             	mov    eax,DWORD PTR [rbp+0x10]
   140003c5b:	41 89 c0             	mov    r8d,eax
   140003c5e:	48 8d 05 db 38 00 00 	lea    rax,[rip+0x38db]        # 140007540 <.rdata>
   140003c65:	48 89 c2             	mov    rdx,rax
   140003c68:	e8 13 fe ff ff       	call   140003a80 <fprintf>
   140003c6d:	b9 ff 00 00 00       	mov    ecx,0xff
   140003c72:	e8 59 01 00 00       	call   140003dd0 <_exit>
   140003c77:	90                   	nop

0000000140003c78 <_get_output_format>:
   140003c78:	55                   	push   rbp
   140003c79:	48 89 e5             	mov    rbp,rsp
   140003c7c:	b8 00 00 00 00       	mov    eax,0x0
   140003c81:	5d                   	pop    rbp
   140003c82:	c3                   	ret

0000000140003c83 <_tzset>:
   140003c83:	55                   	push   rbp
   140003c84:	48 89 e5             	mov    rbp,rsp
   140003c87:	48 83 ec 20          	sub    rsp,0x20
   140003c8b:	48 8b 05 7e 39 00 00 	mov    rax,QWORD PTR [rip+0x397e]        # 140007610 <.refptr.__imp__tzset>
   140003c92:	48 8b 00             	mov    rax,QWORD PTR [rax]
   140003c95:	ff d0                	call   rax
   140003c97:	e8 04 01 00 00       	call   140003da0 <__tzname>
   140003c9c:	48 89 05 35 24 00 00 	mov    QWORD PTR [rip+0x2435],rax        # 1400060d8 <__imp_tzname>
   140003ca3:	e8 f0 00 00 00       	call   140003d98 <__timezone>
   140003ca8:	48 89 05 31 24 00 00 	mov    QWORD PTR [rip+0x2431],rax        # 1400060e0 <__imp_timezone>
   140003caf:	e8 8c 00 00 00       	call   140003d40 <__daylight>
   140003cb4:	48 89 05 2d 24 00 00 	mov    QWORD PTR [rip+0x242d],rax        # 1400060e8 <__imp_daylight>
   140003cbb:	90                   	nop
   140003cbc:	48 83 c4 20          	add    rsp,0x20
   140003cc0:	5d                   	pop    rbp
   140003cc1:	c3                   	ret

0000000140003cc2 <tzset>:
   140003cc2:	55                   	push   rbp
   140003cc3:	48 89 e5             	mov    rbp,rsp
   140003cc6:	48 83 ec 20          	sub    rsp,0x20
   140003cca:	e8 b4 ff ff ff       	call   140003c83 <_tzset>
   140003ccf:	90                   	nop
   140003cd0:	48 83 c4 20          	add    rsp,0x20
   140003cd4:	5d                   	pop    rbp
   140003cd5:	c3                   	ret

0000000140003cd6 <__ms_fwprintf>:
   140003cd6:	55                   	push   rbp
   140003cd7:	48 89 e5             	mov    rbp,rsp
   140003cda:	48 83 ec 40          	sub    rsp,0x40
   140003cde:	48 89 4d 10          	mov    QWORD PTR [rbp+0x10],rcx
   140003ce2:	48 89 55 18          	mov    QWORD PTR [rbp+0x18],rdx
   140003ce6:	4c 89 45 20          	mov    QWORD PTR [rbp+0x20],r8
   140003cea:	4c 89 4d 28          	mov    QWORD PTR [rbp+0x28],r9
   140003cee:	48 8d 45 20          	lea    rax,[rbp+0x20]
   140003cf2:	48 89 45 f0          	mov    QWORD PTR [rbp-0x10],rax
   140003cf6:	48 8b 55 f0          	mov    rdx,QWORD PTR [rbp-0x10]
   140003cfa:	48 8b 4d 18          	mov    rcx,QWORD PTR [rbp+0x18]
   140003cfe:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   140003d02:	48 89 54 24 20       	mov    QWORD PTR [rsp+0x20],rdx
   140003d07:	41 b9 00 00 00 00    	mov    r9d,0x0
   140003d0d:	49 89 c8             	mov    r8,rcx
   140003d10:	48 89 c2             	mov    rdx,rax
   140003d13:	b9 04 00 00 00       	mov    ecx,0x4
   140003d18:	e8 73 00 00 00       	call   140003d90 <__stdio_common_vfwprintf>
   140003d1d:	89 45 fc             	mov    DWORD PTR [rbp-0x4],eax
   140003d20:	8b 45 fc             	mov    eax,DWORD PTR [rbp-0x4]
   140003d23:	48 83 c4 40          	add    rsp,0x40
   140003d27:	5d                   	pop    rbp
   140003d28:	c3                   	ret
   140003d29:	90                   	nop
   140003d2a:	90                   	nop
   140003d2b:	90                   	nop
   140003d2c:	90                   	nop
   140003d2d:	90                   	nop
   140003d2e:	90                   	nop
   140003d2f:	90                   	nop

0000000140003d30 <__C_specific_handler>:
   140003d30:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d488 <__imp___C_specific_handler>
   140003d36:	90                   	nop
   140003d37:	90                   	nop

0000000140003d38 <__acrt_iob_func>:
   140003d38:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d490 <__imp___acrt_iob_func>
   140003d3e:	90                   	nop
   140003d3f:	90                   	nop

0000000140003d40 <__daylight>:
   140003d40:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d498 <__imp___daylight>
   140003d46:	90                   	nop
   140003d47:	90                   	nop

0000000140003d48 <__p___argc>:
   140003d48:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d4a0 <__imp___p___argc>
   140003d4e:	90                   	nop
   140003d4f:	90                   	nop

0000000140003d50 <__p___argv>:
   140003d50:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d4a8 <__imp___p___argv>
   140003d56:	90                   	nop
   140003d57:	90                   	nop

0000000140003d58 <__p___wargv>:
   140003d58:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d4b0 <__imp___p___wargv>
   140003d5e:	90                   	nop
   140003d5f:	90                   	nop

0000000140003d60 <__p__commode>:
   140003d60:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d4b8 <__imp___p__commode>
   140003d66:	90                   	nop
   140003d67:	90                   	nop

0000000140003d68 <__p__environ>:
   140003d68:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d4c0 <__imp___p__environ>
   140003d6e:	90                   	nop
   140003d6f:	90                   	nop

0000000140003d70 <__p__fmode>:
   140003d70:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d4c8 <__imp___p__fmode>
   140003d76:	90                   	nop
   140003d77:	90                   	nop

0000000140003d78 <__p__wenviron>:
   140003d78:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d4d0 <__imp___p__wenviron>
   140003d7e:	90                   	nop
   140003d7f:	90                   	nop

0000000140003d80 <__setusermatherr>:
   140003d80:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d4d8 <__imp___setusermatherr>
   140003d86:	90                   	nop
   140003d87:	90                   	nop

0000000140003d88 <__stdio_common_vfprintf>:
   140003d88:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d4e0 <__imp___stdio_common_vfprintf>
   140003d8e:	90                   	nop
   140003d8f:	90                   	nop

0000000140003d90 <__stdio_common_vfwprintf>:
   140003d90:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d4e8 <__imp___stdio_common_vfwprintf>
   140003d96:	90                   	nop
   140003d97:	90                   	nop

0000000140003d98 <__timezone>:
   140003d98:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d4f0 <__imp___timezone>
   140003d9e:	90                   	nop
   140003d9f:	90                   	nop

0000000140003da0 <__tzname>:
   140003da0:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d4f8 <__imp___tzname>
   140003da6:	90                   	nop
   140003da7:	90                   	nop

0000000140003da8 <_cexit>:
   140003da8:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d500 <__imp__cexit>
   140003dae:	90                   	nop
   140003daf:	90                   	nop

0000000140003db0 <_configure_narrow_argv>:
   140003db0:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d508 <__imp__configure_narrow_argv>
   140003db6:	90                   	nop
   140003db7:	90                   	nop

0000000140003db8 <_configure_wide_argv>:
   140003db8:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d510 <__imp__configure_wide_argv>
   140003dbe:	90                   	nop
   140003dbf:	90                   	nop

0000000140003dc0 <_crt_at_quick_exit>:
   140003dc0:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d518 <__imp__crt_at_quick_exit>
   140003dc6:	90                   	nop
   140003dc7:	90                   	nop

0000000140003dc8 <_crt_atexit>:
   140003dc8:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d520 <__imp__crt_atexit>
   140003dce:	90                   	nop
   140003dcf:	90                   	nop

0000000140003dd0 <_exit>:
   140003dd0:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d528 <__imp__exit>
   140003dd6:	90                   	nop
   140003dd7:	90                   	nop

0000000140003dd8 <_initialize_narrow_environment>:
   140003dd8:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d530 <__imp__initialize_narrow_environment>
   140003dde:	90                   	nop
   140003ddf:	90                   	nop

0000000140003de0 <_initialize_wide_environment>:
   140003de0:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d538 <__imp__initialize_wide_environment>
   140003de6:	90                   	nop
   140003de7:	90                   	nop

0000000140003de8 <_initterm>:
   140003de8:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d540 <__imp__initterm>
   140003dee:	90                   	nop
   140003def:	90                   	nop

0000000140003df0 <__set_app_type>:
   140003df0:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d548 <__imp___set_app_type>
   140003df6:	90                   	nop
   140003df7:	90                   	nop

0000000140003df8 <_set_invalid_parameter_handler>:
   140003df8:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d550 <__imp__set_invalid_parameter_handler>
   140003dfe:	90                   	nop
   140003dff:	90                   	nop

0000000140003e00 <_set_new_mode>:
   140003e00:	ff 25 52 97 00 00    	jmp    QWORD PTR [rip+0x9752]        # 14000d558 <__imp__set_new_mode>
   140003e06:	90                   	nop
   140003e07:	90                   	nop

0000000140003e08 <abort>:
   140003e08:	ff 25 5a 97 00 00    	jmp    QWORD PTR [rip+0x975a]        # 14000d568 <__imp_abort>
   140003e0e:	90                   	nop
   140003e0f:	90                   	nop

0000000140003e10 <calloc>:
   140003e10:	ff 25 5a 97 00 00    	jmp    QWORD PTR [rip+0x975a]        # 14000d570 <__imp_calloc>
   140003e16:	90                   	nop
   140003e17:	90                   	nop

0000000140003e18 <exit>:
   140003e18:	ff 25 5a 97 00 00    	jmp    QWORD PTR [rip+0x975a]        # 14000d578 <__imp_exit>
   140003e1e:	90                   	nop
   140003e1f:	90                   	nop

0000000140003e20 <free>:
   140003e20:	ff 25 5a 97 00 00    	jmp    QWORD PTR [rip+0x975a]        # 14000d580 <__imp_free>
   140003e26:	90                   	nop
   140003e27:	90                   	nop

0000000140003e28 <fwrite>:
   140003e28:	ff 25 5a 97 00 00    	jmp    QWORD PTR [rip+0x975a]        # 14000d588 <__imp_fwrite>
   140003e2e:	90                   	nop
   140003e2f:	90                   	nop

0000000140003e30 <malloc>:
   140003e30:	ff 25 5a 97 00 00    	jmp    QWORD PTR [rip+0x975a]        # 14000d590 <__imp_malloc>
   140003e36:	90                   	nop
   140003e37:	90                   	nop

0000000140003e38 <memcpy>:
   140003e38:	ff 25 5a 97 00 00    	jmp    QWORD PTR [rip+0x975a]        # 14000d598 <__imp_memcpy>
   140003e3e:	90                   	nop
   140003e3f:	90                   	nop

0000000140003e40 <memmove>:
   140003e40:	ff 25 5a 97 00 00    	jmp    QWORD PTR [rip+0x975a]        # 14000d5a0 <__imp_memmove>
   140003e46:	90                   	nop
   140003e47:	90                   	nop

0000000140003e48 <signal>:
   140003e48:	ff 25 5a 97 00 00    	jmp    QWORD PTR [rip+0x975a]        # 14000d5a8 <__imp_signal>
   140003e4e:	90                   	nop
   140003e4f:	90                   	nop

0000000140003e50 <strlen>:
   140003e50:	ff 25 5a 97 00 00    	jmp    QWORD PTR [rip+0x975a]        # 14000d5b0 <__imp_strlen>
   140003e56:	90                   	nop
   140003e57:	90                   	nop

0000000140003e58 <strncmp>:
   140003e58:	ff 25 5a 97 00 00    	jmp    QWORD PTR [rip+0x975a]        # 14000d5b8 <__imp_strncmp>
   140003e5e:	90                   	nop
   140003e5f:	90                   	nop

0000000140003e60 <VirtualQuery>:
   140003e60:	ff 25 12 96 00 00    	jmp    QWORD PTR [rip+0x9612]        # 14000d478 <__imp_VirtualQuery>
   140003e66:	90                   	nop
   140003e67:	90                   	nop

0000000140003e68 <VirtualProtect>:
   140003e68:	ff 25 02 96 00 00    	jmp    QWORD PTR [rip+0x9602]        # 14000d470 <__imp_VirtualProtect>
   140003e6e:	90                   	nop
   140003e6f:	90                   	nop

0000000140003e70 <TlsGetValue>:
   140003e70:	ff 25 f2 95 00 00    	jmp    QWORD PTR [rip+0x95f2]        # 14000d468 <__imp_TlsGetValue>
   140003e76:	90                   	nop
   140003e77:	90                   	nop

0000000140003e78 <Sleep>:
   140003e78:	ff 25 e2 95 00 00    	jmp    QWORD PTR [rip+0x95e2]        # 14000d460 <__imp_Sleep>
   140003e7e:	90                   	nop
   140003e7f:	90                   	nop

0000000140003e80 <SetUnhandledExceptionFilter>:
   140003e80:	ff 25 d2 95 00 00    	jmp    QWORD PTR [rip+0x95d2]        # 14000d458 <__imp_SetUnhandledExceptionFilter>
   140003e86:	90                   	nop
   140003e87:	90                   	nop

0000000140003e88 <LoadLibraryA>:
   140003e88:	ff 25 c2 95 00 00    	jmp    QWORD PTR [rip+0x95c2]        # 14000d450 <__imp_LoadLibraryA>
   140003e8e:	90                   	nop
   140003e8f:	90                   	nop

0000000140003e90 <LeaveCriticalSection>:
   140003e90:	ff 25 b2 95 00 00    	jmp    QWORD PTR [rip+0x95b2]        # 14000d448 <__imp_LeaveCriticalSection>
   140003e96:	90                   	nop
   140003e97:	90                   	nop

0000000140003e98 <InitializeCriticalSection>:
   140003e98:	ff 25 a2 95 00 00    	jmp    QWORD PTR [rip+0x95a2]        # 14000d440 <__imp_InitializeCriticalSection>
   140003e9e:	90                   	nop
   140003e9f:	90                   	nop

0000000140003ea0 <GetProcAddress>:
   140003ea0:	ff 25 92 95 00 00    	jmp    QWORD PTR [rip+0x9592]        # 14000d438 <__imp_GetProcAddress>
   140003ea6:	90                   	nop
   140003ea7:	90                   	nop

0000000140003ea8 <GetModuleHandleA>:
   140003ea8:	ff 25 82 95 00 00    	jmp    QWORD PTR [rip+0x9582]        # 14000d430 <__imp_GetModuleHandleA>
   140003eae:	90                   	nop
   140003eaf:	90                   	nop

0000000140003eb0 <GetLastError>:
   140003eb0:	ff 25 72 95 00 00    	jmp    QWORD PTR [rip+0x9572]        # 14000d428 <__imp_GetLastError>
   140003eb6:	90                   	nop
   140003eb7:	90                   	nop

0000000140003eb8 <FreeLibrary>:
   140003eb8:	ff 25 62 95 00 00    	jmp    QWORD PTR [rip+0x9562]        # 14000d420 <__imp_FreeLibrary>
   140003ebe:	90                   	nop
   140003ebf:	90                   	nop

0000000140003ec0 <EnterCriticalSection>:
   140003ec0:	ff 25 52 95 00 00    	jmp    QWORD PTR [rip+0x9552]        # 14000d418 <__imp_EnterCriticalSection>
   140003ec6:	90                   	nop
   140003ec7:	90                   	nop

0000000140003ec8 <DeleteCriticalSection>:
   140003ec8:	ff 25 42 95 00 00    	jmp    QWORD PTR [rip+0x9542]        # 14000d410 <__imp_DeleteCriticalSection>
   140003ece:	90                   	nop
   140003ecf:	90                   	nop

0000000140003ed0 <SdlRenderer::fillCircle(float, float, float)>:
   140003ed0:	53                   	push   rbx
   140003ed1:	48 81 ec b0 00 00 00 	sub    rsp,0xb0
   140003ed8:	0f 29 74 24 20       	movaps XMMWORD PTR [rsp+0x20],xmm6
   140003edd:	0f 29 7c 24 30       	movaps XMMWORD PTR [rsp+0x30],xmm7
   140003ee2:	44 0f 29 44 24 40    	movaps XMMWORD PTR [rsp+0x40],xmm8
   140003ee8:	44 0f 29 4c 24 50    	movaps XMMWORD PTR [rsp+0x50],xmm9
   140003eee:	44 0f 29 54 24 60    	movaps XMMWORD PTR [rsp+0x60],xmm10
   140003ef4:	44 0f 29 5c 24 70    	movaps XMMWORD PTR [rsp+0x70],xmm11
   140003efa:	44 0f 29 a4 24 80 00 	movaps XMMWORD PTR [rsp+0x80],xmm12
   140003f01:	00 00 
   140003f03:	44 0f 29 ac 24 90 00 	movaps XMMWORD PTR [rsp+0x90],xmm13
   140003f0a:	00 00 
   140003f0c:	44 0f 29 b4 24 a0 00 	movaps XMMWORD PTR [rsp+0xa0],xmm14
   140003f13:	00 00 
   140003f15:	44 0f 28 eb          	movaps xmm13,xmm3
   140003f19:	44 0f 28 d9          	movaps xmm11,xmm1
   140003f1d:	44 0f 28 e2          	movaps xmm12,xmm2
   140003f21:	48 89 cb             	mov    rbx,rcx
   140003f24:	44 0f 57 2d 04 32 00 	xorps  xmm13,XMMWORD PTR [rip+0x3204]        # 140007130 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x30>
   140003f2b:	00 
   140003f2c:	0f 28 fb             	movaps xmm7,xmm3
   140003f2f:	41 0f 2f dd          	comiss xmm3,xmm13
   140003f33:	0f 82 8a 00 00 00    	jb     140003fc3 <SdlRenderer::fillCircle(float, float, float)+0xf3>
   140003f39:	44 0f 28 d3          	movaps xmm10,xmm3
   140003f3d:	45 0f 28 f5          	movaps xmm14,xmm13
   140003f41:	f3 44 0f 10 05 ae 32 	movss  xmm8,DWORD PTR [rip+0x32ae]        # 1400071f8 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0xf8>
   140003f48:	00 00 
   140003f4a:	f3 44 0f 59 d3       	mulss  xmm10,xmm3
   140003f4f:	90                   	nop
   140003f50:	45 0f 28 ce          	movaps xmm9,xmm14
   140003f54:	41 0f 28 f5          	movaps xmm6,xmm13
   140003f58:	f3 45 0f 59 ce       	mulss  xmm9,xmm14
   140003f5d:	eb 0b                	jmp    140003f6a <SdlRenderer::fillCircle(float, float, float)+0x9a>
   140003f5f:	90                   	nop
   140003f60:	f3 41 0f 58 f0       	addss  xmm6,xmm8
   140003f65:	0f 2f fe             	comiss xmm7,xmm6
   140003f68:	72 4e                	jb     140003fb8 <SdlRenderer::fillCircle(float, float, float)+0xe8>
   140003f6a:	0f 28 c6             	movaps xmm0,xmm6
   140003f6d:	f3 0f 59 c6          	mulss  xmm0,xmm6
   140003f71:	f3 41 0f 58 c1       	addss  xmm0,xmm9
   140003f76:	44 0f 2f d0          	comiss xmm10,xmm0
   140003f7a:	72 e4                	jb     140003f60 <SdlRenderer::fillCircle(float, float, float)+0x90>
   140003f7c:	41 0f 28 c4          	movaps xmm0,xmm12
   140003f80:	66 0f ef d2          	pxor   xmm2,xmm2
   140003f84:	66 0f ef c9          	pxor   xmm1,xmm1
   140003f88:	48 8b 4b 08          	mov    rcx,QWORD PTR [rbx+0x8]
   140003f8c:	f3 41 0f 58 c6       	addss  xmm0,xmm14
   140003f91:	f3 0f 2c d0          	cvttss2si edx,xmm0
   140003f95:	41 0f 28 c3          	movaps xmm0,xmm11
   140003f99:	f3 0f 58 c6          	addss  xmm0,xmm6
   140003f9d:	f3 0f 2c c0          	cvttss2si eax,xmm0
   140003fa1:	f3 0f 2a d2          	cvtsi2ss xmm2,edx
   140003fa5:	f3 0f 2a c8          	cvtsi2ss xmm1,eax
   140003fa9:	e8 32 f6 ff ff       	call   1400035e0 <SDL_RenderPoint>
   140003fae:	f3 41 0f 58 f0       	addss  xmm6,xmm8
   140003fb3:	0f 2f fe             	comiss xmm7,xmm6
   140003fb6:	73 b2                	jae    140003f6a <SdlRenderer::fillCircle(float, float, float)+0x9a>
   140003fb8:	f3 45 0f 58 f0       	addss  xmm14,xmm8
   140003fbd:	41 0f 2f fe          	comiss xmm7,xmm14
   140003fc1:	73 8d                	jae    140003f50 <SdlRenderer::fillCircle(float, float, float)+0x80>
   140003fc3:	0f 28 74 24 20       	movaps xmm6,XMMWORD PTR [rsp+0x20]
   140003fc8:	0f 28 7c 24 30       	movaps xmm7,XMMWORD PTR [rsp+0x30]
   140003fcd:	44 0f 28 44 24 40    	movaps xmm8,XMMWORD PTR [rsp+0x40]
   140003fd3:	44 0f 28 4c 24 50    	movaps xmm9,XMMWORD PTR [rsp+0x50]
   140003fd9:	44 0f 28 54 24 60    	movaps xmm10,XMMWORD PTR [rsp+0x60]
   140003fdf:	44 0f 28 5c 24 70    	movaps xmm11,XMMWORD PTR [rsp+0x70]
   140003fe5:	44 0f 28 a4 24 80 00 	movaps xmm12,XMMWORD PTR [rsp+0x80]
   140003fec:	00 00 
   140003fee:	44 0f 28 ac 24 90 00 	movaps xmm13,XMMWORD PTR [rsp+0x90]
   140003ff5:	00 00 
   140003ff7:	44 0f 28 b4 24 a0 00 	movaps xmm14,XMMWORD PTR [rsp+0xa0]
   140003ffe:	00 00 
   140004000:	48 81 c4 b0 00 00 00 	add    rsp,0xb0
   140004007:	5b                   	pop    rbx
   140004008:	c3                   	ret
   140004009:	90                   	nop
   14000400a:	90                   	nop
   14000400b:	90                   	nop
   14000400c:	90                   	nop
   14000400d:	90                   	nop
   14000400e:	90                   	nop
   14000400f:	90                   	nop

0000000140004010 <SdlRenderer::setDrawColor(int, int, int, int)>:
   140004010:	48 8b 49 08          	mov    rcx,QWORD PTR [rcx+0x8]
   140004014:	0f b6 44 24 28       	movzx  eax,BYTE PTR [rsp+0x28]
   140004019:	0f b6 d2             	movzx  edx,dl
   14000401c:	45 0f b6 c9          	movzx  r9d,r9b
   140004020:	45 0f b6 c0          	movzx  r8d,r8b
   140004024:	89 44 24 28          	mov    DWORD PTR [rsp+0x28],eax
   140004028:	e9 a3 f5 ff ff       	jmp    1400035d0 <SDL_SetRenderDrawColor>
   14000402d:	90                   	nop
   14000402e:	90                   	nop
   14000402f:	90                   	nop

0000000140004030 <SdlRenderer::clear()>:
   140004030:	48 8b 49 08          	mov    rcx,QWORD PTR [rcx+0x8]
   140004034:	e9 bf f5 ff ff       	jmp    1400035f8 <SDL_RenderClear>
   140004039:	90                   	nop
   14000403a:	90                   	nop
   14000403b:	90                   	nop
   14000403c:	90                   	nop
   14000403d:	90                   	nop
   14000403e:	90                   	nop
   14000403f:	90                   	nop

0000000140004040 <SdlRenderer::present()>:
   140004040:	48 8b 49 08          	mov    rcx,QWORD PTR [rcx+0x8]
   140004044:	e9 8f f5 ff ff       	jmp    1400035d8 <SDL_RenderPresent>
   140004049:	90                   	nop
   14000404a:	90                   	nop
   14000404b:	90                   	nop
   14000404c:	90                   	nop
   14000404d:	90                   	nop
   14000404e:	90                   	nop
   14000404f:	90                   	nop

0000000140004050 <SdlRenderer::drawLine(float, float, float, float)>:
   140004050:	48 8b 49 08          	mov    rcx,QWORD PTR [rcx+0x8]
   140004054:	e9 8f f5 ff ff       	jmp    1400035e8 <SDL_RenderLine>
   140004059:	90                   	nop
   14000405a:	90                   	nop
   14000405b:	90                   	nop
   14000405c:	90                   	nop
   14000405d:	90                   	nop
   14000405e:	90                   	nop
   14000405f:	90                   	nop

0000000140004060 <SdlRenderer::drawRect(float, float, float, float)>:
   140004060:	48 83 ec 38          	sub    rsp,0x38
   140004064:	f3 0f 10 44 24 60    	movss  xmm0,DWORD PTR [rsp+0x60]
   14000406a:	48 8b 49 08          	mov    rcx,QWORD PTR [rcx+0x8]
   14000406e:	0f 14 d8             	unpcklps xmm3,xmm0
   140004071:	0f 14 ca             	unpcklps xmm1,xmm2
   140004074:	48 8d 54 24 20       	lea    rdx,[rsp+0x20]
   140004079:	0f 16 cb             	movlhps xmm1,xmm3
   14000407c:	0f 29 4c 24 20       	movaps XMMWORD PTR [rsp+0x20],xmm1
   140004081:	e8 6a f5 ff ff       	call   1400035f0 <SDL_RenderFillRect>
   140004086:	90                   	nop
   140004087:	48 83 c4 38          	add    rsp,0x38
   14000408b:	c3                   	ret
   14000408c:	90                   	nop
   14000408d:	90                   	nop
   14000408e:	90                   	nop
   14000408f:	90                   	nop

0000000140004090 <SdlRenderer::~SdlRenderer()>:
   140004090:	ba 10 00 00 00       	mov    edx,0x10
   140004095:	e9 fe f5 ff ff       	jmp    140003698 <operator delete(void*, unsigned long long)>
   14000409a:	90                   	nop
   14000409b:	90                   	nop
   14000409c:	90                   	nop
   14000409d:	90                   	nop
   14000409e:	90                   	nop
   14000409f:	90                   	nop

00000001400040a0 <SdlRenderer::~SdlRenderer()>:
   1400040a0:	c3                   	ret
   1400040a1:	90                   	nop
   1400040a2:	90                   	nop
   1400040a3:	90                   	nop
   1400040a4:	90                   	nop
   1400040a5:	90                   	nop
   1400040a6:	90                   	nop
   1400040a7:	90                   	nop
   1400040a8:	90                   	nop
   1400040a9:	90                   	nop
   1400040aa:	90                   	nop
   1400040ab:	90                   	nop
   1400040ac:	90                   	nop
   1400040ad:	90                   	nop
   1400040ae:	90                   	nop
   1400040af:	90                   	nop

00000001400040b0 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)>:
   1400040b0:	41 56                	push   r14
   1400040b2:	41 55                	push   r13
   1400040b4:	41 54                	push   r12
   1400040b6:	55                   	push   rbp
   1400040b7:	57                   	push   rdi
   1400040b8:	56                   	push   rsi
   1400040b9:	53                   	push   rbx
   1400040ba:	48 81 ec 00 02 00 00 	sub    rsp,0x200
   1400040c1:	0f 29 b4 24 f0 01 00 	movaps XMMWORD PTR [rsp+0x1f0],xmm6
   1400040c8:	00 
   1400040c9:	66 0f 6f 0d bf 30 00 	movdqa xmm1,XMMWORD PTR [rip+0x30bf]        # 140007190 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x90>
   1400040d0:	00 
   1400040d1:	66 0f 6f 15 c7 30 00 	movdqa xmm2,XMMWORD PTR [rip+0x30c7]        # 1400071a0 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0xa0>
   1400040d8:	00 
   1400040d9:	66 0f 6f 05 9f 30 00 	movdqa xmm0,XMMWORD PTR [rip+0x309f]        # 140007180 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x80>
   1400040e0:	00 
   1400040e1:	66 0f 6f 1d c7 30 00 	movdqa xmm3,XMMWORD PTR [rip+0x30c7]        # 1400071b0 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0xb0>
   1400040e8:	00 
   1400040e9:	0f 29 8c 24 c0 00 00 	movaps XMMWORD PTR [rsp+0xc0],xmm1
   1400040f0:	00 
   1400040f1:	48 89 cb             	mov    rbx,rcx
   1400040f4:	48 8d 69 40          	lea    rbp,[rcx+0x40]
   1400040f8:	48 8d 84 24 e0 00 00 	lea    rax,[rsp+0xe0]
   1400040ff:	00 
   140004100:	48 89 84 24 70 01 00 	mov    QWORD PTR [rsp+0x170],rax
   140004107:	00 
   140004108:	b9 60 00 00 00       	mov    ecx,0x60
   14000410d:	48 89 d7             	mov    rdi,rdx
   140004110:	48 8d 84 24 c0 00 00 	lea    rax,[rsp+0xc0]
   140004117:	00 
   140004118:	48 89 84 24 80 01 00 	mov    QWORD PTR [rsp+0x180],rax
   14000411f:	00 
   140004120:	48 8d 84 24 a0 00 00 	lea    rax,[rsp+0xa0]
   140004127:	00 
   140004128:	48 89 84 24 90 01 00 	mov    QWORD PTR [rsp+0x190],rax
   14000412f:	00 
   140004130:	48 8d 84 24 80 00 00 	lea    rax,[rsp+0x80]
   140004137:	00 
   140004138:	48 89 84 24 a0 01 00 	mov    QWORD PTR [rsp+0x1a0],rax
   14000413f:	00 
   140004140:	48 8d 44 24 60       	lea    rax,[rsp+0x60]
   140004145:	48 89 84 24 b0 01 00 	mov    QWORD PTR [rsp+0x1b0],rax
   14000414c:	00 
   14000414d:	48 8d 44 24 40       	lea    rax,[rsp+0x40]
   140004152:	48 89 84 24 c0 01 00 	mov    QWORD PTR [rsp+0x1c0],rax
   140004159:	00 
   14000415a:	48 8b 05 7f 30 00 00 	mov    rax,QWORD PTR [rip+0x307f]        # 1400071e0 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0xe0>
   140004161:	0f 29 94 24 d0 00 00 	movaps XMMWORD PTR [rsp+0xd0],xmm2
   140004168:	00 
   140004169:	0f 29 94 24 b0 00 00 	movaps XMMWORD PTR [rsp+0xb0],xmm2
   140004170:	00 
   140004171:	66 0f 6f 15 47 30 00 	movdqa xmm2,XMMWORD PTR [rip+0x3047]        # 1400071c0 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0xc0>
   140004178:	00 
   140004179:	0f 29 8c 24 80 00 00 	movaps XMMWORD PTR [rsp+0x80],xmm1
   140004180:	00 
   140004181:	0f 29 4c 24 60       	movaps XMMWORD PTR [rsp+0x60],xmm1
   140004186:	66 0f 6f 0d 42 30 00 	movdqa xmm1,XMMWORD PTR [rip+0x3042]        # 1400071d0 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0xd0>
   14000418d:	00 
   14000418e:	0f 29 84 24 e0 00 00 	movaps XMMWORD PTR [rsp+0xe0],xmm0
   140004195:	00 
   140004196:	0f 29 84 24 f0 00 00 	movaps XMMWORD PTR [rsp+0xf0],xmm0
   14000419d:	00 
   14000419e:	0f 29 44 24 40       	movaps XMMWORD PTR [rsp+0x40],xmm0
   1400041a3:	0f 29 44 24 50       	movaps XMMWORD PTR [rsp+0x50],xmm0
   1400041a8:	66 0f ef c0          	pxor   xmm0,xmm0
   1400041ac:	48 c7 84 24 78 01 00 	mov    QWORD PTR [rsp+0x178],0x8
   1400041b3:	00 08 00 00 00 
   1400041b8:	48 c7 84 24 88 01 00 	mov    QWORD PTR [rsp+0x188],0x8
   1400041bf:	00 08 00 00 00 
   1400041c4:	48 c7 84 24 98 01 00 	mov    QWORD PTR [rsp+0x198],0x8
   1400041cb:	00 08 00 00 00 
   1400041d0:	48 c7 84 24 a8 01 00 	mov    QWORD PTR [rsp+0x1a8],0x8
   1400041d7:	00 08 00 00 00 
   1400041dc:	48 c7 84 24 b8 01 00 	mov    QWORD PTR [rsp+0x1b8],0x8
   1400041e3:	00 08 00 00 00 
   1400041e8:	48 c7 84 24 c8 01 00 	mov    QWORD PTR [rsp+0x1c8],0x8
   1400041ef:	00 08 00 00 00 
   1400041f4:	48 89 84 24 00 01 00 	mov    QWORD PTR [rsp+0x100],rax
   1400041fb:	00 
   1400041fc:	0f 29 9c 24 a0 00 00 	movaps XMMWORD PTR [rsp+0xa0],xmm3
   140004203:	00 
   140004204:	0f 29 94 24 90 00 00 	movaps XMMWORD PTR [rsp+0x90],xmm2
   14000420b:	00 
   14000420c:	0f 29 4c 24 70       	movaps XMMWORD PTR [rsp+0x70],xmm1
   140004211:	c7 84 24 08 01 00 00 	mov    DWORD PTR [rsp+0x108],0x43200000
   140004218:	00 00 20 43 
   14000421c:	48 c7 84 24 20 01 00 	mov    QWORD PTR [rsp+0x120],0x0
   140004223:	00 00 00 00 00 
   140004228:	0f 29 84 24 10 01 00 	movaps XMMWORD PTR [rsp+0x110],xmm0
   14000422f:	00 
   140004230:	0f 11 44 24 28       	movups XMMWORD PTR [rsp+0x28],xmm0
   140004235:	e8 56 f4 ff ff       	call   140003690 <operator new(unsigned long long)>
   14000423a:	48 8d 50 60          	lea    rdx,[rax+0x60]
   14000423e:	c6 00 00             	mov    BYTE PTR [rax],0x0
   140004241:	48 89 c6             	mov    rsi,rax
   140004244:	4c 8b ac 24 18 01 00 	mov    r13,QWORD PTR [rsp+0x118]
   14000424b:	00 
   14000424c:	c7 40 01 ff ff ff ff 	mov    DWORD PTR [rax+0x1],0xffffffff
   140004253:	4c 63 84 24 04 01 00 	movsxd r8,DWORD PTR [rsp+0x104]
   14000425a:	00 
   14000425b:	48 b9 ab aa aa aa aa 	movabs rcx,0xaaaaaaaaaaaaaaab
   140004262:	aa aa aa 
   140004265:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   14000426a:	48 b8 00 00 00 00 00 	movabs rax,0xffffff0000000000
   140004271:	ff ff ff 
   140004274:	48 89 54 24 30       	mov    QWORD PTR [rsp+0x30],rdx
   140004279:	48 89 54 24 28       	mov    QWORD PTR [rsp+0x28],rdx
   14000427e:	48 8b 94 24 10 01 00 	mov    rdx,QWORD PTR [rsp+0x110]
   140004285:	00 
   140004286:	48 89 46 08          	mov    QWORD PTR [rsi+0x8],rax
   14000428a:	48 89 46 14          	mov    QWORD PTR [rsi+0x14],rax
   14000428e:	48 89 46 20          	mov    QWORD PTR [rsi+0x20],rax
   140004292:	48 89 46 2c          	mov    QWORD PTR [rsi+0x2c],rax
   140004296:	48 89 46 38          	mov    QWORD PTR [rsi+0x38],rax
   14000429a:	48 89 46 44          	mov    QWORD PTR [rsi+0x44],rax
   14000429e:	48 89 46 50          	mov    QWORD PTR [rsi+0x50],rax
   1400042a2:	4c 89 e8             	mov    rax,r13
   1400042a5:	48 29 d0             	sub    rax,rdx
   1400042a8:	c6 46 10 ff          	mov    BYTE PTR [rsi+0x10],0xff
   1400042ac:	48 c1 f8 03          	sar    rax,0x3
   1400042b0:	c6 46 1c ff          	mov    BYTE PTR [rsi+0x1c],0xff
   1400042b4:	48 0f af c1          	imul   rax,rcx
   1400042b8:	c6 46 28 ff          	mov    BYTE PTR [rsi+0x28],0xff
   1400042bc:	c6 46 34 ff          	mov    BYTE PTR [rsi+0x34],0xff
   1400042c0:	c6 46 40 ff          	mov    BYTE PTR [rsi+0x40],0xff
   1400042c4:	c6 46 4c ff          	mov    BYTE PTR [rsi+0x4c],0xff
   1400042c8:	c6 46 58 ff          	mov    BYTE PTR [rsi+0x58],0xff
   1400042cc:	c7 46 5c 00 00 00 00 	mov    DWORD PTR [rsi+0x5c],0x0
   1400042d3:	4c 39 c0             	cmp    rax,r8
   1400042d6:	0f 82 7f 03 00 00    	jb     14000465b <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x5ab>
   1400042dc:	49 39 c0             	cmp    r8,rax
   1400042df:	0f 82 f2 02 00 00    	jb     1400045d7 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x527>
   1400042e5:	48 89 f1             	mov    rcx,rsi
   1400042e8:	ba 60 00 00 00       	mov    edx,0x60
   1400042ed:	48 8d b4 24 70 01 00 	lea    rsi,[rsp+0x170]
   1400042f4:	00 
   1400042f5:	e8 9e f3 ff ff       	call   140003698 <operator delete(void*, unsigned long long)>
   1400042fa:	4c 8b a4 24 10 01 00 	mov    r12,QWORD PTR [rsp+0x110]
   140004301:	00 
   140004302:	49 89 f2             	mov    r10,rsi
   140004305:	45 31 db             	xor    r11d,r11d
   140004308:	66 0f 6e 05 d8 2e 00 	movd   xmm0,DWORD PTR [rip+0x2ed8]        # 1400071e8 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0xe8>
   14000430f:	00 
   140004310:	49 8b 0a             	mov    rcx,QWORD PTR [r10]
   140004313:	49 8b 42 08          	mov    rax,QWORD PTR [r10+0x8]
   140004317:	4c 8d 0c 81          	lea    r9,[rcx+rax*4]
   14000431b:	4c 39 c9             	cmp    rcx,r9
   14000431e:	74 68                	je     140004388 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x2d8>
   140004320:	49 8b 14 24          	mov    rdx,QWORD PTR [r12]
   140004324:	45 89 d8             	mov    r8d,r11d
   140004327:	eb 46                	jmp    14000436f <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x2bf>
   140004329:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140004330:	45 89 c5             	mov    r13d,r8d
   140004333:	c6 42 04 ff          	mov    BYTE PTR [rdx+0x4],0xff
   140004337:	41 83 e5 01          	and    r13d,0x1
   14000433b:	c7 42 08 00 00 00 00 	mov    DWORD PTR [rdx+0x8],0x0
   140004342:	41 83 ed 01          	sub    r13d,0x1
   140004346:	45 0f b6 ed          	movzx  r13d,r13b
   14000434a:	44 89 e8             	mov    eax,r13d
   14000434d:	c1 e0 08             	shl    eax,0x8
   140004350:	44 09 e8             	or     eax,r13d
   140004353:	c1 e0 08             	shl    eax,0x8
   140004356:	44 09 e8             	or     eax,r13d
   140004359:	c1 e0 08             	shl    eax,0x8
   14000435c:	89 02                	mov    DWORD PTR [rdx],eax
   14000435e:	48 83 c1 04          	add    rcx,0x4
   140004362:	48 83 c2 0c          	add    rdx,0xc
   140004366:	41 83 c0 01          	add    r8d,0x1
   14000436a:	4c 39 c9             	cmp    rcx,r9
   14000436d:	74 19                	je     140004388 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x2d8>
   14000436f:	83 39 01             	cmp    DWORD PTR [rcx],0x1
   140004372:	75 bc                	jne    140004330 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x280>
   140004374:	c6 42 04 ff          	mov    BYTE PTR [rdx+0x4],0xff
   140004378:	c7 42 08 01 00 00 00 	mov    DWORD PTR [rdx+0x8],0x1
   14000437f:	66 0f 7e 02          	movd   DWORD PTR [rdx],xmm0
   140004383:	eb d9                	jmp    14000435e <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x2ae>
   140004385:	0f 1f 00             	nop    DWORD PTR [rax]
   140004388:	41 83 c3 01          	add    r11d,0x1
   14000438c:	49 83 c2 10          	add    r10,0x10
   140004390:	49 83 c4 18          	add    r12,0x18
   140004394:	41 83 fb 06          	cmp    r11d,0x6
   140004398:	0f 85 72 ff ff ff    	jne    140004310 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x260>
   14000439e:	0f 28 05 4b 2e 00 00 	movaps xmm0,XMMWORD PTR [rip+0x2e4b]        # 1400071f0 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0xf0>
   1400043a5:	48 8b 05 64 2e 00 00 	mov    rax,QWORD PTR [rip+0x2e64]        # 140007210 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x110>
   1400043ac:	c7 84 24 50 01 00 00 	mov    DWORD PTR [rsp+0x150],0x140
   1400043b3:	40 01 00 00 
   1400043b7:	48 89 ac 24 58 01 00 	mov    QWORD PTR [rsp+0x158],rbp
   1400043be:	00 
   1400043bf:	0f 11 84 24 28 01 00 	movups XMMWORD PTR [rsp+0x128],xmm0
   1400043c6:	00 
   1400043c7:	0f 28 05 32 2e 00 00 	movaps xmm0,XMMWORD PTR [rip+0x2e32]        # 140007200 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x100>
   1400043ce:	48 89 84 24 48 01 00 	mov    QWORD PTR [rsp+0x148],rax
   1400043d5:	00 
   1400043d6:	0f 11 84 24 38 01 00 	movups XMMWORD PTR [rsp+0x138],xmm0
   1400043dd:	00 
   1400043de:	e8 3d f2 ff ff       	call   140003620 <SDL_GetPerformanceCounter>
   1400043e3:	48 85 c0             	test   rax,rax
   1400043e6:	0f 88 4d 02 00 00    	js     140004639 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x589>
   1400043ec:	66 0f ef f6          	pxor   xmm6,xmm6
   1400043f0:	f2 48 0f 2a f0       	cvtsi2sd xmm6,rax
   1400043f5:	e8 1e f2 ff ff       	call   140003618 <SDL_GetPerformanceFrequency>
   1400043fa:	48 85 c0             	test   rax,rax
   1400043fd:	0f 88 18 02 00 00    	js     14000461b <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x56b>
   140004403:	66 0f ef c9          	pxor   xmm1,xmm1
   140004407:	f2 48 0f 2a c8       	cvtsi2sd xmm1,rax
   14000440c:	f2 0f 5e f1          	divsd  xmm6,xmm1
   140004410:	80 7b 18 00          	cmp    BYTE PTR [rbx+0x18],0x0
   140004414:	4c 8d 63 30          	lea    r12,[rbx+0x30]
   140004418:	48 8d 2d 59 2c 00 00 	lea    rbp,[rip+0x2c59]        # 140007078 <.rdata+0x18>
   14000441f:	f2 0f 11 b4 24 60 01 	movsd  QWORD PTR [rsp+0x160],xmm6
   140004426:	00 00 
   140004428:	0f 84 06 01 00 00    	je     140004534 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x484>
   14000442e:	66 90                	xchg   ax,ax
   140004430:	48 89 f1             	mov    rcx,rsi
   140004433:	e8 d0 f1 ff ff       	call   140003608 <SDL_PollEvent>
   140004438:	84 c0                	test   al,al
   14000443a:	0f 84 b8 00 00 00    	je     1400044f8 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x448>
   140004440:	8b 84 24 70 01 00 00 	mov    eax,DWORD PTR [rsp+0x170]
   140004447:	3d 00 01 00 00       	cmp    eax,0x100
   14000444c:	0f 84 96 00 00 00    	je     1400044e8 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x438>
   140004452:	8d 90 00 fd ff ff    	lea    edx,[rax-0x300]
   140004458:	83 fa 01             	cmp    edx,0x1
   14000445b:	77 d3                	ja     140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   14000445d:	3d 00 03 00 00       	cmp    eax,0x300
   140004462:	8b 84 24 8c 01 00 00 	mov    eax,DWORD PTR [rsp+0x18c]
   140004469:	0f 94 c2             	sete   dl
   14000446c:	83 f8 77             	cmp    eax,0x77
   14000446f:	77 4f                	ja     1400044c0 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x410>
   140004471:	83 f8 60             	cmp    eax,0x60
   140004474:	0f 86 36 01 00 00    	jbe    1400045b0 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x500>
   14000447a:	83 e8 61             	sub    eax,0x61
   14000447d:	83 f8 16             	cmp    eax,0x16
   140004480:	77 ae                	ja     140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   140004482:	48 63 44 85 00       	movsxd rax,DWORD PTR [rbp+rax*4+0x0]
   140004487:	48 01 e8             	add    rax,rbp
   14000448a:	ff e0                	jmp    rax
   14000448c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140004490:	3d 52 00 00 40       	cmp    eax,0x40000052
   140004495:	75 99                	jne    140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   140004497:	88 53 30             	mov    BYTE PTR [rbx+0x30],dl
   14000449a:	eb 94                	jmp    140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   14000449c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400044a0:	88 53 31             	mov    BYTE PTR [rbx+0x31],dl
   1400044a3:	eb 8b                	jmp    140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   1400044a5:	88 53 35             	mov    BYTE PTR [rbx+0x35],dl
   1400044a8:	eb 86                	jmp    140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   1400044aa:	88 53 36             	mov    BYTE PTR [rbx+0x36],dl
   1400044ad:	eb 81                	jmp    140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   1400044af:	90                   	nop
   1400044b0:	88 53 33             	mov    BYTE PTR [rbx+0x33],dl
   1400044b3:	e9 78 ff ff ff       	jmp    140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   1400044b8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400044bf:	00 
   1400044c0:	3d 51 00 00 40       	cmp    eax,0x40000051
   1400044c5:	74 d9                	je     1400044a0 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x3f0>
   1400044c7:	77 c7                	ja     140004490 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x3e0>
   1400044c9:	3d 4f 00 00 40       	cmp    eax,0x4000004f
   1400044ce:	74 e0                	je     1400044b0 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x400>
   1400044d0:	3d 50 00 00 40       	cmp    eax,0x40000050
   1400044d5:	0f 85 55 ff ff ff    	jne    140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   1400044db:	88 53 32             	mov    BYTE PTR [rbx+0x32],dl
   1400044de:	e9 4d ff ff ff       	jmp    140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   1400044e3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400044e8:	c6 43 18 00          	mov    BYTE PTR [rbx+0x18],0x0
   1400044ec:	e9 3f ff ff ff       	jmp    140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   1400044f1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400044f8:	48 8b 4b 28          	mov    rcx,QWORD PTR [rbx+0x28]
   1400044fc:	e8 f7 f0 ff ff       	call   1400035f8 <SDL_RenderClear>
   140004501:	48 83 7f 10 00       	cmp    QWORD PTR [rdi+0x10],0x0
   140004506:	48 8d 53 20          	lea    rdx,[rbx+0x20]
   14000450a:	0f 84 7d 01 00 00    	je     14000468d <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x5dd>
   140004510:	4c 8d 8c 24 00 01 00 	lea    r9,[rsp+0x100]
   140004517:	00 
   140004518:	4d 89 e0             	mov    r8,r12
   14000451b:	48 89 f9             	mov    rcx,rdi
   14000451e:	ff 57 18             	call   QWORD PTR [rdi+0x18]
   140004521:	48 8b 4b 28          	mov    rcx,QWORD PTR [rbx+0x28]
   140004525:	e8 ae f0 ff ff       	call   1400035d8 <SDL_RenderPresent>
   14000452a:	80 7b 18 00          	cmp    BYTE PTR [rbx+0x18],0x0
   14000452e:	0f 85 fc fe ff ff    	jne    140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   140004534:	48 8b b4 24 18 01 00 	mov    rsi,QWORD PTR [rsp+0x118]
   14000453b:	00 
   14000453c:	48 8b 9c 24 10 01 00 	mov    rbx,QWORD PTR [rsp+0x110]
   140004543:	00 
   140004544:	48 39 de             	cmp    rsi,rbx
   140004547:	74 2c                	je     140004575 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x4c5>
   140004549:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140004550:	48 8b 0b             	mov    rcx,QWORD PTR [rbx]
   140004553:	48 85 c9             	test   rcx,rcx
   140004556:	74 70                	je     1400045c8 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x518>
   140004558:	48 8b 53 10          	mov    rdx,QWORD PTR [rbx+0x10]
   14000455c:	48 83 c3 18          	add    rbx,0x18
   140004560:	48 29 ca             	sub    rdx,rcx
   140004563:	e8 30 f1 ff ff       	call   140003698 <operator delete(void*, unsigned long long)>
   140004568:	48 39 de             	cmp    rsi,rbx
   14000456b:	75 e3                	jne    140004550 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x4a0>
   14000456d:	48 8b 9c 24 10 01 00 	mov    rbx,QWORD PTR [rsp+0x110]
   140004574:	00 
   140004575:	48 85 db             	test   rbx,rbx
   140004578:	74 14                	je     14000458e <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x4de>
   14000457a:	48 8b 94 24 20 01 00 	mov    rdx,QWORD PTR [rsp+0x120]
   140004581:	00 
   140004582:	48 89 d9             	mov    rcx,rbx
   140004585:	48 29 da             	sub    rdx,rbx
   140004588:	e8 0b f1 ff ff       	call   140003698 <operator delete(void*, unsigned long long)>
   14000458d:	90                   	nop
   14000458e:	0f 28 b4 24 f0 01 00 	movaps xmm6,XMMWORD PTR [rsp+0x1f0]
   140004595:	00 
   140004596:	48 81 c4 00 02 00 00 	add    rsp,0x200
   14000459d:	5b                   	pop    rbx
   14000459e:	5e                   	pop    rsi
   14000459f:	5f                   	pop    rdi
   1400045a0:	5d                   	pop    rbp
   1400045a1:	41 5c                	pop    r12
   1400045a3:	41 5d                	pop    r13
   1400045a5:	41 5e                	pop    r14
   1400045a7:	c3                   	ret
   1400045a8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400045af:	00 
   1400045b0:	83 f8 20             	cmp    eax,0x20
   1400045b3:	0f 85 77 fe ff ff    	jne    140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   1400045b9:	88 53 34             	mov    BYTE PTR [rbx+0x34],dl
   1400045bc:	e9 6f fe ff ff       	jmp    140004430 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x380>
   1400045c1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   1400045c8:	48 83 c3 18          	add    rbx,0x18
   1400045cc:	48 39 de             	cmp    rsi,rbx
   1400045cf:	0f 85 7b ff ff ff    	jne    140004550 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x4a0>
   1400045d5:	eb 96                	jmp    14000456d <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x4bd>
   1400045d7:	4b 8d 04 40          	lea    rax,[r8+r8*2]
   1400045db:	4c 8d 34 c2          	lea    r14,[rdx+rax*8]
   1400045df:	4d 39 f5             	cmp    r13,r14
   1400045e2:	0f 84 fd fc ff ff    	je     1400042e5 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x235>
   1400045e8:	4d 89 f4             	mov    r12,r14
   1400045eb:	49 8b 0c 24          	mov    rcx,QWORD PTR [r12]
   1400045ef:	48 85 c9             	test   rcx,rcx
   1400045f2:	0f 84 86 00 00 00    	je     14000467e <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x5ce>
   1400045f8:	49 8b 54 24 10       	mov    rdx,QWORD PTR [r12+0x10]
   1400045fd:	49 83 c4 18          	add    r12,0x18
   140004601:	48 29 ca             	sub    rdx,rcx
   140004604:	e8 8f f0 ff ff       	call   140003698 <operator delete(void*, unsigned long long)>
   140004609:	4d 39 ec             	cmp    r12,r13
   14000460c:	75 dd                	jne    1400045eb <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x53b>
   14000460e:	4c 89 b4 24 18 01 00 	mov    QWORD PTR [rsp+0x118],r14
   140004615:	00 
   140004616:	e9 ca fc ff ff       	jmp    1400042e5 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x235>
   14000461b:	48 89 c2             	mov    rdx,rax
   14000461e:	83 e0 01             	and    eax,0x1
   140004621:	66 0f ef c9          	pxor   xmm1,xmm1
   140004625:	48 d1 ea             	shr    rdx,1
   140004628:	48 09 c2             	or     rdx,rax
   14000462b:	f2 48 0f 2a ca       	cvtsi2sd xmm1,rdx
   140004630:	f2 0f 58 c9          	addsd  xmm1,xmm1
   140004634:	e9 d3 fd ff ff       	jmp    14000440c <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x35c>
   140004639:	48 89 c2             	mov    rdx,rax
   14000463c:	83 e0 01             	and    eax,0x1
   14000463f:	66 0f ef c0          	pxor   xmm0,xmm0
   140004643:	48 d1 ea             	shr    rdx,1
   140004646:	48 09 c2             	or     rdx,rax
   140004649:	f2 48 0f 2a c2       	cvtsi2sd xmm0,rdx
   14000464e:	66 0f 28 f0          	movapd xmm6,xmm0
   140004652:	f2 0f 58 f0          	addsd  xmm6,xmm0
   140004656:	e9 9a fd ff ff       	jmp    1400043f5 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x345>
   14000465b:	4c 8d 74 24 20       	lea    r14,[rsp+0x20]
   140004660:	4c 8d a4 24 10 01 00 	lea    r12,[rsp+0x110]
   140004667:	00 
   140004668:	49 29 c0             	sub    r8,rax
   14000466b:	4c 89 ea             	mov    rdx,r13
   14000466e:	4d 89 f1             	mov    r9,r14
   140004671:	4c 89 e1             	mov    rcx,r12
   140004674:	e8 87 09 00 00       	call   140005000 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)>
   140004679:	e9 67 fc ff ff       	jmp    1400042e5 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x235>
   14000467e:	49 83 c4 18          	add    r12,0x18
   140004682:	4d 39 e5             	cmp    r13,r12
   140004685:	0f 85 60 ff ff ff    	jne    1400045eb <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x53b>
   14000468b:	eb 81                	jmp    14000460e <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x55e>
   14000468d:	e8 16 f0 ff ff       	call   1400036a8 <std::__throw_bad_function_call()>
   140004692:	48 89 c3             	mov    rbx,rax
   140004695:	4c 8d a4 24 10 01 00 	lea    r12,[rsp+0x110]
   14000469c:	00 
   14000469d:	eb 0d                	jmp    1400046ac <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x5fc>
   14000469f:	48 89 c3             	mov    rbx,rax
   1400046a2:	eb 1f                	jmp    1400046c3 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x613>
   1400046a4:	4c 89 f1             	mov    rcx,r14
   1400046a7:	e8 24 09 00 00       	call   140004fd0 <std::vector<Tile, std::allocator<Tile> >::~vector()>
   1400046ac:	4c 89 e1             	mov    rcx,r12
   1400046af:	e8 7c 11 00 00       	call   140005830 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::~vector()>
   1400046b4:	48 89 d9             	mov    rcx,rbx
   1400046b7:	e8 1c f0 ff ff       	call   1400036d8 <_Unwind_Resume>
   1400046bc:	48 89 c3             	mov    rbx,rax
   1400046bf:	eb e3                	jmp    1400046a4 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x5f4>
   1400046c1:	eb dc                	jmp    14000469f <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)+0x5ef>
   1400046c3:	48 8d 8c 24 10 01 00 	lea    rcx,[rsp+0x110]
   1400046ca:	00 
   1400046cb:	e8 60 11 00 00       	call   140005830 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::~vector()>
   1400046d0:	48 89 d9             	mov    rcx,rbx
   1400046d3:	e8 00 f0 ff ff       	call   1400036d8 <_Unwind_Resume>
   1400046d8:	90                   	nop
   1400046d9:	90                   	nop
   1400046da:	90                   	nop
   1400046db:	90                   	nop
   1400046dc:	90                   	nop
   1400046dd:	90                   	nop
   1400046de:	90                   	nop
   1400046df:	90                   	nop

00000001400046e0 <SdlTimer::~SdlTimer()>:
   1400046e0:	ba 08 00 00 00       	mov    edx,0x8
   1400046e5:	e9 ae ef ff ff       	jmp    140003698 <operator delete(void*, unsigned long long)>
   1400046ea:	90                   	nop
   1400046eb:	90                   	nop
   1400046ec:	90                   	nop
   1400046ed:	90                   	nop
   1400046ee:	90                   	nop
   1400046ef:	90                   	nop

00000001400046f0 <SdlTimer::~SdlTimer()>:
   1400046f0:	c3                   	ret
   1400046f1:	90                   	nop
   1400046f2:	90                   	nop
   1400046f3:	90                   	nop
   1400046f4:	90                   	nop
   1400046f5:	90                   	nop
   1400046f6:	90                   	nop
   1400046f7:	90                   	nop
   1400046f8:	90                   	nop
   1400046f9:	90                   	nop
   1400046fa:	90                   	nop
   1400046fb:	90                   	nop
   1400046fc:	90                   	nop
   1400046fd:	90                   	nop
   1400046fe:	90                   	nop
   1400046ff:	90                   	nop

0000000140004700 <SdlWindow::close()>:
   140004700:	c6 41 18 00          	mov    BYTE PTR [rcx+0x18],0x0
   140004704:	c3                   	ret
   140004705:	90                   	nop
   140004706:	90                   	nop
   140004707:	90                   	nop
   140004708:	90                   	nop
   140004709:	90                   	nop
   14000470a:	90                   	nop
   14000470b:	90                   	nop
   14000470c:	90                   	nop
   14000470d:	90                   	nop
   14000470e:	90                   	nop
   14000470f:	90                   	nop

0000000140004710 <SdlWindow::SdlWindow(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int, int)>:
   140004710:	55                   	push   rbp
   140004711:	57                   	push   rdi
   140004712:	56                   	push   rsi
   140004713:	53                   	push   rbx
   140004714:	48 83 ec 28          	sub    rsp,0x28
   140004718:	48 8d 05 01 32 00 00 	lea    rax,[rip+0x3201]        # 140007920 <vtable for SdlWindow+0x10>
   14000471f:	48 89 01             	mov    QWORD PTR [rcx],rax
   140004722:	48 89 d5             	mov    rbp,rdx
   140004725:	48 89 cb             	mov    rbx,rcx
   140004728:	b9 20 00 00 00       	mov    ecx,0x20
   14000472d:	44 89 c6             	mov    esi,r8d
   140004730:	44 89 cf             	mov    edi,r9d
   140004733:	e8 d8 ee ff ff       	call   140003610 <SDL_Init>
   140004738:	48 8b 4d 00          	mov    rcx,QWORD PTR [rbp+0x0]
   14000473c:	41 89 f8             	mov    r8d,edi
   14000473f:	89 f2                	mov    edx,esi
   140004741:	41 b9 20 00 00 00    	mov    r9d,0x20
   140004747:	e8 fc ee ff ff       	call   140003648 <SDL_CreateWindow>
   14000474c:	48 89 43 10          	mov    QWORD PTR [rbx+0x10],rax
   140004750:	48 89 c1             	mov    rcx,rax
   140004753:	48 85 c0             	test   rax,rax
   140004756:	74 27                	je     14000477f <SdlWindow::SdlWindow(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int, int)+0x6f>
   140004758:	31 d2                	xor    edx,edx
   14000475a:	e8 f1 ee ff ff       	call   140003650 <SDL_CreateRenderer>
   14000475f:	48 89 43 08          	mov    QWORD PTR [rbx+0x8],rax
   140004763:	48 85 c0             	test   rax,rax
   140004766:	74 4a                	je     1400047b2 <SdlWindow::SdlWindow(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int, int)+0xa2>
   140004768:	b9 10 00 00 00       	mov    ecx,0x10
   14000476d:	e8 ce ee ff ff       	call   140003640 <SDL_Delay>
   140004772:	c6 43 18 01          	mov    BYTE PTR [rbx+0x18],0x1
   140004776:	48 83 c4 28          	add    rsp,0x28
   14000477a:	5b                   	pop    rbx
   14000477b:	5e                   	pop    rsi
   14000477c:	5f                   	pop    rdi
   14000477d:	5d                   	pop    rbp
   14000477e:	c3                   	ret
   14000477f:	b9 10 00 00 00       	mov    ecx,0x10
   140004784:	e8 ff ee ff ff       	call   140003688 <__cxa_allocate_exception>
   140004789:	48 89 c3             	mov    rbx,rax
   14000478c:	e8 97 ee ff ff       	call   140003628 <SDL_GetError>
   140004791:	48 89 c2             	mov    rdx,rax
   140004794:	48 89 d9             	mov    rcx,rbx
   140004797:	e8 34 ef ff ff       	call   1400036d0 <std::runtime_error::runtime_error(char const*)>
   14000479c:	4c 8d 05 25 ef ff ff 	lea    r8,[rip+0xffffffffffffef25]        # 1400036c8 <std::runtime_error::~runtime_error()>
   1400047a3:	48 8d 15 26 30 00 00 	lea    rdx,[rip+0x3026]        # 1400077d0 <typeinfo for std::runtime_error>
   1400047aa:	48 89 d9             	mov    rcx,rbx
   1400047ad:	e8 ae ee ff ff       	call   140003660 <__cxa_throw>
   1400047b2:	b9 10 00 00 00       	mov    ecx,0x10
   1400047b7:	e8 cc ee ff ff       	call   140003688 <__cxa_allocate_exception>
   1400047bc:	48 89 c3             	mov    rbx,rax
   1400047bf:	e8 64 ee ff ff       	call   140003628 <SDL_GetError>
   1400047c4:	48 89 c2             	mov    rdx,rax
   1400047c7:	48 89 d9             	mov    rcx,rbx
   1400047ca:	e8 01 ef ff ff       	call   1400036d0 <std::runtime_error::runtime_error(char const*)>
   1400047cf:	eb cb                	jmp    14000479c <SdlWindow::SdlWindow(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int, int)+0x8c>
   1400047d1:	48 89 c6             	mov    rsi,rax
   1400047d4:	eb 02                	jmp    1400047d8 <SdlWindow::SdlWindow(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int, int)+0xc8>
   1400047d6:	eb f9                	jmp    1400047d1 <SdlWindow::SdlWindow(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int, int)+0xc1>
   1400047d8:	48 89 d9             	mov    rcx,rbx
   1400047db:	e8 90 ee ff ff       	call   140003670 <__cxa_free_exception>
   1400047e0:	48 89 f1             	mov    rcx,rsi
   1400047e3:	e8 f0 ee ff ff       	call   1400036d8 <_Unwind_Resume>
   1400047e8:	90                   	nop
   1400047e9:	90                   	nop
   1400047ea:	90                   	nop
   1400047eb:	90                   	nop
   1400047ec:	90                   	nop
   1400047ed:	90                   	nop
   1400047ee:	90                   	nop
   1400047ef:	90                   	nop

00000001400047f0 <SdlWindow::~SdlWindow()>:
   1400047f0:	53                   	push   rbx
   1400047f1:	48 83 ec 20          	sub    rsp,0x20
   1400047f5:	48 8d 05 24 31 00 00 	lea    rax,[rip+0x3124]        # 140007920 <vtable for SdlWindow+0x10>
   1400047fc:	48 89 01             	mov    QWORD PTR [rcx],rax
   1400047ff:	48 89 cb             	mov    rbx,rcx
   140004802:	48 8b 49 08          	mov    rcx,QWORD PTR [rcx+0x8]
   140004806:	e8 2d ee ff ff       	call   140003638 <SDL_DestroyRenderer>
   14000480b:	48 8b 4b 10          	mov    rcx,QWORD PTR [rbx+0x10]
   14000480f:	e8 1c ee ff ff       	call   140003630 <SDL_DestroyWindow>
   140004814:	e8 e7 ed ff ff       	call   140003600 <SDL_Quit>
   140004819:	ba 20 00 00 00       	mov    edx,0x20
   14000481e:	48 89 d9             	mov    rcx,rbx
   140004821:	48 83 c4 20          	add    rsp,0x20
   140004825:	5b                   	pop    rbx
   140004826:	e9 6d ee ff ff       	jmp    140003698 <operator delete(void*, unsigned long long)>
   14000482b:	90                   	nop
   14000482c:	90                   	nop
   14000482d:	90                   	nop
   14000482e:	90                   	nop
   14000482f:	90                   	nop

0000000140004830 <SdlWindow::~SdlWindow()>:
   140004830:	53                   	push   rbx
   140004831:	48 83 ec 20          	sub    rsp,0x20
   140004835:	48 8d 05 e4 30 00 00 	lea    rax,[rip+0x30e4]        # 140007920 <vtable for SdlWindow+0x10>
   14000483c:	48 89 01             	mov    QWORD PTR [rcx],rax
   14000483f:	48 89 cb             	mov    rbx,rcx
   140004842:	48 8b 49 08          	mov    rcx,QWORD PTR [rcx+0x8]
   140004846:	e8 ed ed ff ff       	call   140003638 <SDL_DestroyRenderer>
   14000484b:	48 8b 4b 10          	mov    rcx,QWORD PTR [rbx+0x10]
   14000484f:	e8 dc ed ff ff       	call   140003630 <SDL_DestroyWindow>
   140004854:	e8 a7 ed ff ff       	call   140003600 <SDL_Quit>
   140004859:	90                   	nop
   14000485a:	48 83 c4 20          	add    rsp,0x20
   14000485e:	5b                   	pop    rbx
   14000485f:	c3                   	ret

0000000140004860 <Camera::render(Renderer*, Player const&, Map const&) const>:
   140004860:	41 57                	push   r15
   140004862:	41 56                	push   r14
   140004864:	41 55                	push   r13
   140004866:	41 54                	push   r12
   140004868:	55                   	push   rbp
   140004869:	57                   	push   rdi
   14000486a:	56                   	push   rsi
   14000486b:	53                   	push   rbx
   14000486c:	48 81 ec e8 00 00 00 	sub    rsp,0xe8
   140004873:	0f 29 74 24 40       	movaps XMMWORD PTR [rsp+0x40],xmm6
   140004878:	0f 29 7c 24 50       	movaps XMMWORD PTR [rsp+0x50],xmm7
   14000487d:	44 0f 29 44 24 60    	movaps XMMWORD PTR [rsp+0x60],xmm8
   140004883:	44 0f 29 4c 24 70    	movaps XMMWORD PTR [rsp+0x70],xmm9
   140004889:	44 0f 29 94 24 80 00 	movaps XMMWORD PTR [rsp+0x80],xmm10
   140004890:	00 00 
   140004892:	44 0f 29 9c 24 90 00 	movaps XMMWORD PTR [rsp+0x90],xmm11
   140004899:	00 00 
   14000489b:	44 0f 29 a4 24 a0 00 	movaps XMMWORD PTR [rsp+0xa0],xmm12
   1400048a2:	00 00 
   1400048a4:	44 0f 29 ac 24 b0 00 	movaps XMMWORD PTR [rsp+0xb0],xmm13
   1400048ab:	00 00 
   1400048ad:	44 0f 29 b4 24 c0 00 	movaps XMMWORD PTR [rsp+0xc0],xmm14
   1400048b4:	00 00 
   1400048b6:	44 0f 29 bc 24 d0 00 	movaps XMMWORD PTR [rsp+0xd0],xmm15
   1400048bd:	00 00 
   1400048bf:	49 8b 00             	mov    rax,QWORD PTR [r8]
   1400048c2:	f3 41 0f 10 41 08    	movss  xmm0,DWORD PTR [r9+0x8]
   1400048c8:	44 8b 71 08          	mov    r14d,DWORD PTR [rcx+0x8]
   1400048cc:	49 8b 58 08          	mov    rbx,QWORD PTR [r8+0x8]
   1400048d0:	66 44 0f 6e c0       	movd   xmm8,eax
   1400048d5:	48 c1 e8 20          	shr    rax,0x20
   1400048d9:	f3 44 0f 5e c0       	divss  xmm8,xmm0
   1400048de:	66 0f 6e f8          	movd   xmm7,eax
   1400048e2:	48 89 ce             	mov    rsi,rcx
   1400048e5:	49 89 d5             	mov    r13,rdx
   1400048e8:	4d 89 cc             	mov    r12,r9
   1400048eb:	f3 0f 5e f8          	divss  xmm7,xmm0
   1400048ef:	45 85 f6             	test   r14d,r14d
   1400048f2:	0f 8e db 02 00 00    	jle    140004bd3 <Camera::render(Renderer*, Player const&, Map const&) const+0x373>
   1400048f8:	41 0f 28 c0          	movaps xmm0,xmm8
   1400048fc:	66 48 0f 6e f3       	movq   xmm6,rbx
   140004901:	66 44 0f 6e fb       	movd   xmm15,ebx
   140004906:	31 db                	xor    ebx,ebx
   140004908:	e8 53 ef ff ff       	call   140003860 <floorf>
   14000490d:	0f c6 f6 55          	shufps xmm6,xmm6,0x55
   140004911:	44 0f 28 ce          	movaps xmm9,xmm6
   140004915:	66 45 0f ef db       	pxor   xmm11,xmm11
   14000491a:	f3 0f 2c f8          	cvttss2si edi,xmm0
   14000491e:	0f 28 c7             	movaps xmm0,xmm7
   140004921:	66 45 0f ef d2       	pxor   xmm10,xmm10
   140004926:	48 8d 2d 23 f7 ff ff 	lea    rbp,[rip+0xfffffffffffff723]        # 140004050 <SdlRenderer::drawLine(float, float, float, float)>
   14000492d:	89 7c 24 34          	mov    DWORD PTR [rsp+0x34],edi
   140004931:	f3 44 0f 2a df       	cvtsi2ss xmm11,edi
   140004936:	48 8d 3d d3 f6 ff ff 	lea    rdi,[rip+0xfffffffffffff6d3]        # 140004010 <SdlRenderer::setDrawColor(int, int, int, int)>
   14000493d:	e8 1e ef ff ff       	call   140003860 <floorf>
   140004942:	44 0f 57 0d e6 27 00 	xorps  xmm9,XMMWORD PTR [rip+0x27e6]        # 140007130 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x30>
   140004949:	00 
   14000494a:	66 0f 6f ce          	movdqa xmm1,xmm6
   14000494e:	f3 0f 10 35 a2 28 00 	movss  xmm6,DWORD PTR [rip+0x28a2]        # 1400071f8 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0xf8>
   140004955:	00 
   140004956:	f3 44 0f 2c d8       	cvttss2si r11d,xmm0
   14000495b:	f3 0f 10 05 a9 28 00 	movss  xmm0,DWORD PTR [rip+0x28a9]        # 14000720c <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x10c>
   140004962:	00 
   140004963:	44 0f 28 e1          	movaps xmm12,xmm1
   140004967:	f3 44 0f 59 c8       	mulss  xmm9,xmm0
   14000496c:	f3 44 0f 11 5c 24 3c 	movss  DWORD PTR [rsp+0x3c],xmm11
   140004973:	f3 41 0f 59 c7       	mulss  xmm0,xmm15
   140004978:	f3 45 0f 2a d3       	cvtsi2ss xmm10,r11d
   14000497d:	44 89 5c 24 38       	mov    DWORD PTR [rsp+0x38],r11d
   140004982:	f3 0f 11 44 24 30    	movss  DWORD PTR [rsp+0x30],xmm0
   140004988:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000498f:	00 
   140004990:	66 45 0f ef db       	pxor   xmm11,xmm11
   140004995:	66 0f ef c0          	pxor   xmm0,xmm0
   140004999:	45 0f 28 f1          	movaps xmm14,xmm9
   14000499d:	f3 44 0f 2a db       	cvtsi2ss xmm11,ebx
   1400049a2:	f3 41 0f 2a c6       	cvtsi2ss xmm0,r14d
   1400049a7:	45 0f 28 eb          	movaps xmm13,xmm11
   1400049ab:	f3 45 0f 58 eb       	addss  xmm13,xmm11
   1400049b0:	f3 44 0f 5e e8       	divss  xmm13,xmm0
   1400049b5:	66 0f ef c0          	pxor   xmm0,xmm0
   1400049b9:	f3 44 0f 5c ee       	subss  xmm13,xmm6
   1400049be:	f3 45 0f 59 f5       	mulss  xmm14,xmm13
   1400049c3:	f3 44 0f 59 6c 24 30 	mulss  xmm13,DWORD PTR [rsp+0x30]
   1400049ca:	f3 45 0f 58 f7       	addss  xmm14,xmm15
   1400049cf:	f3 45 0f 58 ec       	addss  xmm13,xmm12
   1400049d4:	44 0f 2e f0          	ucomiss xmm14,xmm0
   1400049d8:	0f 8a 92 03 00 00    	jp     140004d70 <Camera::render(Renderer*, Player const&, Map const&) const+0x510>
   1400049de:	0f 85 8c 03 00 00    	jne    140004d70 <Camera::render(Renderer*, Player const&, Map const&) const+0x510>
   1400049e4:	44 0f 2e e8          	ucomiss xmm13,xmm0
   1400049e8:	7a 06                	jp     1400049f0 <Camera::render(Renderer*, Player const&, Map const&) const+0x190>
   1400049ea:	0f 84 18 04 00 00    	je     140004e08 <Camera::render(Renderer*, Player const&, Map const&) const+0x5a8>
   1400049f0:	0f 28 ee             	movaps xmm5,xmm6
   1400049f3:	66 0f ef c0          	pxor   xmm0,xmm0
   1400049f7:	f3 0f 10 25 41 27 00 	movss  xmm4,DWORD PTR [rip+0x2741]        # 140007140 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x40>
   1400049fe:	00 
   1400049ff:	f3 41 0f 5e ed       	divss  xmm5,xmm13
   140004a04:	41 0f 2f c5          	comiss xmm0,xmm13
   140004a08:	f3 0f 5a ed          	cvtss2sd xmm5,xmm5
   140004a0c:	66 0f 54 2d 3c 27 00 	andpd  xmm5,XMMWORD PTR [rip+0x273c]        # 140007150 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x50>
   140004a13:	00 
   140004a14:	f2 0f 5a ed          	cvtsd2ss xmm5,xmm5
   140004a18:	0f 86 f5 03 00 00    	jbe    140004e13 <Camera::render(Renderer*, Player const&, Map const&) const+0x5b3>
   140004a1e:	f3 0f 10 54 24 3c    	movss  xmm2,DWORD PTR [rsp+0x3c]
   140004a24:	f3 0f 10 25 14 27 00 	movss  xmm4,DWORD PTR [rip+0x2714]        # 140007140 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x40>
   140004a2b:	00 
   140004a2c:	41 be 01 00 00 00    	mov    r14d,0x1
   140004a32:	f3 0f 58 d6          	addss  xmm2,xmm6
   140004a36:	f3 41 0f 5c d0       	subss  xmm2,xmm8
   140004a3b:	f3 0f 59 d4          	mulss  xmm2,xmm4
   140004a3f:	0f 28 c7             	movaps xmm0,xmm7
   140004a42:	0f 28 de             	movaps xmm3,xmm6
   140004a45:	41 bf ff ff ff ff    	mov    r15d,0xffffffff
   140004a4b:	f3 41 0f 5c c2       	subss  xmm0,xmm10
   140004a50:	f3 0f 59 c5          	mulss  xmm0,xmm5
   140004a54:	8b 54 24 38          	mov    edx,DWORD PTR [rsp+0x38]
   140004a58:	8b 44 24 34          	mov    eax,DWORD PTR [rsp+0x34]
   140004a5c:	b9 10 27 00 00       	mov    ecx,0x2710
   140004a61:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140004a68:	0f 2f c2             	comiss xmm0,xmm2
   140004a6b:	0f 86 7f 02 00 00    	jbe    140004cf0 <Camera::render(Renderer*, Player const&, Map const&) const+0x490>
   140004a71:	f3 0f 58 d4          	addss  xmm2,xmm4
   140004a75:	44 01 f0             	add    eax,r14d
   140004a78:	45 31 d2             	xor    r10d,r10d
   140004a7b:	41 89 c0             	mov    r8d,eax
   140004a7e:	41 09 d0             	or     r8d,edx
   140004a81:	0f 89 b1 01 00 00    	jns    140004c38 <Camera::render(Renderer*, Player const&, Map const&) const+0x3d8>
   140004a87:	45 85 d2             	test   r10d,r10d
   140004a8a:	0f 85 50 03 00 00    	jne    140004de0 <Camera::render(Renderer*, Player const&, Map const&) const+0x580>
   140004a90:	b9 01 00 00 00       	mov    ecx,0x1
   140004a95:	66 0f ef c0          	pxor   xmm0,xmm0
   140004a99:	66 0f ef db          	pxor   xmm3,xmm3
   140004a9d:	f3 0f 10 15 bb 26 00 	movss  xmm2,DWORD PTR [rip+0x26bb]        # 140007160 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x60>
   140004aa4:	00 
   140004aa5:	44 29 f1             	sub    ecx,r14d
   140004aa8:	f3 0f 2a d8          	cvtsi2ss xmm3,eax
   140004aac:	f3 0f 2a c1          	cvtsi2ss xmm0,ecx
   140004ab0:	f3 41 0f 5c d8       	subss  xmm3,xmm8
   140004ab5:	f3 0f 59 c2          	mulss  xmm0,xmm2
   140004ab9:	f3 0f 58 c3          	addss  xmm0,xmm3
   140004abd:	f3 41 0f 5e c6       	divss  xmm0,xmm14
   140004ac2:	f3 0f 10 25 7a 26 00 	movss  xmm4,DWORD PTR [rip+0x267a]        # 140007144 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x44>
   140004ac9:	00 
   140004aca:	0f 28 d8             	movaps xmm3,xmm0
   140004acd:	66 45 0f ef f6       	pxor   xmm14,xmm14
   140004ad2:	f3 44 0f 2a 76 0c    	cvtsi2ss xmm14,DWORD PTR [rsi+0xc]
   140004ad8:	f3 0f c2 dc 06       	cmpnless xmm3,xmm4
   140004add:	0f 54 c3             	andps  xmm0,xmm3
   140004ae0:	0f 55 dc             	andnps xmm3,xmm4
   140004ae3:	45 0f 28 ee          	movaps xmm13,xmm14
   140004ae7:	f3 44 0f 59 ea       	mulss  xmm13,xmm2
   140004aec:	0f 56 c3             	orps   xmm0,xmm3
   140004aef:	41 0f 28 de          	movaps xmm3,xmm14
   140004af3:	f3 0f 5e d8          	divss  xmm3,xmm0
   140004af7:	66 0f ef c0          	pxor   xmm0,xmm0
   140004afb:	f3 0f 59 d3          	mulss  xmm2,xmm3
   140004aff:	f3 44 0f 5c ea       	subss  xmm13,xmm2
   140004b04:	41 0f 2f c5          	comiss xmm0,xmm13
   140004b08:	f3 41 0f 58 dd       	addss  xmm3,xmm13
   140004b0d:	76 04                	jbe    140004b13 <Camera::render(Renderer*, Player const&, Map const&) const+0x2b3>
   140004b0f:	44 0f 28 e8          	movaps xmm13,xmm0
   140004b13:	f3 44 0f 5d f3       	minss  xmm14,xmm3
   140004b18:	45 85 c0             	test   r8d,r8d
   140004b1b:	0f 88 e7 01 00 00    	js     140004d08 <Camera::render(Renderer*, Player const&, Map const&) const+0x4a8>
   140004b21:	41 3b 04 24          	cmp    eax,DWORD PTR [r12]
   140004b25:	0f 8d dd 01 00 00    	jge    140004d08 <Camera::render(Renderer*, Player const&, Map const&) const+0x4a8>
   140004b2b:	41 3b 54 24 04       	cmp    edx,DWORD PTR [r12+0x4]
   140004b30:	0f 8d d2 01 00 00    	jge    140004d08 <Camera::render(Renderer*, Player const&, Map const&) const+0x4a8>
   140004b36:	49 8b 4c 24 10       	mov    rcx,QWORD PTR [r12+0x10]
   140004b3b:	48 63 d2             	movsxd rdx,edx
   140004b3e:	48 98                	cdqe
   140004b40:	48 8d 14 52          	lea    rdx,[rdx+rdx*2]
   140004b44:	48 8d 14 d1          	lea    rdx,[rcx+rdx*8]
   140004b48:	48 8d 0c 40          	lea    rcx,[rax+rax*2]
   140004b4c:	48 8b 02             	mov    rax,QWORD PTR [rdx]
   140004b4f:	48 8d 04 88          	lea    rax,[rax+rcx*4]
   140004b53:	0f b6 50 01          	movzx  edx,BYTE PTR [rax+0x1]
   140004b57:	44 0f b6 40 02       	movzx  r8d,BYTE PTR [rax+0x2]
   140004b5c:	44 0f b6 48 03       	movzx  r9d,BYTE PTR [rax+0x3]
   140004b61:	44 0f b6 58 04       	movzx  r11d,BYTE PTR [rax+0x4]
   140004b66:	41 83 fa 01          	cmp    r10d,0x1
   140004b6a:	0f 84 4b 03 00 00    	je     140004ebb <Camera::render(Renderer*, Player const&, Map const&) const+0x65b>
   140004b70:	49 8b 45 00          	mov    rax,QWORD PTR [r13+0x0]
   140004b74:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   140004b78:	48 39 f8             	cmp    rax,rdi
   140004b7b:	0f 85 af 01 00 00    	jne    140004d30 <Camera::render(Renderer*, Player const&, Map const&) const+0x4d0>
   140004b81:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140004b88:	49 8b 4d 08          	mov    rcx,QWORD PTR [r13+0x8]
   140004b8c:	44 89 5c 24 20       	mov    DWORD PTR [rsp+0x20],r11d
   140004b91:	e8 3a ea ff ff       	call   1400035d0 <SDL_SetRenderDrawColor>
   140004b96:	49 8b 45 00          	mov    rax,QWORD PTR [r13+0x0]
   140004b9a:	48 8b 40 30          	mov    rax,QWORD PTR [rax+0x30]
   140004b9e:	48 39 e8             	cmp    rax,rbp
   140004ba1:	0f 85 a4 01 00 00    	jne    140004d4b <Camera::render(Renderer*, Player const&, Map const&) const+0x4eb>
   140004ba7:	49 8b 4d 08          	mov    rcx,QWORD PTR [r13+0x8]
   140004bab:	41 0f 28 db          	movaps xmm3,xmm11
   140004baf:	41 0f 28 d5          	movaps xmm2,xmm13
   140004bb3:	41 0f 28 cb          	movaps xmm1,xmm11
   140004bb7:	f3 44 0f 11 74 24 20 	movss  DWORD PTR [rsp+0x20],xmm14
   140004bbe:	e8 25 ea ff ff       	call   1400035e8 <SDL_RenderLine>
   140004bc3:	44 8b 76 08          	mov    r14d,DWORD PTR [rsi+0x8]
   140004bc7:	83 c3 01             	add    ebx,0x1
   140004bca:	41 39 de             	cmp    r14d,ebx
   140004bcd:	0f 8f bd fd ff ff    	jg     140004990 <Camera::render(Renderer*, Player const&, Map const&) const+0x130>
   140004bd3:	0f 28 74 24 40       	movaps xmm6,XMMWORD PTR [rsp+0x40]
   140004bd8:	0f 28 7c 24 50       	movaps xmm7,XMMWORD PTR [rsp+0x50]
   140004bdd:	44 0f 28 44 24 60    	movaps xmm8,XMMWORD PTR [rsp+0x60]
   140004be3:	44 0f 28 4c 24 70    	movaps xmm9,XMMWORD PTR [rsp+0x70]
   140004be9:	44 0f 28 94 24 80 00 	movaps xmm10,XMMWORD PTR [rsp+0x80]
   140004bf0:	00 00 
   140004bf2:	44 0f 28 9c 24 90 00 	movaps xmm11,XMMWORD PTR [rsp+0x90]
   140004bf9:	00 00 
   140004bfb:	44 0f 28 a4 24 a0 00 	movaps xmm12,XMMWORD PTR [rsp+0xa0]
   140004c02:	00 00 
   140004c04:	44 0f 28 ac 24 b0 00 	movaps xmm13,XMMWORD PTR [rsp+0xb0]
   140004c0b:	00 00 
   140004c0d:	44 0f 28 b4 24 c0 00 	movaps xmm14,XMMWORD PTR [rsp+0xc0]
   140004c14:	00 00 
   140004c16:	44 0f 28 bc 24 d0 00 	movaps xmm15,XMMWORD PTR [rsp+0xd0]
   140004c1d:	00 00 
   140004c1f:	48 81 c4 e8 00 00 00 	add    rsp,0xe8
   140004c26:	5b                   	pop    rbx
   140004c27:	5e                   	pop    rsi
   140004c28:	5f                   	pop    rdi
   140004c29:	5d                   	pop    rbp
   140004c2a:	41 5c                	pop    r12
   140004c2c:	41 5d                	pop    r13
   140004c2e:	41 5e                	pop    r14
   140004c30:	41 5f                	pop    r15
   140004c32:	c3                   	ret
   140004c33:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140004c38:	41 3b 04 24          	cmp    eax,DWORD PTR [r12]
   140004c3c:	0f 8d 45 fe ff ff    	jge    140004a87 <Camera::render(Renderer*, Player const&, Map const&) const+0x227>
   140004c42:	41 3b 54 24 04       	cmp    edx,DWORD PTR [r12+0x4]
   140004c47:	0f 8d 3a fe ff ff    	jge    140004a87 <Camera::render(Renderer*, Player const&, Map const&) const+0x227>
   140004c4d:	4c 63 ca             	movsxd r9,edx
   140004c50:	4f 8d 1c 49          	lea    r11,[r9+r9*2]
   140004c54:	4d 8b 4c 24 10       	mov    r9,QWORD PTR [r12+0x10]
   140004c59:	4f 8d 1c d9          	lea    r11,[r9+r11*8]
   140004c5d:	4c 63 c8             	movsxd r9,eax
   140004c60:	4f 8d 0c 49          	lea    r9,[r9+r9*2]
   140004c64:	49 c1 e1 02          	shl    r9,0x2
   140004c68:	4d 03 0b             	add    r9,QWORD PTR [r11]
   140004c6b:	41 80 39 00          	cmp    BYTE PTR [r9],0x0
   140004c6f:	0f 85 12 fe ff ff    	jne    140004a87 <Camera::render(Renderer*, Player const&, Map const&) const+0x227>
   140004c75:	83 e9 01             	sub    ecx,0x1
   140004c78:	0f 85 ea fd ff ff    	jne    140004a68 <Camera::render(Renderer*, Player const&, Map const&) const+0x208>
   140004c7e:	49 8b 45 00          	mov    rax,QWORD PTR [r13+0x0]
   140004c82:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   140004c86:	48 39 f8             	cmp    rax,rdi
   140004c89:	0f 85 09 02 00 00    	jne    140004e98 <Camera::render(Renderer*, Player const&, Map const&) const+0x638>
   140004c8f:	49 8b 4d 08          	mov    rcx,QWORD PTR [r13+0x8]
   140004c93:	41 b9 32 00 00 00    	mov    r9d,0x32
   140004c99:	41 b8 32 00 00 00    	mov    r8d,0x32
   140004c9f:	c7 44 24 20 ff 00 00 	mov    DWORD PTR [rsp+0x20],0xff
   140004ca6:	00 
   140004ca7:	ba 32 00 00 00       	mov    edx,0x32
   140004cac:	e8 1f e9 ff ff       	call   1400035d0 <SDL_SetRenderDrawColor>
   140004cb1:	49 8b 45 00          	mov    rax,QWORD PTR [r13+0x0]
   140004cb5:	66 0f ef c0          	pxor   xmm0,xmm0
   140004cb9:	f3 0f 2a 46 0c       	cvtsi2ss xmm0,DWORD PTR [rsi+0xc]
   140004cbe:	48 8b 40 30          	mov    rax,QWORD PTR [rax+0x30]
   140004cc2:	48 39 e8             	cmp    rax,rbp
   140004cc5:	0f 85 b1 01 00 00    	jne    140004e7c <Camera::render(Renderer*, Player const&, Map const&) const+0x61c>
   140004ccb:	49 8b 4d 08          	mov    rcx,QWORD PTR [r13+0x8]
   140004ccf:	41 0f 28 db          	movaps xmm3,xmm11
   140004cd3:	66 0f ef d2          	pxor   xmm2,xmm2
   140004cd7:	41 0f 28 cb          	movaps xmm1,xmm11
   140004cdb:	f3 0f 11 44 24 20    	movss  DWORD PTR [rsp+0x20],xmm0
   140004ce1:	e8 02 e9 ff ff       	call   1400035e8 <SDL_RenderLine>
   140004ce6:	e9 d8 fe ff ff       	jmp    140004bc3 <Camera::render(Renderer*, Player const&, Map const&) const+0x363>
   140004ceb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140004cf0:	f3 0f 58 c5          	addss  xmm0,xmm5
   140004cf4:	44 01 fa             	add    edx,r15d
   140004cf7:	41 ba 01 00 00 00    	mov    r10d,0x1
   140004cfd:	e9 79 fd ff ff       	jmp    140004a7b <Camera::render(Renderer*, Player const&, Map const&) const+0x21b>
   140004d02:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140004d08:	49 8b 45 00          	mov    rax,QWORD PTR [r13+0x0]
   140004d0c:	ba b4 00 00 00       	mov    edx,0xb4
   140004d11:	41 b8 b4 00 00 00    	mov    r8d,0xb4
   140004d17:	41 b9 b4 00 00 00    	mov    r9d,0xb4
   140004d1d:	41 bb ff 00 00 00    	mov    r11d,0xff
   140004d23:	48 8b 40 10          	mov    rax,QWORD PTR [rax+0x10]
   140004d27:	48 39 f8             	cmp    rax,rdi
   140004d2a:	0f 84 58 fe ff ff    	je     140004b88 <Camera::render(Renderer*, Player const&, Map const&) const+0x328>
   140004d30:	44 89 5c 24 20       	mov    DWORD PTR [rsp+0x20],r11d
   140004d35:	4c 89 e9             	mov    rcx,r13
   140004d38:	ff d0                	call   rax
   140004d3a:	49 8b 45 00          	mov    rax,QWORD PTR [r13+0x0]
   140004d3e:	48 8b 40 30          	mov    rax,QWORD PTR [rax+0x30]
   140004d42:	48 39 e8             	cmp    rax,rbp
   140004d45:	0f 84 5c fe ff ff    	je     140004ba7 <Camera::render(Renderer*, Player const&, Map const&) const+0x347>
   140004d4b:	41 0f 28 db          	movaps xmm3,xmm11
   140004d4f:	41 0f 28 d5          	movaps xmm2,xmm13
   140004d53:	41 0f 28 cb          	movaps xmm1,xmm11
   140004d57:	4c 89 e9             	mov    rcx,r13
   140004d5a:	f3 44 0f 11 74 24 20 	movss  DWORD PTR [rsp+0x20],xmm14
   140004d61:	ff d0                	call   rax
   140004d63:	e9 5b fe ff ff       	jmp    140004bc3 <Camera::render(Renderer*, Player const&, Map const&) const+0x363>
   140004d68:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   140004d6f:	00 
   140004d70:	0f 28 e6             	movaps xmm4,xmm6
   140004d73:	66 0f ef c0          	pxor   xmm0,xmm0
   140004d77:	f3 41 0f 5e e6       	divss  xmm4,xmm14
   140004d7c:	44 0f 2e e8          	ucomiss xmm13,xmm0
   140004d80:	f3 0f 5a e4          	cvtss2sd xmm4,xmm4
   140004d84:	66 0f 54 25 c4 23 00 	andpd  xmm4,XMMWORD PTR [rip+0x23c4]        # 140007150 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x50>
   140004d8b:	00 
   140004d8c:	f2 0f 5a e4          	cvtsd2ss xmm4,xmm4
   140004d90:	0f 8a 9a 00 00 00    	jp     140004e30 <Camera::render(Renderer*, Player const&, Map const&) const+0x5d0>
   140004d96:	0f 85 94 00 00 00    	jne    140004e30 <Camera::render(Renderer*, Player const&, Map const&) const+0x5d0>
   140004d9c:	41 0f 2f c6          	comiss xmm0,xmm14
   140004da0:	f3 0f 10 2d 98 23 00 	movss  xmm5,DWORD PTR [rip+0x2398]        # 140007140 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x40>
   140004da7:	00 
   140004da8:	76 69                	jbe    140004e13 <Camera::render(Renderer*, Player const&, Map const&) const+0x5b3>
   140004daa:	41 0f 28 c0          	movaps xmm0,xmm8
   140004dae:	f3 0f 5c 44 24 3c    	subss  xmm0,DWORD PTR [rsp+0x3c]
   140004db4:	0f 28 d0             	movaps xmm2,xmm0
   140004db7:	41 be ff ff ff ff    	mov    r14d,0xffffffff
   140004dbd:	f3 0f 59 d4          	mulss  xmm2,xmm4
   140004dc1:	41 0f 28 c2          	movaps xmm0,xmm10
   140004dc5:	66 0f ef db          	pxor   xmm3,xmm3
   140004dc9:	41 bf 01 00 00 00    	mov    r15d,0x1
   140004dcf:	f3 0f 58 c6          	addss  xmm0,xmm6
   140004dd3:	f3 0f 5c c7          	subss  xmm0,xmm7
   140004dd7:	f3 0f 59 c5          	mulss  xmm0,xmm5
   140004ddb:	e9 74 fc ff ff       	jmp    140004a54 <Camera::render(Renderer*, Player const&, Map const&) const+0x1f4>
   140004de0:	66 0f ef c0          	pxor   xmm0,xmm0
   140004de4:	f3 0f 10 15 74 23 00 	movss  xmm2,DWORD PTR [rip+0x2374]        # 140007160 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x60>
   140004deb:	00 
   140004dec:	f3 0f 2a c2          	cvtsi2ss xmm0,edx
   140004df0:	f3 0f 5c c7          	subss  xmm0,xmm7
   140004df4:	f3 0f 58 c3          	addss  xmm0,xmm3
   140004df8:	f3 41 0f 5e c5       	divss  xmm0,xmm13
   140004dfd:	e9 c0 fc ff ff       	jmp    140004ac2 <Camera::render(Renderer*, Player const&, Map const&) const+0x262>
   140004e02:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140004e08:	f3 0f 10 2d 30 23 00 	movss  xmm5,DWORD PTR [rip+0x2330]        # 140007140 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x40>
   140004e0f:	00 
   140004e10:	0f 28 e5             	movaps xmm4,xmm5
   140004e13:	f3 0f 10 54 24 3c    	movss  xmm2,DWORD PTR [rsp+0x3c]
   140004e19:	41 be 01 00 00 00    	mov    r14d,0x1
   140004e1f:	f3 0f 58 d6          	addss  xmm2,xmm6
   140004e23:	f3 41 0f 5c d0       	subss  xmm2,xmm8
   140004e28:	f3 0f 59 d4          	mulss  xmm2,xmm4
   140004e2c:	eb 93                	jmp    140004dc1 <Camera::render(Renderer*, Player const&, Map const&) const+0x561>
   140004e2e:	66 90                	xchg   ax,ax
   140004e30:	0f 28 ee             	movaps xmm5,xmm6
   140004e33:	66 0f ef db          	pxor   xmm3,xmm3
   140004e37:	f3 41 0f 5e ed       	divss  xmm5,xmm13
   140004e3c:	41 0f 2f de          	comiss xmm3,xmm14
   140004e40:	f3 0f 5a ed          	cvtss2sd xmm5,xmm5
   140004e44:	66 0f 54 2d 04 23 00 	andpd  xmm5,XMMWORD PTR [rip+0x2304]        # 140007150 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x50>
   140004e4b:	00 
   140004e4c:	f2 0f 5a ed          	cvtsd2ss xmm5,xmm5
   140004e50:	0f 86 b1 00 00 00    	jbe    140004f07 <Camera::render(Renderer*, Player const&, Map const&) const+0x6a7>
   140004e56:	41 0f 28 c0          	movaps xmm0,xmm8
   140004e5a:	f3 0f 5c 44 24 3c    	subss  xmm0,DWORD PTR [rsp+0x3c]
   140004e60:	41 be ff ff ff ff    	mov    r14d,0xffffffff
   140004e66:	41 0f 2f dd          	comiss xmm3,xmm13
   140004e6a:	0f 28 d0             	movaps xmm2,xmm0
   140004e6d:	f3 0f 59 d4          	mulss  xmm2,xmm4
   140004e71:	0f 87 c8 fb ff ff    	ja     140004a3f <Camera::render(Renderer*, Player const&, Map const&) const+0x1df>
   140004e77:	e9 38 ff ff ff       	jmp    140004db4 <Camera::render(Renderer*, Player const&, Map const&) const+0x554>
   140004e7c:	41 0f 28 db          	movaps xmm3,xmm11
   140004e80:	66 0f ef d2          	pxor   xmm2,xmm2
   140004e84:	41 0f 28 cb          	movaps xmm1,xmm11
   140004e88:	4c 89 e9             	mov    rcx,r13
   140004e8b:	f3 0f 11 44 24 20    	movss  DWORD PTR [rsp+0x20],xmm0
   140004e91:	ff d0                	call   rax
   140004e93:	e9 2b fd ff ff       	jmp    140004bc3 <Camera::render(Renderer*, Player const&, Map const&) const+0x363>
   140004e98:	c7 44 24 20 ff 00 00 	mov    DWORD PTR [rsp+0x20],0xff
   140004e9f:	00 
   140004ea0:	41 b9 32 00 00 00    	mov    r9d,0x32
   140004ea6:	ba 32 00 00 00       	mov    edx,0x32
   140004eab:	4c 89 e9             	mov    rcx,r13
   140004eae:	41 b8 32 00 00 00    	mov    r8d,0x32
   140004eb4:	ff d0                	call   rax
   140004eb6:	e9 f6 fd ff ff       	jmp    140004cb1 <Camera::render(Renderer*, Player const&, Map const&) const+0x451>
   140004ebb:	66 0f ef c0          	pxor   xmm0,xmm0
   140004ebf:	f3 0f 10 15 9d 22 00 	movss  xmm2,DWORD PTR [rip+0x229d]        # 140007164 <typeinfo name for main::{lambda(Renderer&, Input&, Game&)#1}+0x64>
   140004ec6:	00 
   140004ec7:	f3 41 0f 2a c1       	cvtsi2ss xmm0,r9d
   140004ecc:	f3 0f 59 c2          	mulss  xmm0,xmm2
   140004ed0:	f3 44 0f 2c c8       	cvttss2si r9d,xmm0
   140004ed5:	66 0f ef c0          	pxor   xmm0,xmm0
   140004ed9:	f3 41 0f 2a c0       	cvtsi2ss xmm0,r8d
   140004ede:	45 0f b6 c9          	movzx  r9d,r9b
   140004ee2:	f3 0f 59 c2          	mulss  xmm0,xmm2
   140004ee6:	f3 44 0f 2c c0       	cvttss2si r8d,xmm0
   140004eeb:	66 0f ef c0          	pxor   xmm0,xmm0
   140004eef:	f3 0f 2a c2          	cvtsi2ss xmm0,edx
   140004ef3:	45 0f b6 c0          	movzx  r8d,r8b
   140004ef7:	f3 0f 59 c2          	mulss  xmm0,xmm2
   140004efb:	f3 0f 2c d0          	cvttss2si edx,xmm0
   140004eff:	0f b6 d2             	movzx  edx,dl
   140004f02:	e9 69 fc ff ff       	jmp    140004b70 <Camera::render(Renderer*, Player const&, Map const&) const+0x310>
   140004f07:	f3 0f 10 54 24 3c    	movss  xmm2,DWORD PTR [rsp+0x3c]
   140004f0d:	41 0f 2f dd          	comiss xmm3,xmm13
   140004f11:	41 be 01 00 00 00    	mov    r14d,0x1
   140004f17:	f3 0f 58 d6          	addss  xmm2,xmm6
   140004f1b:	f3 41 0f 5c d0       	subss  xmm2,xmm8
   140004f20:	f3 0f 59 d4          	mulss  xmm2,xmm4
   140004f24:	0f 87 15 fb ff ff    	ja     140004a3f <Camera::render(Renderer*, Player const&, Map const&) const+0x1df>
   140004f2a:	e9 e4 fe ff ff       	jmp    140004e13 <Camera::render(Renderer*, Player const&, Map const&) const+0x5b3>
   140004f2f:	90                   	nop

0000000140004f30 <SdlTimer::now() const>:
   140004f30:	48 83 ec 38          	sub    rsp,0x38
   140004f34:	0f 29 74 24 20       	movaps XMMWORD PTR [rsp+0x20],xmm6
   140004f39:	e8 e2 e6 ff ff       	call   140003620 <SDL_GetPerformanceCounter>
   140004f3e:	48 85 c0             	test   rax,rax
   140004f41:	78 35                	js     140004f78 <SdlTimer::now() const+0x48>
   140004f43:	66 0f ef f6          	pxor   xmm6,xmm6
   140004f47:	f2 48 0f 2a f0       	cvtsi2sd xmm6,rax
   140004f4c:	e8 c7 e6 ff ff       	call   140003618 <SDL_GetPerformanceFrequency>
   140004f51:	48 85 c0             	test   rax,rax
   140004f54:	78 45                	js     140004f9b <SdlTimer::now() const+0x6b>
   140004f56:	66 0f ef c0          	pxor   xmm0,xmm0
   140004f5a:	f2 48 0f 2a c0       	cvtsi2sd xmm0,rax
   140004f5f:	f2 0f 5e f0          	divsd  xmm6,xmm0
   140004f63:	66 0f 28 c6          	movapd xmm0,xmm6
   140004f67:	0f 28 74 24 20       	movaps xmm6,XMMWORD PTR [rsp+0x20]
   140004f6c:	48 83 c4 38          	add    rsp,0x38
   140004f70:	c3                   	ret
   140004f71:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140004f78:	48 89 c2             	mov    rdx,rax
   140004f7b:	83 e0 01             	and    eax,0x1
   140004f7e:	66 0f ef f6          	pxor   xmm6,xmm6
   140004f82:	48 d1 ea             	shr    rdx,1
   140004f85:	48 09 c2             	or     rdx,rax
   140004f88:	f2 48 0f 2a f2       	cvtsi2sd xmm6,rdx
   140004f8d:	f2 0f 58 f6          	addsd  xmm6,xmm6
   140004f91:	e8 82 e6 ff ff       	call   140003618 <SDL_GetPerformanceFrequency>
   140004f96:	48 85 c0             	test   rax,rax
   140004f99:	79 bb                	jns    140004f56 <SdlTimer::now() const+0x26>
   140004f9b:	48 89 c2             	mov    rdx,rax
   140004f9e:	83 e0 01             	and    eax,0x1
   140004fa1:	66 0f ef c0          	pxor   xmm0,xmm0
   140004fa5:	48 d1 ea             	shr    rdx,1
   140004fa8:	48 09 c2             	or     rdx,rax
   140004fab:	f2 48 0f 2a c2       	cvtsi2sd xmm0,rdx
   140004fb0:	f2 0f 58 c0          	addsd  xmm0,xmm0
   140004fb4:	eb a9                	jmp    140004f5f <SdlTimer::now() const+0x2f>
   140004fb6:	90                   	nop
   140004fb7:	90                   	nop
   140004fb8:	90                   	nop
   140004fb9:	90                   	nop
   140004fba:	90                   	nop
   140004fbb:	90                   	nop
   140004fbc:	90                   	nop
   140004fbd:	90                   	nop
   140004fbe:	90                   	nop
   140004fbf:	90                   	nop

0000000140004fc0 <SdlWindow::isOpen() const>:
   140004fc0:	0f b6 41 18          	movzx  eax,BYTE PTR [rcx+0x18]
   140004fc4:	c3                   	ret
   140004fc5:	90                   	nop
   140004fc6:	90                   	nop
   140004fc7:	90                   	nop
   140004fc8:	90                   	nop
   140004fc9:	90                   	nop
   140004fca:	90                   	nop
   140004fcb:	90                   	nop
   140004fcc:	90                   	nop
   140004fcd:	90                   	nop
   140004fce:	90                   	nop
   140004fcf:	90                   	nop

0000000140004fd0 <std::vector<Tile, std::allocator<Tile> >::~vector()>:
   140004fd0:	48 8b 01             	mov    rax,QWORD PTR [rcx]
   140004fd3:	48 85 c0             	test   rax,rax
   140004fd6:	74 18                	je     140004ff0 <std::vector<Tile, std::allocator<Tile> >::~vector()+0x20>
   140004fd8:	48 8b 51 10          	mov    rdx,QWORD PTR [rcx+0x10]
   140004fdc:	48 89 c1             	mov    rcx,rax
   140004fdf:	48 29 c2             	sub    rdx,rax
   140004fe2:	e9 b1 e6 ff ff       	jmp    140003698 <operator delete(void*, unsigned long long)>
   140004fe7:	66 0f 1f 84 00 00 00 	nop    WORD PTR [rax+rax*1+0x0]
   140004fee:	00 00 
   140004ff0:	c3                   	ret
   140004ff1:	90                   	nop
   140004ff2:	90                   	nop
   140004ff3:	90                   	nop
   140004ff4:	90                   	nop
   140004ff5:	90                   	nop
   140004ff6:	90                   	nop
   140004ff7:	90                   	nop
   140004ff8:	90                   	nop
   140004ff9:	90                   	nop
   140004ffa:	90                   	nop
   140004ffb:	90                   	nop
   140004ffc:	90                   	nop
   140004ffd:	90                   	nop
   140004ffe:	90                   	nop
   140004fff:	90                   	nop

0000000140005000 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)>:
   140005000:	41 57                	push   r15
   140005002:	41 56                	push   r14
   140005004:	41 55                	push   r13
   140005006:	41 54                	push   r12
   140005008:	55                   	push   rbp
   140005009:	57                   	push   rdi
   14000500a:	56                   	push   rsi
   14000500b:	53                   	push   rbx
   14000500c:	48 83 ec 68          	sub    rsp,0x68
   140005010:	0f 29 74 24 50       	movaps XMMWORD PTR [rsp+0x50],xmm6
   140005015:	4c 89 c5             	mov    rbp,r8
   140005018:	49 89 cc             	mov    r12,rcx
   14000501b:	48 89 d7             	mov    rdi,rdx
   14000501e:	4d 89 c8             	mov    r8,r9
   140005021:	48 89 d6             	mov    rsi,rdx
   140005024:	48 85 ed             	test   rbp,rbp
   140005027:	0f 84 5a 02 00 00    	je     140005287 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x287>
   14000502d:	48 8b 59 08          	mov    rbx,QWORD PTR [rcx+0x8]
   140005031:	48 8b 41 10          	mov    rax,QWORD PTR [rcx+0x10]
   140005035:	48 ba ab aa aa aa aa 	movabs rdx,0xaaaaaaaaaaaaaaab
   14000503c:	aa aa aa 
   14000503f:	48 29 d8             	sub    rax,rbx
   140005042:	48 c1 f8 03          	sar    rax,0x3
   140005046:	48 0f af c2          	imul   rax,rdx
   14000504a:	48 39 e8             	cmp    rax,rbp
   14000504d:	0f 83 4d 02 00 00    	jae    1400052a0 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x2a0>
   140005053:	4c 8b 29             	mov    r13,QWORD PTR [rcx]
   140005056:	48 89 d8             	mov    rax,rbx
   140005059:	4c 29 e8             	sub    rax,r13
   14000505c:	48 c1 f8 03          	sar    rax,0x3
   140005060:	48 0f af c2          	imul   rax,rdx
   140005064:	48 ba 55 55 55 55 55 	movabs rdx,0x555555555555555
   14000506b:	55 55 05 
   14000506e:	48 29 c2             	sub    rdx,rax
   140005071:	48 39 ea             	cmp    rdx,rbp
   140005074:	0f 82 64 07 00 00    	jb     1400057de <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x7de>
   14000507a:	48 89 f9             	mov    rcx,rdi
   14000507d:	48 8d 54 05 00       	lea    rdx,[rbp+rax*1+0x0]
   140005082:	4c 29 e9             	sub    rcx,r13
   140005085:	48 89 4c 24 20       	mov    QWORD PTR [rsp+0x20],rcx
   14000508a:	48 39 e8             	cmp    rax,rbp
   14000508d:	0f 82 4d 04 00 00    	jb     1400054e0 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x4e0>
   140005093:	49 bf f8 ff ff ff ff 	movabs r15,0x7ffffffffffffff8
   14000509a:	ff ff 7f 
   14000509d:	48 8d 14 00          	lea    rdx,[rax+rax*1]
   1400050a1:	48 39 c2             	cmp    rdx,rax
   1400050a4:	0f 83 36 04 00 00    	jae    1400054e0 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x4e0>
   1400050aa:	4c 89 f9             	mov    rcx,r15
   1400050ad:	4c 89 44 24 28       	mov    QWORD PTR [rsp+0x28],r8
   1400050b2:	e8 d9 e5 ff ff       	call   140003690 <operator new(unsigned long long)>
   1400050b7:	48 8b 4c 24 20       	mov    rcx,QWORD PTR [rsp+0x20]
   1400050bc:	4c 8b 44 24 28       	mov    r8,QWORD PTR [rsp+0x28]
   1400050c1:	48 89 ea             	mov    rdx,rbp
   1400050c4:	49 89 c6             	mov    r14,rax
   1400050c7:	48 01 c1             	add    rcx,rax
   1400050ca:	e8 e1 07 00 00       	call   1400058b0 <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)>
   1400050cf:	49 39 fd             	cmp    r13,rdi
   1400050d2:	0f 84 d8 06 00 00    	je     1400057b0 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x7b0>
   1400050d8:	48 8d 57 e8          	lea    rdx,[rdi-0x18]
   1400050dc:	4c 89 e8             	mov    rax,r13
   1400050df:	48 b9 ab aa aa aa aa 	movabs rcx,0xaaaaaaaaaaaaaab
   1400050e6:	aa aa 0a 
   1400050e9:	4c 29 ea             	sub    rdx,r13
   1400050ec:	48 c1 ea 03          	shr    rdx,0x3
   1400050f0:	48 0f af d1          	imul   rdx,rcx
   1400050f4:	48 b9 ff ff ff ff ff 	movabs rcx,0x1fffffffffffffff
   1400050fb:	ff ff 1f 
   1400050fe:	48 21 d1             	and    rcx,rdx
   140005101:	0f 84 71 05 00 00    	je     140005678 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x678>
   140005107:	4d 8d 45 2f          	lea    r8,[r13+0x2f]
   14000510b:	4c 89 f2             	mov    rdx,r14
   14000510e:	4d 29 f0             	sub    r8,r14
   140005111:	49 83 f8 5e          	cmp    r8,0x5e
   140005115:	0f 87 fd 03 00 00    	ja     140005518 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x518>
   14000511b:	66 0f ef c0          	pxor   xmm0,xmm0
   14000511f:	90                   	nop
   140005120:	f3 0f 6f 30          	movdqu xmm6,XMMWORD PTR [rax]
   140005124:	4c 8b 40 10          	mov    r8,QWORD PTR [rax+0x10]
   140005128:	0f 11 00             	movups XMMWORD PTR [rax],xmm0
   14000512b:	48 83 c0 18          	add    rax,0x18
   14000512f:	48 c7 40 f8 00 00 00 	mov    QWORD PTR [rax-0x8],0x0
   140005136:	00 
   140005137:	48 83 c2 18          	add    rdx,0x18
   14000513b:	0f 11 72 e8          	movups XMMWORD PTR [rdx-0x18],xmm6
   14000513f:	4c 89 42 f8          	mov    QWORD PTR [rdx-0x8],r8
   140005143:	48 39 c7             	cmp    rdi,rax
   140005146:	75 d8                	jne    140005120 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x120>
   140005148:	48 8d 51 01          	lea    rdx,[rcx+0x1]
   14000514c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005150:	48 01 ea             	add    rdx,rbp
   140005153:	48 8d 04 52          	lea    rax,[rdx+rdx*2]
   140005157:	49 8d 2c c6          	lea    rbp,[r14+rax*8]
   14000515b:	48 39 fb             	cmp    rbx,rdi
   14000515e:	0f 84 cf 00 00 00    	je     140005233 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x233>
   140005164:	48 b9 ab aa aa aa aa 	movabs rcx,0xaaaaaaaaaaaaaab
   14000516b:	aa aa 0a 
   14000516e:	48 89 da             	mov    rdx,rbx
   140005171:	48 89 f8             	mov    rax,rdi
   140005174:	48 29 fa             	sub    rdx,rdi
   140005177:	48 83 ea 18          	sub    rdx,0x18
   14000517b:	48 c1 ea 03          	shr    rdx,0x3
   14000517f:	48 0f af d1          	imul   rdx,rcx
   140005183:	48 b9 ff ff ff ff ff 	movabs rcx,0x1fffffffffffffff
   14000518a:	ff ff 1f 
   14000518d:	48 21 ca             	and    rdx,rcx
   140005190:	4c 8d 42 01          	lea    r8,[rdx+0x1]
   140005194:	0f 84 2d 06 00 00    	je     1400057c7 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x7c7>
   14000519a:	4c 89 c1             	mov    rcx,r8
   14000519d:	48 89 ea             	mov    rdx,rbp
   1400051a0:	66 0f ef c0          	pxor   xmm0,xmm0
   1400051a4:	48 d1 e9             	shr    rcx,1
   1400051a7:	48 8d 0c 49          	lea    rcx,[rcx+rcx*2]
   1400051ab:	48 c1 e1 04          	shl    rcx,0x4
   1400051af:	48 01 f9             	add    rcx,rdi
   1400051b2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   1400051b8:	f3 0f 6f 18          	movdqu xmm3,XMMWORD PTR [rax]
   1400051bc:	f3 0f 6f 60 10       	movdqu xmm4,XMMWORD PTR [rax+0x10]
   1400051c1:	0f 11 00             	movups XMMWORD PTR [rax],xmm0
   1400051c4:	48 83 c0 30          	add    rax,0x30
   1400051c8:	f3 0f 6f 68 f0       	movdqu xmm5,XMMWORD PTR [rax-0x10]
   1400051cd:	0f 11 40 e0          	movups XMMWORD PTR [rax-0x20],xmm0
   1400051d1:	48 83 c2 30          	add    rdx,0x30
   1400051d5:	0f 11 5a d0          	movups XMMWORD PTR [rdx-0x30],xmm3
   1400051d9:	0f 11 62 e0          	movups XMMWORD PTR [rdx-0x20],xmm4
   1400051dd:	0f 11 6a f0          	movups XMMWORD PTR [rdx-0x10],xmm5
   1400051e1:	0f 11 40 f0          	movups XMMWORD PTR [rax-0x10],xmm0
   1400051e5:	48 39 c8             	cmp    rax,rcx
   1400051e8:	75 ce                	jne    1400051b8 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x1b8>
   1400051ea:	41 f6 c0 01          	test   r8b,0x1
   1400051ee:	74 35                	je     140005225 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x225>
   1400051f0:	4c 89 c0             	mov    rax,r8
   1400051f3:	48 83 e0 fe          	and    rax,0xfffffffffffffffe
   1400051f7:	48 8d 34 40          	lea    rsi,[rax+rax*2]
   1400051fb:	48 c1 e6 03          	shl    rsi,0x3
   1400051ff:	48 8d 44 35 00       	lea    rax,[rbp+rsi*1+0x0]
   140005204:	48 01 fe             	add    rsi,rdi
   140005207:	48 8b 56 10          	mov    rdx,QWORD PTR [rsi+0x10]
   14000520b:	f3 0f 6f 0e          	movdqu xmm1,XMMWORD PTR [rsi]
   14000520f:	48 c7 46 10 00 00 00 	mov    QWORD PTR [rsi+0x10],0x0
   140005216:	00 
   140005217:	66 0f ef c0          	pxor   xmm0,xmm0
   14000521b:	0f 11 06             	movups XMMWORD PTR [rsi],xmm0
   14000521e:	48 89 50 10          	mov    QWORD PTR [rax+0x10],rdx
   140005222:	0f 11 08             	movups XMMWORD PTR [rax],xmm1
   140005225:	4b 8d 04 40          	lea    rax,[r8+r8*2]
   140005229:	48 8d 6c c5 00       	lea    rbp,[rbp+rax*8+0x0]
   14000522e:	4c 39 eb             	cmp    rbx,r13
   140005231:	74 2e                	je     140005261 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x261>
   140005233:	4c 89 ee             	mov    rsi,r13
   140005236:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000523d:	00 00 00 
   140005240:	48 8b 0e             	mov    rcx,QWORD PTR [rsi]
   140005243:	48 85 c9             	test   rcx,rcx
   140005246:	0f 84 b4 02 00 00    	je     140005500 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x500>
   14000524c:	48 8b 56 10          	mov    rdx,QWORD PTR [rsi+0x10]
   140005250:	48 83 c6 18          	add    rsi,0x18
   140005254:	48 29 ca             	sub    rdx,rcx
   140005257:	e8 3c e4 ff ff       	call   140003698 <operator delete(void*, unsigned long long)>
   14000525c:	48 39 f3             	cmp    rbx,rsi
   14000525f:	75 df                	jne    140005240 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x240>
   140005261:	4d 85 ed             	test   r13,r13
   140005264:	74 10                	je     140005276 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x276>
   140005266:	49 8b 54 24 10       	mov    rdx,QWORD PTR [r12+0x10]
   14000526b:	4c 89 e9             	mov    rcx,r13
   14000526e:	4c 29 ea             	sub    rdx,r13
   140005271:	e8 22 e4 ff ff       	call   140003698 <operator delete(void*, unsigned long long)>
   140005276:	4d 01 f7             	add    r15,r14
   140005279:	4d 89 34 24          	mov    QWORD PTR [r12],r14
   14000527d:	49 89 6c 24 08       	mov    QWORD PTR [r12+0x8],rbp
   140005282:	4d 89 7c 24 10       	mov    QWORD PTR [r12+0x10],r15
   140005287:	0f 28 74 24 50       	movaps xmm6,XMMWORD PTR [rsp+0x50]
   14000528c:	48 83 c4 68          	add    rsp,0x68
   140005290:	5b                   	pop    rbx
   140005291:	5e                   	pop    rsi
   140005292:	5f                   	pop    rdi
   140005293:	5d                   	pop    rbp
   140005294:	41 5c                	pop    r12
   140005296:	41 5d                	pop    r13
   140005298:	41 5e                	pop    r14
   14000529a:	41 5f                	pop    r15
   14000529c:	c3                   	ret
   14000529d:	0f 1f 00             	nop    DWORD PTR [rax]
   1400052a0:	48 89 4c 24 30       	mov    QWORD PTR [rsp+0x30],rcx
   1400052a5:	49 8b 49 08          	mov    rcx,QWORD PTR [r9+0x8]
   1400052a9:	4d 8b 09             	mov    r9,QWORD PTR [r9]
   1400052ac:	49 89 cf             	mov    r15,rcx
   1400052af:	4d 29 cf             	sub    r15,r9
   1400052b2:	0f 84 18 02 00 00    	je     1400054d0 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x4d0>
   1400052b8:	48 b8 f8 ff ff ff ff 	movabs rax,0x7ffffffffffffff8
   1400052bf:	ff ff 7f 
   1400052c2:	4c 39 f8             	cmp    rax,r15
   1400052c5:	0f 82 0e 05 00 00    	jb     1400057d9 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x7d9>
   1400052cb:	4c 89 f9             	mov    rcx,r15
   1400052ce:	4c 89 44 24 20       	mov    QWORD PTR [rsp+0x20],r8
   1400052d3:	e8 b8 e3 ff ff       	call   140003690 <operator new(unsigned long long)>
   1400052d8:	4c 8b 44 24 20       	mov    r8,QWORD PTR [rsp+0x20]
   1400052dd:	49 8b 5c 24 08       	mov    rbx,QWORD PTR [r12+0x8]
   1400052e2:	49 89 c6             	mov    r14,rax
   1400052e5:	49 8b 48 08          	mov    rcx,QWORD PTR [r8+0x8]
   1400052e9:	4d 8b 08             	mov    r9,QWORD PTR [r8]
   1400052ec:	4b 8d 04 3e          	lea    rax,[r14+r15*1]
   1400052f0:	4c 89 74 24 38       	mov    QWORD PTR [rsp+0x38],r14
   1400052f5:	48 89 44 24 48       	mov    QWORD PTR [rsp+0x48],rax
   1400052fa:	49 39 c9             	cmp    r9,rcx
   1400052fd:	0f 84 9d 04 00 00    	je     1400057a0 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x7a0>
   140005303:	4c 89 c8             	mov    rax,r9
   140005306:	4c 89 f2             	mov    rdx,r14
   140005309:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140005310:	4c 8b 00             	mov    r8,QWORD PTR [rax]
   140005313:	48 83 c0 0c          	add    rax,0xc
   140005317:	48 83 c2 0c          	add    rdx,0xc
   14000531b:	4c 89 42 f4          	mov    QWORD PTR [rdx-0xc],r8
   14000531f:	44 8b 40 fc          	mov    r8d,DWORD PTR [rax-0x4]
   140005323:	44 89 42 fc          	mov    DWORD PTR [rdx-0x4],r8d
   140005327:	48 39 c1             	cmp    rcx,rax
   14000532a:	75 e4                	jne    140005310 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x310>
   14000532c:	48 83 e9 0c          	sub    rcx,0xc
   140005330:	4c 29 c9             	sub    rcx,r9
   140005333:	48 c1 e9 02          	shr    rcx,0x2
   140005337:	49 8d 44 8e 0c       	lea    rax,[r14+rcx*4+0xc]
   14000533c:	48 ba ab aa aa aa aa 	movabs rdx,0xaaaaaaaaaaaaaaab
   140005343:	aa aa aa 
   140005346:	48 89 44 24 40       	mov    QWORD PTR [rsp+0x40],rax
   14000534b:	48 89 d8             	mov    rax,rbx
   14000534e:	48 29 f8             	sub    rax,rdi
   140005351:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   140005356:	48 c1 f8 03          	sar    rax,0x3
   14000535a:	48 0f af c2          	imul   rax,rdx
   14000535e:	48 39 c5             	cmp    rbp,rax
   140005361:	0f 83 49 02 00 00    	jae    1400055b0 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x5b0>
   140005367:	4c 8d 6c 6d 00       	lea    r13,[rbp+rbp*2+0x0]
   14000536c:	48 89 dd             	mov    rbp,rbx
   14000536f:	49 c1 e5 03          	shl    r13,0x3
   140005373:	4c 29 ed             	sub    rbp,r13
   140005376:	48 39 dd             	cmp    rbp,rbx
   140005379:	0f 84 81 00 00 00    	je     140005400 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x400>
   14000537f:	48 ba ab aa aa aa aa 	movabs rdx,0xaaaaaaaaaaaaaab
   140005386:	aa aa 0a 
   140005389:	49 8d 45 e8          	lea    rax,[r13-0x18]
   14000538d:	48 c1 e8 03          	shr    rax,0x3
   140005391:	48 0f af c2          	imul   rax,rdx
   140005395:	48 ba ff ff ff ff ff 	movabs rdx,0x1fffffffffffffff
   14000539c:	ff ff 1f 
   14000539f:	48 21 d0             	and    rax,rdx
   1400053a2:	74 1e                	je     1400053c2 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x3c2>
   1400053a4:	ba 30 00 00 00       	mov    edx,0x30
   1400053a9:	4c 29 ea             	sub    rdx,r13
   1400053ac:	48 85 d2             	test   rdx,rdx
   1400053af:	0f 8e cb 02 00 00    	jle    140005680 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x680>
   1400053b5:	48 8d 53 30          	lea    rdx,[rbx+0x30]
   1400053b9:	48 39 d5             	cmp    rbp,rdx
   1400053bc:	0f 83 be 02 00 00    	jae    140005680 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x680>
   1400053c2:	48 89 e8             	mov    rax,rbp
   1400053c5:	48 89 da             	mov    rdx,rbx
   1400053c8:	66 0f ef c0          	pxor   xmm0,xmm0
   1400053cc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   1400053d0:	f3 0f 6f 18          	movdqu xmm3,XMMWORD PTR [rax]
   1400053d4:	48 8b 48 10          	mov    rcx,QWORD PTR [rax+0x10]
   1400053d8:	0f 11 00             	movups XMMWORD PTR [rax],xmm0
   1400053db:	48 83 c0 18          	add    rax,0x18
   1400053df:	48 c7 40 f8 00 00 00 	mov    QWORD PTR [rax-0x8],0x0
   1400053e6:	00 
   1400053e7:	48 83 c2 18          	add    rdx,0x18
   1400053eb:	0f 11 5a e8          	movups XMMWORD PTR [rdx-0x18],xmm3
   1400053ef:	48 89 4a f8          	mov    QWORD PTR [rdx-0x8],rcx
   1400053f3:	48 39 c3             	cmp    rbx,rax
   1400053f6:	75 d8                	jne    1400053d0 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x3d0>
   1400053f8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400053ff:	00 
   140005400:	48 89 ea             	mov    rdx,rbp
   140005403:	4a 8d 04 2b          	lea    rax,[rbx+r13*1]
   140005407:	48 b9 ab aa aa aa aa 	movabs rcx,0xaaaaaaaaaaaaaaab
   14000540e:	aa aa aa 
   140005411:	48 29 fa             	sub    rdx,rdi
   140005414:	49 89 44 24 08       	mov    QWORD PTR [r12+0x8],rax
   140005419:	48 89 d0             	mov    rax,rdx
   14000541c:	48 c1 f8 03          	sar    rax,0x3
   140005420:	48 0f af c1          	imul   rax,rcx
   140005424:	48 85 d2             	test   rdx,rdx
   140005427:	7e 55                	jle    14000547e <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x47e>
   140005429:	48 8d 14 85 00 00 00 	lea    rdx,[rax*4+0x0]
   140005430:	00 
   140005431:	66 0f ef f6          	pxor   xmm6,xmm6
   140005435:	48 29 d0             	sub    rax,rdx
   140005438:	4c 8d 24 c3          	lea    r12,[rbx+rax*8]
   14000543c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005440:	48 8b 4b e8          	mov    rcx,QWORD PTR [rbx-0x18]
   140005444:	48 83 ed 18          	sub    rbp,0x18
   140005448:	48 83 eb 18          	sub    rbx,0x18
   14000544c:	48 8b 53 10          	mov    rdx,QWORD PTR [rbx+0x10]
   140005450:	f3 0f 6f 55 00       	movdqu xmm2,XMMWORD PTR [rbp+0x0]
   140005455:	0f 11 13             	movups XMMWORD PTR [rbx],xmm2
   140005458:	48 8b 45 10          	mov    rax,QWORD PTR [rbp+0x10]
   14000545c:	48 89 43 10          	mov    QWORD PTR [rbx+0x10],rax
   140005460:	48 c7 45 10 00 00 00 	mov    QWORD PTR [rbp+0x10],0x0
   140005467:	00 
   140005468:	0f 11 75 00          	movups XMMWORD PTR [rbp+0x0],xmm6
   14000546c:	48 85 c9             	test   rcx,rcx
   14000546f:	74 08                	je     140005479 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x479>
   140005471:	48 29 ca             	sub    rdx,rcx
   140005474:	e8 1f e2 ff ff       	call   140003698 <operator delete(void*, unsigned long long)>
   140005479:	4c 39 e3             	cmp    rbx,r12
   14000547c:	75 c2                	jne    140005440 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x440>
   14000547e:	4a 8d 1c 2f          	lea    rbx,[rdi+r13*1]
   140005482:	4c 8d 6c 24 38       	lea    r13,[rsp+0x38]
   140005487:	48 39 fb             	cmp    rbx,rdi
   14000548a:	74 18                	je     1400054a4 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x4a4>
   14000548c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005490:	4c 89 ea             	mov    rdx,r13
   140005493:	48 89 f1             	mov    rcx,rsi
   140005496:	e8 65 c2 ff ff       	call   140001700 <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]>
   14000549b:	48 83 c6 18          	add    rsi,0x18
   14000549f:	48 39 f3             	cmp    rbx,rsi
   1400054a2:	75 ec                	jne    140005490 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x490>
   1400054a4:	4d 85 f6             	test   r14,r14
   1400054a7:	0f 84 da fd ff ff    	je     140005287 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x287>
   1400054ad:	0f 28 74 24 50       	movaps xmm6,XMMWORD PTR [rsp+0x50]
   1400054b2:	4c 89 fa             	mov    rdx,r15
   1400054b5:	4c 89 f1             	mov    rcx,r14
   1400054b8:	48 83 c4 68          	add    rsp,0x68
   1400054bc:	5b                   	pop    rbx
   1400054bd:	5e                   	pop    rsi
   1400054be:	5f                   	pop    rdi
   1400054bf:	5d                   	pop    rbp
   1400054c0:	41 5c                	pop    r12
   1400054c2:	41 5d                	pop    r13
   1400054c4:	41 5e                	pop    r14
   1400054c6:	41 5f                	pop    r15
   1400054c8:	e9 cb e1 ff ff       	jmp    140003698 <operator delete(void*, unsigned long long)>
   1400054cd:	0f 1f 00             	nop    DWORD PTR [rax]
   1400054d0:	45 31 f6             	xor    r14d,r14d
   1400054d3:	e9 14 fe ff ff       	jmp    1400052ec <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x2ec>
   1400054d8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400054df:	00 
   1400054e0:	48 b8 55 55 55 55 55 	movabs rax,0x555555555555555
   1400054e7:	55 55 05 
   1400054ea:	48 39 c2             	cmp    rdx,rax
   1400054ed:	48 0f 47 d0          	cmova  rdx,rax
   1400054f1:	4c 8d 3c 52          	lea    r15,[rdx+rdx*2]
   1400054f5:	49 c1 e7 03          	shl    r15,0x3
   1400054f9:	e9 ac fb ff ff       	jmp    1400050aa <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0xaa>
   1400054fe:	66 90                	xchg   ax,ax
   140005500:	48 83 c6 18          	add    rsi,0x18
   140005504:	48 39 f3             	cmp    rbx,rsi
   140005507:	0f 85 33 fd ff ff    	jne    140005240 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x240>
   14000550d:	e9 4f fd ff ff       	jmp    140005261 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x261>
   140005512:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   140005518:	48 8d 51 01          	lea    rdx,[rcx+0x1]
   14000551c:	66 0f ef c0          	pxor   xmm0,xmm0
   140005520:	4c 89 f1             	mov    rcx,r14
   140005523:	49 89 d0             	mov    r8,rdx
   140005526:	49 d1 e8             	shr    r8,1
   140005529:	4f 8d 04 40          	lea    r8,[r8+r8*2]
   14000552d:	49 c1 e0 04          	shl    r8,0x4
   140005531:	4d 01 e8             	add    r8,r13
   140005534:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005538:	f3 0f 6f 28          	movdqu xmm5,XMMWORD PTR [rax]
   14000553c:	f3 0f 6f 50 10       	movdqu xmm2,XMMWORD PTR [rax+0x10]
   140005541:	0f 11 00             	movups XMMWORD PTR [rax],xmm0
   140005544:	48 83 c0 30          	add    rax,0x30
   140005548:	f3 0f 6f 48 f0       	movdqu xmm1,XMMWORD PTR [rax-0x10]
   14000554d:	0f 11 40 e0          	movups XMMWORD PTR [rax-0x20],xmm0
   140005551:	48 83 c1 30          	add    rcx,0x30
   140005555:	0f 11 69 d0          	movups XMMWORD PTR [rcx-0x30],xmm5
   140005559:	0f 11 51 e0          	movups XMMWORD PTR [rcx-0x20],xmm2
   14000555d:	0f 11 49 f0          	movups XMMWORD PTR [rcx-0x10],xmm1
   140005561:	0f 11 40 f0          	movups XMMWORD PTR [rax-0x10],xmm0
   140005565:	49 39 c0             	cmp    r8,rax
   140005568:	75 ce                	jne    140005538 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x538>
   14000556a:	48 89 d0             	mov    rax,rdx
   14000556d:	48 83 e0 fe          	and    rax,0xfffffffffffffffe
   140005571:	48 8d 04 40          	lea    rax,[rax+rax*2]
   140005575:	48 c1 e0 03          	shl    rax,0x3
   140005579:	49 8d 0c 06          	lea    rcx,[r14+rax*1]
   14000557d:	4c 01 e8             	add    rax,r13
   140005580:	f6 c2 01             	test   dl,0x1
   140005583:	0f 84 c7 fb ff ff    	je     140005150 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x150>
   140005589:	f3 0f 6f 20          	movdqu xmm4,XMMWORD PTR [rax]
   14000558d:	4c 8b 40 10          	mov    r8,QWORD PTR [rax+0x10]
   140005591:	0f 11 00             	movups XMMWORD PTR [rax],xmm0
   140005594:	48 c7 40 10 00 00 00 	mov    QWORD PTR [rax+0x10],0x0
   14000559b:	00 
   14000559c:	4c 89 41 10          	mov    QWORD PTR [rcx+0x10],r8
   1400055a0:	0f 11 21             	movups XMMWORD PTR [rcx],xmm4
   1400055a3:	e9 a8 fb ff ff       	jmp    140005150 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x150>
   1400055a8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400055af:	00 
   1400055b0:	4c 8d 6c 24 38       	lea    r13,[rsp+0x38]
   1400055b5:	48 89 ea             	mov    rdx,rbp
   1400055b8:	48 89 d9             	mov    rcx,rbx
   1400055bb:	48 29 c2             	sub    rdx,rax
   1400055be:	4d 89 e8             	mov    r8,r13
   1400055c1:	e8 ea 02 00 00       	call   1400058b0 <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)>
   1400055c6:	4c 8b 44 24 20       	mov    r8,QWORD PTR [rsp+0x20]
   1400055cb:	48 89 c2             	mov    rdx,rax
   1400055ce:	49 01 c0             	add    r8,rax
   1400055d1:	48 39 fb             	cmp    rbx,rdi
   1400055d4:	0f 84 f5 01 00 00    	je     1400057cf <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x7cf>
   1400055da:	49 b9 ab aa aa aa aa 	movabs r9,0xaaaaaaaaaaaaaab
   1400055e1:	aa aa 0a 
   1400055e4:	48 89 d9             	mov    rcx,rbx
   1400055e7:	48 89 f8             	mov    rax,rdi
   1400055ea:	48 29 f9             	sub    rcx,rdi
   1400055ed:	48 83 e9 18          	sub    rcx,0x18
   1400055f1:	48 c1 e9 03          	shr    rcx,0x3
   1400055f5:	49 0f af c9          	imul   rcx,r9
   1400055f9:	49 b9 ff ff ff ff ff 	movabs r9,0x1fffffffffffffff
   140005600:	ff ff 1f 
   140005603:	4c 21 c9             	and    rcx,r9
   140005606:	74 11                	je     140005619 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x619>
   140005608:	4c 8d 4a 2f          	lea    r9,[rdx+0x2f]
   14000560c:	49 29 f9             	sub    r9,rdi
   14000560f:	49 83 f9 5e          	cmp    r9,0x5e
   140005613:	0f 87 f7 00 00 00    	ja     140005710 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x710>
   140005619:	66 0f ef c0          	pxor   xmm0,xmm0
   14000561d:	0f 1f 00             	nop    DWORD PTR [rax]
   140005620:	f3 0f 6f 18          	movdqu xmm3,XMMWORD PTR [rax]
   140005624:	48 8b 48 10          	mov    rcx,QWORD PTR [rax+0x10]
   140005628:	0f 11 00             	movups XMMWORD PTR [rax],xmm0
   14000562b:	48 83 c0 18          	add    rax,0x18
   14000562f:	48 c7 40 f8 00 00 00 	mov    QWORD PTR [rax-0x8],0x0
   140005636:	00 
   140005637:	48 83 c2 18          	add    rdx,0x18
   14000563b:	0f 11 5a e8          	movups XMMWORD PTR [rdx-0x18],xmm3
   14000563f:	48 89 4a f8          	mov    QWORD PTR [rdx-0x8],rcx
   140005643:	48 39 c3             	cmp    rbx,rax
   140005646:	75 d8                	jne    140005620 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x620>
   140005648:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   14000564f:	00 
   140005650:	4d 89 44 24 08       	mov    QWORD PTR [r12+0x8],r8
   140005655:	0f 1f 00             	nop    DWORD PTR [rax]
   140005658:	4c 89 ea             	mov    rdx,r13
   14000565b:	48 89 f1             	mov    rcx,rsi
   14000565e:	e8 9d c0 ff ff       	call   140001700 <std::vector<Tile, std::allocator<Tile> >::operator=(std::vector<Tile, std::allocator<Tile> > const&) [clone .isra.0]>
   140005663:	48 83 c6 18          	add    rsi,0x18
   140005667:	48 39 f3             	cmp    rbx,rsi
   14000566a:	75 ec                	jne    140005658 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x658>
   14000566c:	e9 33 fe ff ff       	jmp    1400054a4 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x4a4>
   140005671:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   140005678:	4c 89 f2             	mov    rdx,r14
   14000567b:	e9 9b fa ff ff       	jmp    14000511b <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x11b>
   140005680:	48 8d 48 01          	lea    rcx,[rax+0x1]
   140005684:	48 89 da             	mov    rdx,rbx
   140005687:	66 0f ef c0          	pxor   xmm0,xmm0
   14000568b:	48 89 e8             	mov    rax,rbp
   14000568e:	49 89 c8             	mov    r8,rcx
   140005691:	49 d1 e8             	shr    r8,1
   140005694:	4f 8d 04 40          	lea    r8,[r8+r8*2]
   140005698:	49 c1 e0 04          	shl    r8,0x4
   14000569c:	49 01 e8             	add    r8,rbp
   14000569f:	90                   	nop
   1400056a0:	f3 0f 6f 20          	movdqu xmm4,XMMWORD PTR [rax]
   1400056a4:	f3 0f 6f 70 10       	movdqu xmm6,XMMWORD PTR [rax+0x10]
   1400056a9:	0f 11 00             	movups XMMWORD PTR [rax],xmm0
   1400056ac:	48 83 c0 30          	add    rax,0x30
   1400056b0:	f3 0f 6f 50 f0       	movdqu xmm2,XMMWORD PTR [rax-0x10]
   1400056b5:	0f 11 40 e0          	movups XMMWORD PTR [rax-0x20],xmm0
   1400056b9:	48 83 c2 30          	add    rdx,0x30
   1400056bd:	0f 11 62 d0          	movups XMMWORD PTR [rdx-0x30],xmm4
   1400056c1:	0f 11 72 e0          	movups XMMWORD PTR [rdx-0x20],xmm6
   1400056c5:	0f 11 52 f0          	movups XMMWORD PTR [rdx-0x10],xmm2
   1400056c9:	0f 11 40 f0          	movups XMMWORD PTR [rax-0x10],xmm0
   1400056cd:	4c 39 c0             	cmp    rax,r8
   1400056d0:	75 ce                	jne    1400056a0 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x6a0>
   1400056d2:	48 89 c8             	mov    rax,rcx
   1400056d5:	48 83 e0 fe          	and    rax,0xfffffffffffffffe
   1400056d9:	48 8d 04 40          	lea    rax,[rax+rax*2]
   1400056dd:	48 c1 e0 03          	shl    rax,0x3
   1400056e1:	48 8d 14 03          	lea    rdx,[rbx+rax*1]
   1400056e5:	48 01 e8             	add    rax,rbp
   1400056e8:	83 e1 01             	and    ecx,0x1
   1400056eb:	0f 84 0f fd ff ff    	je     140005400 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x400>
   1400056f1:	f3 0f 6f 28          	movdqu xmm5,XMMWORD PTR [rax]
   1400056f5:	48 8b 48 10          	mov    rcx,QWORD PTR [rax+0x10]
   1400056f9:	0f 11 00             	movups XMMWORD PTR [rax],xmm0
   1400056fc:	48 c7 40 10 00 00 00 	mov    QWORD PTR [rax+0x10],0x0
   140005703:	00 
   140005704:	48 89 4a 10          	mov    QWORD PTR [rdx+0x10],rcx
   140005708:	0f 11 2a             	movups XMMWORD PTR [rdx],xmm5
   14000570b:	e9 f0 fc ff ff       	jmp    140005400 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x400>
   140005710:	4c 8d 49 01          	lea    r9,[rcx+0x1]
   140005714:	66 0f ef c0          	pxor   xmm0,xmm0
   140005718:	48 89 d1             	mov    rcx,rdx
   14000571b:	4d 89 ca             	mov    r10,r9
   14000571e:	49 d1 ea             	shr    r10,1
   140005721:	4f 8d 14 52          	lea    r10,[r10+r10*2]
   140005725:	49 c1 e2 04          	shl    r10,0x4
   140005729:	49 01 fa             	add    r10,rdi
   14000572c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   140005730:	f3 0f 6f 20          	movdqu xmm4,XMMWORD PTR [rax]
   140005734:	f3 0f 6f 68 10       	movdqu xmm5,XMMWORD PTR [rax+0x10]
   140005739:	0f 11 00             	movups XMMWORD PTR [rax],xmm0
   14000573c:	48 83 c0 30          	add    rax,0x30
   140005740:	f3 0f 6f 48 f0       	movdqu xmm1,XMMWORD PTR [rax-0x10]
   140005745:	0f 11 40 e0          	movups XMMWORD PTR [rax-0x20],xmm0
   140005749:	48 83 c1 30          	add    rcx,0x30
   14000574d:	0f 11 61 d0          	movups XMMWORD PTR [rcx-0x30],xmm4
   140005751:	0f 11 69 e0          	movups XMMWORD PTR [rcx-0x20],xmm5
   140005755:	0f 11 49 f0          	movups XMMWORD PTR [rcx-0x10],xmm1
   140005759:	0f 11 40 f0          	movups XMMWORD PTR [rax-0x10],xmm0
   14000575d:	49 39 c2             	cmp    r10,rax
   140005760:	75 ce                	jne    140005730 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x730>
   140005762:	4c 89 c8             	mov    rax,r9
   140005765:	48 83 e0 fe          	and    rax,0xfffffffffffffffe
   140005769:	48 8d 04 40          	lea    rax,[rax+rax*2]
   14000576d:	48 c1 e0 03          	shl    rax,0x3
   140005771:	48 01 c2             	add    rdx,rax
   140005774:	48 01 f8             	add    rax,rdi
   140005777:	41 83 e1 01          	and    r9d,0x1
   14000577b:	0f 84 cf fe ff ff    	je     140005650 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x650>
   140005781:	f3 0f 6f 08          	movdqu xmm1,XMMWORD PTR [rax]
   140005785:	48 8b 48 10          	mov    rcx,QWORD PTR [rax+0x10]
   140005789:	0f 11 00             	movups XMMWORD PTR [rax],xmm0
   14000578c:	48 c7 40 10 00 00 00 	mov    QWORD PTR [rax+0x10],0x0
   140005793:	00 
   140005794:	48 89 4a 10          	mov    QWORD PTR [rdx+0x10],rcx
   140005798:	0f 11 0a             	movups XMMWORD PTR [rdx],xmm1
   14000579b:	e9 b0 fe ff ff       	jmp    140005650 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x650>
   1400057a0:	4c 89 f0             	mov    rax,r14
   1400057a3:	e9 94 fb ff ff       	jmp    14000533c <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x33c>
   1400057a8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   1400057af:	00 
   1400057b0:	48 8d 44 6d 00       	lea    rax,[rbp+rbp*2+0x0]
   1400057b5:	49 8d 2c c6          	lea    rbp,[r14+rax*8]
   1400057b9:	4c 39 eb             	cmp    rbx,r13
   1400057bc:	0f 85 a2 f9 ff ff    	jne    140005164 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x164>
   1400057c2:	e9 9a fa ff ff       	jmp    140005261 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x261>
   1400057c7:	48 89 e8             	mov    rax,rbp
   1400057ca:	e9 38 fa ff ff       	jmp    140005207 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x207>
   1400057cf:	4d 89 44 24 08       	mov    QWORD PTR [r12+0x8],r8
   1400057d4:	e9 cb fc ff ff       	jmp    1400054a4 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x4a4>
   1400057d9:	e8 c2 de ff ff       	call   1400036a0 <std::__throw_bad_array_new_length()>
   1400057de:	48 8d 0d 7b 18 00 00 	lea    rcx,[rip+0x187b]        # 140007060 <.rdata>
   1400057e5:	e8 c6 de ff ff       	call   1400036b0 <std::__throw_length_error(char const*)>
   1400057ea:	48 89 c3             	mov    rbx,rax
   1400057ed:	eb 05                	jmp    1400057f4 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x7f4>
   1400057ef:	48 89 c1             	mov    rcx,rax
   1400057f2:	eb 10                	jmp    140005804 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::_M_fill_insert(__gnu_cxx::__normal_iterator<std::vector<Tile, std::allocator<Tile> >*, std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > > >, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x804>
   1400057f4:	4c 89 e9             	mov    rcx,r13
   1400057f7:	e8 d4 f7 ff ff       	call   140004fd0 <std::vector<Tile, std::allocator<Tile> >::~vector()>
   1400057fc:	48 89 d9             	mov    rcx,rbx
   1400057ff:	e8 d4 de ff ff       	call   1400036d8 <_Unwind_Resume>
   140005804:	e8 77 de ff ff       	call   140003680 <__cxa_begin_catch>
   140005809:	4c 89 fa             	mov    rdx,r15
   14000580c:	4c 89 f1             	mov    rcx,r14
   14000580f:	e8 84 de ff ff       	call   140003698 <operator delete(void*, unsigned long long)>
   140005814:	e8 4f de ff ff       	call   140003668 <__cxa_rethrow>
   140005819:	48 89 c3             	mov    rbx,rax
   14000581c:	e8 57 de ff ff       	call   140003678 <__cxa_end_catch>
   140005821:	48 89 d9             	mov    rcx,rbx
   140005824:	e8 af de ff ff       	call   1400036d8 <_Unwind_Resume>
   140005829:	90                   	nop
   14000582a:	90                   	nop
   14000582b:	90                   	nop
   14000582c:	90                   	nop
   14000582d:	90                   	nop
   14000582e:	90                   	nop
   14000582f:	90                   	nop

0000000140005830 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::~vector()>:
   140005830:	57                   	push   rdi
   140005831:	56                   	push   rsi
   140005832:	53                   	push   rbx
   140005833:	48 83 ec 20          	sub    rsp,0x20
   140005837:	48 8b 71 08          	mov    rsi,QWORD PTR [rcx+0x8]
   14000583b:	48 8b 19             	mov    rbx,QWORD PTR [rcx]
   14000583e:	48 89 cf             	mov    rdi,rcx
   140005841:	48 39 de             	cmp    rsi,rbx
   140005844:	74 2a                	je     140005870 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::~vector()+0x40>
   140005846:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   14000584d:	00 00 00 
   140005850:	48 8b 0b             	mov    rcx,QWORD PTR [rbx]
   140005853:	48 85 c9             	test   rcx,rcx
   140005856:	74 38                	je     140005890 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::~vector()+0x60>
   140005858:	48 8b 53 10          	mov    rdx,QWORD PTR [rbx+0x10]
   14000585c:	48 83 c3 18          	add    rbx,0x18
   140005860:	48 29 ca             	sub    rdx,rcx
   140005863:	e8 30 de ff ff       	call   140003698 <operator delete(void*, unsigned long long)>
   140005868:	48 39 de             	cmp    rsi,rbx
   14000586b:	75 e3                	jne    140005850 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::~vector()+0x20>
   14000586d:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
   140005870:	48 85 db             	test   rbx,rbx
   140005873:	74 2b                	je     1400058a0 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::~vector()+0x70>
   140005875:	48 8b 57 10          	mov    rdx,QWORD PTR [rdi+0x10]
   140005879:	48 89 d9             	mov    rcx,rbx
   14000587c:	48 29 da             	sub    rdx,rbx
   14000587f:	48 83 c4 20          	add    rsp,0x20
   140005883:	5b                   	pop    rbx
   140005884:	5e                   	pop    rsi
   140005885:	5f                   	pop    rdi
   140005886:	e9 0d de ff ff       	jmp    140003698 <operator delete(void*, unsigned long long)>
   14000588b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   140005890:	48 83 c3 18          	add    rbx,0x18
   140005894:	48 39 de             	cmp    rsi,rbx
   140005897:	75 b7                	jne    140005850 <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::~vector()+0x20>
   140005899:	eb d2                	jmp    14000586d <std::vector<std::vector<Tile, std::allocator<Tile> >, std::allocator<std::vector<Tile, std::allocator<Tile> > > >::~vector()+0x3d>
   14000589b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   1400058a0:	48 83 c4 20          	add    rsp,0x20
   1400058a4:	5b                   	pop    rbx
   1400058a5:	5e                   	pop    rsi
   1400058a6:	5f                   	pop    rdi
   1400058a7:	c3                   	ret
   1400058a8:	90                   	nop
   1400058a9:	90                   	nop
   1400058aa:	90                   	nop
   1400058ab:	90                   	nop
   1400058ac:	90                   	nop
   1400058ad:	90                   	nop
   1400058ae:	90                   	nop
   1400058af:	90                   	nop

00000001400058b0 <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)>:
   1400058b0:	41 57                	push   r15
   1400058b2:	41 56                	push   r14
   1400058b4:	41 55                	push   r13
   1400058b6:	41 54                	push   r12
   1400058b8:	55                   	push   rbp
   1400058b9:	57                   	push   rdi
   1400058ba:	56                   	push   rsi
   1400058bb:	53                   	push   rbx
   1400058bc:	48 83 ec 28          	sub    rsp,0x28
   1400058c0:	49 89 cd             	mov    r13,rcx
   1400058c3:	48 89 d7             	mov    rdi,rdx
   1400058c6:	4c 89 c6             	mov    rsi,r8
   1400058c9:	48 85 d2             	test   rdx,rdx
   1400058cc:	0f 84 fd 00 00 00    	je     1400059cf <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x11f>
   1400058d2:	49 be f8 ff ff ff ff 	movabs r14,0x7ffffffffffffff8
   1400058d9:	ff ff 7f 
   1400058dc:	4d 8b 08             	mov    r9,QWORD PTR [r8]
   1400058df:	48 89 cb             	mov    rbx,rcx
   1400058e2:	48 bd ab aa aa aa aa 	movabs rbp,0x2aaaaaaaaaaaaaab
   1400058e9:	aa aa 2a 
   1400058ec:	49 bc ff ff ff ff ff 	movabs r12,0x3fffffffffffffff
   1400058f3:	ff ff 3f 
   1400058f6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   1400058fd:	00 00 00 
   140005900:	4c 8b 7e 08          	mov    r15,QWORD PTR [rsi+0x8]
   140005904:	66 0f ef c0          	pxor   xmm0,xmm0
   140005908:	48 c7 43 10 00 00 00 	mov    QWORD PTR [rbx+0x10],0x0
   14000590f:	00 
   140005910:	0f 11 03             	movups XMMWORD PTR [rbx],xmm0
   140005913:	4d 29 cf             	sub    r15,r9
   140005916:	0f 84 9c 00 00 00    	je     1400059b8 <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x108>
   14000591c:	4d 39 fe             	cmp    r14,r15
   14000591f:	0f 82 9b 00 00 00    	jb     1400059c0 <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x110>
   140005925:	4c 89 f9             	mov    rcx,r15
   140005928:	e8 63 dd ff ff       	call   140003690 <operator new(unsigned long long)>
   14000592d:	49 89 c0             	mov    r8,rax
   140005930:	66 49 0f 6e c0       	movq   xmm0,r8
   140005935:	4d 01 c7             	add    r15,r8
   140005938:	66 0f 6c c0          	punpcklqdq xmm0,xmm0
   14000593c:	4c 89 7b 10          	mov    QWORD PTR [rbx+0x10],r15
   140005940:	0f 11 03             	movups XMMWORD PTR [rbx],xmm0
   140005943:	48 8b 4e 08          	mov    rcx,QWORD PTR [rsi+0x8]
   140005947:	4c 8b 0e             	mov    r9,QWORD PTR [rsi]
   14000594a:	4c 39 c9             	cmp    rcx,r9
   14000594d:	74 40                	je     14000598f <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0xdf>
   14000594f:	4c 89 c8             	mov    rax,r9
   140005952:	4c 89 c2             	mov    rdx,r8
   140005955:	0f 1f 00             	nop    DWORD PTR [rax]
   140005958:	4c 8b 10             	mov    r10,QWORD PTR [rax]
   14000595b:	48 83 c0 0c          	add    rax,0xc
   14000595f:	48 83 c2 0c          	add    rdx,0xc
   140005963:	4c 89 52 f4          	mov    QWORD PTR [rdx-0xc],r10
   140005967:	44 8b 50 fc          	mov    r10d,DWORD PTR [rax-0x4]
   14000596b:	44 89 52 fc          	mov    DWORD PTR [rdx-0x4],r10d
   14000596f:	48 39 c1             	cmp    rcx,rax
   140005972:	75 e4                	jne    140005958 <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0xa8>
   140005974:	48 8d 41 f4          	lea    rax,[rcx-0xc]
   140005978:	4c 29 c8             	sub    rax,r9
   14000597b:	48 c1 e8 02          	shr    rax,0x2
   14000597f:	48 0f af c5          	imul   rax,rbp
   140005983:	4c 21 e0             	and    rax,r12
   140005986:	48 8d 44 40 03       	lea    rax,[rax+rax*2+0x3]
   14000598b:	4d 8d 04 80          	lea    r8,[r8+rax*4]
   14000598f:	4c 89 43 08          	mov    QWORD PTR [rbx+0x8],r8
   140005993:	48 83 c3 18          	add    rbx,0x18
   140005997:	48 83 ef 01          	sub    rdi,0x1
   14000599b:	0f 85 5f ff ff ff    	jne    140005900 <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x50>
   1400059a1:	48 89 d8             	mov    rax,rbx
   1400059a4:	48 83 c4 28          	add    rsp,0x28
   1400059a8:	5b                   	pop    rbx
   1400059a9:	5e                   	pop    rsi
   1400059aa:	5f                   	pop    rdi
   1400059ab:	5d                   	pop    rbp
   1400059ac:	41 5c                	pop    r12
   1400059ae:	41 5d                	pop    r13
   1400059b0:	41 5e                	pop    r14
   1400059b2:	41 5f                	pop    r15
   1400059b4:	c3                   	ret
   1400059b5:	0f 1f 00             	nop    DWORD PTR [rax]
   1400059b8:	45 31 c0             	xor    r8d,r8d
   1400059bb:	e9 70 ff ff ff       	jmp    140005930 <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x80>
   1400059c0:	4d 85 ff             	test   r15,r15
   1400059c3:	79 05                	jns    1400059ca <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x11a>
   1400059c5:	e8 d6 dc ff ff       	call   1400036a0 <std::__throw_bad_array_new_length()>
   1400059ca:	e8 e9 dc ff ff       	call   1400036b8 <std::__throw_bad_alloc()>
   1400059cf:	48 89 cb             	mov    rbx,rcx
   1400059d2:	eb cd                	jmp    1400059a1 <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0xf1>
   1400059d4:	48 89 c1             	mov    rcx,rax
   1400059d7:	e8 a4 dc ff ff       	call   140003680 <__cxa_begin_catch>
   1400059dc:	49 39 dd             	cmp    r13,rbx
   1400059df:	74 0e                	je     1400059ef <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x13f>
   1400059e1:	4c 89 e9             	mov    rcx,r13
   1400059e4:	49 83 c5 18          	add    r13,0x18
   1400059e8:	e8 e3 f5 ff ff       	call   140004fd0 <std::vector<Tile, std::allocator<Tile> >::~vector()>
   1400059ed:	eb ed                	jmp    1400059dc <std::vector<Tile, std::allocator<Tile> >* std::__do_uninit_fill_n<std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > >(std::vector<Tile, std::allocator<Tile> >*, unsigned long long, std::vector<Tile, std::allocator<Tile> > const&)+0x12c>
   1400059ef:	e8 74 dc ff ff       	call   140003668 <__cxa_rethrow>
   1400059f4:	48 89 c3             	mov    rbx,rax
   1400059f7:	e8 7c dc ff ff       	call   140003678 <__cxa_end_catch>
   1400059fc:	48 89 d9             	mov    rcx,rbx
   1400059ff:	e8 d4 dc ff ff       	call   1400036d8 <_Unwind_Resume>
   140005a04:	90                   	nop
   140005a05:	90                   	nop
   140005a06:	90                   	nop
   140005a07:	90                   	nop
   140005a08:	90                   	nop
   140005a09:	90                   	nop
   140005a0a:	90                   	nop
   140005a0b:	90                   	nop
   140005a0c:	90                   	nop
   140005a0d:	90                   	nop
   140005a0e:	90                   	nop
   140005a0f:	90                   	nop

0000000140005a10 <main.cold>:
   140005a10:	48 8b 44 24 50       	mov    rax,QWORD PTR [rsp+0x50]
   140005a15:	48 85 c0             	test   rax,rax
   140005a18:	74 0e                	je     140005a28 <main.cold+0x18>
   140005a1a:	41 b8 03 00 00 00    	mov    r8d,0x3
   140005a20:	48 89 f2             	mov    rdx,rsi
   140005a23:	48 89 f1             	mov    rcx,rsi
   140005a26:	ff d0                	call   rax
   140005a28:	48 89 d9             	mov    rcx,rbx
   140005a2b:	e8 00 ee ff ff       	call   140004830 <SdlWindow::~SdlWindow()>
   140005a30:	48 89 f9             	mov    rcx,rdi
   140005a33:	e8 88 dc ff ff       	call   1400036c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_dispose()>
   140005a38:	48 89 e9             	mov    rcx,rbp
   140005a3b:	e8 98 dc ff ff       	call   1400036d8 <_Unwind_Resume>
   140005a40:	90                   	nop
   140005a41:	90                   	nop
   140005a42:	90                   	nop
   140005a43:	90                   	nop
   140005a44:	90                   	nop
   140005a45:	90                   	nop
   140005a46:	90                   	nop
   140005a47:	90                   	nop
   140005a48:	90                   	nop
   140005a49:	90                   	nop
   140005a4a:	90                   	nop
   140005a4b:	90                   	nop
   140005a4c:	90                   	nop
   140005a4d:	90                   	nop
   140005a4e:	90                   	nop
   140005a4f:	90                   	nop

0000000140005a50 <main>:
   140005a50:	55                   	push   rbp
   140005a51:	57                   	push   rdi
   140005a52:	56                   	push   rsi
   140005a53:	53                   	push   rbx
   140005a54:	48 81 ec b8 00 00 00 	sub    rsp,0xb8
   140005a5b:	e8 d7 c5 ff ff       	call   140002037 <__main>
   140005a60:	48 8d 7c 24 20       	lea    rdi,[rsp+0x20]
   140005a65:	48 8d 44 24 30       	lea    rax,[rsp+0x30]
   140005a6a:	41 b9 c0 03 00 00    	mov    r9d,0x3c0
   140005a70:	48 8d 5c 24 60       	lea    rbx,[rsp+0x60]
   140005a75:	48 89 44 24 20       	mov    QWORD PTR [rsp+0x20],rax
   140005a7a:	41 b8 00 05 00 00    	mov    r8d,0x500
   140005a80:	48 89 fa             	mov    rdx,rdi
   140005a83:	48 b8 52 61 79 63 61 	movabs rax,0x6574736163796152
   140005a8a:	73 74 65 
   140005a8d:	48 89 d9             	mov    rcx,rbx
   140005a90:	c6 44 24 38 72       	mov    BYTE PTR [rsp+0x38],0x72
   140005a95:	48 89 44 24 30       	mov    QWORD PTR [rsp+0x30],rax
   140005a9a:	48 c7 44 24 28 09 00 	mov    QWORD PTR [rsp+0x28],0x9
   140005aa1:	00 00 
   140005aa3:	c6 44 24 39 00       	mov    BYTE PTR [rsp+0x39],0x0
   140005aa8:	e8 63 ec ff ff       	call   140004710 <SdlWindow::SdlWindow(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, int, int)>
   140005aad:	48 8d 05 ec 1d 00 00 	lea    rax,[rip+0x1dec]        # 1400078a0 <vtable for SdlRenderer+0x10>
   140005ab4:	48 8d 15 15 bc ff ff 	lea    rdx,[rip+0xffffffffffffbc15]        # 1400016d0 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_manager(std::_Any_data&, std::_Any_data const&, std::_Manager_operation)>
   140005abb:	48 89 d9             	mov    rcx,rbx
   140005abe:	48 c7 84 24 90 00 00 	mov    QWORD PTR [rsp+0x90],0x0
   140005ac5:	00 00 00 00 00 
   140005aca:	48 89 84 24 80 00 00 	mov    QWORD PTR [rsp+0x80],rax
   140005ad1:	00 
   140005ad2:	48 8b 44 24 68       	mov    rax,QWORD PTR [rsp+0x68]
   140005ad7:	66 48 0f 6e c2       	movq   xmm0,rdx
   140005adc:	48 8d 74 24 40       	lea    rsi,[rsp+0x40]
   140005ae1:	48 89 f2             	mov    rdx,rsi
   140005ae4:	c6 84 24 98 00 00 00 	mov    BYTE PTR [rsp+0x98],0x0
   140005aeb:	00 
   140005aec:	48 89 84 24 88 00 00 	mov    QWORD PTR [rsp+0x88],rax
   140005af3:	00 
   140005af4:	48 8d 05 f5 1d 00 00 	lea    rax,[rip+0x1df5]        # 1400078f0 <vtable for SdlTimer+0x10>
   140005afb:	48 89 84 24 a0 00 00 	mov    QWORD PTR [rsp+0xa0],rax
   140005b02:	00 
   140005b03:	48 8d 05 76 bd ff ff 	lea    rax,[rip+0xffffffffffffbd76]        # 140001880 <std::_Function_handler<void (SdlRenderer&, SdlInput&, Game&), main::{lambda(Renderer&, Input&, Game&)#1}>::_M_invoke(std::_Any_data const&, SdlRenderer&, SdlInput&, Game&)>
   140005b0a:	48 c7 44 24 40 00 00 	mov    QWORD PTR [rsp+0x40],0x0
   140005b11:	00 00 
   140005b13:	66 48 0f 6e c8       	movq   xmm1,rax
   140005b18:	48 c7 44 24 48 00 00 	mov    QWORD PTR [rsp+0x48],0x0
   140005b1f:	00 00 
   140005b21:	66 0f 6c c1          	punpcklqdq xmm0,xmm1
   140005b25:	0f 29 44 24 50       	movaps XMMWORD PTR [rsp+0x50],xmm0
   140005b2a:	e8 81 e5 ff ff       	call   1400040b0 <GameLoop<SdlWindow, SdlRenderer, SdlInput, SdlTimer>::loop(std::function<void (SdlRenderer&, SdlInput&, Game&)> const&)>
   140005b2f:	48 8b 44 24 50       	mov    rax,QWORD PTR [rsp+0x50]
   140005b34:	48 85 c0             	test   rax,rax
   140005b37:	74 0e                	je     140005b47 <main+0xf7>
   140005b39:	41 b8 03 00 00 00    	mov    r8d,0x3
   140005b3f:	48 89 f2             	mov    rdx,rsi
   140005b42:	48 89 f1             	mov    rcx,rsi
   140005b45:	ff d0                	call   rax
   140005b47:	48 89 d9             	mov    rcx,rbx
   140005b4a:	e8 e1 ec ff ff       	call   140004830 <SdlWindow::~SdlWindow()>
   140005b4f:	48 89 f9             	mov    rcx,rdi
   140005b52:	e8 69 db ff ff       	call   1400036c0 <std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_dispose()>
   140005b57:	31 c0                	xor    eax,eax
   140005b59:	48 81 c4 b8 00 00 00 	add    rsp,0xb8
   140005b60:	5b                   	pop    rbx
   140005b61:	5e                   	pop    rsi
   140005b62:	5f                   	pop    rdi
   140005b63:	5d                   	pop    rbp
   140005b64:	c3                   	ret
   140005b65:	48 89 c5             	mov    rbp,rax
   140005b68:	e9 c3 fe ff ff       	jmp    140005a30 <main.cold+0x20>
   140005b6d:	48 89 c5             	mov    rbp,rax
   140005b70:	e9 9b fe ff ff       	jmp    140005a10 <main.cold>
   140005b75:	90                   	nop
   140005b76:	90                   	nop
   140005b77:	90                   	nop
   140005b78:	90                   	nop
   140005b79:	90                   	nop
   140005b7a:	90                   	nop
   140005b7b:	90                   	nop
   140005b7c:	90                   	nop
   140005b7d:	90                   	nop
   140005b7e:	90                   	nop
   140005b7f:	90                   	nop

0000000140005b80 <register_frame_ctor>:
   140005b80:	e9 5b ba ff ff       	jmp    1400015e0 <__gcc_register_frame>
   140005b85:	90                   	nop
   140005b86:	90                   	nop
   140005b87:	90                   	nop
   140005b88:	90                   	nop
   140005b89:	90                   	nop
   140005b8a:	90                   	nop
   140005b8b:	90                   	nop
   140005b8c:	90                   	nop
   140005b8d:	90                   	nop
   140005b8e:	90                   	nop
   140005b8f:	90                   	nop

0000000140005b90 <__CTOR_LIST__>:
   140005b90:	ff                   	(bad)
   140005b91:	ff                   	(bad)
   140005b92:	ff                   	(bad)
   140005b93:	ff                   	(bad)
   140005b94:	ff                   	(bad)
   140005b95:	ff                   	(bad)
   140005b96:	ff                   	(bad)
   140005b97:	ff                   	.byte 0xff

0000000140005b98 <.ctors.65535>:
   140005b98:	80 5b 00 40          	sbb    BYTE PTR [rbx+0x0],0x40
   140005b9c:	01 00                	add    DWORD PTR [rax],eax
	...

0000000140005ba8 <__DTOR_LIST__>:
   140005ba8:	ff                   	(bad)
   140005ba9:	ff                   	(bad)
   140005baa:	ff                   	(bad)
   140005bab:	ff                   	(bad)
   140005bac:	ff                   	(bad)
   140005bad:	ff                   	(bad)
   140005bae:	ff                   	(bad)
   140005baf:	ff 00                	inc    DWORD PTR [rax]
   140005bb1:	00 00                	add    BYTE PTR [rax],al
   140005bb3:	00 00                	add    BYTE PTR [rax],al
   140005bb5:	00 00                	add    BYTE PTR [rax],al
	...
