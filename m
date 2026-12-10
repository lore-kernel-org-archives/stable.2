Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943963;
	b=zO63QV48ccILrK5mQUXp5cZZDPca0gq3wV5Jj23F+Bgq0gmCchPElga94uLFHwlbTSgk
	 H5Y+DPcyoWSu7KqdQhm9JKfPJVHH9rCJIMgFeOK2CVBX+6MysnRAQNcGIxuRNBmjoV95E
	 vSYe1gPs2xJ42T8ggGLkaky/PcdwORRTf1DBW30vgKhE8QGkJCYkbYTMcPibIgdzS0frx
	 bb0fNNaThck5RjbDEkxazeFe/X9GSuoAOLVJRX7qgdWym2ExMTTuC9hzES7b+cZR4U7QK
	 5ugD/p/b4UuNB42r2dH8ZWF79EKh1gWe1TLh3pUBfynv50ZxZ+gWG0Fn3lSP67m06Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943963;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZvzgvSzpy2rCeHKstIjaSnZ+DWT2w1nf/y5JiR3kxs4=;
	b=I9ZvxMSsBWRSsyMa9u8Hs1ujV75ToFqSGDe7cgWnhfncM6oCY99mQenERezhJNA/93S7
	 OGa7BA2reSPjWk4Kl0t0OeGPH2R90y1GSBgybx9jZ/PX+9OMnMD1Fxb+tbIWh45sseu/X
	 RsgrHonLXG3oycpVxyW1H1lLb1bM+3cQCkX/rEHZGVPiEksKnlhq5Oe76zr3JG5GpDrqG
	 IOxnjxsl39qPRTdQbud2/IBQFH2CUZgqlcR++irHRO1QWzMfn6Xxqo0JJq5bfgZdyxy/3
	 wiVObn4v9BYNEwFfWpMlR+B+GqoB9xn0FPvRlCMo/tSoEL6CkPCVt6HuuGIBY/kxnaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLerAFqL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5E0606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLerAFqL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750471F0092B;
	Thu, 10 Dec 2026 23:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943963;
	bh=ZvzgvSzpy2rCeHKstIjaSnZ+DWT2w1nf/y5JiR3kxs4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fLerAFqLEtLUI2UOUEZMgV1vkkahQjgTAK02yIN6DsNHQSQtYPAqGvUQcmCPkbH16
	 5+FC0dYOWJRsTERuHV8nq6YzCLEyd+W2/VTe6W90w7FZ6ydOG2CeyHIuCFvdtCRRnb
	 /jmfufyS0M2+IhYCdnONuz1G1mmIv2FQh8mAC92Dde2mahxtIdRkVM+x+HdXfxv0De
	 5QfZTSFxUZkuGudc4nx9e0ovtJdWlBEDZ/rmGszhdmqcYfSvd7Ajqd31XJTO3ZB9ri
	 DgCtCmSa+iAeTDtBxk/bhLtUAw8znT2MH0KWhAqjlFMb7ekim7wqawxAPmhk9H7qHO
	 TcO91xsbvm/rg==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.1 v2 2/2] arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
Date: Thu, 10 Dec 2026 16:05:16 -0700
Message-ID: <20261210230514.737308-4-nathan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210230514.737308-2-nathan@kernel.org>
References: <20261210230514.737308-2-nathan@kernel.org>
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

