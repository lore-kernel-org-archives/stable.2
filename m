Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758443;
	b=kgaPUjUD8LkHk875eBSbuiQEBa6TVCDulZ1mrMmNqVo9JsDMrK/cIyOwS7Y2FVvFCbKh
	 OGuVvStNBy1ERlQOoPPVrVmvflD0p1rkK9O0+kTjEIpK8mpIacjFCQa50l3L4h3vRhiEg
	 OdA5Gv03WIsgmcGXPwXp5psDEPVagjobt3GuTep5Vv+drX/1qG9W9hXUFA0Ttpsvg5RM1
	 fhvR89tETRgTFRG0SQZlS27RvBG1yw82ymNAxvtbadfIjtMuLzRHS9t/9YxOTzPFbENI5
	 dNdYutnx2rTfHJ6ulqgYdp1f8VG4ljgyxbMXl1524s/1K2wr/SDoT8aLLNt0dqTrXrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758443;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sP/wbmfQwNdLhrCghyiv5nAd0CIUgkls8wewdanDFEI=;
	b=Xp8MzRwgtRbfTD/HLE8B1+twauVBJNeEsiXER2WqcH15qfxDIuE5VaEjkJy94jYKT3Ux
	 qLkjZhO52oY/o8lQMJHjRctMgwscgbhb5zSuJN41Sk82iNmmCFyerlBWZWGQxEJhW/xHs
	 XHZSrUS0lSzICvKB2wvNOozNyjY+tdQ2tIOvte4JAI946E8vDxf3NEqM29MVodzVL4fnL
	 8vIB/F/zq7VNim/lJ4yWfNY5IM1lnWQ8vI85W2LjGtcjmBGvyuaYMhSyFQYqSoP2nz0d3
	 iQP1Kuj8BSdXu34dPXcfgeDlWDsZ843uzqQTl56uOjyd38DiU3qVbrXBJ5z3jgDBcVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3BFuGjd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66416606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 19:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3BFuGjd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F36F1F00936;
	Tue,  8 Dec 2026 19:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758443;
	bh=sP/wbmfQwNdLhrCghyiv5nAd0CIUgkls8wewdanDFEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X3BFuGjdKjoBS0moJhXVsJiYx3pWyQcejJrzJtfjRinkCzhHZxy9teO7DR0yBAP6n
	 GxgJ8/21Tg37sqk14z34RFemchr3gsAwUWyyGVmBDoeNQ3MgmmtLngrVQXZOjh/WLa
	 mR0dUC0/ocDm6dJ293NrnNb6mfgr9TCCs1mRIbirSYgK7wnko+xkYtFtG5uGohD0an
	 qczT2/Q00cRoqmmIJl+G8BA1BP63EzGjhhuS8pXnsMTOyU0T6W1XjSP2FKg/RihMXB
	 C9aMn95yE37EgxwYy/RVWe7yRBIWz1iYYE0lG0YK/io3Gcrm1la3y4wLOrZMfw29zx
	 r/10WQBaL/EAQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Vineet Gupta <vineet.gupta@linux.dev>,
	Borislav Petkov <bp@alien8.de>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] kbuild: move gcc's -Wconstant-logical-operand to W=2
Date: Tue,  8 Dec 2026 14:34:00 -0500
Message-ID: <20261208193333.3545375-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120836-proofs-spinout-08e9@gregkh>
References: <2026120836-proofs-spinout-08e9@gregkh>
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

From: Vineet Gupta <vineet.gupta@linux.dev>

[ Upstream commit 4d8996081dd19c177c44a83e74715ddf220e3452 ]

GCC 17 adds -Wconstant-logical-operand to -Wall. It warns when an operand
of && or || folds to a constant other than 0 or 1. Unlike clang's version,
it also checks constant left operands and operators that come from a
macro expansion. With CONFIG_WERROR=y, an x86 defconfig build fails in
prepare0:

  arch/x86/include/asm/cpufeature.h:72:36: error: use of logical '&&' with constant operand '4194304' [-Werror=constant-logical-operand]

The warning is meant to catch && written for &. Kernel history has no
such catch. Of the 13 earlier kernel fixes for clang's version, only
commit dd7fe5d9fd6a ("rtc: max31335: Fix comparison in
max31335_volatile_reg()") fixed a bug that the warning found. Commit
394b52462020 ("drm/i915/gem: fix bitwise and logical AND mixup") fixed a
& written for &&, which the warning cannot see. The other fixes rewrote
correct code. In GCC's own tree, the warning found two sites since it
was added, and both were false positives.

Disable the warning for GCC unless W=2 is given. Keep clang's version,
which skips macros and constant left operands.

Suggested-by: Borislav Petkov <bp@alien8.de>
Link: https://lore.kernel.org/all/20261104160722.1637541-1-vineet.gupta@linux.dev/
Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
Cc: stable@vger.kernel.org
Acked-by: Nick Desaulniers <ndesaulniers@google.com>
Reviewed-by: Nathan Chancellor <nathan@kernel.org>
Link: https://patch.msgid.link/20261105175748.3057520-1-vineet.gupta@linux.dev
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
[ sashal: Replaced the Kconfig-generated warning flag with an inline cc-option check in the existing GCC branch. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/Makefile.extrawarn | 1 +
 1 file changed, 1 insertion(+)

diff --git a/scripts/Makefile.extrawarn b/scripts/Makefile.extrawarn
index 570f64e2ddf10..32cc196356349 100644
--- a/scripts/Makefile.extrawarn
+++ b/scripts/Makefile.extrawarn
@@ -194,6 +194,7 @@ ifdef CONFIG_CC_IS_CLANG
 KBUILD_CFLAGS += -Wno-initializer-overrides
 else
 KBUILD_CFLAGS += -Wno-maybe-uninitialized
+KBUILD_CFLAGS += $(call cc-option, -Wno-constant-logical-operand)
 endif
 
 endif
-- 
2.53.0

