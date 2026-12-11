Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981313;
	b=ctQuvdDJFdvys1m5qP5miDFDj/nUUG1xk6ltaonG9evO859JVSw3SIX7Jxdr1eymH4b1
	 /BbIjU5Qyx94jXhd7Ewk6dnnM21n0h4avMAiDow8msAfq0wyP5Y9EqRYygS6vIOv0nENp
	 NQDeS7rGmnysf2nLyws2aZ73yylcuhgE3q6GvsmH5/kDnBSp6m479OuXFMp+BBnanQrm/
	 TEgYb4GkA24GN0QrDiQPA8YTQSVIBm6fSIlQbitd7MZ/4prTc8z8SAmSlZfi4F5QJlFZz
	 jQQmJCBt16+phw9VPOkNgmeRzCOrJ+TSfJD0kvGawDZNOr7vFqGxzzrD6fWMBAVag8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981313;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qH9HbK5KpMGkJJFCRGaRAqJawbiB7rVwTy9LSJ/Z9sE=;
	b=Z0AS2y/B119sJwDNl6AEtumnutyafhRfwnu8FjsauHB4ocCAwKnrXltQCnK/jZwvnBhk
	 Y/gqfV9JHoq4urt524n4k0GshljM/OLSrCL7JJukpxa9IZQov3Zy0W70SeXilYgbe/x0y
	 VwTgIOLA7vqeohpLVg05o/NblTMtl0eJ5Cx9hDUGMvGkTTSRZzDhKOZT7CdjhPR9HC8xK
	 S5T1WWxUNUvMsROekR4QP4bRwB0lQravXtVDlArco/zL+uUYtaxXjLxlF5oM9PrzE23jm
	 IKPZ4Nom9Ebjpb4XbyXBKYEgNBbJnNqhS1cxBrGLq62G3KB9ptX1cM/w6MeSatzImhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSrkxZNN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3B4606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSrkxZNN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EBBB1F00A04
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981313;
	bh=qH9HbK5KpMGkJJFCRGaRAqJawbiB7rVwTy9LSJ/Z9sE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mSrkxZNNxpJqa9Fe5mHbx2JieJFFo3AvFULZTqor7OgApOZe3DwazoNHyauHNi7rA
	 emJohFNCCB0q5CcGDBbOpJcqNm1XuARGI/myDA5n/LCAKMO7ipWst7EFsav2ZFLIoc
	 S9amYuZxplF5um3/E1UMogwBg3B847tT+iJhIS+dkgiE54xYIC3vpG2OdK/QHI60Tf
	 +8DwYmofbHW8vJtpOnmRUL+YeI+6lGmIvxxVJXgynmt8VQgWkAGRVUn2ooTSuAMa8O
	 bdQ7ZLlHxXXQQzBNDefhvOA37KJ/aLbeHvjUTZhvAws9eT++w0gRmJY1aJoccJoviQ
	 p1Z656QAU9vyw==
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so809756a12.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:28:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGZqgeeFc/bOkLkrtJsBXgseAHAxgqoNmunwiLsBQkyIZMAbPOTBqIB+/ad/CSLrd0aKb5CaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTFmcOVuX7BWb3X4q7TLFsuNMrXGhewDe3YBwtJNBZjpkL/Gzc
	HQLRoHJTTxRXj52kxCw0y5zI4ibNtNtSrjEFi2EdfxRdAMl4B/rj+Le7lt8/wAX8Ho8U3gQSVXs
	g/9ayV6aFm5jMe2kOHhwQ0F+F/V+oUwU=
X-Received: by 2002:a05:6402:13cb:b0:6bc:4863:5704 with SMTP id
 4fb4d7f45d1cf-6c16d360ec2mr1315974a12.31.1796981311761; Fri, 11 Dec 2026
 01:28:31 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203025641.2002830-1-chenhuacai@loongson.cn>
 <77279163261f17aff1ced93152c4ca5d68102c85.camel@xry111.site>
 <CAAhV-H6=h-7bi=t9AqOyVK0xbuOY66qXYazWiPqWLpnc-S_6Eg@mail.gmail.com>
 <cd076e4f-5bdf-98ee-3074-3c0f51d1dd64@loongson.cn> <091ad7fd9efa362f0983d69096212c6509b0e9f9.camel@xry111.site>
In-Reply-To: <091ad7fd9efa362f0983d69096212c6509b0e9f9.camel@xry111.site>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Fri, 11 Dec 2026 17:28:18 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7Ddf3dQUra33BPsckHEGvzbe-G4V9AMoZrSGMpXQOyQg@mail.gmail.com>
X-Gm-Features: Aa3M54q4DPRodeB83cwstB6l2-8ISvHY_iDsMb-SkbjzKQ76qUFj6J4aWW6gqGU
Message-ID: <CAAhV-H7Ddf3dQUra33BPsckHEGvzbe-G4V9AMoZrSGMpXQOyQg@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: Detect WriteCombine (WUC) instead of config
To: Xi Ruoyao <xry111@xry111.site>
Cc: zhangtianyang <zhangtianyang@loongson.cn>, Huacai Chen <chenhuacai@loongson.cn>, 
	loongarch@lists.linux.dev, Xuefeng Li <lixuefeng@loongson.cn>, 
	Guo Ren <guoren@kernel.org>, Xuerui Wang <kernel@xen0n.name>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Ruoyao,

