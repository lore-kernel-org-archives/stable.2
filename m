Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953799;
	b=3CaCvW0BNEQwTTkiyBKJcwj2jBjPXtG1qMYMNZV8uVf6wh3mVJw8owaSD8B0YNOnD3rd
	 vREEDL13MPWablktcbiB9jTscLD9/WTHvwIR8LVjNKtep0f9cYS6oBpWeU7I+DAznac0p
	 htVLUqF52gNnwX5LF7na9/z/+oKRG5V7SYPutHCV9GKLPvMQDbgIe5dB6vQD5/UPqY2x7
	 YJ7bbySYzFdCDAcmFOwluRfk6zLvW+XLy1Z/q0+9as/dI6rRX6yL61OIgbZYItidtyH1f
	 0JFZMXisqUvQBpJOxa9zUS+U+EBFZUNcrSVCaNSyNrbaJ9BDapRWF2dFUoIPWpfxQhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gP2gQeOEWaxoCh/aOR36DjBnwqsSV1hvbBV7wVxUwVQ=;
	b=oEKjisJfnpeQ/LHDSpXaNCdyoMnaz9+nAOudFmYx26tekneXOs1+T9wS/+SArq8fimst
	 1wk50HNNdb9hXy3C2ihFStDaEMWOGkVm7E9FQRrdze9K6bM/00v+eGju7uGt3iorLXY2Z
	 EfIwzbp2qQSzuPOHChuBx0QAlKJpLnK+TkM0I2Uk7RKZlDIAicqwNZtNOfSa1a3JlsaFX
	 kaOzSMBD8CrZqJSkIcoSyZzSMF3r28kHbP3JgTWCbrvnienBe3NuyrJwYRuqBTsnYCoD8
	 yRr3c6dJyLiEVoh/kQPipLB3BQ3J8OT4gP/wLy0C9XPc0JnDZa+BepHsCH2qJiIwdjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7931ZWs;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF27606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7931ZWs
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so611607eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953798; x=1797558598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gP2gQeOEWaxoCh/aOR36DjBnwqsSV1hvbBV7wVxUwVQ=;
        b=z7931ZWsaz3U+M5gv8ss9uMeUE0fURw+Lnu4Bep6HxnR9K+8OCsc8mk0pDPLD/F7Ld
         RBxWR1uANyn0loyg4Bihaq6z2cycJpsbU+xXCX1oplyEQfiMv2gt2L4gmwmzSpll0gHE
         KGp3z6MTnm9lPtAlQ3uAhkHtUBaYtd/mDjhzc3WEDWwYlRRWz6K7I9GDoaGqONyN8HLu
         xEivNkU/jVNFKcGNj3iw0CphuNYgkfmMQapRvrv5dx8Wtz5XYMnPZYmFLm5ttSI08ZES
         qr/oUFcSRbRSxgQU16oirtxHCX/+bXducNxfYun5Maj38k2H6P0Vbe9yc/7dubpifMLZ
         Nzcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953798; x=1797558598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gP2gQeOEWaxoCh/aOR36DjBnwqsSV1hvbBV7wVxUwVQ=;
        b=mz1n16WJ8RPLnTYU3+NxD+qrP1c4r9H5I/B5SrLoC7d79bXrX3x5MXEFDJIXMFpU4P
         8pA26bzAMDCveDbmKepfAQVBB+kDER/rkiWbNuev4gOj1Y9MZUVdUE4oZhh1t9o4xW1/
         +sRASzw+VVH59qKcMCVFCNd0raCXe/kjSi2KpZMH78d7VSngcFYuqISiEzUHJYut8HYm
         ifP8km8zf1MKqFeiakU7373bJLfEgkR3LJ8nalXktpKHl2HoerGfsBndjDfIPV/Lp4dA
         A1hdG1pEWY3bUJ2jylJeHmxU/g44yBq/iKZLMQCtMiCYmuJSGUDZWk0BKR3S78uvvUsP
         Eq6A==
X-Forwarded-Encrypted: i=1; AL+hErEQ7g25yXkMB8dX36KEguRnxwFsyHXxahVZUQa2AqubHBUjjUhKKuj3/Kzjz3KsG8zXURh1OtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJcohjrZj+pydv508GP7C8z4IeKBQ744gBWukRK86xhg72vCG1
	kj8QVnst5lmTX5EZ9CDm1gt0bmuY6eH8vc4BsRFFWQB3tMsqQdNAzT1L
X-Gm-Gg: AZFdTZe0ir6uxFNtS2aB6OZ7k3AC3LYaXGb8Cn+Gy+JN4GZ3cQdS52HaABo0g/H0ACR
	BxWVN4SA8khsDHtEfA1N67DjbD+pThXyLKahZVr7NHgL4KoSn4+/ADry8gKqMVjY0BsL2o/rxuu
	5EdjMeBO4tXecssKJE5AVJZ1hncMpVA45l4pTnnfNjqZBS0273nGJ22xYs0+qBFAiAZrkgD6BNG
	eeGk+WK7hVjg/ktNAxTFzKu3Vq2gitM+/bQ3LJ/FNxpiHMw+83tKE5iDLJrwzQ+MWOHht6PLSLx
	umkZIzcIycGar5ubp1DQKGKDAtUgDk++G3coBkzxwJUEcq8m5WD2Aoktstz8RQrwwVmRDh0bB9L
	FOxpQGixktaXwKT1B61E+UgX3bmtioMYOKNK7H9Q3pNMUZh394kbTKcj8zln+gikHTLN/mgWoO3
	uN8a8MTeoJUoyTbyyQAvpQSfusiryimdTPZbilhEMZYne5rvbrge9KI7C883FHOxmPf8Z0tJ/pO
	+QVmN1No38ERFwtJEcVZ/ZzHWPc3GzFz2B0qRTRYNctACQxOXauEAdu4AvTccXP0MQCtb4SZluZ
	DV7rAVZ0O3ikzWKZP5DkXlefTceN44DsL4of
