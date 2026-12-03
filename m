Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312828;
	b=Yxx8fBEIMZck+FSqlKmSBhJbw5HcmvIZdYD4f9txDPmq65ob2d2uIbdFMBX0K4iRvckd
	 8csF0ZHndTigXbgP6RhQp68fu4KdB3tnD7wNqsSR9HGgG8EvabYdSJ8BYI32s4OlWxCyQ
	 wVxYraKW0ruBmhf6XNlfX/oIy4OIbPC+FLwKasi0OG4NNtEGg8+rsboqe+TC58F/eWFQW
	 +0A6TLI45l4w6Dnulv0h7P/TULuJFVqZ19WqUL3BSoTX4n7rP63KO9+Kp2A/bS3Fwcn9E
	 smyRT8peG5bx2J8kE9eCHZYIjFRLRG4GHC2Ql+FendizDFtAjY8CCJgWWpGPp8f7l2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312828;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=fFGN+GiXSWmHz+STm3KKc9ew812um0M9w9m/wsMR+og=;
	b=VIBWlK4yvJmlI7wqMrfrPQEdxt3UTN5c5Sj6E1RHS7jLDJ+77DICWae61sDgS8h1S2Bm
	 YZi0Qe9nK2P0+gOA/42XZB+YVKGyQRb0zH0zJs0gbudgyRmauI6YI64MHMJy2xzuG8Qsm
	 tN0Mprf6rJzmRI4xaFCj7YtM3935/H/iqqlBjVhwNdtMQe9bw/yMvNFZgvqQ4PqlXMIBQ
	 78pdAsqW16ycUx48UxxLiKiXHrkJBSI82hHfYp91GZIQLue4ydKHJso0UDkVU+hKuFTBi
	 KXqBFFvMg3KSRwL59TndljhacXxWNM3hEY8iKV9jb87CIn7QE9FHMhCPRh5e6ITS3bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OO8q0BGf;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F90606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 15:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F90606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OO8q0BGf
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 29CEEC003C2;
	Thu,  3 Dec 2026 15:47:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A29C7604C0;
	Thu,  3 Dec 2026 15:47:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9589611EA18B9;
	Thu, 03 Dec 2026 16:46:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796312820; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=fFGN+GiXSWmHz+STm3KKc9ew812um0M9w9m/wsMR+og=;
	b=OO8q0BGfIr1hxY6QcVXf7xww4r8l0OgXrau69mhFfHNiauBSEVVenrdDILP97JVzrwJRDQ
	jE1YUTGZIhshKrM678qcRMHINH4RHxENCJsur3ds08EYp3WhQwuhKQUwAPVLjLln0QP/TZ
	gQqa9SvOv2QGpuucYLBuzHvwno7KlZYgIC6MSuM5BsCeZpKylvnIm5AIxwVI3GQIzF7Roc
	rlsw3f+ZWk1C4PcUX6cve6R+OYb6AWj5eKAq+U6uLNKQj8a75ZeEJYAWfuVbiwZ13FBkhg
	zighEASaxp2JE/dZfScTNm/iTozwyUHjCuSo7TGWhtd2TYJ2AQr2sA1ZHk9XIA==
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
	Paul Cercueil <paul.cercueil@bootlin.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] mtd: spi-nor: Ignore octal PP bits on < JESD216F
Date: Thu,  3 Dec 2026 16:46:44 +0100
Message-ID: <20261203154644.144198-1-paul.cercueil@bootlin.com>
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

Octal page program support was added in JESD216F. Before that, the bits
were marked as reserved. Some chips like the Winbond W25Q256JW have some
of these bits set, which caused octal PP support to be incorrectly
detected.

Fixes: 68d7115d77a8 ("mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
---

Changelog:

v2:
- Skip these bits when parsing the 4BAIT.
- Check the top-level SFDP header version rather than the BFPT header
- Added Fixes: tag
---
 drivers/mtd/spi-nor/sfdp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
index 4d77354ee1b2..f86dae8019fc 100644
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
+		 * The octal page program bits are reserved before JESD216F,
+		 * so skip them entirely.
 		 */
+		if ((program->hwcaps & (SNOR_HWCAPS_PP_1_1_8 | SNOR_HWCAPS_PP_1_8_8)) &&
+		    sfdp_header->minor < SFDP_JESD216F_MINOR)
+			continue;
+
 		discard_hwcaps |= program->hwcaps;
 		if (dwords[SFDP_DWORD(1)] & program->supported_bit)
 			pp_hwcaps |= program->hwcaps;
-- 
2.47.3

