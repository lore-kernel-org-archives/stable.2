Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246704;
	b=HVJ4IH8b9a+XpChLxDBwgrozMJ81h+59pv1kSi5Eh6LVY6i1bLavtVMy61JuzFb70Fgl
	 ws68MAHdTyvzSZmCiKCuZ3uegNSNONAjAPYZq0em+89lF+a27OU+/KKWvCv4b8OEcV8Vs
	 Yd3jjDe/FldI6lB3iwyTGLevxwKfAxq6RomYEqu/Wlzj6+XFmRWlhIJS/DOjR/ZGZ2RlL
	 0mpp8Ji9L+JZJCa/CPOMAt/Ih+Miq6t+W/ZqF3XaRLeT3AJSd8nyPad2mj4YRn5cJpiiY
	 FzGJfmF4iPTrp/omykm9Ifcs5UQmxPVKbkLbcf1s8e8t7JMLGKJ85M+krZVdOIMghRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246704;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yuEvLV4aNREn8cpMhK6tBBUNJ2SKc8HkT7EGXTWl6IY=;
	b=yTYKjlPBzY0tkyy1y6J0rfA7DWqPs2rtwXGUkaZpTGGAdx55BGgUt4SIcqKNP07DKM0M
	 NoDVisQC41xPfRrz9V24sreHi2TSqhxmaodUmi9/jOeWmMuD/MMHL7k3cMrTS/ULK+7FA
	 EtxulZQJkzKGJWkitTGFBDKhmyHjD0aL6VsT3hVmNHX0ur8SyX8weI+7mitnIG+XEs2e/
	 JdUK4I5nuSetlzUpgQqhBwG5PUdZA8zhZFvb+11Ya4kSFp5+fgPuThj8PjedQxtoJbHhl
	 OOvV3JntXT4euhVaaDvT3F1Lnf0s1WMgA8WrBkf8Gc9aqqb3ivwno7EBpWOm9h7wrbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IH54RU7S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753DE606A335;
	Wed,  2 Dec 2026 21:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IH54RU7S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FD0A1F00899;
	Wed,  2 Dec 2026 21:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246703;
	bh=yuEvLV4aNREn8cpMhK6tBBUNJ2SKc8HkT7EGXTWl6IY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IH54RU7SlwbBpgDwXZJbLYNkSJmHGMz2dU036k1nojU0AIWXRFaoCebePy/JmIPRU
	 Q1KkjZd8uu4eWkY1/mQlopFVXNZRrBA6HAXv8QDo7aRbq6Eo1RBVVgGvNd/kSjhQGo
	 pSn/PgWXTYV2bBH1ppxQg4RruBVjY11hjTa1RcV5dOLMiHOMDWrkoN3P7ar0JttkGM
	 OYheNLQ1QxP7hRdzPpRRNFFOvQqWxY3TK3F8Ku5jlk3h7mKAVEpuDaNF0njUaDPkLe
	 /pclVp3z6BHZbj6jW54a1gYYlI9mimx62kWoz1FlI/WZTiF8LIipjTlk+gQ9KMf0vU
	 E9JzozH5tnpLA==
Date: Wed, 2 Dec 2026 14:24:59 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org, ardb@kernel.org
Cc: catalin.marinas@arm.com, ebiggers@kernel.org,
	stable-commits@vger.kernel.org, stable@vger.kernel.org
Subject: Re: Patch "arm64: Drop stdint.h type overrides from
 asm/neon-intrinsics.h" has been added to the 6.18-stable tree
Message-ID: <20261202212459.GA2007483@ax162>
References: <2026120251-scarce-wrongdoer-3631@gregkh>
 <20261202201303.GA3614410@ax162>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202201303.GA3614410@ax162>

