Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221539;
	b=PLR70NGoiTD205A3Lzw4dk9eAlkY38wvBHfISIlsYZghUa/V7lnIpvwsF2Wk0D6FY1GN
	 Q6TBWez+0sQ3wRQvCtAw/mof7HMuvG/SjZQXAOUN3nHPdW2Z7kUimfHVNSimdbE6chOzm
	 w7ETsfq9iDlsG+/gXLT06bm8kl5l3r2b80jPRQ9RLCLgOY/pZiiWmwkLVkLJO6DlH0QzD
	 21mCRxQWdffXWMRJnciaLSfmKAeCMgmVg7J0XW8ADMikrAGKzXx/axFeL/CJFdnyXbPnF
	 /4B1PnuZabOthbJnhWFbKQglsih5Op1bBKjBecuHdB1AoguAimrqP5r38+LI9JWhQSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221539;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AgyZBFnXHEfK8IpfwsQ8dx31DdvzsqrMftLQZ5Hizbg=;
	b=RB6Xfr9Y5YmtlzaG0kImoOJthOgbYvPzxE/rk/dCb4CBgH5xaiFCFUgCKBgqKtYNMx8n
	 kaT2ttfWmsav8kVnZ9YiQiXePilb6BCbO0LrcqZX8CBsBz9xjhq020kWavMDUGQj8ezo1
	 5e1Wd5U0tPdY4gJqypE6/70x2sfM6knVBBtzrjQ3M4Q4lazpU7b3WCqjD5htDSHe+B691
	 S8g7OXP9mG0T6OVPXpKBD/Ex3ZnAjeW7YbezkymaHN/k6luekT7HdftjV6zThp3kiVKdd
	 IAg8jttfVoXFzWIm0hZ0U6Dadvk7kqPoLrnTzeYe0uR/uYoo/L1hx8WlLqNO/IslMdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=fnhS+B75;
	arc=none smtp.remote-ip=109.224.244.28
