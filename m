Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656967;
	b=Mx2C0tUJNq9aI57De0VQ0UCFwi7TbevyTM754p0hOe7IGVz8fESgp8SKcSTqryBFcUYN
	 KCqwsbk7I/f/ZaHTbZqE5P5xeHxeVugE08vJTa5a8pGacxdi0EiJK/azOlv3v8pGan9Ef
	 IAg9qRkGbmZU+hvWJBlvgtLaPYwCQIvOqKYkaK3dY3g2jTy+szEFuz3SRzfzYRojQQmft
	 Z6+Z7jUqE0tVDMashtUz4jxrVq9X7ptFn9PCCFpfkypsVCvWQVNAXQaPRYgN+FN4FfZzj
	 9NfSMOVp9rylGciGBdtBarWaPTJTy8IVZtpb8v+Y5rMnsAIsGiI1R3Nuiiwa8L6etSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=csx2KwAZdScCD86cflbfXcEhpZHmWXuUQjVGc3bVjms=;
	b=mUXnvJXHNTAmJpZFdVFKfEl9VfpQ2Dqcy+9J5IWraiS6cxDcRAOStZ7qfoum7u9RhsQB
	 6F0gaKlVUV/NCyRfY6x8EYrDSNQG1D9ub6aYRJtEuhkLVFCf7GoT7wW9SFEK4SEl2TBO6
	 VsYHvIyc1CTTypukhwmRwC65UhSpCCqdF1+4ijOO4k7QsYybNS9yQBs8+vLpVmKefLzIP
	 7QSFr3CCatUcIq7RQNXFpHaUjS9hf7HQCMp0rmC8HbZyOppuZoVMjSpANHTayalEQq1hn
	 1XSr5imnXYx2J1OfQD0wkoMniC8IP4WWXeAI70ZPu6O/p1WP8Cd1BJsS6jrUYKLMeUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKVoHSvn;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483C4606A692
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 15:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483C4606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKVoHSvn
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so23604315e9.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 07:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656957; x=1797261757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=csx2KwAZdScCD86cflbfXcEhpZHmWXuUQjVGc3bVjms=;
        b=nKVoHSvnLkI+YWDRUAE46or6EAf9P+J6UwI2ZNuYV5QDSkKr6t76JvU3waI0CBnjBW
         qxNI4t/MNtjWfRLYggB2pRgP0EE5rKfomQA8iibtaRe1ZkksUZtHczEvvswusw3jt/xu
         jRRdz4wp378odBuwIzXKQk1OtLcI9aW5Le1yHw8pmph1eFNnxJpMdyXKTrjTY4usYd3Y
         bEQbYP2d/iyyKqI7OV+Tlm5cv2kdj1gc1jS8AfBhR9ZVKSuW+c7KM+QSZ6QvtPYK6uQk
         0PxgxNBXAuVco3uJAFv21DwGpYLfYj8fPoIh9cpXXHOfG7vFMMiT1I5kWfT5pwLfpeuu
         m4bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656957; x=1797261757;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csx2KwAZdScCD86cflbfXcEhpZHmWXuUQjVGc3bVjms=;
        b=A/li4jgBWCQCIZ15iaQTI2c4PP2xCVLApomfSDSr2JKbc0HvV9fUAsa4dfD3EINtWQ
         935Xil2PmFxx+kNWbiyOjQx87PkIZva5p90qRjQhJ4mzEZHuvDHJ0nMjW08PsncuJvcF
         IaTsL5UuPLox4slpapEry3XgebQnHUa37SwIyvaL7uDOKWfXxCR+2HwjsUE3mqN1L2aQ
         LdWAQyy9N6q+exkIDZ//SS2kSMfNlplDgAuNJUJx5FTjUGoM5jOTwx6VGej1c7HoVmdC
         qSbaml5GEsYfXntCaPfhdd3HCqmZUzz1/ga7kwHxvsm21l6ny45vsxh57UV/gy/GrpdV
         TLBA==
