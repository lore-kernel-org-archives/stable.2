Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034027;
	b=bm0AQ60YpjG1cktnUBVO4mznHLItHbY395RGv6t0ExKAtI+zeS7w+RSPX1bbyBkRiVJb
	 CzfOTYFiQjD2RyDDl2bzhJMkV9D6tbaRuOR4Z+9Ije8mUe8jFkVx4ZKkvZP+KykajW8o6
	 pjGS2JQZ5iiJLvW5a/UJdStQM0ZRmYEr2+qFEf7nzqoILy1K9/BVOLJYUkog7hvCTIMFv
	 5J/CTQzyOSHczV4OLVEFyMbk0tv4zEC7F4NF6/ha9QPx3W+M8vSjP3jgC0iesbZXrX4oi
	 a+uz3Dti7yPJDO6xtPHSZtoLVGydksc2i55HkRy/hclh0UC46udp1y/XNNoB5pxL3Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I2O12Oc71Pq/gadjmWftrvU6Wxfpz/JAYLDIZqXbyLg=;
	b=L9MvwtUrI1cchzQC8do7q2L5dmPZM/kWRkzRUunm4kNALr8++3AvHH8aBX8Kl2TPH6wq
	 wFlzp5SFmFdlyOWYVmxhd6W9lSm+JjkPQ17nEr1Le26l5wkv9kwTNAbbjXDwkUCEMl8eR
	 0XZ0tquOMJ1FvcTJWDyewrhRxsvOBV+IZs2t1fTpvpUlc3pb68h4RujfExZEXPxmYz1yg
	 3brJVO5dU6EJvfy4lAHntja1Lcx9SrUheCs3L4bRY6hAP0gsv1+iu+Yk1XsKQR4pxvPMa
	 cutIbXW6CBVkzeBapCrmBMQkXbfi5dOUxdgM6mXHE5eriL7Mc0ASbncoxcgglkzVD5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxmlSTYl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C569A606A31A;
	Wed, 23 Dec 2026 13:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxmlSTYl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70DA51F000D9;
	Wed, 23 Dec 2026 13:53:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034027;
	bh=I2O12Oc71Pq/gadjmWftrvU6Wxfpz/JAYLDIZqXbyLg=;
	h=From:To:Cc:Subject:Date;
	b=KxmlSTYlouNQ20VAv0uZuq0GW2HNAdex0HhKkoVMeJmOBD/eYEZCqFX+ZCxH9ShEF
	 TaSspZ34+06OLFIIpzaxrS+JP++gofMinESfBvErMHf9RG/Na7kZAt+PInYgVKhA+R
	 oaXCr6z7eDRGXC+Z7MEiPDnyRGXRCwTp8/dg5HmvPomyzyzLG8xQQ+B0J+a9MhiH03
	 5UaHY2e3Q/ABnA6kc/lTm7AjwRjeA1/Mo5DZeS4rqqChRQ3IoX8j0WMcGcugiJyzGn
	 Y/vaVNeEXaJHHoz6LWvR2zJY/ymJAYojkI5bQGfy/mTxWLMt2eomzhCfQaf0tBA26F
	 Ol5jMi171qp4w==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH] MIPS: Octeon: Fix CIU per-core register masks for 32 and 48 cores
Date: Wed, 23 Dec 2026 14:53:44 +0100
Message-ID: <20261223135344.8394-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

CN68XX has 32 cores and CN78XX 48, but the per-core mailbox, poke and
watchdog addresses mask the core number to 4 bits. An IPI to core 16+n
reaches core n, hanging SMP boot with more than 16 cores.

Fixes: cfe1824411ad ("MIPS: Octeon: Simplify CIU register functions.")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/include/asm/octeon/cvmx-ciu-defs.h | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/mips/include/asm/octeon/cvmx-ciu-defs.h b/arch/mips/include/asm/octeon/cvmx-ciu-defs.h
index 1d18be8cdddc..21ca19ad58ab 100644
--- a/arch/mips/include/asm/octeon/cvmx-ciu-defs.h
+++ b/arch/mips/include/asm/octeon/cvmx-ciu-defs.h
@@ -45,7 +45,7 @@
 static inline uint64_t CVMX_CIU_MBOX_CLRX(unsigned int coreid)
 {
 	if (cvmx_get_octeon_family() == (OCTEON_CN68XX & OCTEON_FAMILY_MASK))
-		return CVMX_CIU_ADDR(0x100100600, coreid, 0x0F, 8);
+		return CVMX_CIU_ADDR(0x100100600, coreid, 0x1F, 8);
 	else
 		return CVMX_CIU_ADDR(0x000000680, coreid, 0x0F, 8);
 }
@@ -53,7 +53,7 @@ static inline uint64_t CVMX_CIU_MBOX_CLRX(unsigned int coreid)
 static inline uint64_t CVMX_CIU_MBOX_SETX(unsigned int coreid)
 {
 	if (cvmx_get_octeon_family() == (OCTEON_CN68XX & OCTEON_FAMILY_MASK))
-		return CVMX_CIU_ADDR(0x100100400, coreid, 0x0F, 8);
+		return CVMX_CIU_ADDR(0x100100400, coreid, 0x1F, 8);
 	else
 		return CVMX_CIU_ADDR(0x000000600, coreid, 0x0F, 8);
 }
@@ -62,11 +62,11 @@ static inline uint64_t CVMX_CIU_PP_POKEX(unsigned int coreid)
 {
 	switch (cvmx_get_octeon_family()) {
 	case OCTEON_CN68XX & OCTEON_FAMILY_MASK:
-		return CVMX_CIU_ADDR(0x100100200, coreid, 0x0F, 8);
+		return CVMX_CIU_ADDR(0x100100200, coreid, 0x1F, 8);
 	case OCTEON_CNF75XX & OCTEON_FAMILY_MASK:
 	case OCTEON_CN73XX & OCTEON_FAMILY_MASK:
 	case OCTEON_CN78XX & OCTEON_FAMILY_MASK:
-		return CVMX_CIU_ADDR(0x000030000, coreid, 0x0F, 8) -
+		return CVMX_CIU_ADDR(0x000030000, coreid, 0x3F, 8) -
 			0x60000000000ull;
 	default:
 		return CVMX_CIU_ADDR(0x000000580, coreid, 0x0F, 8);
@@ -77,11 +77,11 @@ static inline uint64_t CVMX_CIU_WDOGX(unsigned int coreid)
 {
 	switch (cvmx_get_octeon_family()) {
 	case OCTEON_CN68XX & OCTEON_FAMILY_MASK:
-		return CVMX_CIU_ADDR(0x100100000, coreid, 0x0F, 8);
+		return CVMX_CIU_ADDR(0x100100000, coreid, 0x1F, 8);
 	case OCTEON_CNF75XX & OCTEON_FAMILY_MASK:
 	case OCTEON_CN73XX & OCTEON_FAMILY_MASK:
 	case OCTEON_CN78XX & OCTEON_FAMILY_MASK:
-		return CVMX_CIU_ADDR(0x000020000, coreid, 0x0F, 8) -
+		return CVMX_CIU_ADDR(0x000020000, coreid, 0x3F, 8) -
 			0x60000000000ull;
 	default:
 		return CVMX_CIU_ADDR(0x000000500, coreid, 0x0F, 8);

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

