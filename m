Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877880;
	b=4+4Hhm5UM/mQ8t3tkDNlVOmO30gpf1DFQyIcbLu/8f7snkb2Dxm8AI9nYdFNd3ApkJKJ
	 aows/BHEsFSquriW+11ZGV0GNSC0gD9I4Tv9fQEk2mh9C+gZyvfWcyXubBm9tp+QZCn94
	 enTn7FhHcGBW1M2rbKIfVMAhwhydwxfuF5sAlqCCWNjhAt77lmh9+aYQtzPbLK9MTEXTN
	 +sK+v6ethZ9M/DGm9SQFL3EywqbHh+VimFonDS6jK1wOsuwMlwzwF+NciwfVRxaJeBBA6
	 gx8zAa2dqPfey7dthRcf6c2FNSrC6Gq55tKsRjdE++vnD1eBwDJnCZSe776UYKaBRCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dLX3dygXBWZxcamM1Ym6Ka7gZeFa7i191NOUV7tp04I=;
	b=W5WPjvRVSOE+EmzXPvvU3Ei3zZwsSlFpNKImVZw0nhD0ItxYV+DFC5MEZf4f2/CGWD1T
	 RgbNvGVjVLWH6XlfWiKzbpJCg4kwVscAZJX/6jjFiTzo9y6dz7B+hhbCpla6s9UegPPnn
	 cstDKQYmVMleC4Xz8yrN0sT034Qk3F1UBtZ1g9XeaJUGB4gDFWUDt33NkE+yBvMUKyOM7
	 1fxENoyUURHTSf1rbJXPn55ajtocvWLE75jNVMtjBG6vOJ2HGy0vOX408/c6bcJzEbs8W
	 Ddgg1ckIHh+3VIzRSp8z01CIWPF3Apl9adyZXe6F0lUZ7ptd7rBld6IHZtkrygFi2nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4vmgXrS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A62606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C4vmgXrS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CFE21F00A10;
	Thu, 10 Dec 2026 04:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796877880;
	bh=dLX3dygXBWZxcamM1Ym6Ka7gZeFa7i191NOUV7tp04I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C4vmgXrScjh4N+Nd4EUqx1XUfyrWDzo974rBrZPTfymGAa8g4ZcHSKZGP5v9EdVRl
	 FRSJ2J92lonDlif/i8XK1jx4/fUXo25vO+UH+mluKNRcQ65/ZAFWdcsGwHHrrm85lX
	 LT36lxKLV2qT9ln4q/xd5Xa3UBBiYAmmDcdO60R5COQoeBXjQ5ziRDAQau1liQ+n77
	 YTkFCWoGpNJhWFIPhcjHldvQOTHZeJy38RJ5/vUSipA5dUVMWZznvI1CzD9NzPvpS1
	 L11YP6+DutVKFpJsQZXrZwOQLDsA1jqsy4/OcwOsv1VWtBHTa0DLZiB+buMMI6frYv
	 nhrXzBOMcvDcg==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.12 2/2] arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
Date: Wed,  9 Dec 2026 21:44:22 -0700
Message-ID: <20261210044422.704206-2-nathan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210044422.704206-1-nathan@kernel.org>
References: <20261210044422.704206-1-nathan@kernel.org>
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

