Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228713;
	b=xSvRuJBQv+Bg8OK2tk3QOPvbEwSEbne6T+6ekvxXi+hx61EwP/PFghyd1nxZx2Teaj9e
	 A9uO7EpBidTs4WD8eaneVSr8zjQFLQCXRDcSYS64yBtrNSlti/9aEoaDUR5+gR3T/e7J2
	 H47ohbeSFlVWWQ3h4vDbKoQxOCpJ+o1qOKD7LFDIk31FyR5ITl1AkAnSS0PLYTC/HV/Qx
	 jCqJfJrhEHi5PcPF2YZqxERypSOyw7W7wE2N25qZXLy29NC9pVKiSkMRJXZHjG5hQ4GHB
	 479jyo5MUS3ZiVw98NXO4cdxm6q8M7CAyJXbtzHsZ7k+XZ36jDam1dgFzFgpA/1Ve+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JmQDIIZY8lEzWTlEfxt1m/5FDoCRk9VphIt8fwuItZY=;
	b=IFj9sNuXV9Z3waDKJb6bW6A3RFf20zQ4HGzB4Rxmf7hUyl5c/N+DVTfjcvfL5KaMp3MJ
	 22oQ9mr78hp6haAyZOSTWyAVj58gALqn9p35+LJ1SRN/gMW6s/QkXgi3qMJP0IpFCN7w1
	 0d72kdfKat1b7q0uB603++99EQ3FtyMOQPpJ4cywxbWVCJCwNA5349K195c5U2myoF0WX
	 y7HjkdEbkY9sOD5/2kkyTQML+zHLVX8CVlpO0210g8+q6ES6UBsuzRuXfqUvzMctMFvZV
	 2Lryy8hYfP9fnlX7K6x1H7zIR4PZOovnqxTVwcYiksRaNI+npWI8BM001lqBeVq3JZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXuranNY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF27606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXuranNY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9681F00896;
	Wed,  2 Dec 2026 16:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796228713;
	bh=JmQDIIZY8lEzWTlEfxt1m/5FDoCRk9VphIt8fwuItZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QXuranNY9HK992zDMcFPdRUUQjhpq9wSmKmPSCwTNN7evxwOpFB0QD2hvJB+ZJYyR
	 ihJhUuuISguWZeIm/mLeJjcw6xAjkJr0QTeLATviFXAXSZw852kP3eXAz1cEn+fe8M
	 Tc58a80S9BAjm85+jXqve3JdG2oVclCD0DgxADXkQThiPdyCqh9rZNeKcdgKVcrw50
	 jBjH6M7msV78YC/OtQoiVUIeGDTBho6cEhZfdyz97USDQCliPm8JNYFuX2jaFt9XP5
	 XXyj/Sc037Ci5OH6+XcTa9ptPuahDygyj4odnEASIxICU3aO9lllHptIQKnG0wrDaf
	 MqT5I54REhjOA==
From: Miguel Ojeda <ojeda@kernel.org>
To: stable@vger.kernel.org
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Kent Overstreet <kent.overstreet@linux.dev>,
	Borislav Petkov <bp@alien8.de>
Subject: [PATCH 7.3.y] x86/rust: use `-Zindirect-branch-cs-prefix` for RETPOLINE builds
Date: Wed,  2 Dec 2026 17:25:04 +0100
Message-ID: <20261202162504.20598-1-ojeda@kernel.org>
In-Reply-To: <2026120230-lifter-vowel-c965@gregkh>
References: <2026120230-lifter-vowel-c965@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The C compiler is asked to add a `cs` prefix to the `call` and `jmp`
instructions that go through the indirect thunks for the `r8`-`r15`
registers, which makes them 6 bytes long instead of 5. That gives
`patch_retpoline()` enough room to inline them, e.g. as `lfence; call
*%r11` for `spectre_v2=retpoline,lfence`.

However, Rust code does not get the prefix, e.g. for a
`CONFIG_MITIGATION_RETPOLINE=y` build:

    $ objdump -dr rust/kernel.o
    ...
      e2b: e8 00 00 00 00        call   e30 <...>
                e2c: R_X86_64_PLT32  __x86_indirect_thunk_r11-0x4