X-Forwarded-Encrypted: i=1; AL+hErFQz7KFohxKsnAsX+qoUeeollXKHzH83on2A8MmHbuSmrs/YHtrtcE7grpvFdZB9oYtrGdIFsg=@vger.kernel.org
X-Gm-Message-State: APuU4Z931lmjdz8z4In+b0Epo7CSRs3HV0BqLw5KaANCDQfh4sPf88vC
	xZmbCiQxySkG7LidII0i+bTlSHou0kyvfxXqSY+Ae/l6n8xklEjhRKr2
X-Gm-Gg: AZFdTZe06f1AiA43G3mmh82lN3pE2jwpBkbxdLCM5+qLNxO9bHNjKAN91yAPiS3XycN
	owBLh8Q88f3Wn7v4wgpOtuJ2jNsVpwL3cYaaRWRDkIAgBVKWypAULoCsV7ni12fXJu8In47dnO2
	kkg4/ErdyciL1oxJnXHckK/eclXZq26h7NAk43moDoVe/npx07iLbKqXcFW5X1QmnhF57tFlQgY
	jH9Ncf3umAPNg7+78dbcbmmIiNOgZJ1wjeh4uGmjB6YaaV9uArdAkVA07Wc3IBG0X6FShPgmvt/
	NXWQKcl2/rjrtTEGqPHWqfSRG5UJG/TFh2aUj/ck5+QijRvqr//fPOnKxY315DE6e6IpWH5GnK0
	SsLO3LJ3nVBx34HnnRjtfEw4tOAXJiqQOpUqh8Z/WsPieqU3FGy01V7fXfC/7FOxrPy5Xg2Qtb7
	43ZSt57eCGP+VR1we56gVjJga48C63mUta1NxzWNTIqVSlL/Gspy2WmXIGcKnZmElKJObm6zM/h
	ePa12ybMkHeZql58g5qkd8H+go5DKe7pQZGVE+oo4ZGSPqEQMgsdZYKmnYbEDvxQzcDSIdmd1rr
	OW6YUZj9o/znt30eQ2KEhMZRx0YTSKxKiT2cRyWG1dX4ge67+jJKKePPdcsLG9Py6Ws9Y1GpUMM
	svV0ZfK4C1EVkqYlKYolZ0v4T8ISB0MQ=
X-Received: by 2002:a05:600c:4505:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bbeb8e0e7dmr228915595e9.25.1796656956468;
        Mon, 07 Dec 2026 07:22:36 -0800 (PST)