On Wed, Dec 02, 2026 at 01:13:12PM -0700, Nathan Chancellor wrote:
> Hi Greg,
> 
> On Wed, Dec 02, 2026 at 05:15:52PM +0100, gregkh@linuxfoundation.org wrote:
> > 
> > This is a note to let you know that I've just added the patch titled
> > 
> >     arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
> > 
> > to the 6.18-stable tree which can be found at:
> >     http://www.kernel.org/git/?p=linux/kernel/git/stable/stable-queue.git;a=summary
> > 
> > The filename of the patch is:
> >      arm64-drop-stdint.h-type-overrides-from-asm-neon-intrinsics.h.patch
> > and it can be found in the queue-6.18 subdirectory.
> > 
> > If you, or anyone else, feels it should not be added to the stable tree,
> > please let <stable@vger.kernel.org> know about it.
> > 
> > 
> > From a041bdbe1f3a8efa8a527a89c84d3771232b4942 Mon Sep 17 00:00:00 2001
> > From: Ard Biesheuvel <ardb@kernel.org>
> > Date: Thu, 29 Oct 2026 14:50:23 +0100
> > Subject: arm64: Drop stdint.h type overrides from asm/neon-intrinsics.h
> > 
> > From: Ard Biesheuvel <ardb@kernel.org>
> > 
> > commit a041bdbe1f3a8efa8a527a89c84d3771232b4942 upstream.
> > 
> > None of the users of NEON intrinsics include <linux/types.h> anymore,
> > and so there is no longer a need to override __INT64_TYPE__ and
> > __UINT64_TYPE__ in order to make the definitions of int64_t and uint64_t
> > provided by the compiler's freestanding <stdint.h> compatible with the
> > kernel's. So drop the overrides.
> > 
> > This also means that uint64_t now matches the type that Clang uses for
> > 64-bit quantities in the prototypes of its NEON builtins, and so the
> > -Wincompatible-pointer-types warnings that are currently being disabled
> > for all NEON intrinsics code will no longer occur. So drop the pragma
> > that disables them as well.
> > 
> > Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> > Tested-by: Nathan Chancellor <nathan@kernel.org>
> > Reviewed-by: Eric Biggers <ebiggers@kernel.org>
> > Cc: <stable@vger.kernel.org>
> > Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
> > Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> > ---
> >  arch/arm64/include/asm/neon-intrinsics.h |   24 +++++-------------------
> >  1 file changed, 5 insertions(+), 19 deletions(-)
> > 
> > --- a/arch/arm64/include/asm/neon-intrinsics.h
> > +++ b/arch/arm64/include/asm/neon-intrinsics.h
> > ...
> 
> This cannot go to 6.18 without an adaptation of
> 
>   14e346032143 ("xor: arm/arm64: Move NEON xor_gen() dispatch into the glue code")
> 
> for arch/arm64/lib/xor-neon.c; otherwise, the build just breaks in a
> different way for everyone:
> 
>   In file included from arch/arm64/lib/xor-neon.c:11:
>   In file included from arch/arm64/include/asm/neon-intrinsics.h:23:
>   In file included from .../lib/clang/24/include/arm_neon.h:33:
>   .../lib/clang/24/include/stdint.h:100:24: error: typedef redefinition with different types ('long' vs 's64' (aka 'long long'))
>     100 | typedef __INT64_TYPE__ int64_t;
>         |                        ^
>   include/linux/types.h:116:15: note: previous definition is here
>     116 | typedef s64                     int64_t;
>         |                                 ^
>   In file included from arch/arm64/lib/xor-neon.c:11:
>   In file included from arch/arm64/include/asm/neon-intrinsics.h:23:
>   In file included from .../lib/clang/24/include/arm_neon.h:33:
>   .../lib/clang/24/include/stdint.h:102:25: error: typedef redefinition with different types ('unsigned long' vs 'u64' (aka 'unsigned long long'))
>     102 | typedef __UINT64_TYPE__ uint64_t;
>         |                         ^
>   include/linux/types.h:114:15: note: previous definition is here
>     114 | typedef u64                     uint64_t;
>         |                                 ^
> 
> Ard, I guess that would be something like this for 6.18 at least? I
> don't mind sending full patches if it looks right.

Whoops, that one had modpost problems (didn't let my build finish before
sending...), this one should be better.

diff --git a/arch/arm64/lib/Makefile b/arch/arm64/lib/Makefile
index a74507503a4a..a1c831386789 100644
--- a/arch/arm64/lib/Makefile
+++ b/arch/arm64/lib/Makefile
@@ -10,7 +10,8 @@ lib-y		:= clear_user.o delay.o copy_from_user.o		\
 		   strnlen.o strchr.o strrchr.o tishift.o
 
 ifeq ($(CONFIG_KERNEL_MODE_NEON), y)
-obj-$(CONFIG_XOR_BLOCKS)	+= xor-neon.o
+obj-$(CONFIG_XOR_BLOCKS)	+= xor-neon-arm64.o
+xor-neon-arm64-y := xor-neon-init.o xor-neon.o
 CFLAGS_xor-neon.o		+= $(CC_FLAGS_FPU)
 CFLAGS_REMOVE_xor-neon.o	+= $(CC_FLAGS_NO_FPU)
 endif
diff --git a/arch/arm64/lib/xor-neon-init.c b/arch/arm64/lib/xor-neon-init.c
new file mode 100644
index 000000000000..ca201b17cb39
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
+	if (cpu_have_named_feature(SHA3)) {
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
index 8fffebfa17b2..34ca063b7aa0 100644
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
@@ -172,15 +171,6 @@ static void xor_arm64_neon_5(unsigned long bytes, unsigned long * __restrict p1,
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
 static inline uint64x2_t eor3(uint64x2_t p, uint64x2_t q, uint64x2_t r)
 {
 	uint64x2_t res;
@@ -191,7 +181,7 @@ static inline uint64x2_t eor3(uint64x2_t p, uint64x2_t q, uint64x2_t r)
 	return res;
 }
 
-static void xor_arm64_eor3_3(unsigned long bytes,
+void xor_arm64_eor3_3(unsigned long bytes,
 	unsigned long * __restrict p1,
 	const unsigned long * __restrict p2,
 	const unsigned long * __restrict p3)
@@ -226,7 +216,7 @@ static void xor_arm64_eor3_3(unsigned long bytes,
 	} while (--lines > 0);
 }
 
-static void xor_arm64_eor3_4(unsigned long bytes,
+void xor_arm64_eor3_4(unsigned long bytes,
 	unsigned long * __restrict p1,
 	const unsigned long * __restrict p2,
 	const unsigned long * __restrict p3,
@@ -270,7 +260,7 @@ static void xor_arm64_eor3_4(unsigned long bytes,
 	} while (--lines > 0);
 }
 
-static void xor_arm64_eor3_5(unsigned long bytes,
+void xor_arm64_eor3_5(unsigned long bytes,
 	unsigned long * __restrict p1,
 	const unsigned long * __restrict p2,
 	const unsigned long * __restrict p3,
@@ -316,23 +306,3 @@ static void xor_arm64_eor3_5(unsigned long bytes,
 		dp5 += 8;
 	} while (--lines > 0);
 }
-
-static int __init xor_neon_init(void)
-{
-	if (cpu_have_named_feature(SHA3)) {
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
-- 
Cheers,
Nathan
