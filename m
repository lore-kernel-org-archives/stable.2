Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340394;
	b=QTy/xEyoUQDhqVJCmVSh7+f+dN8u3/Qns01BChfNdvi97yE22lT1ZzUN89EAY55VkyF9
	 500FBreMiHPCtjJYs5a1WidVWk4SPqZjUiQftbSkOW9EJXXuVq4rJqca4yt6/FJEyjW13
	 il3Ipffam8wGEnXE0R4JB0eIWhMdVOXdgIBCE6gg+BFi3+GP0KJ3IIrbBvbPKd5+AHqBo
	 7N5mHqthYPdyKjwTiKT6B+JSKypCzOJEYnWju3wed+6HPevIodQhQqKqnEpLvW1EeiJdX
	 CHXZF2Z7sQihCbL+F/YuYdPfzVWfcirYVqjGITgkLM9HwNK71SG+xtCBzItlxLZR1ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340394;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8NaXuv2ahKtTvSpore9y7Hj65Y5IlGe7VYGAYAzU7pY=;
	b=IVKUAzjM38n+71kA/ot2bkYGjaNDCsQkyOk0nUWHm/ZctcKv3Jg2Ido2E4HLDK++P25Z
	 TyeaOlzvcFwr0kmGTEWo4arCKhvlxMTXX7VjXc6d2NYnAH4mYB2yY7X/mu4b4YQ3AoyXE
	 meh0UdalK/S1DpH0jijklmpO/UMks8Rm7ubRasd1cIqw05fbLM1kVkXGQ4wL/v00ChvJe
	 7k1NlBNRhgMwgpYy3byWBKv0xLAKLogb9BpDtTP9Vjn2T0XfOeT0ARNVMlfBdlmGXHNSz
	 UT46ceReAiQd/VSHWSrBchQ+9rBFZGLWkp90lRi7MxxUIACgZhx+ESyefSv3MqJIqxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="sLU0/ydh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93B8606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sLU0/ydh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53161F00936;
	Tue, 15 Dec 2026 13:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340394;
	bh=8NaXuv2ahKtTvSpore9y7Hj65Y5IlGe7VYGAYAzU7pY=;
	h=Subject:To:Cc:From:Date;
	b=sLU0/ydhxd3LynNWCQToPXDqmOB/4c6vbqh+E2XsGCvHmXsyazQMsxZWBHTfGb++6
	 ouU86ncK9p4MVafpG8VNis8XRkc2yarXxFiMMiEhF1psYfRY+8K8H7vfC/HX7C6SHX
	 lqQB5MIPE+0eeHxbbNWywiZggogBMGW4w+2poNf4=
Subject: FAILED: patch "[PATCH] x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in" failed to apply to 6.18-stable tree
To: linux@weissschuh.net,ojeda@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:05:10 +0100
Message-ID: <2026121510-reviving-employer-31dd@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x b21a7b379e7c9cfc9b8683f35f146ef52d580611
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121510-reviving-employer-31dd@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b21a7b379e7c9cfc9b8683f35f146ef52d580611 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Tue, 1 Dec 2026 22:37:33 +0100
Subject: [PATCH] x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in
 recursive kbuild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the initial modification of RETPOLINE_RUSTFLAGS is an append.
There is no initial (re)set of the value.

When kbuild is invoked recursively, for example through a top-level
`make pacman-pkg` invocation, then the inner instance of kbuild will
inherit the value from the outer one and append the same values again.

Switching between recursive and non-recursive invocations of kbuild in
the same build tree changes the Rust compilation command line and Rust
code is rebuilt. While this is harmless, it is slow and unnecessary.

[ Since commit 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefix`
  for RETPOLINE builds"), this is not harmless anymore: for Rust < 1.91.0,
  the duplicated flag is `-Zllvm_module_flag`, which breaks recursive
  builds with `CONFIG_RUST_INLINE_HELPERS=y`.

  For reference, the error looks like:

    module flag identifiers must be unique (or of 'require' type)
    !"indirect_branch_cs_prefix"
    llvm-link: error: linked module is broken!
    make[2]: *** [rust/Makefile:806: rust/kernel.o] Error 1

      - Miguel ]

Replace the initial append operation with a regular assignment. This
avoids the duplicated values in a recursive kbuild invocation and
therefore also the spurious rebuilds.

RETPOLINE_CFLAGS is not affected as it is always reset to a fixed value
further up in the Makefile.

Fixes: d7868550d573 ("x86/rust: support MITIGATION_RETHUNK")
Fixes: 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefix` for RETPOLINE builds")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261201-rust-x86-rethunk-rebuilds-v2-1-ea701ba5400f@weissschuh.net
[ Reworded for typos. - Miguel ]
Signed-off-by: Miguel Ojeda <ojeda@kernel.org>

diff --git a/arch/x86/Makefile b/arch/x86/Makefile
index 83b07961b850..873ad2f79b93 100644
--- a/arch/x86/Makefile
+++ b/arch/x86/Makefile
@@ -21,7 +21,7 @@ RETPOLINE_CFLAGS	:= -mretpoline-external-thunk
 RETPOLINE_VDSO_CFLAGS	:= -mretpoline
 endif
 RETPOLINE_CFLAGS	+= $(CONFIG_CC_OPT_INDIRECT_BRANCH_CS_PREFIX)
-RETPOLINE_RUSTFLAGS	+= $(if $(call rustc-min-version,109100),-Zindirect-branch-cs-prefix,-Zllvm_module_flag=indirect_branch_cs_prefix:u32:1:override)
+RETPOLINE_RUSTFLAGS	:= $(if $(call rustc-min-version,109100),-Zindirect-branch-cs-prefix,-Zllvm_module_flag=indirect_branch_cs_prefix:u32:1:override)
 
 ifdef CONFIG_MITIGATION_RETHUNK
 RETHUNK_CFLAGS		:= -mfunction-return=thunk-extern

