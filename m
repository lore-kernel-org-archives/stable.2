Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356095;
	b=S40yazHoogSO8tAZU7H5pyhXsrSa3EFQsraDHcvdfSwyIUjFr6TrhFPAFjgwXWIA4is5
	 Wg2KGt6x+WfxajbV/3uxLo2MeOxB5fR8LdkPeiakjC5ZTSOET3JtJtLvidbsZPFtiKDba
	 15dQi+lMygQ0V9i08mHNICCm3E/rqqWjj73TYUVKCTJ8WDdJHqO1zSlJbrBsCpF45D1xv
	 JIS/M32AHAa08GsRsnATVuWH+H7G3wxFM0HSmArBhR6toFv43tpFTMYep8CcAwykgxEXn
	 bxaoXCBoIA8YaeTjHJ+SIp5qkgKOOgsZzDpneyjYwB5DMslcRq+YPS+bYEZGoIGK0Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356095;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L2u7Pmqc2WjknJ6HyrAH4ID8aBmcweUMcmnpf9hqQjs=;
	b=Q23utp1DeM6nA09uV2HrhkIJNEThqdfiVFAk4lnl/D1ksK/pf6p6U7vXBkeQ/6j9cUEQ
	 EdmJQgJrCd9WAShXM1KbX1hD0sEJxwkx6Uxg9juLSWsPrR/uqYXLDllK0frhDIvx7vzVD
	 r3T5fKKJI3qcHrdWqUQi4mEZONTfIS5tzejd1z6IzQpoHrNaLzoMtVmmHz+MyCUB0oPDH
	 vQrpIcck38h8BQ5e1qC846NQCtlNWA/B7G7P61JDZVcCVJFNh13sMebe9nxjgFx3fezF6
	 LZ393csrykexKfKbKUc6wq89RvViW64GYAN8/PMfGzHPHNkwQExgmFf13uwL08jooeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcXl70gD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB8A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcXl70gD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CF561F00936;
	Tue, 15 Dec 2026 17:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356095;
	bh=L2u7Pmqc2WjknJ6HyrAH4ID8aBmcweUMcmnpf9hqQjs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hcXl70gDTTPTQOTcPds5Ni7WrmdDv04vziopmfrZ/TtPAfSbkLj8mXr4IWj/5W8ZP
	 fT+FVjSaRymIbXfqCxfw1lQbBe1wqqJCyhirokRoDdLtuiSxKYDcqs2QC55AKXoWIM
	 cc0oeqSKFG5JQOSsp5FzoieAFdpe39JgSVjaWf8bidlNR7HRq6JywXhRNaA9j4hTty
	 xdunP46v3iHffYSQ4B7lggqGB6ImvUtkpkijvifULYPNcsJBogsAxj7meVD0X5ceRx
	 KK4+4DJKGeXwgXkb5DQxw/sMY2T9eYj0X4tXRA7+Hgnk5HR1NcyD8P5Eh/SKy/cO7k
	 mBCyC8xNI3yfQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Miguel Ojeda <ojeda@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in recursive kbuild
Date: Tue, 15 Dec 2026 12:34:53 -0500
Message-ID: <20261215173412.995764-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121511-washcloth-caterer-9076@gregkh>
References: <2026121511-washcloth-caterer-9076@gregkh>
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
[ sashal: Targeted the sole RETPOLINE_RUSTFLAGS assignment because indirect-branch prefix support is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/Makefile b/arch/x86/Makefile
index 9574356174524..e733badc357a0 100644
--- a/arch/x86/Makefile
+++ b/arch/x86/Makefile
@@ -26,7 +26,7 @@ ifdef CONFIG_MITIGATION_RETHUNK
 RETHUNK_CFLAGS		:= -mfunction-return=thunk-extern
 RETHUNK_RUSTFLAGS	:= -Zfunction-return=thunk-extern
 RETPOLINE_CFLAGS	+= $(RETHUNK_CFLAGS)
-RETPOLINE_RUSTFLAGS	+= $(RETHUNK_RUSTFLAGS)
+RETPOLINE_RUSTFLAGS	:= $(RETHUNK_RUSTFLAGS)
 endif
 
 export RETHUNK_CFLAGS
-- 
2.53.0

