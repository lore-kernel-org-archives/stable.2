Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499754;
	b=kuH6IDB+hTH3GDBF/zHVwJeehJ4lG9WGpN+WbwtKG8Fi4BGPfMmUCt6BDndWtF765kof
	 oIsM3ZCGo6h0IyFFeuHb25l2/ScEAXKMV8b9012H+b5DmaXnnfelH0oAS17FkJ0n/aJcs
	 vSmW1hfcmyMsVnInFZ8M7V7LgSCRsmuW//yl2g+JXA4WB6QjxnAwlNLCgXpijzYMdoRB3
	 vF0P9fYaLjQWnGVkv8sbjAWRpQvONi+cXYv7+SmNNbL80fM0kc692S/FGrHYIEikyjoVm
	 oASPksLjt3Lxe1rcoYfF6yvdOlZhEyr/TnDbtNIgLFN5OWHJ6auD18DUm+LMTr8WyCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499754;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=36g+aYqQB1YmkLXR+f3km5kvp/hJiRHgB3orYp55aY0=;
	b=jKRXtSVrntphzsxxKkWcgx+AIDjWJm2fWOXfENeKgXSsvXDMdRJHT9iAWme8R3yu9g6y
	 MX2xj2PUFROcfu79uHCThrdQg1EQYtgpn/mDsPxMCt8aB+dZiM4YVIqMWLZsl6tCkfp/C
	 RqF+s7j1cU7SCCj+tm6NNzuwSjH+LhWilmbV0kxOywSPgfLje8E3c3EwNMZoYfo36CA0y
	 HmDnzx0eJO0JxwzqvsHalBphFskR5aG0k5b5ZDKmaOSfM0dMwd1RfXkNmcf3X1NeKpPsB
	 LDtD2REWn7pjd0R50ypz5xMkYAGD89y/GTJUAnRHb2VYhUUpFJ88ypoH9lHEy7up4Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1dlGzQX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD786606A6B4
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1dlGzQX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A43B1F0156B
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499754;
	bh=36g+aYqQB1YmkLXR+f3km5kvp/hJiRHgB3orYp55aY0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=l1dlGzQXn+nq0YNgIBcQPFz87ZtcX5Mu/cTdvGt88NK5XN4cSnj0Ut00LXIRnoOBt
	 CwCykACoDnQZPCDUCvs+WoT7095OWdHPm6W2f5GB+8THTH572BgKhmvHt7B/B1oU/6
	 uw5YpoxwvnoMFxq/DiBBnI4vLZN0Lhz0k6Pb4d9Xx5PEATN7G9Zfv3AZVF9dAD4OGY
	 tyfaeqSE3C8a4CTp0djKHD3E9nEqz3X/jyAdItLmMLKlqM0twoQI1uQN8QBb1KCzGK
	 m5z2hj9whDZMAVQI1wAXBMW7Ee2h2JMnDdeRPxg5Y/lu+iGgkLAIqZzvTWFOC4Fz6W
	 pdgrjoyDKmdig==
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so746696a12.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:29:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGPj05b06BK7X1hxvsICBLkKp9+ZjCZv3xEozDXEHj2dP3fBmoLsYkEZGURlhx/aBwdRUz3EnM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3oVpxSyyS1JamMX5iyt4Gtq66wr64TR1bDgCQYsrxnv2gBWkg
	RpLQ1wfi/CND/HsKUOngbtM1EJbXbVHlqSGJJ2duZx4la4yMX+kw0tZeuRvQpTv1x/ymFYkFyzp
	avq+EAVMrgz/pbUw+6dC5mFf7YWDPtyQ=
X-Received: by 2002:a05:6402:2349:b0:6bb:2049:ca9b with SMTP id
 4fb4d7f45d1cf-6cb350a6fecmr711109a12.45.1797499752866; Thu, 17 Dec 2026
 01:29:12 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210153535.45227-1-dongtai.guo@linux.dev> <f0db4975-d368-9118-d284-f71141bee4bc@loongson.cn>
In-Reply-To: <f0db4975-d368-9118-d284-f71141bee4bc@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Thu, 17 Dec 2026 17:29:00 +0800
X-Gmail-Original-Message-ID: <CAAhV-H7-=BQwKYvg3Aubp-sq_8X2PzGcwooSWgyX7Ey0s1Nk9Q@mail.gmail.com>
X-Gm-Features: Aa3M54pBiUlbXoc7B_rCNVxBHFguadW16RvYwP0I7ltv7NHUMfnbkEFxSZE37P4
Message-ID: <CAAhV-H7-=BQwKYvg3Aubp-sq_8X2PzGcwooSWgyX7Ey0s1Nk9Q@mail.gmail.com>
Subject: Re: [PATCH] LoongArch: Fix PCALA64 relocations that cross a page in modules
To: Jinyang He <hejinyang@loongson.cn>
Cc: George Guo <dongtai.guo@linux.dev>, kernel@xen0n.name, xry111@xry111.site, 
	guodongtai@kylinos.cn, loongarch@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Applied, thanks.

