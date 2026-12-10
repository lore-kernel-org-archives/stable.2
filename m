Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902659;
	b=YX0D7VVvVJmJWnhVIIv10NTMhEOyn4IPSsGzKj/dl+ipx5Q9xlf0Z/0C//5dzB4XvcnG
	 o4KY+CcaLn5u5scAHSsRkbbDCko3yioWbDsUHRky8G/wTzes4uyC6OiP25DRHSPf44rVU
	 A1EcjMX93AwXNxNGIRW4A9dq4DXP7qSQre1JARV1NBhPslqQt/3SJx+sccyyhaoaKvSrv
	 Dd8+zwQhlvvy2+kOhd2UhVnH9utm8jAeooA+TWEfe4hf1wlzX66W01QvIHNz07CmzWPzH
	 Ye+b2A/SUhp4sYGCtMQkO3vUeD7qt1A2KF07dr2eUV3sn1RWpMEG3W5QPskIu567xWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902659;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=WSiP6fOSG2di45hqoNuQAMHLr91IyFXuGleKiY7xggs=;
	b=XBp9+9fsm/frlAao+MCIHHMJKooiWcOxMVuzlSDs605QKDIbGZtgHe4tUGOoh60+pdA3
	 b9qG7HVhcQ0TuaLePYTR8IoL0XZV3ndY3T6+gbypEF+TDngS3aBdunzcnFnhbfdDaXfsA
	 EQwfO8ggXAsfiPjsEccsz8v/hOjtbfi1Y13k3ytu2yp5RoxYg+zSZD4UjwwoXY5zm19wu
	 8MjnIs3ovz+1V4uPSxNPe597IgwK3Xv8LQfBKUMMUtWSPkhQ8851tTvEtGFMV4CIBJGWC
	 frN6jRvHsTAiAl3KD8ejQtyod5geXaPjJCvMq3FA3NTj4tTDXeJ8nYPz7O5QWdbWifA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0Uo3+3bX;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F231606A31A;
	Thu, 10 Dec 2026 11:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F231606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0Uo3+3bX
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id F0D3C4E4194C;
	Thu, 10 Dec 2026 11:37:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C509C604ED;
	Thu, 10 Dec 2026 11:37:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8CFFE11ED1F9B;
	Thu, 10 Dec 2026 12:37:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796902651; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=WSiP6fOSG2di45hqoNuQAMHLr91IyFXuGleKiY7xggs=;
	b=0Uo3+3bXFlrj4A2zoU0DAOzsYyr3GLGJ7d07fGetmKelLj+Hp/5XpUnBFrFGtGI/XqB/yM
	TPy/osSW3BoLjo091YN45VtbPZ5BaVqWEZDvEI7tI9WIIAusjvmMZHQKNfLhcvORTv1Iez
	imJfDLPeFfWfg/RpRen/VhV2Y8v8gb2QSENuB1RPX2lm2tIKrhhONDScEmlsaOf1NgrrUx
	R3G0NvaiK+XXpcPoJlQJV1+CTfbfd9xD9wwUW0+MRrewxRw2z5R9TNNaiwQPxMk4GeVMno
	5uXV88rMzYe0E0SA2g/i2Dn+eQmKtcQctPGbdQumLKErduO60Ohn32UnJ466jQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v4 0/4] mtd: rawnand: cadence: Misc fixes
Date: Thu, 10 Dec 2026 12:37:20 +0100
Message-Id: <20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OSw6CMBCA4auQrq3pFCjWlfcwLvoCmkhLWkQN4
 e4WNmpcyPKfSb6ZCUUTrInomE0omNFG612KYpch1QrXGGx1akQJZQDAcW9C9PjWxyEY0VnX4CD
 uTjiNa/swEdeyyqUuOdOgUFL6YNZFQs6X1K2Ngw/P9eAIy3S7PQImmChesgJkWRJ1kt4PV+v2y
 ndo0Uf6IdLiv0iTyLiWUAlNKql/xfwtUrLhxzyJh0JTxhlRpIJvcZ7nF0qhjrF0AQAA
X-Change-ID: 20261119-perso-upstreaming-rawnand-fixes-fb73bd596d1c
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

Small series fixing a report dating from September on the Cadence
controller.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Changes in v4:
- Fix the resizing logic.
- Make sure we do not copy stale OOB data.
- Serialize the resize to avoid a possible UAF.
- Link to v3: https://lore.kernel.org/r/20261209-perso-upstreaming-rawnand-fixes-v3-0-84d26960c071@bootlin.com

Changes in v3:
- Drop a patch that has been applied (from Frank Li).
- Rebase on top of nand/next, fixed, conflicts.
- Link to v2: https://lore.kernel.org/r/20261124-perso-upstreaming-rawnand-fixes-v2-0-69db17ad07bd@bootlin.com

Changes in v2:
- Add a patch resizing the bounce buffer before the BBT scan, which
  fixes a potential heap buffer overflow reported by Sashiko.
- Convert the buffer mapping in cadence_nand_slave_dma_transfer()
  to dmaengine_get_dma_device() so both ends of the transfer are mapped
  against the same device, again as suggested by Sashiko.
- Link to v1: https://lore.kernel.org/r/20261119-perso-upstreaming-rawnand-fixes-v1-0-0c95641b550c@bootlin.com

---
Miquel Raynal (4):
      mtd: rawnand: cadence: Fix DMA device dereference when DMA is disabled
      mtd: rawnand: cadence: Only copy the delivered OOB bytes
      mtd: rawnand: cadence: Size the bounce buffer correctly
      mtd: rawnand: cadence: Serialize the bounce buffer resize

 drivers/mtd/nand/raw/cadence-nand-controller.c | 63 ++++++++++++++++----------
 1 file changed, 39 insertions(+), 24 deletions(-)
---
base-commit: 91d67e9cb907c85ad19e23bbb5657f467833c532
change-id: 20261119-perso-upstreaming-rawnand-fixes-fb73bd596d1c

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>