On Sun, Dec 6, 2026 at 1:49=E2=80=AFPM Xi Ruoyao <xry111@xry111.site> wrote=
:
>
> On Fri, 2026-12-04 at 09:42 +0800, zhangtianyang wrote:
> > HI, Ruoyao
> >
> > =E5=9C=A8 2026/12/3 =E4=B8=8A=E5=8D=8811:09, Huacai Chen =E5=86=99=E9=
=81=93:
> > > On Thu, Dec 3, 2026 at 11:08=E2=80=AFAM Xi Ruoyao <xry111@xry111.site=
> wrote:
> > > > On Thu, 2026-12-03 at 10:56 +0800, Huacai Chen wrote:
> > > > > PCIe host controller from Loongson-3B6000/3C6000 and newer revisi=
ons
> > > > > of LS7A2000 supports WriteCombine (WUC) now.
> > > > We've accidentally enabled WriteCombine in AOSC OS kernel configura=
tion
> > > > and we still observed display artifacts with AMD GPUs and crashes w=
ith
> > > > Intel GPUs on 3B6000/3C6000.  I don't think this is real.
> > Thanks for the report. The symptoms you observed with WriteCombine enab=
led
> > are real =E2=80=94 but they are not evidence that WC is broken on Loong=
Arch. We have
> > root-caused this class of issues on 3C/D6000.
> >
> > x86 write-combining (PAT WC type) comes with architecturally documented
> > drain events (Intel SDM vol.3A =C2=A711.3.1): LOCK-prefixed instruction=
s, reads/
> > writes to uncached memory, interrupts, SFENCE/MFENCE =E2=80=94 all flus=
h the core's
> > WC buffers. Note that every atomic RMW on x86 is LOCK-prefixed (lock xa=
dd/
> > cmpxchg, or implicitly-locked xchg) =E2=80=94 there is no un-locked ato=
mic RMW on
> > x86 at all. So every mutex/atomic handoff in userspace incidentally dra=
ins
> > WC buffers, and the kernel doorbell MMIO write (a UC access) drains the
> > submitting core before ringing. Mesa therefore never needed explicit fe=
nces
> > except in tight same-function windows (e.g. the mfence in the amdgpu
> > user-queue submit path).
> >
> > LoongArch expresses WC via the page-table MAT field as WUC (weakly-orde=
red
> > uncached). Now, the hardware implements the fine-grained dbar
> > hints, so ordering-class barriers do what they say =E2=80=94 and nothin=
g more:
> >
> >    - C11 release/acquire compile to ordering-class "dbar 0x12/0x14";
> >    - atomic RMW lowers to amadd_db / LL=C2=B7SC with "dbar 0x700" (LL/S=
C
> >      same-address barrier);
> >    - none of these drain the WUC write-merge buffers;
> >    - completion-class barriers (like dbar 0, i.e. kernel mb(); or wmb()=
 =3D
> >      dbar 0x0a) guarantee the buffered writes are pushed out.
> >
> > For the issue you observed, the cause is that CPU writes to WC-mapped
> > VRAM/GTT (command buffers, shader code, batch buffers) may still be sit=
ting
> > in the core's WUC merge buffer when the GPU is signalled =E2=80=94 eith=
er by a
> > doorbell/userq ring, or by another CPU whose release/acquire handoff do=
es
> > not drain the writer's buffer. The GPU then reads stale data: exactly t=
he
> > display corruption you saw on AMD, and the same structural failure appl=
ies
> > to the Intel driver stack. (Kernel-side LoongArch is mostly fine becaus=
e
> > device-facing wmb()/mb() are completion-class on LoongArch; the risk
> > concentrates in userspace UMDs.)
> >
> > We prepared Mesa patches that add a completion barrier ("dbar 0", guard=
ed
> > by DETECT_ARCH_LOONGARCH64) at every CPU=E2=86=92GPU-visibility boundar=
y.
> >
> > This kernel change is a forerunner and does not force WC on. The platfo=
rm
> > will carry one firmware bit indicating whether WC is supported/validate=
d on
> > that machine; actual enablement is deferred until the ecosystem
> > (userspace fixes
> > like the above, validation on 3B6000/3C6000) is mature; and it remains
> > user-tunable
> > =E2=80=94 LoongArch already supports the "writecombine=3D" kernel comma=
nd-line option
> > and CONFIG_ARCH_WRITECOMBINE, so distros and end users keep final say.
> >
> > So there is no forced behaviour change: default stays conservative, the
> > firmware bit only opens the door when the platform is ready, and anyone=
 can
> > override it locally.
> >
> > We believe WC is worth having on LoongArch =E2=80=94 the GPU performanc=
e gap
> > between cached-UC and WC mappings is significant =E2=80=94 and the righ=
t path is
> > to fix userspace, not to keep WC off forever. Other feedback and testin=
g
> > is very welcome.
>
> I agree but the general policy of kernel is not to break the userspace
> (even if the userspace only "happens to work").  IMO it's better to
> change the CONFIG_ARCH_WRITECOMBINE option to tri-state (off,on,auto)
> and explicit state "auto" can be only used if the userspace is fixed,
> and "on" can be used if the userspace is fixed and the hardware is new
> enough.
Three kconfig values with three cmdline values produce nine
combinations, I think this is too complex and unnecessary, so I remove
the kconfig options and keep the cmdline.

For "not break the userspace",  as far as I know, the IOCSR bit is
written by BIOS, it will keep as 0 for a very long time even if
userspace is fixed.

Huacai

>
> There's also a possible subtle issue even with the barriers fixed: in
> Mesa we have:
>
> #define p_atomic_cmpxchg(v, old, _new) \
>    __sync_val_compare_and_swap((v), (old), (_new))
>
> This will be compiled to LL-SC (unless -mamcas).  I hope Mesa does not
> use p_atomic_cmpxchg on device memory because our LL instruction has
> unpredictable result with WUC (anything other than CC per the manual).
>
>
> --
> Xi Ruoyao <xry111@xry111.site>