Huacai

On Fri, Dec 11, 2026 at 10:44=E2=80=AFAM Jinyang He <hejinyang@loongson.cn>=
 wrote:
>
> Hi George,
>
> I was in the meetings where psABI 2.30 was settled, so I know this fix
> is correct.
>
> Reviewed-by: Jinyang He <hejinyang@loongson.cn>
>
> Thanks,
> Jinyang
>
>
> On 2026-12-10 23:35, George Guo wrote:
> > From: George Guo <guodongtai@kylinos.cn>
> >
> > The extreme code model builds an address with
> >
> >    pcalau12i  rd, %pc_hi20(sym)
> >    addi.d     rt, $zero, %pc_lo12(sym)
> >    lu32i.d    rt, %pc64_lo20(sym)
> >    lu52i.d    rt, rt, %pc64_hi12(sym)
> >
> > Modules use it for per-CPU variables.
> >
> > The psABI computes R_LARCH_PCALA64_LO20 and R_LARCH_PCALA64_HI12
> > relative to the page of the pcalau12i, as lld and BFD do, but
> > apply_r_larch_pcala() uses the page of the lu32i.d or lu52i.d itself.
> > When the sequence crosses a page boundary and the 32-bit offset to the
> > symbol wraps between the two pages, lu32i.d or lu52i.d gets upper bits
> > that are off by one, and the sequence silently addresses the wrong
> > memory.
> >
> > The psABI requires the four instructions to be adjacent, so the
> > pcalau12i is at PC - 8 for PCALA64_LO20 and PC - 12 for PCALA64_HI12.
> > Use its address for these two relocations.
> >
> > Fixes: 9bd1e38032fb ("LoongArch: Support PC-relative relocations in mod=
ules")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: George Guo <guodongtai@kylinos.cn>
> > ---
> > Tested on a LoongArch machine with the module below. Each case puts the
> > sequence at an offset in its own page, so that the page boundary falls
> > after the lu32i.d (4084), the addi.d (4088) or the pcalau12i (4092);
> > at 4076 nothing crosses. The lo20 and hi12 cases target their own page
> > plus an addend that makes the 32-bit page offset wrap, so an unfixed
> > loader always gets them wrong. The sym cases target jiffies in the
> > kernel image. The module fails to load if any case is wrong.
> >
> > Without this patch:
> >
> >    pcala64_lo20_4076  at page+4076: got ffff8000827a8100 expect ffff800=
0827a8100  PASS
> >    pcala64_lo20_4084  at page+4084: got ffff8000827aa100 expect ffff800=
0827aa100  PASS
> >    pcala64_lo20_4088  at page+4088: got ffff7fff827ac100 expect ffff800=
0827ac100  FAIL (loader not fixed?)
> >    pcala64_lo20_4092  at page+4092: got ffff7fff827ae100 expect ffff800=
0827ae100  FAIL (loader not fixed?)
> >    pcala64_hi12_4076  at page+4076: got 000f7fff827b0100 expect 000f7ff=
f827b0100  PASS
> >    pcala64_hi12_4084  at page+4084: got ffff7fff827b2100 expect 000f7ff=
f827b2100  FAIL (loader not fixed?)
> >    pcala64_hi12_4088  at page+4088: got 000f7ffe827b4100 expect 000f7ff=
f827b4100  FAIL (loader not fixed?)
> >    pcala64_hi12_4092  at page+4092: got 000f7ffe827b6100 expect 000f7ff=
f827b6100  FAIL (loader not fixed?)
> >    pcala64_sym_4076   at page+4076: got 90000000032e19c0 expect 9000000=
0032e19c0  PASS
> >    pcala64_sym_4084   at page+4084: got 90000000032e19c0 expect 9000000=
0032e19c0  PASS
> >    pcala64_sym_4088   at page+4088: got 90000000032e19c0 expect 9000000=
0032e19c0  PASS
> >    pcala64_sym_4092   at page+4092: got 90000000032e19c0 expect 9000000=
0032e19c0  PASS
> >    7/12 passed
> >
> > With this patch:
> >
> >    pcala64_lo20_4076  at page+4076: got ffff800082798100 expect ffff800=
082798100  PASS
> >    pcala64_lo20_4084  at page+4084: got ffff80008279a100 expect ffff800=
08279a100  PASS
> >    pcala64_lo20_4088  at page+4088: got ffff80008279c100 expect ffff800=
08279c100  PASS
> >    pcala64_lo20_4092  at page+4092: got ffff80008279e100 expect ffff800=
08279e100  PASS
> >    pcala64_hi12_4076  at page+4076: got 000f7fff827a0100 expect 000f7ff=
f827a0100  PASS
> >    pcala64_hi12_4084  at page+4084: got 000f7fff827a2100 expect 000f7ff=
f827a2100  PASS
> >    pcala64_hi12_4088  at page+4088: got 000f7fff827a4100 expect 000f7ff=
f827a4100  PASS
> >    pcala64_hi12_4092  at page+4092: got 000f7fff827a6100 expect 000f7ff=
f827a6100  PASS
> >    pcala64_sym_4076   at page+4076: got 90000000036e19c0 expect 9000000=
0036e19c0  PASS
> >    pcala64_sym_4084   at page+4084: got 90000000036e19c0 expect 9000000=
0036e19c0  PASS
> >    pcala64_sym_4088   at page+4088: got 90000000036e19c0 expect 9000000=
0036e19c0  PASS
> >    pcala64_sym_4092   at page+4092: got 90000000036e19c0 expect 9000000=
0036e19c0  PASS
> >    12/12 passed
> >
> > The test module:
> >
> > =3D=3D> Makefile <=3D=3D
> > # SPDX-License-Identifier: GPL-2.0
> > obj-m :=3D pcala64_test.o
> > pcala64_test-y :=3D pcala64_main.o pcala64_cases.o
> >
> > # Hand-placed sequences with nop padding, not real functions: keep objt=
ool out.
> > OBJECT_FILES_NON_STANDARD_pcala64_cases.o :=3D y
> >
> > KDIR ?=3D /lib/modules/$(shell uname -r)/build
> >
> > all:
> >       $(MAKE) -C $(KDIR) M=3D$(CURDIR) modules
> >
> > clean:
> >       $(MAKE) -C $(KDIR) M=3D$(CURDIR) clean
> >
> > =3D=3D> pcala64.h <=3D=3D
> > /* SPDX-License-Identifier: GPL-2.0 */
> > #ifndef PCALA64_H
> > #define PCALA64_H
> >
> > /*
> >   * Addends for the CASE_SELF targets, relative to the case's own page.
> >   * Both put the target page exactly 2 GiB (mod 4 GiB) from the pcalau1=
2i's
> >   * page, where the 32-bit page offset wraps.  A_LO20 makes the wrong a=
nchor
> >   * show in lu32i.d, A_HI12 in lu52i.d.  Shared by the .S and the .c fi=
le.
> >   */
> > #define A_LO20        0x0000000080000100
> > #define A_HI12        0x000fffff80000100
> >
> > #endif
> >
> > =3D=3D> pcala64_cases.S <=3D=3D
> > /* SPDX-License-Identifier: GPL-2.0 */
> > /*
> >   * Each case is one 4-instruction PC-relative sequence
> >   *
> >   *   pcalau12i  $t0, %pc_hi20(target)
> >   *   addi.d     $t1, $zero, %pc_lo12(target)
> >   *   lu32i.d    $t1, %pc64_lo20(target)
> >   *   lu52i.d    $t1, $t1, %pc64_hi12(target)
> >   *   add.d      $a0, $t0, $t1
> >   *
> >   * placed at a chosen offset in its own 4 KiB page, so that the page
> >   * boundary falls between chosen instructions:
> >   *
> >   *   pos 4076  nothing crosses
> >   *   pos 4084  only lu52i.d is on the next page   (HI12 crosses)
> >   *   pos 4088  lu32i.d and lu52i.d are            (LO20 + HI12 cross)
> >   *   pos 4092  everything after pcalau12i is      (LO20 + HI12 cross)
> >   *
> >   * The function returns the address the sequence computes.
> >   *
> >   * CASE_SELF targets <its own page> + addend.  The addend is picked so=
 the
> >   * page offset from the pcalau12i to the target is exactly -2 GiB in 3=
2 bits,
> >   * so a loader that takes PCALA64_LO20/HI12 from the wrong page gets t=
hem
> >   * wrong every time, wherever the module lands.  The target is never
> >   * dereferenced, only computed.
> >   *
> >   * CASE_SYM targets a real kernel symbol (module -> DMW, the livepatch=
 case).
> >   */
> > #include "pcala64.h"
> >
> >       .section .text.pcala64_cases, "ax"
> >       .balign 4096
> >
> > .macro PCALA64_SEQ target
> >       pcalau12i       $t0, %pc_hi20(\target)
> >       addi.d          $t1, $zero, %pc_lo12(\target)
> >       lu32i.d         $t1, %pc64_lo20(\target)
> >       lu52i.d         $t1, $t1, %pc64_hi12(\target)
> >       add.d           $a0, $t0, $t1
> >       jr              $ra
> > .endm
> >
> > .macro PAD_TO pos
> >       .rept (\pos) / 4
> >       nop
> >       .endr
> > .endm
> >
> > .macro CASE_SELF name, pos, addend
> >       .balign 4096
> >       .globl \name\()_page
> > \name\()_page:
> >       PAD_TO \pos
> >       .globl \name
> > \name:
> >       PCALA64_SEQ "\name\()_page + \addend"
> >       .balign 4096
> > .endm
> >
> > .macro CASE_SYM name, pos, sym
> >       .balign 4096
> >       .globl \name\()_page
> > \name\()_page:
> >       PAD_TO \pos
> >       .globl \name
> > \name:
> >       PCALA64_SEQ \sym
> >       .balign 4096
> > .endm
> >
> >       CASE_SELF pcala64_lo20_4076, 4076, A_LO20
> >       CASE_SELF pcala64_lo20_4084, 4084, A_LO20
> >       CASE_SELF pcala64_lo20_4088, 4088, A_LO20
> >       CASE_SELF pcala64_lo20_4092, 4092, A_LO20
> >
> >       CASE_SELF pcala64_hi12_4076, 4076, A_HI12
> >       CASE_SELF pcala64_hi12_4084, 4084, A_HI12
> >       CASE_SELF pcala64_hi12_4088, 4088, A_HI12
> >       CASE_SELF pcala64_hi12_4092, 4092, A_HI12
> >
> >       CASE_SYM  pcala64_sym_4076, 4076, jiffies
> >       CASE_SYM  pcala64_sym_4084, 4084, jiffies
> >       CASE_SYM  pcala64_sym_4088, 4088, jiffies
> >       CASE_SYM  pcala64_sym_4092, 4092, jiffies
> >
> > =3D=3D> pcala64_main.c <=3D=3D
> > // SPDX-License-Identifier: GPL-2.0
> > /*
> >   * Check the LoongArch module loader's handling of R_LARCH_PCALA64_LO2=
0 and
> >   * R_LARCH_PCALA64_HI12 when the 4-instruction sequence crosses a page=
.
> >   * The sequences are in pcala64_cases.S.
> >   *
> >   * Loading fails with -EINVAL if any case computes the wrong address, =
so
> >   *
> >   *   insmod pcala64_test.ko && rmmod pcala64_test
> >   *
> >   * succeeds only on a fixed kernel.  dmesg has a line per case.
> >   */
> > #include <linux/jiffies.h>
> > #include <linux/kernel.h>
> > #include <linux/module.h>
> > #include "pcala64.h"
> >
> > #define CASE(name)                                                    \
> >       extern unsigned long name(void);                                \
> >       extern char name##_page[]
> >
> > CASE(pcala64_lo20_4076); CASE(pcala64_lo20_4084);
> > CASE(pcala64_lo20_4088); CASE(pcala64_lo20_4092);
> > CASE(pcala64_hi12_4076); CASE(pcala64_hi12_4084);
> > CASE(pcala64_hi12_4088); CASE(pcala64_hi12_4092);
> > CASE(pcala64_sym_4076);  CASE(pcala64_sym_4084);
> > CASE(pcala64_sym_4088);  CASE(pcala64_sym_4092);
> >
> > struct pcala64_case {
> >       const char *name;
> >       unsigned long (*fn)(void);
> >       unsigned long expect;
> >       bool fails_unfixed;     /* expected to fail without the loader fi=
x */
> > };
> >
> > #define SELF(name, addend, bad)                                        =
       \
> >       { #name, name, (unsigned long)name##_page + (addend), bad }
> > #define SYM(name)                                                     \
> >       { #name, name, (unsigned long)&jiffies, false }
> >
> > static int __init pcala64_test_init(void)
> > {
> >       const struct pcala64_case cases[] =3D {
> >               SELF(pcala64_lo20_4076, A_LO20, false),
> >               SELF(pcala64_lo20_4084, A_LO20, false),
> >               SELF(pcala64_lo20_4088, A_LO20, true),
> >               SELF(pcala64_lo20_4092, A_LO20, true),
> >               SELF(pcala64_hi12_4076, A_HI12, false),
> >               SELF(pcala64_hi12_4084, A_HI12, true),
> >               SELF(pcala64_hi12_4088, A_HI12, true),
> >               SELF(pcala64_hi12_4092, A_HI12, true),
> >               SYM(pcala64_sym_4076),
> >               SYM(pcala64_sym_4084),
> >               SYM(pcala64_sym_4088),
> >               SYM(pcala64_sym_4092),
> >       };
> >       int i, failed =3D 0;
> >
> >       for (i =3D 0; i < ARRAY_SIZE(cases); i++) {
> >               const struct pcala64_case *c =3D &cases[i];
> >               unsigned long got =3D c->fn();
> >               bool ok =3D got =3D=3D c->expect;
> >
> >               pr_info("%-18s at page+%4lu: got %016lx expect %016lx  %s=
%s\n",
> >                       c->name, (unsigned long)c->fn & 0xfff, got, c->ex=
pect,
> >                       ok ? "PASS" : "FAIL",
> >                       !ok && c->fails_unfixed ? " (loader not fixed?)" =
: "");
> >               if (!ok)
> >                       failed++;
> >       }
> >
> >       pr_info("%d/%zu passed\n", (int)ARRAY_SIZE(cases) - failed,
> >               ARRAY_SIZE(cases));
> >
> >       return failed ? -EINVAL : 0;
> > }
> >
> > static void __exit pcala64_test_exit(void)
> > {
> > }
> >
> > module_init(pcala64_test_init);
> > module_exit(pcala64_test_exit);
> > MODULE_DESCRIPTION("LoongArch PCALA64 module relocation test");
> > MODULE_LICENSE("GPL");
> >
> >   arch/loongarch/kernel/module.c | 31 +++++++++++++++++++++++++++----
> >   1 file changed, 27 insertions(+), 4 deletions(-)
> >
> > diff --git a/arch/loongarch/kernel/module.c b/arch/loongarch/kernel/mod=
ule.c
> > index 7d4d571ee55e..e2fad6611e0a 100644
> > --- a/arch/loongarch/kernel/module.c
> > +++ b/arch/loongarch/kernel/module.c
> > @@ -356,12 +356,35 @@ static int apply_r_larch_pcala(struct module *mod=
, u32 *location, Elf_Addr v,
> >                       long *rela_stack, size_t *rela_stack_top, unsigne=
d int type)
> >   {
> >       union loongarch_instruction *insn =3D (union loongarch_instructio=
n *)location;
> > +     Elf_Addr pc =3D (Elf_Addr)location;
> > +     s32 offset_hi20;
> > +#ifdef CONFIG_64BIT
> > +     Elf_Addr anchor;
> > +     ptrdiff_t offset_rem;
> > +
> > +     /*
> > +      * In the 64-bit sequence
> > +      *
> > +      *      pcalau12i  rd, %pc_hi20(sym)
> > +      *      addi.d     rt, $zero, %pc_lo12(sym)
> > +      *      lu32i.d    rt, %pc64_lo20(sym)
> > +      *      lu52i.d    rt, rt, %pc64_hi12(sym)
> > +      *
> > +      * the upper bits are relative to the page of the pcalau12i, not =
of
> > +      * lu32i.d or lu52i.d (psABI v2.30).  The sequence may cross a pa=
ge
> > +      * boundary, so compute them from the pcalau12i.
> > +      */
> > +     if (type =3D=3D R_LARCH_PCALA64_LO20)
> > +             pc -=3D 8;
> > +     else if (type =3D=3D R_LARCH_PCALA64_HI12)
> > +             pc -=3D 12;
> > +#endif
> > +
> >       /* Use s32 for a sign-extension deliberately. */
> > -     s32 offset_hi20 =3D (void *)((v + 0x800) & ~0xfff) -
> > -                       (void *)((Elf_Addr)location & ~0xfff);
> > +     offset_hi20 =3D (void *)((v + 0x800) & ~0xfff) - (void *)(pc & ~0=
xfff);
> >   #ifdef CONFIG_64BIT
> > -     Elf_Addr anchor =3D (((Elf_Addr)location) & ~0xfff) + offset_hi20=
;
> > -     ptrdiff_t offset_rem =3D (void *)v - (void *)anchor;
> > +     anchor =3D (pc & ~0xfff) + offset_hi20;
> > +     offset_rem =3D (void *)v - (void *)anchor;
> >   #endif
> >
> >       switch (type) {
> >
> > base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
>
