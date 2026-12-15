Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355276;
	b=vDZDboFKPpQNEohgtIXKOvSWdUWQ4Me8oB2yJyYSPUCziGsWWEgSOSQ+8H7aWmRNOoNm
	 oVElgv5ttUb8mq84fyW97atCNsL48pluRmCaV96H89tJzJ3ELrgSC0ImFQBwujMKFT2Cs
	 kZIsuAmEnWTMJHjd6l/3AmzZVL/9A4rDmq6UaHww6AHaXAad9eKtra4jXSSUkPriox8rS
	 XhvrqBfMDTa2SlcbCkopW5w7iL+BSP33/9ZNhKeMNSt55bfx3aVX/D9Qk+SA+/aPipusQ
	 VI4zOxewyrsfHbB+AGvDagCBBSy/7EPZ+W4DQrBwn7rvpJNDIUlzcp5c0ZXShxrHekQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WC+6jzwS+/ERvEuuAVtpyhkJAXgJcjQZ7MWHMhhQDwA=;
	b=2ViouyyqZloiIAt2XM3VFERZv/VpidOsfKQia4NQ5mGBUvX9ySZOphVC8h6Eygko1Drb
	 5J1zCTOEpR6+BbJJRc8MvzUGHVQ0wgvm9NtAA51UAXKRlV37V2vAk0fQ+TiMUEgNpZM/R
	 cm/BSwGX9FOfMu+3F+ELK/y61Mn1ibZQoVxCF2YJP7+Jzi63Z4jL5PBvDUEjNSfUX/KLW
	 iXCIRXrCH5rpqj781PjMWtCYbR9JvSZJdxpkGlzEAZwpYI439hws2IoLwAxyYJ8sxeLuI
	 8XZ97Aqj/iSEwPQdR7MpHoXEvwlYB9NIqx9IcHiz0KqZn8yXXc/WI0DQ7AGucdACESg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERpecg9M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0D3606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ERpecg9M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EE2B1F01564;
	Tue, 15 Dec 2026 17:21:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355275;
	bh=WC+6jzwS+/ERvEuuAVtpyhkJAXgJcjQZ7MWHMhhQDwA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ERpecg9Mfa+4VZUl8UuaHtg3AgK0wIm11w67zsEOYJVmo+ChH0h3cuSibjqeKLkZM
	 m/rDbs4J0ru05HYf6TYDQnE64NRrxtYnOXUqrrBmmb6GWF581m2N0oB1gO3dfUkxHM
	 uC2+aO90XE5smlGEg36j+VXxk1JFZXvfbimH77Rvy3fIkCYn2SiTCT19LhezPwzK0R
	 NZT+UZdc0EsJq5wyg4ASW30S5lXQR7cSt3Kg9cZpUAQPGuDwgJ/lR5LTi/F/Vygtox
	 GGNVAlB5zi6VG/BYPmaGXMuzwyK9/2iEHwKIzcqHHYYuxe1yGgWKFBfN5W05mlEUyd
	 tmkmqiSaMJt4A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Miguel Ojeda <ojeda@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in recursive kbuild
Date: Tue, 15 Dec 2026 12:21:14 -0500
Message-ID: <20261215172034.889588-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121510-reviving-employer-31dd@gregkh>
References: <2026121510-reviving-employer-31dd@gregkh>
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
[ sashal: adjusted context because RETPOLINE_CFLAGS uses cc-option instead of CONFIG_CC_OPT_INDIRECT_BRANCH_CS_PREFIX ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/Makefile b/arch/x86/Makefile
index 82c75562aa35c..0cdf919e4ed24 100644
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

