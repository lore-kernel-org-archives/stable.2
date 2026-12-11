Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957073;
	b=Mf8Wll5EXoyTr+92Qq5lyJQdxtV/TIZKJUSOODjyUCvQ3qywpqclZ60/eDaTw0RqAF9y
	 XfS7INhk2PdgXXWNBhCfE6D/sfH3actgkf2oSrLH0CG4H9g8P6HqUFt/U6eD6L0NX4Bb5
	 oxDJvdRdUFI/yfBevvTfwDbDT6Qjno7ItZVAic5oDJV0iS4iUyfV5VQKU1BxYFhxdksxG
	 BZAM49C+wbbwzq4kTuiDDiaoYWhHwhZJiJI8Kwdsd2BtGP/VS/v8xUCQtdDr6Hz9LiuKN
	 o6dg2D3E35pH1p1V3ZHmvNHqY+FV49wz4C/9iq1H3kMVj9MToGHEg+U7fMaUC3BZgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957073;
	h=DMARC-Filter:Received:Received:Subject:To:Cc:References:From:
	 Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:Content-Language:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=R9me5p156fdMEAIzkBEOfslwwZV05nGUjEHYXUbp2Hk=;
	b=cTbbFtroscUsdXvL7Zw0c7M9w/ls9QehKcU6+q+DL7OF9I1nn/L8EXZxHs1aICtUDPTw
	 ESZCRWMNl3DQIUXxKWcCa2raQKBUBf3iUP/qOoL2KfzzS3cNJyOAN/oX1NDwcIiKZeenN
	 jhrlggQM/KrpdYSa1cZwJRDRt+ilMgkpf9VlvWaT7XMqvrTVJs8QkiqJQNhcKftwdPvN+
	 agVFSx2f2HQLd76qHa61IEOlTiwXvJxjwt8R2HINgqocfd8/qTq8RVxsB8HM3kdDWEGo3
	 l5DmajEuvpUvI1KobQuF4D7J6t9CO2g2fs0lSlwDiU64B1m/BBcFVlJp0NljYB+SJYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB956606A31D;
	Fri, 11 Dec 2026 02:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB956606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [111.9.175.10])
	by gateway (Coremail) with SMTP id _____8CxfdKHYxtrSpYnAA--.4066S3;
	Fri, 11 Dec 2026 10:44:23 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.9.175.10])
	by front1 (Coremail) with SMTP id qMiowJAx3c55YxtrNcI7AA--.50975S2;
	Fri, 11 Dec 2026 10:44:17 +0800 (CST)
Subject: Re: [PATCH] LoongArch: Fix PCALA64 relocations that cross a page in
 modules
To: George Guo <dongtai.guo@linux.dev>
Cc: chenhuacai@kernel.org, kernel@xen0n.name, xry111@xry111.site,
 guodongtai@kylinos.cn, loongarch@lists.linux.dev,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261210153535.45227-1-dongtai.guo@linux.dev>
From: Jinyang He <hejinyang@loongson.cn>
Message-ID: <f0db4975-d368-9118-d284-f71141bee4bc@loongson.cn>
Date: Fri, 11 Dec 2026 10:44:09 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261210153535.45227-1-dongtai.guo@linux.dev>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-CM-TRANSID:qMiowJAx3c55YxtrNcI7AA--.50975S2
X-CM-SenderInfo: pkhmx0p1dqwqxorr0wxvrqhubq/
X-Coremail-Antispam: 1Uk129KBj93XoW3KFWUZw1UCF4rCF4xZFW5Jwc_yoWktrWkpr
	y5GryYganYgry3Jr1xCryq9FyrGr4vka4xXr1fZaykG3Z0v3srGF43GFy3Ga12qr4YqF9r
	CF47Jw1IkrWqvabCm3ZEXasCq-sJn29KB7ZKAUJUUUU7529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUBjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2kKe7AKxVWUXVWUAwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYI
	kI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWU
	twAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMx
	k0xIA0c2IEe2xFo4CEbIxvr21l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_
	Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67
	AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8I
	cVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI
	8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v2
	6r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jeQ6JUUUUU=

Hi George,

