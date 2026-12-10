Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943943;
	b=L1w0YQg7Sb1lZ5RSgehiYEchtnUnacn2J6pEYhba2pwGOvj9PAGYsgnssfJ77HbSTZVJ
	 yoNCJ3Q1d82DFsyZqSaO2jphEkdMbK0IrutBVKHwmxdMcq+bFHPb3a/f93e2QvWQZIwUb
	 dQk0VBl2vcAfkZJ0gE/H6WotedVgTa73EP4oozvQvd//gQSyKsc+/N5qHbbxbYjfKVKcf
	 Fpe8oPwLihUJs+DsCKY4X0C5JNf1bTAlBvWjQ3nfKfpbZsSn4ea7pyJet/ZjoL3u6QUSc
	 Ao3ZDITpMHumNgOyP9uic1bJhE/66os9jYDEjpnzKblvJ/4KMmViMZ41AsE527BwYoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Benq9AYWk+ZCd6S7d8UedIQaztiDHguwA0hg2w7No7I=;
	b=X+3/JCec/4u9EVJrMRuY4pra78qPEhcNfzLRSMtzvtmO3u2vbCis9gNd2xIO5GIDbBl/
	 P8NAV6wnHionXFT5jLNtckQdEVsrhcZriiaQNJ5wRgSB0cJnusuEu9fithXsJmqOtrAI1
	 q58eWdgySy0YBQlouKfuwLYo+jlQN4YPdmm0R90n2OwjFGqdBzOX2K9wq4Ki2Q3egQ+tW
	 pKXlvIKzRapxSsXzAkYl7wH8LJxuviJAT+H7qLJvMR1DIzxxrc1DOwGo4JqsXG5NFwY3Z
	 1pMCy88zWHng7kvqEyZHJQTJ/H1wqOOJtOYoKDFYfl8tUp2/2RJZBAUYHaPgamrCmyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Po/RfAKd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E36606A32E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Po/RfAKd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5035E1F00A06;
	Thu, 10 Dec 2026 23:05:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943942;
	bh=Benq9AYWk+ZCd6S7d8UedIQaztiDHguwA0hg2w7No7I=;
	h=From:To:Cc:Subject:Date;
	b=Po/RfAKdTNS0TucHBggPt8R/bV1mYd8Oqqcv66zWmPhJF42KBRlWUxp40i9uZ1uBF
	 GjhDvklYyq3G9BiRcsQXSjisNvSR6ThaPhTnHmE93CNSIAxLd9QIkPikwCyHE0Ue4W
	 kZOOic4ygs23LF951TZkZUMtplyMTUFh5YBKn86LbpxOFgoS/mGL6utSkZAcMlBRiT
	 B4d1k+mQG+0RFXbQKA7o+v9yHt+e6514cpWVcGDo2C1cnNuWb79Y11z4EsSMpLmEuA
	 oXfqXyurIMm6vhkYV38Js5HjhNstCOZvon4hap0lHfOY8uGrAdwGSnTQeolutRqHfc
	 GzGxNMhL2UIbQ==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.1 v2 1/2] xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code
Date: Thu, 10 Dec 2026 16:05:14 -0700
Message-ID: <20261210230514.737308-2-nathan@kernel.org>
X-Mailer: git-send-email 2.56.1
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

commit 14e3460321430a3f9ed2260f3c6198bdeaba5792 upstream.

The NEON intrinsics code in xor-neon.c and arm64/xor-eor3.c includes xor_impl.h
for the definition of __DO_XOR_BLOCKS(), which pulls in <linux/types.h> via
<linux/init.h> and <linux/minmax.h>. This only works because
asm/neon-intrinsics.h overrides the compiler's predefined macros that
<stdint.h> uses to define the C99 types, so that they match the kernel's
definitions in <linux/types.h>.

So instead, follow the approach taken by LoongArch, and instantiate the
dispatch routines using DO_XOR_BLOCKS() in the glue code, which already
includes the kernel headers, and does not use NEON intrinsics itself.  This
requires the NEON routines that handle a fixed number of sources to be exposed
to the glue code, which means that the arm64 glue code can use __xor_neon_2()
directly for the EOR3 flavor as well, and so the __xor_eor3_2() alias can be
dropped.

This makes the NEON intrinsics code independent of the kernel's own headers,
which will allow the macro overrides in asm/neon-intrinsics.h to be removed.

Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Tested-by: Nathan Chancellor <nathan@kernel.org>
Reviewed-by: Eric Biggers <ebiggers@kernel.org>
Cc: <stable@vger.kernel.org>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
[nathan: Completely rework for older stable branches, as the
         lib/raid/xor consolidation does not exist yet. Perform the same
         separation for arch/arm64/lib/xor-neon.c by turning it into a
         composite module to allow the code that includes
         neon-intrinsics.h to avoid linux/types.h as the original
         upstream patch does]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
