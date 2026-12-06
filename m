Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=89.208.246.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796536145;
	b=S+5vUjjQ5dbpXrS2r5IEaAqaiyJCIZh9P05ETbDWDY/BF45aZatgfcAH5gn1D7Q9ZF8Y
	 FdTtOqG1Ty1ej/Bbsy7ry/xlMK+8FqNecXTcadOpe8PKH/BSqRCn2zIMAcsV6oBGqbKLe
	 7bMblAFsC+ag+aXlG6JYN27QG5aiKgUu2SmEoym0Gx5kUFpi9kNukp6D3tYSKHp1usumD
	 Mb2F3JfgCgBKTjREv2HQqCzzKefDgHw4wT47nxqr+/7QPW4V/nHQpEL2aLCn4X9Righ6x
	 a/YI0WOpdeX23TkVphQyrD490DPd2lcEJ6yK4bd49bt8fpeFuUkcPtQfxuE6MhwiN/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536145;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=zje15FHeQBXtalAHRXyo4wJIGmBbrcdgZwIY1d0dHas=;
	b=I7IKy9EuJCqJ/u3KasmYstQNQ2rInDx21iq5UKE3ka44tJ19+M3jZiAAfgBpXUoGrVD/
	 eWF0tjmZZTx1E2DPYiKtp68343ZLI6xPWptrTsrkFmwUbQfdnCFzFwLRa1cm+JSFSxmYd
	 SmhZ1JN6ghnxaXFrvbBmHnOEwc4CX/iH9tK0aD5hfnFSQFTFApZS/81PrRd0KUISQYnvX
	 phWvnMeiWcyIBYHBRroIEdKLBeVlR0wsMvsviqlazKphyz87x0yUthxA8tdNQeVv+ElpP
	 iNJq9uaqnGnROV6HggbkjO9i67g9V/kHwS7MMAAdPydpB3jD1nH7Zj9gdroyuMsuhLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xry111.site;
	spf=pass smtp.mailfrom=xry111.site;
	dkim=pass header.d=xry111.site header.i=@xry111.site header.a=rsa-sha256 header.s=default header.b=AThTTVY6;
	arc=none smtp.remote-ip=89.208.246.23
Received: from xry111.site (xry111.site [89.208.246.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110FB606A31F;
	Sun,  6 Dec 2026 05:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=xry111.site
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xry111.site
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xry111.site header.i=@xry111.site header.a=rsa-sha256 header.s=default header.b=AThTTVY6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=xry111.site;
	s=default; t=1796536138;
	bh=zje15FHeQBXtalAHRXyo4wJIGmBbrcdgZwIY1d0dHas=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:From;
	b=AThTTVY6Ti2QmuPlNjh66LvV0OAJH5o399nIhEq+MfSfLh4GQmIYQWEz2o3Zxyxoq
	 w2xmveWYsy6Ph7qcG0T23qklkkNfJkjDIC8y3x+ltGxDc62+3JDpIqRs5ltZfM8BHl
	 UoUaTl0kwFkgo/jPyn+5A2aTDinCFLiTcV7e1DHA=
Received: from [IPv6:2408:824e:f07:fc0:1509:e891:d4ba:c559] (unknown [IPv6:2408:824e:f07:fc0:1509:e891:d4ba:c559])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (secp384r1) server-digest SHA384)
	(Client did not present a certificate)
	(Authenticated sender: xry111@xry111.site)
	by xry111.site (Postfix) with ESMTPSA id 51C5065EC4;
	Sun,  6 Dec 2026 00:48:52 -0500 (EST)
Message-ID: <091ad7fd9efa362f0983d69096212c6509b0e9f9.camel@xry111.site>
Subject: Re: [PATCH] LoongArch: Detect WriteCombine (WUC) instead of config
From: Xi Ruoyao <xry111@xry111.site>
To: zhangtianyang <zhangtianyang@loongson.cn>, Huacai Chen
	 <chenhuacai@kernel.org>
Cc: Huacai Chen <chenhuacai@loongson.cn>, loongarch@lists.linux.dev, Xuefeng
 Li	 <lixuefeng@loongson.cn>, Guo Ren <guoren@kernel.org>, Xuerui Wang	
 <kernel@xen0n.name>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Sun, 06 Dec 2026 13:48:41 +0800
In-Reply-To: <cd076e4f-5bdf-98ee-3074-3c0f51d1dd64@loongson.cn>
References: <20261203025641.2002830-1-chenhuacai@loongson.cn>
	 <77279163261f17aff1ced93152c4ca5d68102c85.camel@xry111.site>
	 <CAAhV-H6=h-7bi=t9AqOyVK0xbuOY66qXYazWiPqWLpnc-S_6Eg@mail.gmail.com>
	 <cd076e4f-5bdf-98ee-3074-3c0f51d1dd64@loongson.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-04 at 09:42 +0800, zhangtianyang wrote:
> HI, Ruoyao
>=20
> =E5=9C=A8 2026/12/3 =E4=B8=8A=E5=8D=8811:09, Huacai Chen =E5=86=99=E9=81=
=93:
> > On Thu, Dec 3, 2026 at 11:08=E2=80=AFAM Xi Ruoyao <xry111@xry111.site> =
wrote:
> > > On Thu, 2026-12-03 at 10:56 +0800, Huacai Chen wrote:
> > > > PCIe host controller from Loongson-3B6000/3C6000 and newer revision=
s
> > > > of LS7A2000 supports WriteCombine (WUC) now.
> > > We've accidentally enabled WriteCombine in AOSC OS kernel configurati=
on
> > > and we still observed display artifacts with AMD GPUs and crashes wit=
h
> > > Intel GPUs on 3B6000/3C6000.=C2=A0 I don't think this is real.
> Thanks for the report. The symptoms you observed with WriteCombine enable=
d
> are real =E2=80=94 but they are not evidence that WC is broken on LoongAr=
ch. We have
> root-caused this class of issues on 3C/D6000.
>=20
> x86 write-combining (PAT WC type) comes with architecturally documented
> drain events (Intel SDM vol.3A =C2=A711.3.1): LOCK-prefixed instructions,=
 reads/
> writes to uncached memory, interrupts, SFENCE/MFENCE =E2=80=94 all flush =
the core's
> WC buffers. Note that every atomic RMW on x86 is LOCK-prefixed (lock xadd=
/
> cmpxchg, or implicitly-locked xchg) =E2=80=94 there is no un-locked atomi=
c RMW on
> x86 at all. So every mutex/atomic handoff in userspace incidentally drain=
s
> WC buffers, and the kernel doorbell MMIO write (a UC access) drains the
> submitting core before ringing. Mesa therefore never needed explicit fenc=
es
> except in tight same-function windows (e.g. the mfence in the amdgpu
> user-queue submit path).
>=20
> LoongArch expresses WC via the page-table MAT field as WUC (weakly-ordere=
d
> uncached). Now, the hardware implements the fine-grained dbar
> hints, so ordering-class barriers do what they say =E2=80=94 and nothing =
more:
>=20
> =C2=A0=C2=A0 - C11 release/acquire compile to ordering-class "dbar 0x12/0=
x14";
> =C2=A0=C2=A0 - atomic RMW lowers to amadd_db / LL=C2=B7SC with "dbar 0x70=
0" (LL/SC
> =C2=A0=C2=A0=C2=A0=C2=A0 same-address barrier);
> =C2=A0=C2=A0 - none of these drain the WUC write-merge buffers;
> =C2=A0=C2=A0 - completion-class barriers (like dbar 0, i.e. kernel mb(); =
or wmb() =3D
> =C2=A0=C2=A0=C2=A0=C2=A0 dbar 0x0a) guarantee the buffered writes are pus=
hed out.
>=20
> For the issue you observed, the cause is that CPU writes to WC-mapped
> VRAM/GTT (command buffers, shader code, batch buffers) may still be sitti=
ng
> in the core's WUC merge buffer when the GPU is signalled =E2=80=94 either=
 by a
