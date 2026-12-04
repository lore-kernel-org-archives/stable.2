Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382511;
	b=p9dcJcsGvzxtAlIpxPNI+cTEnKs31qY2TRgRgOGCDfPWzsUW2mfgjEJAPeZSf9C+/QIt
	 cY1ctz01WvYSp96mWvmbvaXzeOOB43GLZhT/Ejxkmjpgz9JCIRd84kA3mwRwrywd5XeIz
	 tEJeGcDcO+ZET/XINRNWScwMYoKA7CpLjqG+pDAWvAmE2Jnd527zd2/N+JtaCCquLEqga
	 S8JmujUzlwVn+CknkBlyt+T2Y98acR6Zw58yqYRIEwcLJRIxK3AiXsOrLqVYKjFwvtrDQ
	 j+EytO+LTRmpHPavQLcyVyMtxTgYGAZI54qbIAKSqPP1LiPY/fgboNJGXonkbyfEd8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382511;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=NLaeuegwO3iSY/B+ZCGK2WbzAZDIvp3xI1OnzU25t8U=;
	b=ygAaoN6H6tdlbyfZV3hahwqoUuwyQM6IzOj4aVBL5htcBZDah96IAhPhVtarphuczKHG
	 vGnEo/CD5BKirXCNIDygzkr6F4Jkgd9zNOrY9cNQejQXC3DVzjjWLQ35gjyf89R4wJvyK
	 bPyrtWbVIKrax40HhMVDo1JeHc8Haz4nLsW9jbqBD2gopQB2rRSpiLp4NuvdX0u5Dxb05
	 imTj/nXvSPGAW7CTE983vBbv/rBGM+oObB9XII35ncJ8bJuGJJkGRiUeoKugYD30fsaKo
	 YSO7m2RDc2t316t2TMrlTtJ7w+/VpkqEZqkK94b9p0wzM3hwjZwT/5elfISzky5woDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jCYBlXJx;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC11606A683;
	Fri,  4 Dec 2026 11:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC11606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jCYBlXJx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 06FD3C026D8;
	Fri,  4 Dec 2026 11:08:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2AC26603C4;
	Fri,  4 Dec 2026 11:08:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1E8AA11EA1964;
	Fri, 04 Dec 2026 12:08:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796382507; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=NLaeuegwO3iSY/B+ZCGK2WbzAZDIvp3xI1OnzU25t8U=;
	b=jCYBlXJx0qCgwxKdRvxLDsKUIqDzosOr7qtI3rz3Ni0j+roNH54axl3qU0ylbxZQzV62lV
	8WwpZvXNfFN8EYqHq0shTFRuTHISvsIEi48BuqN9ATyCU8/287XncelVzy5spqDAaLZwu5
	ytBtZWM4moOFhRjHAr28lxeCSoWRog7ZjGp4v4iDRMqTSdZBlmhVF4650O5PLdlAhKstk4
	7sHjrNZC7zhPsd0EZ7UD8ZJ/uVN67uJBisA36FpP7a9qVXOsspQRbL1Ec2ljTEWDG3wjXq
	Hc9ozhEDnHneUZchgJrigKZAM2OnS1MPDip1u0HzbkkJES0kHbnGpngE/2zIgA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Fri, 04 Dec 2026 12:08:13 +0100
Subject: [PATCH] mtd: spi-nor: Report missing SR2 support as -EOPNOTSUPP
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-winbond-upstreaming-fix-sr2-einval-v1-1-ab136bfb2129@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2NQQqDQAwAvyI5G9gNpWK/UnrY1agBGyWxtiD+v
 YvHgWHmAGcTdnhUBxjv4rJogVhX0E1JR0bpCwMFukcKN/yK5kV7/Ky+Gae36IiD/NCNkEX3NGP
 bUGhjzqGLA5TQalyMa/J8necfX3CFJ3QAAAA=
X-Change-ID: 20261204-winbond-upstreaming-fix-sr2-einval-972091bb0c1f
To: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

Commit 63489002d397 ("mtd: spi-nor: Refactor Read Status/Write Status
support") made spi_nor_read_sr2() return -EINVAL when opcodes.read_sr2
is unset. This does not only happen with flashes lacking SR2, but also
when the controller cannot issue the read opcode.

The OTP NVMEM registration path treats -EOPNOTSUPP as "OTP unsupported"
and ignores it, but not -EINVAL. Probe may therefore fail on Intel SPI
platforms with chips featuring an OTP region.

Return -EOPNOTSUPP instead, restoring the v7.3 behaviour for
spi_nor_otp_is_locked_sr2().

Fixes: 63489002d397 ("mtd: spi-nor: Refactor Read Status/Write Status support")
Cc: stable@vger.kernel.org
Reported-by: Alan Borzeszkowski <alan.borzeszkowski@linux.intel.com>
Closes: https://lore.kernel.org/linux-mtd/111cfeb5ffc603883b6573c62e49675bc3924b0a.camel@linux.intel.com/
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Build tested only.
---
 drivers/mtd/spi-nor/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/spi-nor/core.c b/drivers/mtd/spi-nor/core.c
index a04d22d2e2e1..2374e1f5fadb 100644
--- a/drivers/mtd/spi-nor/core.c
+++ b/drivers/mtd/spi-nor/core.c
@@ -842,7 +842,7 @@ int spi_nor_read_sr2(struct spi_nor *nor, u8 *sr2)
 	struct spi_nor_flash_parameter *params = nor->params;
 
 	if (!params->opcodes.read_sr2)
-		return -EINVAL;
+		return -EOPNOTSUPP;
 
 	return spi_nor_read_sr_ll(nor, params->opcodes.read_sr2, sr2, 1);
 }

---
base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
change-id: 20261204-winbond-upstreaming-fix-sr2-einval-972091bb0c1f

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>

