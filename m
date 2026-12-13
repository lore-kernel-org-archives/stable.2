Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172631;
	b=A+V6ukDjFFLa+nf6GBoK34KS0k8rpNuCO0qSx0EQplfsplb3YS1dSZR2GemliQN3TFq5
	 7nE4D7tMHoQF0evhg/rHFnCzv/mSCf78YdijuJVHnXhVc2xHISW6XhMgefvCo41Ykay07
	 eAv3Eb6NhxDxfC5lwOW3nPiQyH+bS2xlgn/KNuTJWQcLut5kP5KtMpvBGTWTMjfhiEfRy
	 x8zo/LB1LsLiQnJEk3GU5ashWxYVp+fXVREIaCcEvYAA9cnZIte86ABHC0Ps6KTbqGcCX
	 gPUBIaqaZVcdJdZoPv1CWy7Y8dkT+VtlGfx6ILOIh9xxWsEEPeR/reROrQy/W+PWD2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172631;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=wlBA+g4TFRaxNv5UsqePGEjlpONDf2/h41FEBHtpsrU=;
	b=URdC3nA50LQ/I9cQg01Ajwza35F6bi9a89cv10HUjJJgfIH15+Tot8yNiKERpC8av2l0
	 iLejNGIrnv99OIX+K1C2gSMdIodLN+iK8U89LHgvPl8c5ufCLHLbLNRsdJBIhrRJ0an71
	 kZGMLdgt87vgIKdm6YPvJOXvm7m97qpm12crGNKLpJ+1KKJ+MFV6GfZVjs1rFanmsVHvC
	 IJDpshQfwlwEGKpKdBQQUTTnzhs8sAndeRQhlywX0hOu/23d4GDsfqJ0Fvn13yBRSk1Xw
	 G5A1Aap8qSe36jdlhjlZaZ0J3p3iWGR+MEGOZDGR+hkaunRATW0gAEBVqay4YmGXeTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LwIPqkKH;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8263606A31D;
	Sun, 13 Dec 2026 14:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8263606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LwIPqkKH
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70bb3fd2c;
	Sun, 13 Dec 2026 22:37:01 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mtd: spear_smi: initialize the wait queue before requesting the IRQ
Date: Sun, 13 Dec 2026 22:37:01 +0800
Message-ID: <20261213143701.1154661-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26fd5f1d703a1kunm019bc74315d431
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaH0hJVh8YTUNLQkodHUJDTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=LwIPqkKHcMdEGWCdbcPgIwkEu0rotoSdXZ3ceYxSyo1z2OXiCbE8+qaszw7jAMRDGs2NN3qwDXqmXcZ2jNhaI55z76oWpqdtHYlDJpkqHkxkVDy6IhH0r6fDHmApvF8N1yic8osk2RvnEsEVveZ9ktavBPG1FBaAA/utFEHryEw=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=wlBA+g4TFRaxNv5UsqePGEjlpONDf2/h41FEBHtpsrU=;
	h=date:mime-version:subject:message-id:from;

devm_request_irq() starts the interrupt before cmd_complete is
initialized, so a pending SMI interrupt left by the bootloader runs
spear_smi_int_handler() and wakes an all-zero wait queue.  Initialize
the mutex, wait queue and hardware before requesting the IRQ.

Fixes: f18dbbb1bfe0 ("mtd: ST SPEAr: Add SMI driver for serial NOR flash")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on an x86_64 v7.3 KASAN+LOCKDEP guest with a synthetic SMI device
(MMIO page + virtual IRQ) and the unmodified driver built out-of-tree:
a pending SMI interrupt in the probe window crashed 3/3; this patch
completed the same probe 2/2 with no report.

Crash signature observed in the window (full log in the private report):

  BUG: KASAN: null-ptr-deref in __wake_up_common+0x62/0x110
  Read of size 8 at addr 0000000000000000 by task swapper/1/0
  __wake_up_common+0x62/0x110
  __wake_up+0x36/0x60
  spear_smi_int_handler+0x6e/0x80 [spear_smi]
  Kernel panic - not syncing: Fatal exception in interrupt
 drivers/mtd/devices/spear_smi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/devices/spear_smi.c b/drivers/mtd/devices/spear_smi.c
index dc66ed852d80..2670679463a9 100644
--- a/drivers/mtd/devices/spear_smi.c
+++ b/drivers/mtd/devices/spear_smi.c
@@ -998,6 +998,10 @@ static int spear_smi_probe(struct platform_device *pdev)
 		goto err;
 	}
 
+	mutex_init(&dev->lock);
+	init_waitqueue_head(&dev->cmd_complete);
+	spear_smi_hw_init(dev);
+
 	ret = devm_request_irq(&pdev->dev, irq, spear_smi_int_handler, 0,
 			       pdev->name, dev);
 	if (ret) {
@@ -1005,9 +1009,6 @@ static int spear_smi_probe(struct platform_device *pdev)
 		goto err;
 	}
 
-	mutex_init(&dev->lock);
-	init_waitqueue_head(&dev->cmd_complete);
-	spear_smi_hw_init(dev);
 	platform_set_drvdata(pdev, dev);
 
 	/* loop for each serial nor-flash which is connected to smi */
-- 
2.43.0

