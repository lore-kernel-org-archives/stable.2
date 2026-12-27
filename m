Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365263;
	b=dpiwxYH0GzArQSqdh8z1L5Vy7BDHjrdzN3/WrIpU4SxojG8pXnCbHQbfZrcAYEOcTllZ
	 NJMeCsi0DkUZOV/nRrixQULYqnGk7Y3gZ12sHWzPxGE89Tr04dsePofuup23136paznZS
	 c1I8TjhzSEs94v+S6sVH1TGTShfrSMbXzwG9+0OcmfJ+KjbHubCZ6XcOHsDb0R3juunaK
	 pm7EzVKpYI1vxGeTCMfYsA/4pAB18SCic9D74bliUgi0w2VVTtMbvcux5kl4brpnSqZyU
	 2ujxfPFUPgWxT8VLu3kE5eTRMzgJsZxaUbRNUTv8AOKOachvmf0/Y0+snOYMYWV4QRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365263;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=C/KaRsg97CK5H/VIiWSDaaomrQRFcVLZzu2AY5rna3k=;
	b=fjB8vpRvmKgE/Fl95Ac1apa3Jp4p9oqNiUX4/X3qMZmrorwtGV923YtuoeNeFRN/p7YU
	 9ASy+e/wa06U6NdMi5SbZTQUDdcRV7ocdu5tLE97tkXnu+FHYAuhh0xw3xNRXBhA8iE59
	 yqMr/2K2SscLnabWvltj4uzAmkFwAy5iwn9Op/iZE8Fj98kpX+xXL1aJ3KHfH9tHETYtm
	 KurfouBSfvxwC25Q97aaqeiaNXoO7dK20mI06hXXt7HHSevTweowCKKdDDIxoIlMw7qJc
	 qspWMxpEfyhZiIdxI63RnHIBX9euY1BEPCqN7M7Zu4s0TWTRi6R4Gff0e/7FrkDpkVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Quju5JN3;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE667606A31F;
	Sun, 27 Dec 2026 09:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE667606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Quju5JN3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=C/
	KaRsg97CK5H/VIiWSDaaomrQRFcVLZzu2AY5rna3k=; b=Quju5JN3DWFLNIB8uq
	oAtqSdB7N9iDUddqlM7/M2PNqGbqXoBZ9ud1R91gnu6jqtrUtAKSVAokupBkUO3z
	BM0wDFCwuwvqOca/O6Ug1ep/3Nk0pn6wH4qDkzYlaYIdo43b8ITC1UW4DJev0sCT
	rpK/Qcb+DKpZkzZBN7XGj9yaQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3t3814DBrTsMeSA--.32750S2;
	Sun, 27 Dec 2026 17:53:57 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Alexander Usyskin <alexander.usyskin@intel.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mei: gsc: call mei_register() before IRQ and polling setup
Date: Sun, 27 Dec 2026 17:53:57 +0800
Message-ID: <20261227095357.1925869-1-junlin_0118@163.com>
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
X-CM-TRANSID:_____wD3t3814DBrTsMeSA--.32750S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw4fKw47GFyUtw17WFykKrg_yoW5XrW5pF
	Z3Wa45trW2vw45uFW3ZF1DJa4UK3y8Ga1ruFyxGw10kFn0ka4ftFWj9a4Ut3W5AFW8XF1U
	X3W5tw18u39xtrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jytCwUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+BYsv2sw4Da1jQAA3I

mei_gsc_probe() starts the polling kthread or calls
devm_request_threaded_irq() before calling mei_register(). Once
device_initialize() runs inside mei_register(), any later failure
calls put_device(), which frees dev (and the embedded hw structure)
via mei_device_release(). On return, the deinterrupt error path
dereferences the freed hw and dev in mei_me_hw_use_polling(hw) and
devm_free_irq(), while an active IRQ handler or polling kthread can
also continue accessing freed dev.

Move mei_register() before polling thread creation and IRQ
registration, matching mei_csc_probe(), mei_me_probe(), and
mei_txe_probe(), and call mei_deregister() if thread or IRQ setup
fails. Userspace opens are rejected until mei_start() sets
MEI_DEV_ENABLED.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 7704e6be4ed2 ("mei: hook mei_device on class device")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/misc/mei/gsc-me.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/misc/mei/gsc-me.c b/drivers/misc/mei/gsc-me.c
index b38ddb0..1ecda25 100644
--- a/drivers/misc/mei/gsc-me.c
+++ b/drivers/misc/mei/gsc-me.c
@@ -83,6 +83,10 @@ static int mei_gsc_probe(struct auxiliary_device *aux_dev,
 		dev->pxp_mode = MEI_DEV_PXP_INIT;
 	}
 
+	ret = mei_register(dev, device);
+	if (ret)
+		goto err;
+
 	/* use polling */
 	if (mei_me_hw_use_polling(hw)) {
 		mei_disable_interrupts(dev);
@@ -94,7 +98,7 @@ static int mei_gsc_probe(struct auxiliary_device *aux_dev,
 		if (IS_ERR(hw->polling_thread)) {
 			ret = PTR_ERR(hw->polling_thread);
 			dev_err(device, "unable to create kernel thread: %d\n", ret);
-			goto err;
+			goto deregister;
 		}
 	} else {
 		ret = devm_request_threaded_irq(device, hw->irq,
@@ -102,13 +106,9 @@ static int mei_gsc_probe(struct auxiliary_device *aux_dev,
 						mei_me_irq_thread_handler,
 						IRQF_ONESHOT, KBUILD_MODNAME, dev);
 		if (ret)
-			goto err;
+			goto deregister;
 	}
 
-	ret = mei_register(dev, device);
-	if (ret)
-		goto deinterrupt;
-
 	pm_runtime_get_noresume(device);
 	pm_runtime_set_active(device);
 	pm_runtime_enable(device);
@@ -126,9 +126,8 @@ static int mei_gsc_probe(struct auxiliary_device *aux_dev,
 	pm_runtime_put_noidle(device);
 	return 0;
 
-deinterrupt:
-	if (!mei_me_hw_use_polling(hw))
-		devm_free_irq(device, hw->irq, dev);
+deregister:
+	mei_deregister(dev);
 err:
 	dev_err(device, "probe failed: %d\n", ret);
 	dev_set_drvdata(device, NULL);
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

