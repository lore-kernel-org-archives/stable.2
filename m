Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221435;
	b=PNkzhCFYwjWU+yDVk+U2zZ279ZuhOYK+8ZBdAXaglLOVzI7lhabGEoKyrdDFFsZAz4rR
	 /76FMyrcyDVq8/sk3OoG0No/MudXx0ZSP/UUISXYCcBGPoIDndDfzWFFRZBUnNsApTYTq
	 Lh6fitnYToKE/Yz30dk76++E5kIN4O+EJFD7csl8P87ZXXEHqIFyQJFdfMbgSG0qi1GVi
	 APMebZ0lGy/x+r/7xqmBb1e3XebTwlkQvkfwkHIjPH/2WlIkZhBAEQXv5JmHQD5E9DNUz
	 20dkOHTXd2Prcm6p0ow+yrPEi5V9iU65zRUinepKVFqS18Cs+WZ0zzRmAOdCD96nWSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221435;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hwTq8Dg+8ZppLTVoyB3j2MPUNyiQat+JTQ/onv49nYM=;
	b=vQkl0YaOS4jCO6jKe9y7RWKQj6KZ8A7rA6U8zBT9PPaRxCejrf8doExL/IrsOYy9Nk/o
	 Gv5bWyi2akdOcxlFP2iwiPUXNyV1EIeuJGQMvObO4PFLw88dgJNQ8BKuKfQJlh07X2Vp7
	 OprZvXOIAeUdjUrgwQ3InD8CuIM/CKlsDxbTihMx3IkJSkOKPLOPy9OLtv0OQxOGPzpQ8
	 OXOH1s1dQlPjQ3UUHO5Q8O7DGkJzDVNzBJLU2rtCloab11kp0dE4rfQ/Wd3pnGExSZtug
	 qdeMxAI2vIQ14eSAyEzYtvCGGupN4BNBpMNsgPFpjS2girniojOrGJ2pCbMtQgPbOjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FCcE4jKp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C5D606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FCcE4jKp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A889D1F000C1;
	Wed,  2 Dec 2026 14:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221435;
	bh=hwTq8Dg+8ZppLTVoyB3j2MPUNyiQat+JTQ/onv49nYM=;
	h=Subject:To:Cc:From:Date;
	b=FCcE4jKpLmBLJ8IzwITVjMeeq0FTLvWSi9i18t49F4piiJeQecftTCKNx6F0zd5aQ
	 CFXjvoXL3uh44tAN/KmPF3bqLLZAbaoPXAFHq9d3AmKGBxUnWei0JZgysT5ulLvyM1
	 9YqiEveNp1sM6KJSI3ecFbgS5IvrpSkh0mevuEXs=
Subject: FAILED: patch "[PATCH] x86/rust: use `-Zindirect-branch-cs-prefix` for RETPOLINE" failed to apply to 6.18-stable tree
To: ojeda@kernel.org,bp@alien8.de,kent.overstreet@linux.dev
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:47:31 +0100
Message-ID: <2026120231-waltz-poncho-8000@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 1eaa31fa41125db78a50abef7f0a35aa22af40d0
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120231-waltz-poncho-8000@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 1eaa31fa41125db78a50abef7f0a35aa22af40d0 Mon Sep 17 00:00:00 2001
From: Miguel Ojeda <ojeda@kernel.org>
Date: Sun, 18 Oct 2026 19:54:57 +0200
Subject: [PATCH] x86/rust: use `-Zindirect-branch-cs-prefix` for RETPOLINE
 builds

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

diff --git a/arch/x86/Makefile b/arch/x86/Makefile
index b7e08519b8c1..83b07961b850 100644
--- a/arch/x86/Makefile
+++ b/arch/x86/Makefile
@@ -21,6 +21,7 @@ RETPOLINE_CFLAGS	:= -mretpoline-external-thunk
 RETPOLINE_VDSO_CFLAGS	:= -mretpoline
 endif
 RETPOLINE_CFLAGS	+= $(CONFIG_CC_OPT_INDIRECT_BRANCH_CS_PREFIX)
+RETPOLINE_RUSTFLAGS	+= $(if $(call rustc-min-version,109100),-Zindirect-branch-cs-prefix,-Zllvm_module_flag=indirect_branch_cs_prefix:u32:1:override)
 
 ifdef CONFIG_MITIGATION_RETHUNK
 RETHUNK_CFLAGS		:= -mfunction-return=thunk-extern
diff --git a/rust/Makefile b/rust/Makefile
index 0165626decbe..6dceabbf02c8 100644
--- a/rust/Makefile
+++ b/rust/Makefile
@@ -167,7 +167,7 @@ pin_init-flags := \
 rustdoc_modifiers_workaround := $(if $(call rustc-min-version,108800),-Cunsafe-allow-abi-mismatch=fixed-x18)
 
 # Similarly, for doctests (https://github.com/rust-lang/rust/issues/146465).
-doctests_modifiers_workaround := $(rustdoc_modifiers_workaround)$(if $(call rustc-min-version,109100),$(comma)sanitizer)
+doctests_modifiers_workaround := $(rustdoc_modifiers_workaround)$(if $(call rustc-min-version,109100),$(comma)sanitizer$(comma)indirect-branch-cs-prefix)
 
 quiet_cmd_rustdoc = RUSTDOC $(if $(rustdoc_host),H, ) $<
       cmd_rustdoc = \

