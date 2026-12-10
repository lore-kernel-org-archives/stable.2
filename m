Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943886;
	b=x7X1dH/kgB3BWsOia+ACkKr21QWVM9iqbgGpjL0HiIpsDJfoQJkZGXeM1d99MkxRwoJz
	 99x+WTyCOwn8jgwp9U/jda/tRhJWL+Le5i0P1QGW0MWD9Ky/nycRVxl+BEW/neWRz/K9j
	 KGgeSd2HSHKEKodIGAJQrrkHLYtISEZ+TJK4fOrtzJb1+DT85p3Nbp/Mh1spHybG4kvL3
	 Boy86f1nhR7wgN3ixrwQFrq8j/l2lcRuERY0jOBbzFaQr5xjlu1oXpvnYdeY5efEAf2iI
	 1QtgwZNW/+joh7pCMNFMvBvMsctoXmRH/qEN59UJBcNoJ7eltPeRfnFCEpjoV2MVsPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943886;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WThNgRzXFen2sJNJQyOFDjTyiFwFydRth65aVTKFL8Y=;
	b=pW6OckfigC2szDhdeqau3tP+TIM/gbo5xlbrpHXD9k4K2g9mdqeNXWaVrxkwCxHSdPA4
	 J7D3RH+i+3l3r8Nubtphev1ogx9iewLwiCUlYTo0zhqUp8dE5At1eF66DEHhLebdWJQva
	 BkA9z7hPtvxS//+mh9SROKx4iqJVEukpioTfssckWqm1bjsEbuw6aMqHcWQaXJMNf8rfk
	 PHks/PrbbXtF0paqRsiSXLwN9ssxuewezbkuoiTxtvs5Zg7ffao/vFiA+85+LHZXS0BXD
	 Bn9LJ2FIEnhV+KX0r1cHBfyQuPbQL0kaPJPK8L9mP4O0qzk6au4zqqQ1QuxPHraHfgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G83JxCec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4E7606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G83JxCec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E85F1F0092B;
	Thu, 10 Dec 2026 23:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943885;
	bh=WThNgRzXFen2sJNJQyOFDjTyiFwFydRth65aVTKFL8Y=;
	h=From:To:Cc:Subject:Date;
	b=G83JxCecJgsg681wSH+7cel/cm0cOavU7lfW8wrceQR8YsUtztPqpBJjOCqfaVubL
	 evucQQ4ZP3SN6qe8u7/1K6ZXUH2SuEU11uzzbs5dqEi57ia3ykDSMSlnw5ulfAylSm
	 nQVY7IaLLv+Zcf/XuQFq0iWocR75gs0vUwSbp3tS765y0u37QqGzQeg2JLEbFbofm6
	 Pft/lrB0+fFAWhUNwoYEB6IoviebA8wnhba59e1iOAlgQjN4KEZjYa07rkJEet2yXc
	 Rb+aYvMW9svb/3NOUGiygAxSCKgIQ2obi0J9q/sK+5bBQajboROA+2pcX3wDXF5UO6
	 5sRp11JONyROQ==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.6 v2 1/2] xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code
Date: Thu, 10 Dec 2026 16:04:15 -0700
Message-ID: <20261210230415.662203-2-nathan@kernel.org>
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
 arch/arm64/lib/xor-neon-init.c | 40 ++++++++++++++++++++++++++++
 arch/arm64/lib/xor-neon.c      | 48 +++++++---------------------------
 arch/arm64/lib/xor-neon.h      | 37 ++++++++++++++++++++++++++
 4 files changed, 89 insertions(+), 39 deletions(-)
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
index f9a53b7f9842..c75868e76b9f 100644
--- a/arch/arm64/lib/xor-neon.c
+++ b/arch/arm64/lib/xor-neon.c
@@ -6,11 +6,10 @@
  * Copyright (C) 2018,Tianjin KYLIN Information Technology Co., Ltd.
  */
 
-#include <linux/raid/xor.h>
-#include <linux/module.h>
 #include <asm/neon-intrinsics.h>
+#include "xor-neon.h"
 
-static void xor_arm64_neon_2(unsigned long bytes, unsigned long * __restrict p1,
+void xor_arm64_neon_2(unsigned long bytes, unsigned long * __restrict p1,
 	const unsigned long * __restrict p2)
 {
 	uint64_t *dp1 = (uint64_t *)p1;
@@ -37,7 +36,7 @@ static void xor_arm64_neon_2(unsigned long bytes, unsigned long * __restrict p1,
 	} while (--lines > 0);
 }
 
-static void xor_arm64_neon_3(unsigned long bytes, unsigned long * __restrict p1,
+void xor_arm64_neon_3(unsigned long bytes, unsigned long * __restrict p1,
 	const unsigned long * __restrict p2,
 	const unsigned long * __restrict p3)
 {
@@ -73,7 +72,7 @@ static void xor_arm64_neon_3(unsigned long bytes, unsigned long * __restrict p1,
 	} while (--lines > 0);
 }
 
-static void xor_arm64_neon_4(unsigned long bytes, unsigned long * __restrict p1,
+void xor_arm64_neon_4(unsigned long bytes, unsigned long * __restrict p1,
 	const unsigned long * __restrict p2,
 	const unsigned long * __restrict p3,
 	const unsigned long * __restrict p4)
@@ -118,7 +117,7 @@ static void xor_arm64_neon_4(unsigned long bytes, unsigned long * __restrict p1,
 	} while (--lines > 0);
 }
 
-static void xor_arm64_neon_5(unsigned long bytes, unsigned long * __restrict p1,
+void xor_arm64_neon_5(unsigned long bytes, unsigned long * __restrict p1,
 	const unsigned long * __restrict p2,
 	const unsigned long * __restrict p3,
 	const unsigned long * __restrict p4,
@@ -172,15 +171,7 @@ static void xor_arm64_neon_5(unsigned long bytes, unsigned long * __restrict p1,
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

base-commit: 5988c32aec6c8c13172e7cbec889a6f68e1baf6c
-- 
2.56.1