X-Received: by 2002:a05:7300:1894:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-389e35db59dmr956889eec.13.1796953798247;
        Thu, 10 Dec 2026 17:49:58 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm808354eec.2.2026.12.10.17.49.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:58 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless 2/2] wifi: mt76: mt7996: balance HIF2 device refs on probe/remove
Date: Thu, 10 Dec 2026 17:49:47 -0800
Message-ID: <20261211014947.2958579-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014947.2958579-1-yyh94306@gmail.com>
References: <20261211014947.2958579-1-yyh94306@gmail.com>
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

In mt7996_pci_probe(), errors between mt7996_pci_init_hif2() and IRQ
setup jump to free_wed_or_irq_vector or free_device, skipping the
put_device() under free_hif2 and leaking the secondary PCI device
reference. In mt7996_pci_remove(), dropping the HIF2 device reference
before mt7996_unregister_device() releases the reference while primary
teardown is still running, and dereferencing dev->hif2->dev outside
hif_lock relies on devm-managed secondary driver memory.

Record the referenced struct device pointer on dev->hif2_dev while
holding hif_lock in mt7996_pci_get_hif2(), release it under free_device
in probe so every error path after lookup drops the reference, and
release the saved hif2_dev pointer after mt7996_unregister_device() in
remove. The saved reference pins the secondary struct device through
primary teardown.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/mt7996.h |  1 +
 mt7996/pci.c    | 27 +++++++++++----------------
 2 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
index b11143fb..2f52dbe8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
@@ -488,6 +488,7 @@ struct mt7996_dev {
 	struct mac_address radio_addrs[MT7996_MAX_RADIOS];
 
 	struct mt7996_hif *hif2;
+	struct device *hif2_dev;
 	struct mt7996_reg_desc reg;
 	u8 q_id[MT7996_MAX_QUEUE];
 	u32 q_int_mask[MT7996_MAX_QUEUE];
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
index 70343f5a..3c134f98 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/pci.c
@@ -29,7 +29,8 @@ static const struct pci_device_id mt7996_hif_device_table[] = {
 	{ },
 };
 
-static struct mt7996_hif *mt7996_pci_get_hif2(u32 idx)
+static struct mt7996_hif *mt7996_pci_get_hif2(u32 idx,
+					      struct device **hif_dev)
 {
 	struct mt7996_hif *hif;
 	u32 val;
@@ -42,7 +43,7 @@ static struct mt7996_hif *mt7996_pci_get_hif2(u32 idx)
 		if (val != idx)
 			continue;
 
-		get_device(hif->dev);
+		*hif_dev = get_device(hif->dev);
 		goto out;
 	}
 	hif = NULL;
@@ -53,15 +54,8 @@ out:
 	return hif;
 }
 
-static void mt7996_put_hif2(struct mt7996_hif *hif)
-{
-	if (!hif)
-		return;
-
-	put_device(hif->dev);
-}
-
-static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev)
+static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev,
+					       struct device **hif_dev)
 {
 	struct pci_dev *tmp_pdev;
 	u32 idx;
@@ -82,7 +76,7 @@ static struct mt7996_hif *mt7996_pci_init_hif2(struct pci_dev *pdev)
 	writel(idx | MT_PCIE_RECOG_ID_SEM,
 	       pcim_iomap_table(pdev)[0] + MT_PCIE_RECOG_ID);
 
-	return mt7996_pci_get_hif2(idx);
+	return mt7996_pci_get_hif2(idx, hif_dev);
 }
 
 static int mt7996_pci_hif2_probe(struct pci_dev *pdev)
@@ -146,7 +140,7 @@ static int mt7996_pci_probe(struct pci_dev *pdev,
 
 	mdev = &dev->mt76;
 	mt7996_wfsys_reset(dev);
-	hif2 = mt7996_pci_init_hif2(pdev);
+	hif2 = mt7996_pci_init_hif2(pdev, &dev->hif2_dev);
 	dev->hif2 = hif2;
 
 	mt76_npu_init(mdev, pci_resource_start(pdev, 0),
@@ -218,8 +212,6 @@ free_hif2_wed_irq_vector:
 			pci_free_irq_vectors(hif2_dev);
 	}
 free_hif2:
-	if (dev->hif2)
-		put_device(dev->hif2->dev);
 	devm_free_irq(mdev->dev, irq, dev);
 free_wed_or_irq_vector:
 	if (mtk_wed_device_active(&dev->mt76.mmio.wed))
@@ -227,6 +219,7 @@ free_wed_or_irq_vector:
 	else
 		pci_free_irq_vectors(pdev);
 free_device:
+	put_device(dev->hif2_dev);
 	mt76_free_device(&dev->mt76);
 
 	return ret;
@@ -245,11 +238,13 @@ static void mt7996_pci_remove(struct pci_dev *pdev)
 {
 	struct mt76_dev *mdev;
 	struct mt7996_dev *dev;
+	struct device *hif2_dev;
 
 	mdev = pci_get_drvdata(pdev);
 	dev = container_of(mdev, struct mt7996_dev, mt76);
-	mt7996_put_hif2(dev->hif2);
+	hif2_dev = dev->hif2_dev;
 	mt7996_unregister_device(dev);
+	put_device(hif2_dev);
 }
 
 struct pci_driver mt7996_hif_driver = {
-- 
2.43.0

