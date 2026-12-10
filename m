Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877843;
	b=4QOBSZASH84i2ZVBJidUpYeI6knb1TdLXM/3vx6kZd8RiLYuKdLT0Nq2VExmuQUEIgoa
	 Rd/5vPe0Myw+baiKusqrAKdfu6y5EOuoACS8GEw+BJ15YWUjJth0ktGA8FMWntuqRTQNt
	 SpiVFk3hOrqBXPbIroql6l/2+vgPa2ifxhGADSUb0P/vY4AWNedWA0dtrLXRmU1cdLoiT
	 2oiCRDbeEL7YdBbAJV992hwIUY/OPJhZ2A26P4yDf78n7OgtlbEPTAcKR2NuL32KBDyZ+
	 ptCIvhcmVblurMeOY1Lu0Sl2t1AI1HeXXD3HjDcJHe37Z0Nr9YT8+cC0NPFRjQIdazA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dLX3dygXBWZxcamM1Ym6Ka7gZeFa7i191NOUV7tp04I=;
	b=URXs+qtWndm3pWz+Hm4vhgJY3bJIBlg4yJrE/lSV9hy2ndfaNp702nvd8dVjfyv/Qgkx
	 WaPx6mLCBTvAhXdI1vlzMsur5YDfmMJ/c2AClBJQEB4Nqnzc1FBRN1GDyekxo0Gb3f64J
	 2y5BYCsse6LVI2wZBVUBrmiGp+81kCVXMPvVsUGMuJ5m2IuJj+FARs5h7ey9U4pCV38Gr
	 ECoDTQMhNbD1NYKRDG6t62XaO3YB98UrmmKqFD+MbX5e361/tCE2SdpbH5eLrFab49de9
	 AZmiZhgzY/2wVlfEnJpXqF2TR7r5z79GWtVlKzlblRXr9SMgtyCFsPcc77C1VuIgLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VT4dwjxc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4151606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VT4dwjxc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A6D1F00A13;
	Thu, 10 Dec 2026 04:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796877843;
	bh=dLX3dygXBWZxcamM1Ym6Ka7gZeFa7i191NOUV7tp04I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VT4dwjxcZhi66L/SR+PfqVOENtd6+fkldgaVHIUVifPXwEb6iu+Gl5uOl8+Ntk3R5
	 tWEHOYzs3qX54/0uP9F40NKySABiIMOW4kGYeiEdklA7iFzsltMicDC4fSY656KgQZ
	 xca9lbdmB0PiFK8sAuZ13rlUXpCDET2+jLMxA90g78MVjfZwqBVBvz/kBDY3XpP0c0
	 PKPbnO6alUqgNENMvCZbxbeylAx1vcuU7r2ihX5g0X7CPl+j8bbyWCXUdQmh5TsHSC
	 3YMpEClhup3Xt5CZB9H4e0t05Zul1W4O/0c5Djuh+xmS55YtzZm9qIjt+7kJLaNVbi
	 FCrEpQZ1lrHUA==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.18 2/2] arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
Date: Wed,  9 Dec 2026 21:43:20 -0700
Message-ID: <20261210044320.639565-2-nathan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210044320.639565-1-nathan@kernel.org>
References: <20261210044320.639565-1-nathan@kernel.org>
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

