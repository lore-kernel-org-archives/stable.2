Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898187;
	b=Nm3/BVKmj9HrH/qQxZDxkCXw9j5pavp6Z5qSuHHcu8hCAOEvQMnPHRYVCE9Ljy5Gi/cc
	 1cFypd1+ljZKbZaNprs1+KCi3m9MYfXFkuDDrN4huYe1l3dRKd4tSq19j4NKRZ0yFYtuF
	 sgT6XrTOelAtp8AQ+mcZTyALkjPgd6ybnbpIUimrLW0LNy2K7ilDekGS8pnth000IVyyd
	 sCMK6fMxRVSdEOoZw+X6dQZGBJvP/tWWijyL13ANkEzT+48myXTBHfh1+n5yBtwBVhWVf
	 2E4DsXbI5ACLSti3JSvHpW/1k2+v0QAWQVnGTBSv8LCRhe9gqdZc4oMQ1W8SQGsSA4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898187;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=WcXpPWtpqV3CuqxQ4zugLjQN+Yl8XoeKAPNvR2gMTsg=;
	b=rL813rDdDJed9vHJB9MN4D68Y0Mhrhjn74tuCzr8FMHwCaX89UcGHxWXwGY0q5DYpFn+
	 fYE2IdSKsfTxHrRUIO2CqvdiGCJH68JuXXZ6IZTRuhNUZwQlUK+mQZtZhBs5t+VAxXS5j
	 NNz32M13pAN3nEb0Qcup9n4K8r3Y6DB56snSIFBFc7BNNoih5694o0aiGlb74eQmGa6Ws
	 RS/QHabVRSLYXMd1KIzZq29y8CGN/Qy6Q9F2DiHEEIICrSaKQIFxhEBCO/xySTelTYqfK
	 jmSsLCyoplLFhwy7Yuw40yN/stPmMG/6Q8Rqj+pdXAER8zXMMJNVBWGpUVc76k01l3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YsJHXxXv;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049B2606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 049B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YsJHXxXv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 72AA3C08CB7;
	Thu, 10 Dec 2026 10:23:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EFFAF604ED;
	Thu, 10 Dec 2026 10:23:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2259A11ED156D;
	Thu, 10 Dec 2026 11:22:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796898184; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=WcXpPWtpqV3CuqxQ4zugLjQN+Yl8XoeKAPNvR2gMTsg=;
	b=YsJHXxXvsNR1FuQl1TEcLIY03Er3jFww3eEwZy2dS0JhaiKlBQ1gQoRh5XAYsUL9EIK+Kg
	sFve5jiNQVlpqzkswhuuMxrkPrAJho7kJVo6EQ+DZ2k/Nqivz/r6+7BsprVb4igCRrr2g3
	n2cVSxqPlFW5IsFvSFXz4sW/Cs2eNQytQEp+LQJlU+kUFGAacTa5T3T5BzBbBHmX3ySuRP
	9YrUqZ61X4haPLOpfjxYklCovQAfv7xFCVnNjppSguNgYaaEfe7Zi4NZjHkiJs6FAN9ikr
	4dLIyX2zyKYQ8gv6uK4eKYCjBiB87ReIeIX3nMm4l2z3ZUCtYdJgYvFRVO/3Lw==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Pratyush Yadav <pratyush@kernel.org>,
	Michael Walle <mwalle@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	linux-mtd@lists.infradead.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	Cheng Ming Lin <linchengming884@gmail.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
Date: Thu, 10 Dec 2026 11:22:50 +0100
Message-ID: <20261210102250.53510-1-paul.cercueil@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Octal page program support was added in JESD216C. Before that, the bits
were marked as reserved. Some chips like the Winbond W25Q256JW have some
of these bits set, which caused octal PP support to be incorrectly
detected.

Fixes: 68d7115d77a8 ("mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v3:
- The octal PP bits appeared in JESD216C and not JESD216F.

v2:
- Skip these bits when parsing the 4BAIT.
- Check the top-level SFDP header version rather than the BFPT header
- Added Fixes: tag
---
 drivers/mtd/spi-nor/sfdp.c | 8 ++++++++
 drivers/mtd/spi-nor/sfdp.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
index 4d77354ee1b2..39b0c530ad4c 100644
--- a/drivers/mtd/spi-nor/sfdp.c
+++ b/drivers/mtd/spi-nor/sfdp.c
@@ -1103,6 +1103,7 @@ static int spi_nor_parse_4bait(struct spi_nor *nor,
 	struct spi_nor_pp_command *params_pp = params->page_programs;
 	struct spi_nor_erase_map *map = &params->erase_map;
 	struct spi_nor_erase_type *erase_type = map->erase_type;
+	struct sfdp_header *sfdp_header = spi_nor_sfdp_get_header(nor);
 	u32 *dwords;
 	size_t len;
 	u32 addr, discard_hwcaps, read_hwcaps, pp_hwcaps, erase_mask;
@@ -1156,7 +1157,14 @@ static int spi_nor_parse_4bait(struct spi_nor *nor,
 		 * SFDP table that indicates support for Page Program Commands.
 		 * Bypass the params->hwcaps.mask and consider 4BAIT the biggest
 		 * authority for specifying Page Program support.
+		 *
+		 * The octal page program bits are reserved before JESD216C,
+		 * so skip them entirely.
 		 */
+		if ((program->hwcaps & (SNOR_HWCAPS_PP_1_1_8 | SNOR_HWCAPS_PP_1_8_8)) &&
+		    sfdp_header->minor < SFDP_JESD216C_MINOR)
+			continue;
+
 		discard_hwcaps |= program->hwcaps;
 		if (dwords[SFDP_DWORD(1)] & program->supported_bit)
 			pp_hwcaps |= program->hwcaps;
diff --git a/drivers/mtd/spi-nor/sfdp.h b/drivers/mtd/spi-nor/sfdp.h
index 1e49ed548a7e..a6f35d80a4a2 100644
--- a/drivers/mtd/spi-nor/sfdp.h
+++ b/drivers/mtd/spi-nor/sfdp.h
@@ -12,6 +12,7 @@
 #define SFDP_JESD216_MINOR	0
 #define SFDP_JESD216A_MINOR	5
 #define SFDP_JESD216B_MINOR	6
+#define SFDP_JESD216C_MINOR	7
 #define SFDP_JESD216F_MINOR	10
 
 /* SFDP DWORDS are indexed from 1 but C arrays are indexed from 0. */
-- 
2.47.3

