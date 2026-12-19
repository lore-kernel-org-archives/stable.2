Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.175.24.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689950;
	b=gkhBb3PMd4jEI05fpIkauDXivvrW0jJzw0wfKtSPVsM4T1Nv8LJB2XN0wnmyiEcqmqpQ
	 vMJl6pX3EQbDVZakps1oBleV2VP2Y+5b5sKOvlNzxlBY+deDxY3wTOrrS6nWMfPjb+uTh
	 s9RLuwb8Yom7t/HHPhPykGs4NQZEp3e8MbZ7rydT0pMm+CuQW39CN3CStb00x037cx7wE
	 ENggMi04qAFk41yhhps973i9pF7ErXgH1LG0aLu32medwjMztA+EXExVfOEr+mWn2QPEc
	 w4NvIg9jk3tj3iPlED+gopNVHq9wxjULLiypXRhfZT6SdypP5aHjDsT33LSWB0Ipe8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689950;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9nwN1GT3doj0LRIAfpFImkrpvWrnC4ee3+bnngpFV9A=;
	b=P/IrulqmF9mTNgYXimmsxVZ1hqqW7a0sTWANKGjW32V3aFjzleTati6SyzYowhBBUXMR
	 6ENHChOJ6wsI8jzqUfBbl8n08R+KD7QOTaW07fDiksmIoscFZ3CX6sLvPiy+u3LrQOw6F
	 7zLkbItw6kOucsKTUfUeRpFSU8mSUZ/GhmxrZBMJyWuWbe7tCUJlb+oTskiiUqWDfuWcX
	 Zx91dpamOk/SwOOR1oVehQRcffaJH7qWGePzpAy04acrcQxguMtmJkkvh7hLZMVnfGxnV
	 u4IQGLB97NWIu5/uBR0H1jo0JCN3zCO+ARBkFS0644eZ45kyYOIUEGokLlv9IZdgqQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=alpha.franken.de;
	spf=pass smtp.mailfrom=alpha.franken.de;
	arc=none smtp.remote-ip=193.175.24.41
