Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272545;
	b=0NkNpW+ezvG63WgB4v6W4E3ZB+NG0tEMUjkWxJHj0h6eOS+TkOUJhZxX7yMJo65dONF3
	 CovmyB9W8FC1jxVDRT2Dvlf6m5v/Ydui3z7rPkO256H+kuB3iyO12cfX99Vu7flMVIUSF
	 1mMrbis+qwD/v1aiXNG1sfXb8Rr/86vLXFkIs46pGiwlkvHn79TfXZ2Sh9MWSk04ezg64
	 xyJUwkdy6uNG1K+TYvovXdYQohIBoGUsUzV20fm06cBzSuyj73GhRFy6OHaA+nMpTzO35
	 2fl1ty56dBdGBOeDP0cAfWYzCfbkFFv6sGLp9H/ycYqOoteleMfp4yTwA/V9BWQ903g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272545;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O9312YVunQNEWspuoMRwnNcnDHIzn/jP4B0B9psc5nU=;
	b=qvd/icaRoVrXcKj98sacb0ub0RbahoY96SngUQ4afWHFAplcAoP5TzWk48cgQfkIeq9W
	 taO0nb4OlAi2++WnnDU1uDklict6YnOvWtJwemjeGn44bwSXWC9X4+gYMD+DE7dYAdA91
	 MV39Z8YNY9PiFEBtYwdgjJQEIFpSOHriXnNqJvrsnNWvhVKcduluk+/pp3eNj7JE8VUEJ
	 n6WGHMIBQEhD2E0Xd+i5Tyd+aPb7MjfHf7UhqtIZFrmK7aI+Km7rDkWc2vx46eFbBY6LO
	 f2eqEin0yOT+1Xnra1l1/c/O4+4Z1CfBnlEH1VvtW8ZIL9QMUaMWzhg4CppTJMMtWUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJ+9gqe7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F221606A33A;
	Mon, 14 Dec 2026 18:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJ+9gqe7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797272545;
	b=eVixQTNh2BnAJuKMChUeXK+9IHZ5T2kM9cHaEX5TeqM5vOXns9I/EubyFg0TfC6KciUq
	 zgaxn66VNP+n0wmoyR9rWlIcLX5HQM9CmBas2fzRrZnLsYUBFmpDAPtryErNJX/5uNPsL
	 ldaJYRoppp6BCoP434aiJlRs0tpBkBcW2XKifjZOk2jXKYstmMbjdyyilgnYWRdPQBehk
	 0mAv8jET9m/5gkTRd9xgoDmlfK/YX0jUopyMEtVOELb8E0T0XiMUAQkQr7KPOBcBHhCZZ
	 wUPSGsey2SPjENU9CBM03GjSQlqAVVJHuor59hNkYpIHG98ta8kfQ31Wf/J17v6fxIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797272545;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O9312YVunQNEWspuoMRwnNcnDHIzn/jP4B0B9psc5nU=;
	b=kr4EWHCRCHGIBK7doiaJGpsllEtVSbouOl9BnvXRjhbdYH6MXB5nT0/77REZAXoqkv0/
	 1brMb/kYgnK4ryZYDmAhVYh/9AG5bH3npXDchYYrLzttk2fuAWVHRyxZBYy9Ci27Q2EcE
	 S//eDXMdAQgv0ekwx7PQtbkKmRHwSlEK8jI3d54D6uU1TxE0udoNojmCICPD4P0e0qq5g
	 c/hozmx0Lw5uW/dpPJMWC1vW9IwCvIGhbmGknLPZ5xnOzMcqsBPxHLuPF48XPjsiaNhPU
	 knaNN3VhGVZtsJLE6nB25c/Gb+nH4kNPLWmoPly7xevN3Ttlq+/uWNdtF+j40XaErHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D28AB1F0156D;
	Mon, 14 Dec 2026 18:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272545;
	bh=O9312YVunQNEWspuoMRwnNcnDHIzn/jP4B0B9psc5nU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VJ+9gqe7rE8jXsQ0szFcOuojGQXj8yOQWuqX19zoYpC0jOJteVoHd5dpog9RaMIZ8
	 Q0YXY9A8J3sNIsh2QvOgsDm4UTT0HL3skkxojztJrlXPIkNir0Gq6pGjHGixHV18uT
	 hWYShsD8dhPncjURRkAT3isk0Y3dqOikgr1e6rSlFUO6YwSpL20ZvVGvQ+gRsJJqDZ
	 Z/5H6Csau99fB0Bvescut9ZwM5mdLGGqiA/Bhwt33V0pE+NCQHIkOrnzvGUMXFFf9X
	 fJb5W5R9rh7KOJUrdwcOvAmlYRofwyCzd9wpZWB2sAE6XhBA3YNUkdAoOHh/DJxN3i
	 hHfzUJt7AEYUA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B84953CB5;
	Mon, 14 Dec 2026 18:22:24 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 20:22:22 +0200