Received: from fedora.homenet.telecomitalia.it (host-79-29-251-162.business.telecomitalia.it. [79.29.251.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm27287543f8f.41.2026.12.07.07.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:22:36 -0800 (PST)
From: Lorenzo Ferrari <loreferro01@gmail.com>
To: Bin Liu <b-liu@ti.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Rajan Yadav <rajanyadav0307@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Lorenzo Ferrari <loreferro01@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: musb: mediatek: Release the usb_phy before unregistering it
Date: Mon,  7 Dec 2026 16:22:17 +0100
Message-ID: <20261207152217.23218-1-loreferro01@gmail.com>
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

mtk_musb_probe() creates a usb_phy_generic device and takes a reference
to it with devm_usb_get_phy(). On removal, and on the probe error paths,
the device is unregistered before the reference is dropped:

1. mtk_musb_remove() unregisters the usb_phy_generic device, which
   frees its struct usb_phy.
2. devres then calls devm_usb_phy_release(), and usb_put_phy() reads
   the freed usb_phy: use-after-free, then a NULL pointer dereference.

Reproduced in QEMU with KASAN and a test module that registers and
unbinds a device laid out like mtk_musb_probe()/mtk_musb_remove():

  BUG: KASAN: slab-use-after-free in devm_usb_phy_release+0xfa/0x110
  Read of size 8 at addr ffff888009c9c038 by task sh/81
  Call Trace:
   devm_usb_phy_release
   release_nodes
   devres_release_all
   device_unbind_cleanup
   device_release_driver_internal
   unbind_store

Unregister the device with a devm action registered before
devm_usb_get_phy(). devres releases in reverse order, so the reference
is dropped first, and the usb_phy stays valid until then.

Rajan Yadav pointed out this problem while fixing the same one in the
sunxi glue.

Fixes: 0990366bab3c ("usb: musb: Add support for MediaTek musb controller")
Cc: stable@vger.kernel.org
Reported-by: Rajan Yadav <rajanyadav0307@gmail.com>
Link: https://lore.kernel.org/all/20261110-musb-sunxi-unbind-v1-0-d821584fc4a4@gmail.com/
Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Lorenzo Ferrari <loreferro01@gmail.com>
---
Found by code inspection, after the same issue in sunxi.c. Not tested
on MediaTek hardware.

With this patch, the test module above gives no KASAN report on unbind,
on rmmod, or when probe fails at the clk_bulk_prepare_enable() or
musb-hdrc registration step. devres drops the reference before the
device is unregistered, no usb_phy_generic device is left behind, and
the musb-hdrc child can be unbound and bound again. The same holds over
ten unbind/bind cycles with lockdep, DEBUG_ATOMIC_SLEEP,
DETECT_HUNG_TASK and DEBUG_OBJECTS enabled.

Compile-tested with W=1 for ARM (multi_v7_defconfig, clang) and x86_64
(COMPILE_TEST).

 drivers/usb/musb/mediatek.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/musb/mediatek.c b/drivers/usb/musb/mediatek.c
index 45eea9aaa8..a3821505dd 100644
--- a/drivers/usb/musb/mediatek.c
+++ b/drivers/usb/musb/mediatek.c
@@ -397,6 +397,11 @@ static const struct platform_device_info mtk_dev_info = {
 	.dma_mask = DMA_BIT_MASK(32),
 };
 
+static void mtk_musb_unregister_usb_phy(void *usb_phy)
+{
+	usb_phy_generic_unregister(usb_phy);
+}
+
 static int mtk_musb_probe(struct platform_device *pdev)
 {
 	struct musb_hdrc_platform_data *pdata;
@@ -461,11 +466,20 @@ static int mtk_musb_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(glue->usb_phy),
 				"fail to registering usb-phy\n");
 
+	/*
+	 * Registered before devm_usb_get_phy(), so that devres drops the
+	 * reference to the PHY before the PHY device is unregistered.
+	 */
+	ret = devm_add_action_or_reset(dev, mtk_musb_unregister_usb_phy,
+				       glue->usb_phy);
+	if (ret)
+		return ret;
+
 	glue->xceiv = devm_usb_get_phy(dev, USB_PHY_TYPE_USB2);
 	if (IS_ERR(glue->xceiv)) {
 		ret = PTR_ERR(glue->xceiv);
 		dev_err(dev, "fail to getting usb-phy %d\n", ret);
-		goto err_unregister_usb_phy;
+		return ret;
 	}
 
 	platform_set_drvdata(pdev, glue);
@@ -499,18 +513,14 @@ static int mtk_musb_probe(struct platform_device *pdev)
 err_enable_clk:
 	pm_runtime_put_sync(dev);
 	pm_runtime_disable(dev);
-err_unregister_usb_phy:
-	usb_phy_generic_unregister(glue->usb_phy);
 	return ret;
 }
 
 static void mtk_musb_remove(struct platform_device *pdev)
 {
 	struct mtk_glue *glue = platform_get_drvdata(pdev);
-	struct platform_device *usb_phy = glue->usb_phy;
 
 	platform_device_unregister(glue->musb_pdev);
-	usb_phy_generic_unregister(usb_phy);
 }
 
 #ifdef CONFIG_OF

base-commit: 4405c18c95d2d0f99f6c581ef0ee8591a1aa6ccd
-- 
2.56.1