---
v2: Wrap eor functions in CONFIG_AS_HAS_SHA3, as the sha3 arch extension
is only available in binutils 2.30, which is higher than the minimum
supported version of binutils in this tree (Sasha).
---
 arch/arm64/lib/Makefile        |  3 ++-
 arch/arm64/lib/xor-neon-init.c | 40 ++++++++++++++++++++++++++++++++++
 arch/arm64/lib/xor-neon.c      | 40 +++++-----------------------------
 arch/arm64/lib/xor-neon.h      | 37 +++++++++++++++++++++++++++++++
 4 files changed, 85 insertions(+), 35 deletions(-)
 create mode 100644 arch/arm64/lib/xor-neon-init.c
 create mode 100644 arch/arm64/lib/xor-neon.h

diff --git a/arch/arm64/lib/Makefile b/arch/arm64/lib/Makefile
index d1c2254e4fd1..2663ce0afa56 100644
--- a/arch/arm64/lib/Makefile
+++ b/arch/arm64/lib/Makefile
@@ -10,7 +10,8 @@ lib-y		:= clear_user.o delay.o copy_from_user.o		\
 		   strnlen.o strchr.o strrchr.o tishift.o
 
 ifeq ($(CONFIG_KERNEL_MODE_NEON), y)
-obj-$(CONFIG_XOR_BLOCKS)	+= xor-neon.o
+obj-$(CONFIG_XOR_BLOCKS)	+= xor-neon-arm64.o
+xor-neon-arm64-y := xor-neon-init.o xor-neon.o
 CFLAGS_REMOVE_xor-neon.o	+= -mgeneral-regs-only
 CFLAGS_xor-neon.o		+= -ffreestanding
 # Enable <arm_neon.h>
diff --git a/arch/arm64/lib/xor-neon-init.c b/arch/arm64/lib/xor-neon-init.c
new file mode 100644
index 000000000000..5cb8a660056d
--- /dev/null
+++ b/arch/arm64/lib/xor-neon-init.c
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * arch/arm64/lib/xor-neon-init.c
+ *
+ * Authors: Jackie Liu <liuyun01@kylinos.cn>
+ * Copyright (C) 2018,Tianjin KYLIN Information Technology Co., Ltd.
+ */
+
+#include <linux/raid/xor.h>
+#include <linux/module.h>
+#include "xor-neon.h"
+
+struct xor_block_template xor_block_inner_neon __ro_after_init = {
+	.name	= "__inner_neon__",
+	.do_2	= xor_arm64_neon_2,
+	.do_3	= xor_arm64_neon_3,
+	.do_4	= xor_arm64_neon_4,
+	.do_5	= xor_arm64_neon_5,
+};
+EXPORT_SYMBOL(xor_block_inner_neon);
+
+static int __init xor_neon_init(void)
+{
+	if (IS_ENABLED(CONFIG_AS_HAS_SHA3) && cpu_have_named_feature(SHA3)) {
+		xor_block_inner_neon.do_3 = xor_arm64_eor3_3;
+		xor_block_inner_neon.do_4 = xor_arm64_eor3_4;
+		xor_block_inner_neon.do_5 = xor_arm64_eor3_5;
+	}
+	return 0;
+}
+module_init(xor_neon_init);
+
+static void __exit xor_neon_exit(void)
+{
+}
+module_exit(xor_neon_exit);
+
+MODULE_AUTHOR("Jackie Liu <liuyun01@kylinos.cn>");
+MODULE_DESCRIPTION("ARMv8 XOR Extensions");
+MODULE_LICENSE("GPL");
diff --git a/arch/arm64/lib/xor-neon.c b/arch/arm64/lib/xor-neon.c
index 96b171995d19..c75868e76b9f 100644
--- a/arch/arm64/lib/xor-neon.c
+++ b/arch/arm64/lib/xor-neon.c
@@ -6,9 +6,8 @@
  * Copyright (C) 2018,Tianjin KYLIN Information Technology Co., Ltd.
  */
 
-#include <linux/raid/xor.h>
-#include <linux/module.h>
 #include <asm/neon-intrinsics.h>
+#include "xor-neon.h"
 
 void xor_arm64_neon_2(unsigned long bytes, unsigned long * __restrict p1,
 	const unsigned long * __restrict p2)
@@ -172,15 +171,7 @@ void xor_arm64_neon_5(unsigned long bytes, unsigned long * __restrict p1,
 	} while (--lines > 0);
 }
 