Subject: [PATCH v2 1/2] riscv: Make the vendor extension headers usable
 from assembly
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-riscv-xtheadvector-vs-v2-1-c40e59b94766@gmail.com>
References: <20261214-riscv-xtheadvector-vs-v2-0-c40e59b94766@gmail.com>
In-Reply-To: <20261214-riscv-xtheadvector-vs-v2-0-c40e59b94766@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Andy Chiu <tchiu@tenstorrent.com>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, stable@vger.kernel.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797272542; l=3508;
 i=dormancygrace@gmail.com; s=20261006; h=from:subject:message-id;
 bh=cDWH6RtQliqTCO4YqY6jzuYLfldShLKulM6yoYrdeAE=;
 b=bNynhCXh5QQlqfA9x9dk/8QGzK+G4imooImjP0UfsxSVtBkrVYVTJqZ6MvrlgS1/5l/XPZb9l
 WKbP4qtE7GjAZV5Yl09VqwDdatDce3IcXbrWG6i0DM52NKInH9fbgnP
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=Ha8pk6XE0bhPh/mNtu1MKWgYqiX+CxZdhLyDR1rgD/M=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/20261006 with
 auth_id=1121
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

<asm/vendor_extensions.h> and <asm/vendor_extensions/thead.h> provide
the constants that ALTERNATIVE() needs for a vendor extension
(RISCV_VENDOR_EXT_ALTERNATIVES_BASE and RISCV_ISA_VENDOR_EXT_*), but
they also pull in C headers and declarations, so assembly files cannot
include them.

Keep the constants visible to assembly and guard the rest with
__ASSEMBLY__. No functional change.

This is needed by the next patch, which uses the xtheadvector
alternative in entry.S.

Cc: stable@vger.kernel.org # 6.14+: needed by the next patch
Assisted-by: LLM
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 arch/riscv/include/asm/vendor_extensions.h       | 28 ++++++++++++++----------
 arch/riscv/include/asm/vendor_extensions/thead.h |  8 +++++--
 2 files changed, 22 insertions(+), 14 deletions(-)

diff --git a/arch/riscv/include/asm/vendor_extensions.h b/arch/riscv/include/asm/vendor_extensions.h
index b00149b..794989c 100644
--- a/arch/riscv/include/asm/vendor_extensions.h
+++ b/arch/riscv/include/asm/vendor_extensions.h
@@ -6,16 +6,25 @@
 #ifndef _ASM_VENDOR_EXTENSIONS_H
 #define _ASM_VENDOR_EXTENSIONS_H
 
-#include <asm/cpufeature.h>
-
-#include <linux/array_size.h>
-#include <linux/types.h>
-
 /*
  * The extension keys of each vendor must be strictly less than this value.
  */
 #define RISCV_ISA_VENDOR_EXT_MAX 32
 
+/*
+ * The alternatives need some way of distinguishing between vendor extensions
+ * and errata. Incrementing all of the vendor extension keys so they are at
+ * least 0x8000 accomplishes that.
+ */
+#define RISCV_VENDOR_EXT_ALTERNATIVES_BASE	0x8000
+
+#ifndef __ASSEMBLY__
+
+#include <asm/cpufeature.h>
+
+#include <linux/array_size.h>
+#include <linux/types.h>
+
 struct riscv_isavendorinfo {
 	DECLARE_BITMAP(isa, RISCV_ISA_VENDOR_EXT_MAX);
 };
@@ -32,13 +41,6 @@ extern struct riscv_isa_vendor_ext_data_list *riscv_isa_vendor_ext_list[];
 
 extern const size_t riscv_isa_vendor_ext_list_size;
 
-/*
- * The alternatives need some way of distinguishing between vendor extensions
- * and errata. Incrementing all of the vendor extension keys so they are at
- * least 0x8000 accomplishes that.
- */
-#define RISCV_VENDOR_EXT_ALTERNATIVES_BASE	0x8000
-
 #define VENDOR_EXT_ALL_CPUS			-1
 
 bool __riscv_isa_vendor_extension_available(int cpu, unsigned long vendor, unsigned int bit);
@@ -95,4 +97,6 @@ static __always_inline bool riscv_cpu_has_vendor_extension_unlikely(const unsign
 	return __riscv_isa_vendor_extension_available(cpu, vendor, ext);
 }
 
+#endif /* __ASSEMBLY__ */
+
 #endif /* _ASM_VENDOR_EXTENSIONS_H */
diff --git a/arch/riscv/include/asm/vendor_extensions/thead.h b/arch/riscv/include/asm/vendor_extensions/thead.h
index e85c75b..625f441 100644
--- a/arch/riscv/include/asm/vendor_extensions/thead.h
+++ b/arch/riscv/include/asm/vendor_extensions/thead.h
@@ -4,13 +4,15 @@
 
 #include <asm/vendor_extensions.h>
 
-#include <linux/types.h>
-
 /*
  * Extension keys must be strictly less than RISCV_ISA_VENDOR_EXT_MAX.
  */
 #define RISCV_ISA_VENDOR_EXT_XTHEADVECTOR		0
 
+#ifndef __ASSEMBLY__
+
+#include <linux/types.h>
+
 extern struct riscv_isa_vendor_ext_data_list riscv_isa_vendor_ext_list_thead;
 
 #ifdef CONFIG_RISCV_ISA_VENDOR_EXT_THEAD
@@ -19,6 +21,8 @@ void disable_xtheadvector(void);
 static inline void disable_xtheadvector(void) { }
 #endif
 
+#endif /* __ASSEMBLY__ */
+
 /* Extension specific helpers */
 
 /*

-- 
2.53.0