Moreover, since commit 4a1e02b15ac1 ("x86,retpoline: Optimize
patch_retpoline()"), `emit_indirect()` assumes there is enough room
for the inlined sequence -- e.g. with `spectre_v2=retpoline,lfence`,
the kernel warns and dies while patching a site inside `core`:

    WARNING: arch/x86/kernel/alternative.c:736 at apply_retpolines+0x2ee/0x400, CPU#0: swapper/0/0
    ...
    Call Trace:
     <TASK>
     ? _RNvMs6_NtNtCshS2CUL9MEDn_4core3fmt8buildersNtB5_9DebugList21finish_non_exhaustive+0x5b/0xd0
     ...
     alternative_instructions+0x1d/0x60
     arch_cpu_finalize_init+0x5a/0xb0
     start_kernel+0x1f4/0x280

Similarly, paranoid FineIBT rewrites each kCFI call site into a fixed
20-byte sequence, i.e. the 14 bytes of the kCFI check plus a 6-byte
call. For a 5-byte call, that overwrites the first byte of the next
instruction, corrupting Rust code:

    SMP alternatives: Using paranoid FineIBT CFI
    ...
    Oops: double fault: 0000 [#1]
    ...
    RIP: 0010:_RNvNtCsdVypMZsLRAh_4core3fmt5write+0x1e9/0x210
    Code: ... b8 68 81 16 9f 41 3b 43 f5 2e 4d 8d 5b f0 75 fd 41 ff e3 <cc> c0 eb 02 b0 01 ...
    ...
    Kernel panic - not syncing: Fatal exception in interrupt

Non-paranoid FineIBT is not affected, since it only rewrites the kCFI
check and leaves the call itself to `apply_retpolines()`.

We added support for `-Zindirect-branch-cs-prefix` [1][2] in Rust 1.91.0
[3]. Thus pass it for `RETPOLINE` builds when possible, which makes all
sites indeed get the prefix:

      e3c: 2e e8 00 00 00 00     cs call e42 <...>
                e3e: R_X86_64_PLT32  __x86_indirect_thunk_r11-0x4

The kernel above boots fine with `spectre_v2=retpoline,lfence`, inlining
the Rust sites as well.

For older Rust compilers, set the LLVM module flag instead, which
has the same code-generation effect. This means that every Rust version
that the kernel supports gets the prefix, that the kernel boots fine with
`spectre_v2=retpoline,lfence`, and that paranoid FineIBT no longer
corrupts.

In addition, add it to our target modifier workaround for `rustdoc`.

Cc: stable@vger.kernel.org # 6.18.y+
Link: https://github.com/rust-lang/rust/issues/116852 [1]
Link: https://github.com/rust-lang/compiler-team/issues/899 [2]
Link: https://github.com/rust-lang/rust/pull/140740 [3]
Reported-by: Kent Overstreet <kent.overstreet@linux.dev>
Acked-by: Borislav Petkov <bp@alien8.de>
Link: https://patch.msgid.link/20261018175457.87803-1-ojeda@kernel.org
Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
(cherry picked from commit 1eaa31fa41125db78a50abef7f0a35aa22af40d0)
---
 arch/x86/Makefile | 1 +
 rust/Makefile     | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/x86/Makefile b/arch/x86/Makefile
index 8af6b80cffdd..01c848855f99 100644
--- a/arch/x86/Makefile
+++ b/arch/x86/Makefile
@@ -21,6 +21,7 @@ RETPOLINE_CFLAGS	:= -mretpoline-external-thunk
 RETPOLINE_VDSO_CFLAGS	:= -mretpoline
 endif
 RETPOLINE_CFLAGS	+= $(call cc-option,-mindirect-branch-cs-prefix)
+RETPOLINE_RUSTFLAGS	+= $(if $(call rustc-min-version,109100),-Zindirect-branch-cs-prefix,-Zllvm_module_flag=indirect_branch_cs_prefix:u32:1:override)
 
 ifdef CONFIG_MITIGATION_RETHUNK
 RETHUNK_CFLAGS		:= -mfunction-return=thunk-extern
diff --git a/rust/Makefile b/rust/Makefile
index 3879411d7bb9..0d055a3352c5 100644
--- a/rust/Makefile
+++ b/rust/Makefile
@@ -167,7 +167,7 @@ pin_init-flags := \
 rustdoc_modifiers_workaround := $(if $(call rustc-min-version,108800),-Cunsafe-allow-abi-mismatch=fixed-x18)
 
 # Similarly, for doctests (https://github.com/rust-lang/rust/issues/146465).
-doctests_modifiers_workaround := $(rustdoc_modifiers_workaround)$(if $(call rustc-min-version,109100),$(comma)sanitizer)
+doctests_modifiers_workaround := $(rustdoc_modifiers_workaround)$(if $(call rustc-min-version,109100),$(comma)sanitizer$(comma)indirect-branch-cs-prefix)
 
 quiet_cmd_rustdoc = RUSTDOC $(if $(rustdoc_host),H, ) $<
       cmd_rustdoc = \

base-commit: c75c928bb4af01748aa107d9fb254e7ac79c49a9
-- 
2.56.1

