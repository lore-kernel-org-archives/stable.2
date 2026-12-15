Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354737;
	b=fZreLNa62OWFwMGLGHGrYJEh4NcOu5QAKKXS7ZeXwH1B3kwpMjBiahQ4h529PFb9cHnD
	 MCJntzWOjn1OKqKtblLoehqRtlpWWKfk4su/nrUh7E02pJDv61yhW2VRsS0sjku51r04X
	 0EPe7vNjkfYGmZ+F9mj3Wigu1OKYpUWp+ue7yEhoODuacNWorNDYFE4Cr+zQ3Xld/3Xs8
	 vHoIsk4jmh2O6eKtQqFTGb88ek5tQsljJEQBf4Y2ZvEyMdxcwLlBy64wm4GONPBbPYq1g
	 1pzNiIE1x2myD4CEFhhsdB9xNLzbn0dLxH/QHdACylioSB/qW0h7AqR4TkwAIfWoh5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=F41A5w3huFdu3LpikI9U4l+XyMSHqIQ4gxNXd80Fmck=;
	b=QWRa5R2Extdcqv9FruBPQ4eJGDkyggx07Y9Rf3+oevNwUK6qq6DiPWvJYW96iVthPdTx
	 eOAGg+COUUL0oz76tJ6Ji0P3brmolBUbq+ROnYfFKSX33ImWXHI6i1DfO74HaO+Td5YqZ
	 cBAzzgY83L9ZSw9qq5HlFjG8RHYT1ERMZqzvxv/xE10mTZTxsmSIkm3ktO1p4gJGkxfkF
	 hTfxjqfKUdUCmoKnkcyKyvJRFQgAZpB75e+O0FQhLS17hUUm0vb+7GmutSsxT4bbN7xtV
	 bIwMr1FjkrTykgpfvAOttAwRJJz8fwaghKrqOqHqrDLTAVpK5OGPqCrb42RcT43m9Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWbQIEWU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4AC606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWbQIEWU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433141F00936;
	Tue, 15 Dec 2026 17:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354736;
	bh=F41A5w3huFdu3LpikI9U4l+XyMSHqIQ4gxNXd80Fmck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jWbQIEWU2kIiUGmkxuD/tAjtkG9gSQudrARLb0NFdLRn5WjGxODvilmjBekK1ZZ+E
	 W6ynf6eAS5djijT8QsVZUYqkC1tr+zRQaQ+SWAu6Fm01JgZcP3oKp+kUpgGJT/HBbL
	 Ix6pJMKv3QEr1NAW+cudhNmmNXY3TGCrlfEPb3FmCLdU5pJEqvKXyzB86Do5z9/KET
	 o/ZZFxF/Q6rBAV11S28BZfzqtVDJ2k3GYpljRUII5nxFFSbf4zu/gsIpCv6LDre4l9
	 IB6XWH5Z6AbcfwHU0b38qKI8/DazzXCIURUSQNh3fIWpvjpput76HirFjvb/93ceFG
	 M4CQGYCcxS4qg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Miguel Ojeda <ojeda@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in recursive kbuild
Date: Tue, 15 Dec 2026 12:12:15 -0500
Message-ID: <20261215171148.812025-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121509-tank-unhitched-4615@gregkh>
References: <2026121509-tank-unhitched-4615@gregkh>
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

From: Thomas Weißschuh <linux@weissschuh.net>

[ Upstream commit b21a7b379e7c9cfc9b8683f35f146ef52d580611 ]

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
[ sashal: Adjusted context to preserve the existing cc-option probe for -mindirect-branch-cs-prefix. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/Makefile b/arch/x86/Makefile
index 01c848855f992..c1cdfda305b99 100644
--- a/arch/x86/Makefile
+++ b/arch/x86/Makefile
@@ -21,7 +21,7 @@ RETPOLINE_CFLAGS	:= -mretpoline-external-thunk
 RETPOLINE_VDSO_CFLAGS	:= -mretpoline
 endif
 RETPOLINE_CFLAGS	+= $(call cc-option,-mindirect-branch-cs-prefix)
-RETPOLINE_RUSTFLAGS	+= $(if $(call rustc-min-version,109100),-Zindirect-branch-cs-prefix,-Zllvm_module_flag=indirect_branch_cs_prefix:u32:1:override)
+RETPOLINE_RUSTFLAGS	:= $(if $(call rustc-min-version,109100),-Zindirect-branch-cs-prefix,-Zllvm_module_flag=indirect_branch_cs_prefix:u32:1:override)
 
 ifdef CONFIG_MITIGATION_RETHUNK
 RETHUNK_CFLAGS		:= -mfunction-return=thunk-extern
-- 
2.53.0