Received: from mail-24428.protonmail.ch (mail-24428.protonmail.ch [109.224.244.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB85606A32C
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 04:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB85606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=fnhS+B75
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797221536; x=1797480736;
	bh=AgyZBFnXHEfK8IpfwsQ8dx31DdvzsqrMftLQZ5Hizbg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=fnhS+B75tPNyMCZMlFaIJkmT2DhB2q2RbYcUoBHoXT6cMNkFa76RLZlHz1gvBH2bi
	 mrI1QrMVLz0Dz/33PsWmuJCNV6LYMHOkzwUSbGV/CSJ0yhg7bbHk+yQB488+VS+BTM
	 II9QmvnRqzrwxXNNQMqN70LDP6pc26kfVfprvOTlHvw8q8+UY/BIODCGgksCEUzPpc
	 glF6R3IJL+mrcgGlwGrrb/HlyU88MsFo3YbCFnnrMXorp/rjBppNtgvsIX4TZyNRW3
	 gZ/5cWjw9uiSiWeboIR9isJMxDJtys01nLUtTJpBE9Z0S2zxy/4tSPnGypCn6d550y
	 TSRESZlk+U3jg==
Date: Mon, 14 Dec 2026 04:12:13 +0000
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
From: "matt.doerr" <matt.doerr@proton.me>
Cc: "regressions@lists.linux.dev" <regressions@lists.linux.dev>, "macro@orcam.me.uk" <macro@orcam.me.uk>
Subject: Regression due to e9e726107170
Message-ID: <fspGJefcb1lIGeuOswT1bKIsloYOL0r-wtq3O1oIGggfjtvuhW1J-9EYjkxRWmU12W-BgDRKYNTyGoTZNHpPu0DFb0GaCLuYmaVMaUFey6o=@proton.me>
Feedback-ID: 241567555:user:proton
X-Pm-Message-ID: cb818ac8e4a5ab313555c0d3f72193bc35b9bde0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello all,

I started having an issue with two of my Dell Optiplexs starting with one o=
f the recent stable kernel updates and finally had some time to dig into it=
 and report it.

* Dell Optiplex 790, Intel i5-2400, 4GB RAM
* Dell Optiplex 390, Intel i3-2100, 2GB RAM

I can confirm that linux-image-6.12.95+deb13-amd64 works just fine, while l=
inux-image-6.12.96+deb13-amd64 through at least linux-image-6.12.121+deb13-=
amd64 fail to boot.

After grub, it begins loading the kernel, and before anything gets printed =
to the screen it locks up (no screen, no keyboard, nothing). I went through=
 the process of bisecting the kernel changes between v6.12.95 and v6.12.96 =
using Debian's kernel config.

The issue starts with this patch: e9e726107170

Specifically, this change in control-flow (L110-111 on v6.12.96):

```
+ pcie_capability_read_dword(dev, PCI_EXP_LNKCAP, &lnkcap);
+ if ((lnkctl2 & PCI_EXP_LNKCTL2_TLS) =3D=3D PCI_EXP_LNKCTL2_TLS_2_5GT &&
+    (lnkcap & PCI_EXP_LNKCAP_SLS) !=3D PCI_EXP_LNKCAP_SLS_2_5GB) {
```

and this call within that if-block (L115 on v6.12.96):

```
                pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, lnkctl2);
```

I had used print-debugging to narrow things down a bit. With the old functi=
on, one of the PCI devices in this machine would pass over the first if-blo=
ck at the top of the function, and fall-through to the final ret. With the =
`e9e726107170` patch, the device enters the revised if-block copied above a=
nd fails on the `pcie_capability_write_word()` call.

I can confirm commenting out the `pcie_capability_write_word()` call does f=
ix the issue, as I am currently typing most of this email from a patched v6=
.12.96 on one of the affected machines. I tested v6.12.121 with the same `p=
cie_capability_write_word()` call commented out, however it fails to boot. =
I have not looked yet to see what else changed in this area of the codebase=
 in versions >6.12.96.

The device, if I interpret my dmesg/ lspci correctly, is:

```
00:1c.2 PCI bridge: Intel Corporation 6 Series/C200 Series Chipset Family P=
CI Express Root Port 3 (rev b4) (prog-if 00 [Normal decode])
        Subsystem: Dell Device 04ad
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
 Stepping- SERR- FastB2B- DisINTx-
        Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=3Dfast >TAbort- <T=
Abort- <MAbort- >SERR- <PERR- INTx-
        Latency: 0, Cache Line Size: 64 bytes
        Interrupt: pin C routed to IRQ 18
        Bus: primary=3D00, secondary=3D02, subordinate=3D02, sec-latency=3D=
0
        I/O behind bridge: 2000-2fff [size=3D4K] [16-bit]
        Memory behind bridge: e1000000-e19fffff [size=3D10M] [32-bit]
        Prefetchable memory behind bridge: e0000000-e09fffff [size=3D10M] [=
32-bit]
        Secondary status: 66MHz- FastB2B- ParErr- DEVSEL=3Dfast >TAbort- <T=
Abort- <MAbort- <SERR- <PERR-
        BridgeCtl: Parity- SERR+ NoISA- VGA- VGA16- MAbort- >Reset- FastB2B=
-
                PriDiscTmr- SecDiscTmr- DiscTmrStat- DiscTmrSERREn-
        Capabilities: [40] Express (v2) Root Port (Slot+), IntMsgNum 0
                DevCap: MaxPayload 128 bytes, PhantFunc 0
                        ExtTag- RBE+ TEE-IO-
                DevCtl: CorrErr- NonFatalErr- FatalErr- UnsupReq-
                        RlxdOrd- ExtTag- PhantFunc- AuxPwr- NoSnoop-
                        MaxPayload 128 bytes, MaxReadReq 128 bytes
                DevSta: CorrErr- NonFatalErr- FatalErr- UnsupReq- AuxPwr+ T=
ransPend-
                LnkCap: Port #3, Speed 5GT/s, Width x1, ASPM L0s L1, Exit L=
atency L0s <512ns, L1 <4us
                        ClockPM- Surprise- LLActRep+ BwNot- ASPMOptComp-
                LnkCtl: ASPM L0s Enabled; RCB 64 bytes, LnkDisable- CommClk=
+
                        ExtSynch- ClockPM- AutWidDis- BWInt- AutBWInt-
                LnkSta: Speed 2.5GT/s, Width x1
                        TrErr- Train- SlotClk+ DLActive+ BWMgmt+ ABWMgmt-
                SltCap: AttnBtn- PwrCtrl- MRL- AttnInd- PwrInd- HotPlug+ Su=
rprise+
                        Slot #2, PowerLimit 10W; Interlock- NoCompl+
                SltCtl: Enable: AttnBtn- PwrFlt- MRL- PresDet+ CmdCplt- HPI=
rq- LinkChg-
                        Control: AttnInd Unknown, PwrInd Unknown, Power- In=
terlock-
                SltSta: Status: AttnBtn- PowerFlt- MRL- CmdCplt- PresDet+ I=
nterlock-
                        Changed: MRL- PresDet- LinkState-
                RootCap: CRSVisible-
                RootCtl: ErrCorrectable- ErrNon-Fatal- ErrFatal- PMEIntEna-=
 CRSVisible-
                RootSta: PME ReqID 0000, PMEStatus- PMEPending-
                DevCap2: Completion Timeout: Range BC, TimeoutDis+ NROPrPrP=
- LTR-
                         10BitTagComp- 10BitTagReq- OBFF Not Supported, Ext=
Fmt- EETLPPrefix-
                         EmergencyPowerReduction Not Supported, EmergencyPo=
werReductionInit-
                         FRS- LN System CLS Not Supported, TPHComp- ExtTPHC=
omp- ARIFwd-
                         AtomicOpsCap: Routing- 32bit- 64bit- 128bitCAS-
                DevCtl2: Completion Timeout: 50us to 50ms, TimeoutDis- ARIF=
wd-
                         AtomicOpsCtl: ReqEn- EgressBlck-
                         IDOReq- IDOCompl- LTR- EmergencyPowerReductionReq-
                         10BitTagReq- OBFF Disabled, EETLPPrefixBlk-
                LnkCtl2: Target Link Speed: 2.5GT/s, EnterCompliance- Speed=
Dis-
                         Transmit Margin: Normal Operating Range, EnterModi=
fiedCompliance- ComplianceSOS-
                         Compliance Preset/De-emphasis: -6dB de-emphasis, 0=
dB preshoot
                LnkSta2: Current De-emphasis Level: -3.5dB, EqualizationCom=
plete- EqualizationPhase1-
                         EqualizationPhase2- EqualizationPhase3- LinkEquali=
zationRequest-
                         Retimer- 2Retimers- CrosslinkRes: unsupported
        Capabilities: [80] MSI: Enable- Count=3D1/1 Maskable- 64bit-
                Address: 00000000  Data: 0000
        Capabilities: [90] Subsystem: Dell Device 04ad
        Capabilities: [a0] Power Management version 2
                Flags: PMEClk- DSI- D1- D2- AuxCurrent=3D0mA PME(D0+,D1-,D2=
-,D3hot+,D3cold+)
                Status: D0 NoSoftRst- PME-Enable- DSel=3D0 DScale=3D0 PME-
        Kernel driver in use: pcieport
```

My other optiplex has the same device inside. I am not knowledgeable enough=
 of PCI nor this part of the kernel to attempt a proper patch. I can howeve=
r provide more information about the machine/ command output upon request a=
nd I can test fixes if someone is able to put one together.

Thanks, Matthew