> doorbell/userq ring, or by another CPU whose release/acquire handoff does
> not drain the writer's buffer. The GPU then reads stale data: exactly the
> display corruption you saw on AMD, and the same structural failure applie=
s
> to the Intel driver stack. (Kernel-side LoongArch is mostly fine because
> device-facing wmb()/mb() are completion-class on LoongArch; the risk
> concentrates in userspace UMDs.)
>=20
> We prepared Mesa patches that add a completion barrier ("dbar 0", guarded
> by DETECT_ARCH_LOONGARCH64) at every CPU=E2=86=92GPU-visibility boundary.
>=20
> This kernel change is a forerunner and does not force WC on. The platform
> will carry one firmware bit indicating whether WC is supported/validated =
on
> that machine; actual enablement is deferred until the ecosystem=20
> (userspace fixes
> like the above, validation on 3B6000/3C6000) is mature; and it remains
> user-tunable
> =E2=80=94 LoongArch already supports the "writecombine=3D" kernel command=
-line option
> and CONFIG_ARCH_WRITECOMBINE, so distros and end users keep final say.
>=20
> So there is no forced behaviour change: default stays conservative, the
> firmware bit only opens the door when the platform is ready, and anyone c=
an
> override it locally.
>=20
> We believe WC is worth having on LoongArch =E2=80=94 the GPU performance =
gap
> between cached-UC and WC mappings is significant =E2=80=94 and the right =
path is
> to fix userspace, not to keep WC off forever. Other feedback and testing
> is very welcome.

I agree but the general policy of kernel is not to break the userspace
(even if the userspace only "happens to work").  IMO it's better to
change the CONFIG_ARCH_WRITECOMBINE option to tri-state (off,on,auto)
and explicit state "auto" can be only used if the userspace is fixed,
and "on" can be used if the userspace is fixed and the hardware is new
enough.

There's also a possible subtle issue even with the barriers fixed: in
Mesa we have:

#define p_atomic_cmpxchg(v, old, _new) \
   __sync_val_compare_and_swap((v), (old), (_new))

This will be compiled to LL-SC (unless -mamcas).  I hope Mesa does not
use p_atomic_cmpxchg on device memory because our LL instruction has
unpredictable result with WUC (anything other than CC per the manual).


--=20
Xi Ruoyao <xry111@xry111.site>