-struct xor_block_template xor_block_inner_neon __ro_after_init = {
-	.name	= "__inner_neon__",
-	.do_2	= xor_arm64_neon_2,
-	.do_3	= xor_arm64_neon_3,
-	.do_4	= xor_arm64_neon_4,
-	.do_5	= xor_arm64_neon_5,
-};
-EXPORT_SYMBOL(xor_block_inner_neon);
-
+#ifdef CONFIG_AS_HAS_SHA3
 static inline uint64x2_t eor3(uint64x2_t p, uint64x2_t q, uint64x2_t r)
 {
 	uint64x2_t res;
@@ -191,7 +182,7 @@ static inline uint64x2_t eor3(uint64x2_t p, uint64x2_t q, uint64x2_t r)
 	return res;
 }
 
-static void xor_arm64_eor3_3(unsigned long bytes,
+void xor_arm64_eor3_3(unsigned long bytes,
 	unsigned long * __restrict p1,
 	const unsigned long * __restrict p2,
 	const unsigned long * __restrict p3)
@@ -226,7 +217,7 @@ static void xor_arm64_eor3_3(unsigned long bytes,
 	} while (--lines > 0);
 }
 
-static void xor_arm64_eor3_4(unsigned long bytes,
+void xor_arm64_eor3_4(unsigned long bytes,
 	unsigned long * __restrict p1,
 	const unsigned long * __restrict p2,
 	const unsigned long * __restrict p3,
@@ -270,7 +261,7 @@ static void xor_arm64_eor3_4(unsigned long bytes,
 	} while (--lines > 0);
 }
 
-static void xor_arm64_eor3_5(unsigned long bytes,
+void xor_arm64_eor3_5(unsigned long bytes,
 	unsigned long * __restrict p1,
 	const unsigned long * __restrict p2,
 	const unsigned long * __restrict p3,
@@ -316,23 +307,4 @@ static void xor_arm64_eor3_5(unsigned long bytes,
 		dp5 += 8;
 	} while (--lines > 0);
 }
-
-static int __init xor_neon_init(void)
-{
-	if (IS_ENABLED(CONFIG_AS_HAS_SHA3) && cpu_have_named_feature(SHA3)) {
-		xor_block_inner_neon.do_3 = xor_arm64_eor3_3;
-		xor_block_inner_neon.do_4 = xor_arm64_eor3_4;
-		xor_block_inner_neon.do_5 = xor_arm64_eor3_5;
-	}
-	return 0;
-}
-module_init(xor_neon_init);
-
-static void __exit xor_neon_exit(void)
-{
-}
-module_exit(xor_neon_exit);
-
-MODULE_AUTHOR("Jackie Liu <liuyun01@kylinos.cn>");
-MODULE_DESCRIPTION("ARMv8 XOR Extensions");
-MODULE_LICENSE("GPL");
+#endif
diff --git a/arch/arm64/lib/xor-neon.h b/arch/arm64/lib/xor-neon.h
new file mode 100644
index 000000000000..f0a30af1ef33
--- /dev/null
+++ b/arch/arm64/lib/xor-neon.h
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * arch/arm64/lib/xor-neon.h
+ *
+ * Authors: Jackie Liu <liuyun01@kylinos.cn>
+ * Copyright (C) 2018,Tianjin KYLIN Information Technology Co., Ltd.
+ */
+
+void xor_arm64_neon_2(unsigned long bytes, unsigned long * __restrict p1,
+	const unsigned long * __restrict p2);
+void xor_arm64_neon_3(unsigned long bytes, unsigned long * __restrict p1,
+	const unsigned long * __restrict p2,
+	const unsigned long * __restrict p3);
+void xor_arm64_neon_4(unsigned long bytes, unsigned long * __restrict p1,
+	const unsigned long * __restrict p2,
+	const unsigned long * __restrict p3,
+	const unsigned long * __restrict p4);
+void xor_arm64_neon_5(unsigned long bytes, unsigned long * __restrict p1,
+	const unsigned long * __restrict p2,
+	const unsigned long * __restrict p3,
+	const unsigned long * __restrict p4,
+	const unsigned long * __restrict p5);
+void xor_arm64_eor3_3(unsigned long bytes,
+	unsigned long * __restrict p1,
+	const unsigned long * __restrict p2,
+	const unsigned long * __restrict p3);
+void xor_arm64_eor3_4(unsigned long bytes,
+	unsigned long * __restrict p1,
+	const unsigned long * __restrict p2,
+	const unsigned long * __restrict p3,
+	const unsigned long * __restrict p4);
+void xor_arm64_eor3_5(unsigned long bytes,
+	unsigned long * __restrict p1,
+	const unsigned long * __restrict p2,
+	const unsigned long * __restrict p3,
+	const unsigned long * __restrict p4,
+	const unsigned long * __restrict p5);

base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
-- 
2.56.1