Received: from elvis.franken.de (elvis.franken.de [193.175.24.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B50606A336;
	Sat, 19 Dec 2026 14:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76B50606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=alpha.franken.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alpha.franken.de
Received: by elvis.franken.de (Postfix, from userid 10)
	id 52378100451; Sat, 19 Dec 2026 15:19:01 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id E9A62C07D5; Sat, 19 Dec 2026 15:07:56 +0100 (CET)
Date: Sat, 19 Dec 2026 15:07:56 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: "Maciej W. Rozycki" <macro@orcam.me.uk>,
	Marco Crivellari <marco.crivellari@suse.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, linux-mips@vger.kernel.org,
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org,
	kernel test robot <lkp@intel.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2] MIPS: Fix genex.S build with LLVM before 21
Message-ID: <ayaPvNQ6MxBdb-l6@alpha.franken.de>
References: <20261123025645.2385330-1-shingekinocore@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123025645.2385330-1-shingekinocore@gmail.com>

On Mon, Nov 23, 2026 at 10:56:45AM +0800, Tzu-Ching Yang wrote:
> Since commit 56651128e2fb ("MIPS: Fix idle VS timer enqueue"),
> BUILD_SKIPOVER_PROLOGUE uses label differences as the immediates of ORI
> and PTR_ADDIU. The LLVM integrated assembler accepts such an immediate
> only from LLVM 21 on, so LLVM=1 builds of every MIPS configuration fail
> with LLVM 17 to 20 unless LLVM_IAS=0 is set:
> 
>   <instantiation>:7:11: error: expected an immediate
>    ori $26, r4k_wait_idle_size - 2
>             ^
>   <instantiation>:10:14: error: expected an immediate
>     addiu $26, r4k_wait_exit - r4k_wait_insn + 2
>                ^
> 
> Wrap both expressions in %lo(). For that operator, LLVM 17 to 20
> emit a LO16 fixup instead of rejecting the operand, and resolve it when
> writing the object, since both expressions are constants by then; no
> relocation is left. Both values are between 2 and 30, so %lo() does
> not change them. GNU as and LLVM 21 to 23 emit the same code as
> before, except on microMIPS, where GNU as now uses the 32-bit ADDIU in
> the delay slot instead of the 16-bit one. With GCC, the 2 extra bytes
> replace the 16-bit NOP that padded the end of the prologue, so all
> symbols keep their addresses; with Clang and LLVM_IAS=0, except_vec_vi
> and the code after it, up to nmi_handler, move by 4 bytes.
> 
> Fixes: 56651128e2fb ("MIPS: Fix idle VS timer enqueue")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/202505071331.Z0N2eSkr-lkp@intel.com/
> Link: https://github.com/llvm/llvm-project/commit/b65e0947cade9bd39036a7700b54c1df4ec00756
> Cc: stable@vger.kernel.org # 6.6.x: 56651128e2fb: MIPS: Fix idle VS timer enqueue
> Cc: stable@vger.kernel.org # 6.6.x: b713f27e32d8: MIPS: Move r4k_wait() to .cpuidle.text section
> Cc: stable@vger.kernel.org # 6.6.x: 2b6d718c8dbe: MIPS: Fix whitespace damage in r4k_wait from VS timer fix
> Cc: stable@vger.kernel.org # 6.6.x
> Signed-off-by: Tzu-Ching Yang <shingekinocore@gmail.com>
> ---
> v2: only the stable tags change; the code and the rest of the changelog
> are those of v1 [v1]. The tags now start at 6.6.x and name the two
> prerequisites Maciej suggested [review] plus b713f27e32d8.
> 
> What each stable series has today, and what it will get with the tags:
> 
>   series  56651128e2fb  b713f27e32d8  2b6d718c8dbe  will get
>   ------  ------------  ------------  ------------  --------------------
>   7.3.y   yes           yes           yes           this patch
>   6.18.y  yes           yes           no            2b6d718c8dbe + this
>   6.12.y  no            no            no            all three + this (a)
>   6.6.y   no            no            no            all three + this (a)
>   6.1.y   no            no            no            nothing (b)
> 
> (a) On 6.12.118 and 6.6.162 the three cherry-picks and this patch apply
>     cleanly. For malta_defconfig, genex.o builds with GCC 8.1 and 16.2
>     and with LLVM 13.0.1, 17.0.1 and 21.1.8 (6.6.162: also 11.1.0),
>     and kernels built with GCC 16.2 and LLVM 17.0.1 boot under QEMU.
>     56651128e2fb needs b713f27e32d8: without it, all the code after
>     r4k_wait in genex.S is placed in .init.text. Both were queued for
>     6.12 and 6.6 in 2025 and dropped because of the build failure
>     fixed here ([1] below).
> (b) 56651128e2fb conflicts in idle.c on 6.1.y and older.
> 
> [v1] https://lore.kernel.org/r/20261104030147.3117325-1-shingekinocore@gmail.com/
> [review] https://lore.kernel.org/r/alpine.DEB.2.21.2611040746160.6502@angie.orcam.me.uk/
> 
> The notes of v1, unchanged:
> 
> > No MIPS hardware here. Against mips-fixes (v7.4-rc1). All builds use
> > W=1 and kernel.org toolchains.
> >
> > - genex.o, before and after, with GCC 8.1 to 16.2 and with LLVM 17 to
> >   23, both with the integrated assembler and with LLVM_IAS=0. Configs:
> >   64r6el, 32r6el, 64r2el, 32r2el, eyeq5, eyeq6, malta (little and big
> >   endian, MIPS32r1, microMIPS little and big endian), ip22, ip27,
> >   loongson3 and cavium_octeon.
> >   - The objects are byte-identical before and after with GCC, with
> >     LLVM_IAS=0 and with LLVM 21 to 23. The only exception is the
> >     microMIPS ADDIU above. The 4-byte move with LLVM_IAS=0 is harmless:
> >     set_vi_handler() computes the offsets and the length of the vectored
> >     handler from symbols before copying it, and ejtag_debug_handler and
> >     nmi_handler are only referenced through their symbols.
> >   - LLVM 17 to 20 now assemble genex.o for all of these configs except
> >     microMIPS and Octeon, which the integrated assembler rejects for
> >     other reasons. For malta (little and big endian, MIPS32r1), ip22
> >     and ip27, these objects are byte-identical to the LLVM 21 genex.o.
> > - vmlinux of 64r2el, 32r2el and malta, built with GCC 8.1 and 16.2,
> >   LLVM 17, 20, 21 and 23, and LLVM 17 with LLVM_IAS=0. Where both sides
> >   build, vmlinux is byte-identical before and after. With LLVM 17 and
> >   20, genex.o was the only object that failed before, and vmlinux links
> >   after. No new warnings.
> > - The malta kernels built with GCC 8.1 and 16.2, LLVM 17, 20 and 23, and
> >   LLVM 17 with LLVM_IAS=0 boot under QEMU 6.2 -cpu 24Kf. That CPU uses
> >   r4k_wait(), so interrupts go through skipover_handle_int. Each kernel
> >   boots to an init that keeps the CPU going in and out of idle and then
> >   reboots; a QEMU trace shows every interrupt that lands in the idle
> >   region resuming at r4k_wait_exit. A microMIPS kernel does not boot
> >   under QEMU -cpu M14Kc with or without this patch, so the microMIPS
> >   change was not run.
> >
> > In the 2025 thread [2], Nathan suggested requiring LLVM 21 for MIPS in
> > min-tool-version.sh, and Maciej an #error for older Clang. Both would
> > also stop LLVM 17 to 20 builds with LLVM_IAS=0, which work today, and
> > the stable trees would need the same change before 56651128e2fb could
> > go back to them.
> >
> > On 6.18.y, which also allows LLVM 15 and 16, the patch applies after
> > 2b6d718c8dbe, and LLVM 15 and 16 fail and are fixed the same way.
> >
> > The 56651128e2fb backport was dropped from the 6.14, 6.12 and 6.6
> > stable queues because of this build failure [1], so 6.12.y and 6.6.y
> > still lack that fix.
> >
> > [1] https://lore.kernel.org/r/2025051415-unloader-likely-b0e6@gregkh/
> > [2] https://lore.kernel.org/r/20250521224450.GA2412476@ax162/
> 
>  arch/mips/kernel/genex.S | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/mips/kernel/genex.S b/arch/mips/kernel/genex.S
> index be1b049d856f..ef27965f6ad9 100644
> --- a/arch/mips/kernel/genex.S
> +++ b/arch/mips/kernel/genex.S
> @@ -146,10 +146,10 @@ r4k_wait_exit:
>  	MFC0	k0, CP0_EPC
>  	/* Subtract/add 2 to let the ISA bit propagate through the mask.  */
>  	PTR_LA	k1, r4k_wait_insn - 2
> -	ori	k0, r4k_wait_idle_size - 2
> +	ori	k0, %lo(r4k_wait_idle_size - 2)	/* %lo() for LLVM < 21 */
>  	.set	noreorder
>  	bne	k0, k1, \handler
> -	 PTR_ADDIU	k0, r4k_wait_exit - r4k_wait_insn + 2
> +	 PTR_ADDIU	k0, %lo(r4k_wait_exit - r4k_wait_insn + 2) /* ditto */
>  	.set	reorder
>  	MTC0	k0, CP0_EPC
>  	.set pop
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> -- 
> 2.34.1

applied to mips-next

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]