I was in the meetings where psABI 2.30 was settled, so I know this fix 
is correct.

Reviewed-by: Jinyang He <hejinyang@loongson.cn>

Thanks,
Jinyang


On 2026-12-10 23:35, George Guo wrote:
> From: George Guo <guodongtai@kylinos.cn>
>
> The extreme code model builds an address with
>
>    pcalau12i  rd, %pc_hi20(sym)
>    addi.d     rt, $zero, %pc_lo12(sym)
>    lu32i.d    rt, %pc64_lo20(sym)
>    lu52i.d    rt, rt, %pc64_hi12(sym)
>
> Modules use it for per-CPU variables.
>
> The psABI computes R_LARCH_PCALA64_LO20 and R_LARCH_PCALA64_HI12
> relative to the page of the pcalau12i, as lld and BFD do, but
> apply_r_larch_pcala() uses the page of the lu32i.d or lu52i.d itself.
> When the sequence crosses a page boundary and the 32-bit offset to the
> symbol wraps between the two pages, lu32i.d or lu52i.d gets upper bits
> that are off by one, and the sequence silently addresses the wrong
> memory.
>
> The psABI requires the four instructions to be adjacent, so the
> pcalau12i is at PC - 8 for PCALA64_LO20 and PC - 12 for PCALA64_HI12.
> Use its address for these two relocations.
>
> Fixes: 9bd1e38032fb ("LoongArch: Support PC-relative relocations in modules")
> Cc: stable@vger.kernel.org
> Signed-off-by: George Guo <guodongtai@kylinos.cn>
> ---
> Tested on a LoongArch machine with the module below. Each case puts the
> sequence at an offset in its own page, so that the page boundary falls
> after the lu32i.d (4084), the addi.d (4088) or the pcalau12i (4092);
> at 4076 nothing crosses. The lo20 and hi12 cases target their own page
> plus an addend that makes the 32-bit page offset wrap, so an unfixed
> loader always gets them wrong. The sym cases target jiffies in the
> kernel image. The module fails to load if any case is wrong.
>
> Without this patch:
>
>    pcala64_lo20_4076  at page+4076: got ffff8000827a8100 expect ffff8000827a8100  PASS
>    pcala64_lo20_4084  at page+4084: got ffff8000827aa100 expect ffff8000827aa100  PASS
>    pcala64_lo20_4088  at page+4088: got ffff7fff827ac100 expect ffff8000827ac100  FAIL (loader not fixed?)
>    pcala64_lo20_4092  at page+4092: got ffff7fff827ae100 expect ffff8000827ae100  FAIL (loader not fixed?)
>    pcala64_hi12_4076  at page+4076: got 000f7fff827b0100 expect 000f7fff827b0100  PASS
>    pcala64_hi12_4084  at page+4084: got ffff7fff827b2100 expect 000f7fff827b2100  FAIL (loader not fixed?)
>    pcala64_hi12_4088  at page+4088: got 000f7ffe827b4100 expect 000f7fff827b4100  FAIL (loader not fixed?)
>    pcala64_hi12_4092  at page+4092: got 000f7ffe827b6100 expect 000f7fff827b6100  FAIL (loader not fixed?)
>    pcala64_sym_4076   at page+4076: got 90000000032e19c0 expect 90000000032e19c0  PASS
>    pcala64_sym_4084   at page+4084: got 90000000032e19c0 expect 90000000032e19c0  PASS
>    pcala64_sym_4088   at page+4088: got 90000000032e19c0 expect 90000000032e19c0  PASS
>    pcala64_sym_4092   at page+4092: got 90000000032e19c0 expect 90000000032e19c0  PASS
>    7/12 passed
>
> With this patch:
>
>    pcala64_lo20_4076  at page+4076: got ffff800082798100 expect ffff800082798100  PASS
>    pcala64_lo20_4084  at page+4084: got ffff80008279a100 expect ffff80008279a100  PASS
>    pcala64_lo20_4088  at page+4088: got ffff80008279c100 expect ffff80008279c100  PASS
>    pcala64_lo20_4092  at page+4092: got ffff80008279e100 expect ffff80008279e100  PASS
>    pcala64_hi12_4076  at page+4076: got 000f7fff827a0100 expect 000f7fff827a0100  PASS
>    pcala64_hi12_4084  at page+4084: got 000f7fff827a2100 expect 000f7fff827a2100  PASS
>    pcala64_hi12_4088  at page+4088: got 000f7fff827a4100 expect 000f7fff827a4100  PASS
>    pcala64_hi12_4092  at page+4092: got 000f7fff827a6100 expect 000f7fff827a6100  PASS
>    pcala64_sym_4076   at page+4076: got 90000000036e19c0 expect 90000000036e19c0  PASS
>    pcala64_sym_4084   at page+4084: got 90000000036e19c0 expect 90000000036e19c0  PASS
>    pcala64_sym_4088   at page+4088: got 90000000036e19c0 expect 90000000036e19c0  PASS
>    pcala64_sym_4092   at page+4092: got 90000000036e19c0 expect 90000000036e19c0  PASS
>    12/12 passed
>
> The test module:
>
> ==> Makefile <==
> # SPDX-License-Identifier: GPL-2.0
> obj-m := pcala64_test.o
> pcala64_test-y := pcala64_main.o pcala64_cases.o
>
> # Hand-placed sequences with nop padding, not real functions: keep objtool out.
> OBJECT_FILES_NON_STANDARD_pcala64_cases.o := y
>
> KDIR ?= /lib/modules/$(shell uname -r)/build
>
> all:
> 	$(MAKE) -C $(KDIR) M=$(CURDIR) modules
>
> clean:
> 	$(MAKE) -C $(KDIR) M=$(CURDIR) clean
>
> ==> pcala64.h <==
> /* SPDX-License-Identifier: GPL-2.0 */
> #ifndef PCALA64_H
> #define PCALA64_H
>
> /*
>   * Addends for the CASE_SELF targets, relative to the case's own page.
>   * Both put the target page exactly 2 GiB (mod 4 GiB) from the pcalau12i's
>   * page, where the 32-bit page offset wraps.  A_LO20 makes the wrong anchor
>   * show in lu32i.d, A_HI12 in lu52i.d.  Shared by the .S and the .c file.
>   */
> #define A_LO20	0x0000000080000100
> #define A_HI12	0x000fffff80000100
>
> #endif
>
> ==> pcala64_cases.S <==
> /* SPDX-License-Identifier: GPL-2.0 */
> /*
>   * Each case is one 4-instruction PC-relative sequence
>   *
>   *	pcalau12i  $t0, %pc_hi20(target)
>   *	addi.d     $t1, $zero, %pc_lo12(target)
>   *	lu32i.d    $t1, %pc64_lo20(target)
>   *	lu52i.d    $t1, $t1, %pc64_hi12(target)
>   *	add.d      $a0, $t0, $t1
>   *
>   * placed at a chosen offset in its own 4 KiB page, so that the page
>   * boundary falls between chosen instructions:
>   *
>   *	pos 4076  nothing crosses
>   *	pos 4084  only lu52i.d is on the next page   (HI12 crosses)
>   *	pos 4088  lu32i.d and lu52i.d are            (LO20 + HI12 cross)
>   *	pos 4092  everything after pcalau12i is      (LO20 + HI12 cross)
>   *
>   * The function returns the address the sequence computes.
>   *
>   * CASE_SELF targets <its own page> + addend.  The addend is picked so the
>   * page offset from the pcalau12i to the target is exactly -2 GiB in 32 bits,
>   * so a loader that takes PCALA64_LO20/HI12 from the wrong page gets them
>   * wrong every time, wherever the module lands.  The target is never
>   * dereferenced, only computed.
>   *
>   * CASE_SYM targets a real kernel symbol (module -> DMW, the livepatch case).
>   */
> #include "pcala64.h"
>
> 	.section .text.pcala64_cases, "ax"
> 	.balign 4096
>
> .macro PCALA64_SEQ target
> 	pcalau12i	$t0, %pc_hi20(\target)
> 	addi.d		$t1, $zero, %pc_lo12(\target)
> 	lu32i.d		$t1, %pc64_lo20(\target)
> 	lu52i.d		$t1, $t1, %pc64_hi12(\target)
> 	add.d		$a0, $t0, $t1
> 	jr		$ra
> .endm
>
> .macro PAD_TO pos
> 	.rept (\pos) / 4
> 	nop
> 	.endr
> .endm
>
> .macro CASE_SELF name, pos, addend
> 	.balign 4096
> 	.globl \name\()_page
> \name\()_page:
> 	PAD_TO \pos
> 	.globl \name
> \name:
> 	PCALA64_SEQ "\name\()_page + \addend"
> 	.balign 4096
> .endm
>
> .macro CASE_SYM name, pos, sym
> 	.balign 4096
> 	.globl \name\()_page
> \name\()_page:
> 	PAD_TO \pos
> 	.globl \name
> \name:
> 	PCALA64_SEQ \sym
> 	.balign 4096
> .endm
>
> 	CASE_SELF pcala64_lo20_4076, 4076, A_LO20
> 	CASE_SELF pcala64_lo20_4084, 4084, A_LO20
> 	CASE_SELF pcala64_lo20_4088, 4088, A_LO20
> 	CASE_SELF pcala64_lo20_4092, 4092, A_LO20
>
> 	CASE_SELF pcala64_hi12_4076, 4076, A_HI12
> 	CASE_SELF pcala64_hi12_4084, 4084, A_HI12
> 	CASE_SELF pcala64_hi12_4088, 4088, A_HI12
> 	CASE_SELF pcala64_hi12_4092, 4092, A_HI12
>
> 	CASE_SYM  pcala64_sym_4076, 4076, jiffies
> 	CASE_SYM  pcala64_sym_4084, 4084, jiffies
> 	CASE_SYM  pcala64_sym_4088, 4088, jiffies
> 	CASE_SYM  pcala64_sym_4092, 4092, jiffies
>
> ==> pcala64_main.c <==
> // SPDX-License-Identifier: GPL-2.0
> /*
>   * Check the LoongArch module loader's handling of R_LARCH_PCALA64_LO20 and
>   * R_LARCH_PCALA64_HI12 when the 4-instruction sequence crosses a page.
>   * The sequences are in pcala64_cases.S.
>   *
>   * Loading fails with -EINVAL if any case computes the wrong address, so
>   *
>   *	insmod pcala64_test.ko && rmmod pcala64_test
>   *
>   * succeeds only on a fixed kernel.  dmesg has a line per case.
>   */
> #include <linux/jiffies.h>
> #include <linux/kernel.h>
> #include <linux/module.h>
> #include "pcala64.h"
>
> #define CASE(name)							\
> 	extern unsigned long name(void);				\
> 	extern char name##_page[]
>
> CASE(pcala64_lo20_4076); CASE(pcala64_lo20_4084);
> CASE(pcala64_lo20_4088); CASE(pcala64_lo20_4092);
> CASE(pcala64_hi12_4076); CASE(pcala64_hi12_4084);
> CASE(pcala64_hi12_4088); CASE(pcala64_hi12_4092);
> CASE(pcala64_sym_4076);  CASE(pcala64_sym_4084);
> CASE(pcala64_sym_4088);  CASE(pcala64_sym_4092);
>
> struct pcala64_case {
> 	const char *name;
> 	unsigned long (*fn)(void);
> 	unsigned long expect;
> 	bool fails_unfixed;	/* expected to fail without the loader fix */
> };
>
> #define SELF(name, addend, bad)						\
> 	{ #name, name, (unsigned long)name##_page + (addend), bad }
> #define SYM(name)							\
> 	{ #name, name, (unsigned long)&jiffies, false }
>
> static int __init pcala64_test_init(void)
> {
> 	const struct pcala64_case cases[] = {
> 		SELF(pcala64_lo20_4076, A_LO20, false),
> 		SELF(pcala64_lo20_4084, A_LO20, false),
> 		SELF(pcala64_lo20_4088, A_LO20, true),
> 		SELF(pcala64_lo20_4092, A_LO20, true),
> 		SELF(pcala64_hi12_4076, A_HI12, false),
> 		SELF(pcala64_hi12_4084, A_HI12, true),
> 		SELF(pcala64_hi12_4088, A_HI12, true),
> 		SELF(pcala64_hi12_4092, A_HI12, true),
> 		SYM(pcala64_sym_4076),
> 		SYM(pcala64_sym_4084),
> 		SYM(pcala64_sym_4088),
> 		SYM(pcala64_sym_4092),
> 	};
> 	int i, failed = 0;
>
> 	for (i = 0; i < ARRAY_SIZE(cases); i++) {
> 		const struct pcala64_case *c = &cases[i];
> 		unsigned long got = c->fn();
> 		bool ok = got == c->expect;
>
> 		pr_info("%-18s at page+%4lu: got %016lx expect %016lx  %s%s\n",
> 			c->name, (unsigned long)c->fn & 0xfff, got, c->expect,
> 			ok ? "PASS" : "FAIL",
> 			!ok && c->fails_unfixed ? " (loader not fixed?)" : "");
> 		if (!ok)
> 			failed++;
> 	}
>
> 	pr_info("%d/%zu passed\n", (int)ARRAY_SIZE(cases) - failed,
> 		ARRAY_SIZE(cases));
>
> 	return failed ? -EINVAL : 0;
> }
>
> static void __exit pcala64_test_exit(void)
> {
> }
>
> module_init(pcala64_test_init);
> module_exit(pcala64_test_exit);
> MODULE_DESCRIPTION("LoongArch PCALA64 module relocation test");
> MODULE_LICENSE("GPL");
>
>   arch/loongarch/kernel/module.c | 31 +++++++++++++++++++++++++++----
>   1 file changed, 27 insertions(+), 4 deletions(-)
>
> diff --git a/arch/loongarch/kernel/module.c b/arch/loongarch/kernel/module.c
> index 7d4d571ee55e..e2fad6611e0a 100644
> --- a/arch/loongarch/kernel/module.c
> +++ b/arch/loongarch/kernel/module.c
> @@ -356,12 +356,35 @@ static int apply_r_larch_pcala(struct module *mod, u32 *location, Elf_Addr v,
>   			long *rela_stack, size_t *rela_stack_top, unsigned int type)
>   {
>   	union loongarch_instruction *insn = (union loongarch_instruction *)location;
> +	Elf_Addr pc = (Elf_Addr)location;
> +	s32 offset_hi20;
> +#ifdef CONFIG_64BIT
> +	Elf_Addr anchor;
> +	ptrdiff_t offset_rem;
> +
> +	/*
> +	 * In the 64-bit sequence
> +	 *
> +	 *	pcalau12i  rd, %pc_hi20(sym)
> +	 *	addi.d     rt, $zero, %pc_lo12(sym)
> +	 *	lu32i.d    rt, %pc64_lo20(sym)
> +	 *	lu52i.d    rt, rt, %pc64_hi12(sym)
> +	 *
> +	 * the upper bits are relative to the page of the pcalau12i, not of
> +	 * lu32i.d or lu52i.d (psABI v2.30).  The sequence may cross a page
> +	 * boundary, so compute them from the pcalau12i.
> +	 */
> +	if (type == R_LARCH_PCALA64_LO20)
> +		pc -= 8;
> +	else if (type == R_LARCH_PCALA64_HI12)
> +		pc -= 12;
> +#endif
> +
>   	/* Use s32 for a sign-extension deliberately. */
> -	s32 offset_hi20 = (void *)((v + 0x800) & ~0xfff) -
> -			  (void *)((Elf_Addr)location & ~0xfff);
> +	offset_hi20 = (void *)((v + 0x800) & ~0xfff) - (void *)(pc & ~0xfff);
>   #ifdef CONFIG_64BIT
> -	Elf_Addr anchor = (((Elf_Addr)location) & ~0xfff) + offset_hi20;
> -	ptrdiff_t offset_rem = (void *)v - (void *)anchor;
> +	anchor = (pc & ~0xfff) + offset_hi20;
> +	offset_rem = (void *)v - (void *)anchor;
>   #endif
>   
>   	switch (type) {
>
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c

