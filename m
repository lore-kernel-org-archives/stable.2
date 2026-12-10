Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943906;
	b=es/E9d1pY5BzsK7zqkHPoeb3izJyCoI2b4JoqJkzPuOfENHPLPlVX9DCEqiqZ/5f4Nng
	 IEosLBfkYpz3iD/qwJB9vQYUflPM5CTOJrNfXKqzO6fxTjvJVaPO5ZuQfRq8HjjSBP/wC
	 FKBizjr12wL/pWfJTGkLSOpmbah1cv6+APvJUcwZFi/47JkIEYyvOVaF/uPhO2TrQcSRc
	 qiwnfSDzePocmr6yYFFN6h1GCosL0zFwZLzVpOUB0pilXoM3eHyU1rc2afb1JrANnpCjp
	 V0z7X0EH6HK+LvCMdGruI6MLFk1pGwF+/AS3ZGXBHJJJPxwzw8dwavlAJAc/s/8FxAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943906;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZvzgvSzpy2rCeHKstIjaSnZ+DWT2w1nf/y5JiR3kxs4=;
	b=dMJr7lOupbuhb6PRHJCDM05XolLK4+BRvl8bzplo54Gvtbye6jcRXs81Ls7JSvReEWbp
	 o7c5UTw0t1r8/fcsG22dDST9I5wtrft/eIpcva/Ds67nIRFD3XUdSrADWJH+8NLsQufXy
	 7Wy2j3HpHeoWUWK0ypJNGqC43PTwiAtt27z0Vf5pbNC5c3O3lR0h0pm5LiCuTrzV7eszl
	 N+f9CMdGDeAtHpmjVaP/iHFoEs36rtaV7ljWo8PQ3l035sL4YIadAN6OJpZk+BEXYykDk
	 JfK67rvPGsnDrpO6jTNKp2q6pelw8jaoOOC4u3PNvLyvsye/oS7QUBVE+OzWOAUMhww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzNss7Kw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9AD606A331
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzNss7Kw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3AA91F0092B;
	Thu, 10 Dec 2026 23:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943906;
	bh=ZvzgvSzpy2rCeHKstIjaSnZ+DWT2w1nf/y5JiR3kxs4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TzNss7KwqpA93t40oUK7P8V4Wa6arvF0VSoyVKHV6srDIZ7RLufqH+LRmnRRU3+ow
	 D4hvbYoDj+8hktxgDXkTZBS4NddAzBV9miD9Q+6j7v0rsYR+FPZw1gPwuQ0TVLlyYB
	 oGjNGdT7bhsbYfSzEz3HhfcwQOInpQF9u2NOFSrFqOhjbMMzKkLww0QqQR86H8iQYT
	 IXxYaGU3ikxnEt0hfsI7PFmaEbYdurhex3Th8G/QSNlDNAQo9C0+3pDKKzolhpySpQ
	 KkmxViYV3/ThqGeVOhxvDY9zc2zqzaZqFCyffJI3M06KX1MCdMpGqge5UV8qNzkm67
	 jOlG+FV17EvZA==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.6 v2 2/2] arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
Date: Thu, 10 Dec 2026 16:04:17 -0700
Message-ID: <20261210230415.662203-4-nathan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210230415.662203-2-nathan@kernel.org>
References: <20261210230415.662203-2-nathan@kernel.org>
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

From: Ard Biesheuvel <ardb@kernel.org>

commit a041bdbe1f3a8efa8a527a89c84d3771232b4942 upstream.

None of the users of NEON intrinsics include <linux/types.h> anymore,
and so there is no longer a need to override __INT64_TYPE__ and
__UINT64_TYPE__ in order to make the definitions of int64_t and uint64_t
provided by the compiler's freestanding <stdint.h> compatible with the
kernel's. So drop the overrides.

This also means that uint64_t now matches the type that Clang uses for
64-bit quantities in the prototypes of its NEON builtins, and so the
-Wincompatible-pointer-types warnings that are currently being disabled
for all NEON intrinsics code will no longer occur. So drop the pragma
that disables them as well.

Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Tested-by: Nathan Chancellor <nathan@kernel.org>
Reviewed-by: Eric Biggers <ebiggers@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
---
v2: no change
---
 arch/arm64/include/asm/neon-intrinsics.h | 24 +++++-------------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/arch/arm64/include/asm/neon-intrinsics.h b/arch/arm64/include/asm/neon-intrinsics.h
index 5f13505d39fc..43cdf4d16170 100644
--- a/arch/arm64/include/asm/neon-intrinsics.h
+++ b/arch/arm64/include/asm/neon-intrinsics.h
@@ -6,23 +6,13 @@
 #ifndef __ASM_NEON_INTRINSICS_H
 #define __ASM_NEON_INTRINSICS_H
 
-#include <asm-generic/int-ll64.h>
-
 /*
- * In the kernel, u64/s64 are [un]signed long long, not [un]signed long.
- * So by redefining these macros to the former, we can force gcc-stdint.h
- * to define uint64_t / in64_t in a compatible manner.
+ * <arm_neon.h> includes <stdint.h>, which defines some C99 types differently
+ * from <linux/types.h>, so the latter must not be included into code that uses
+ * NEON intrinsics. The kernel's u8/u16/u32/u64 types can be used alongside the
+ * C99 ones, so provide those instead.
  */
-
-#ifdef __INT64_TYPE__
-#undef __INT64_TYPE__
-#define __INT64_TYPE__		long long
-#endif
-
-#ifdef __UINT64_TYPE__
-#undef __UINT64_TYPE__
-#define __UINT64_TYPE__		unsigned long long
-#endif
+#include <asm-generic/int-ll64.h>
 
 /*
  * genksyms chokes on the ARM NEON instrinsics system header, but we
@@ -33,8 +23,4 @@
 #include <arm_neon.h>
 #endif
 
-#ifdef CONFIG_CC_IS_CLANG
-#pragma clang diagnostic ignored "-Wincompatible-pointer-types"
-#endif
-
 #endif /* __ASM_NEON_INTRINSICS_H */
-- 
2.56.1

