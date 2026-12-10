Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943833;
	b=OfNDM1Dt+qxbn+t+rPFFyUdr4l7xmBSr9l0l8yQBC+2nxh2Ow85/taTUNScgsXBOvDvZ
	 Zd90opw5oVtgA0HS7s891FuQi+2JrIEtrOPcuW8tJYWXhwmqnXxtZB85/E4Oz19L9Jjm6
	 AFPdrZyKs9quQIbxbY9TecQtvYoRWU4mgoYQwDRO2wgKIh2R6q74KhXu/dE/+ZETrlRS6
	 md9GHEFkEJvh+RPftF4OmCauVyu//8DtGloYMJl7JjmDpP8dp+HrGWldkfinhVvsLdwPH
	 hb7AmbIg9lt4QfNMSEZd56t1BA+6naSLuO4XNeMJpHHyiFt14JUGJLws7citcRqAGrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZvzgvSzpy2rCeHKstIjaSnZ+DWT2w1nf/y5JiR3kxs4=;
	b=i6LDJLSC2pNt3AGxq8l4lAyE30uZ7X1+M3wOX1Hm4ixyXCmCJj3+CmyIGJ95dCqgOYxE
	 PxySqSk/VbZYZ4mYGuX9Co2yOqdQQ6eYnlL/QhmE2D6cb4gOlh2h+8m5kOTMXEq3R4dxb
	 lLXCEvywlMeYw8Sh2jnUGL3GtRbRBP71ei7p0VSak7dz8cpYvyIZbf+OHVL80lR4vHgvK
	 rz6aBmIuhrXYnhEUO4JoMnhr7ToFVjm6s/Hb7xfiy/hoo0BPUws+9PuPDQhoiD/DWclqv
	 qEAgaXmqvS/4WNqAyka9+BIiSxCrbIGTFiFKNuTaCtzldvZz4qniNxnxqE8RJYUqqow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvy4emXR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD2C606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvy4emXR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C59681F00936;
	Thu, 10 Dec 2026 23:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943833;
	bh=ZvzgvSzpy2rCeHKstIjaSnZ+DWT2w1nf/y5JiR3kxs4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pvy4emXR7+SrhB2LuaUWx/nQVF7WIeFqVXpF3oLXKC4X03Wf0HgO1eamzhl3xwDl2
	 E8a65mAr5DAS9vaSG2+rYwHmRywAXqsH9YT8qxWp8yhIYStzA1pKnWNPQlIgC1iiEF
	 pIA9d3OJ6mVJj9UPA2d4DJcRNItYCimXyKIb+949cJ1s8UDr84Ql/6XynB79TIDGqj
	 RUczWPTItiX5Tyrx6MB0Ynxg1g/2YClc8tQVsagNt5WHbzECsICbdX2/T1X3P9Li3z
	 XRpTwNu/ueF/I5tNLicL5a1wCdEMyBQUcSl+7MOFVMrN6EjPopn97fNbwn4kDzsHf9
	 ngG//NhkGptqw==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.12 v2 2/2] arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
Date: Thu, 10 Dec 2026 16:02:36 -0700
Message-ID: <20261210230235.509738-4-nathan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210230235.509738-2-nathan@kernel.org>
References: <20261210230235.509738-2-nathan@kernel.org>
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

