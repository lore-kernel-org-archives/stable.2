Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953778;
	b=u4mQ7ixHXOFuWZukvEDydCJEb4iHsL2LZjvrXpZ8SR08bp3fbxs+8zIi9w1jXchERHVt
	 9E9YdGmc54oEdY6xariyC1U3JHmsno0p/Ys7hEsdas6deE/dv207pe9zRfiIYTukS6eft
	 uQpEypiMw+EpdrWeMLTxd0HSDiRDGpQNfbEBdFP2f0p9vxj3ap5m+QsCWW8oJowZIfNiG
	 l/EwJGcdpoFqmsCow/fcR1SQvNCy9Luz2iPr83s6ELUz92waHhNqhiByzyLcLF9icbYYE
	 BRj74eQpzNdurFLKlBAYeD8lOqNrXLAMpyatiw0BenMesDJRFdCTqhc0t7uaimtpX1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZFWQzUFaegbDC9DXH6IcOjJ7YLvFiXcoLixKl7bOnKU=;
	b=5oDT8dFO1bT/TZsKZwiBpPVH8PKdRacmxYXp7pr5Myxv7OGOWkAFWX0goxSaHdThQZ+7
	 vaacfYOsSBjf+s7+aKBa8MaIjlFUQxACNb0jrVkOxha4kciTbdSIyRvvtWJRQ/uhako7u
	 apah42z3YredvU6dZ6rYLX2XfqsLcowd1/JUaU4booUJ+xawrmBaZRT2CXpIPh4e/ev4a
	 xobmB4T1JXjllwuG9xGLOM3CoIFRvsjSQj0A8trNS/QZts/ZIk96ziNFe2ZS0MHcn2w27
	 JsFCnxwg3tvP19WT8sgO4cueJMcGqEYBPUafHpgwIRwqZhr6Fgefd+PHpd1GdKEN0xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDuzMAI8;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E909606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E909606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDuzMAI8
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1027627c88.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953777; x=1797558577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZFWQzUFaegbDC9DXH6IcOjJ7YLvFiXcoLixKl7bOnKU=;
        b=tDuzMAI8k42ILp4SCRE/dI0jr3kBVNtCQj/1L2uONTqQzTUOrDjuq/7TNiYLnthvx6
         mNoTJRYcjIuZKeMCF0fqj4k5UKyfU2tk/nqdBka9xfUY4l/Ilwm2th5APlp2pvhRAUbG
         AbmeVE1NAQPsPCK1aWVlbEhRUOXDuLiQLbi3g+4BsQrc1E9WaaDWcwWofKd+zSi8UsgN
         GEH93urCjaIQzsuICNnH4nV/C/IjWADTTWOhZhOIy4SzAZ/NnBTcfLv1NWArRGsOJIFi
         j3tuU0HJHoTNRvM+jThbljVCK3tl1K9qmcIe0BTQpIE5kJwqToofF69jwYXZlyI1raP0
         YaMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953777; x=1797558577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZFWQzUFaegbDC9DXH6IcOjJ7YLvFiXcoLixKl7bOnKU=;
        b=M2w1xkQPRumIBP+lHW6Z/gHNxNz9wPBGI3eIlLeQ4NBkZ4XWMfmVRKiZLDLo7ldeYi
         IQoLnuUu5tDTXs2hjGQASgIUNriU3/K8iezqtyvcAd0IyBDiXKz/AU8c41EnD7pJxLga
         YhSH9Zbb8GJNK7PejBG6eWWbq8M8ze9kNtCNOKW9n4dDgRznZneAMCdW2mYCbDq3aAdv
         j4cW3nUs7D2vrRG300L7hQOGqyHt1D5l+se6SCo56kGQO/ZDU4tKsGhGjRBK0p/+a7HI
         BfYJCUZEbsVHwCrukjguKBLmegfUyfiuGj+YgLtbhw75IEeMtdggIKBcbwRdKo5jUh+i
         pUSA==
X-Forwarded-Encrypted: i=1; AL+hErFJuynIj46aX0eDSzupKfc5NV7cvloEjhs1xZcRaVwtLIVMkb0Yi2+qBasW+L//C9bFmiCAK/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGOOwIijtLkh3iVr68I6ZVTphVVYxWz+89aDs3LdWDEJASBuN/
	Kx0OkRaicdlP0yDd3KUggehogkf++p3IW5ZuWLJ/VlHMV0QCrNuHuCMhQsGIEb79
X-Gm-Gg: AZFdTZe/T9HetIvZpwXhcwDG0ZoxtxbE3lHKqopvuv+cLJZhYfR5Iow0m3eEPjK8gtQ
	o5C+uTD438AAhWJVS9BRasLvSBOiZmPfYDjVzq8Jc7oZSQJ3+IkPK1Fwpc8r9z5dfaGhF9kuThK
	ExGN+3jLerSvFCimIvXeCb0cpFxys26YLk6GfSDrU0GSoPEAbsCC9yuQ8Wh6R/Qb49eT5pqYKCf
	F3Hdlts4kdSQMOal37BYKJCcexmwpZOEV83GuXA7mVfHK+kzxtIPgaaM+aO1k/iQTpCdf8lGZab
	UfojUB0yR+qxaIUX48nDpUXuKNUenHkq5cK/RFMBw+CcHWZKraQx+IJJyxAvsIHhsO9b90w/EF/
	aehKakcgICDLlFv1SNpHDFC8brpx6aUMZou8HohzsHdR/UBG1cDFUUgX72l1za/ue3vhuga6CgQ
	7yfafUymc7R8aWo4hNEEsNVGcs/vogsNeqI1lHTZbGAdEuqYi3o52QfgbEhAp1fIcjUsJXO4dbc
	qROB1kJIyzNkSdkmwfRP58bVUx6Q2tLyaLz1ucphAfvIgUtKeCGviY4lLbUyJeV9q43vE/D4FxW
	6w5mlO+ND+pvBMC1laMpMsYNOV3zdxdYvgewTyzjpBa3mA1DOC1k3R6gMh8=
X-Received: by 2002:a05:7300:1894:b0:386:b826:3f9 with SMTP id 5a478bee46e88-389e35bba23mr986590eec.7.1796953777482;
        Thu, 10 Dec 2026 17:49:37 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b9345sm421822eec.24.2026.12.10.17.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:37 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: skip WED RRO queues in generic DMA RX cleanup
Date: Thu, 10 Dec 2026 17:49:32 -0800
Message-ID: <20261211014932.2958132-1-yyh94306@gmail.com>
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

From: Shayne Chen <shayne.chen@mediatek.com>

mt76_dma_rx_cleanup() previously skipped RRO data and MSDU-page queues
only when WED or NPU offload was active, falling through to
mt76_put_page_pool_buf() when neither offload was enabled. Even without
WED or NPU, RRO data buffers are tracked via rx_token (and freed by
mt76_free_pending_rxwi()), RRO MSDU-page buffers are registered via
rx_rro_add_msdu_page() (and freed by the MT7996 RRO teardown path), and
RRO IND / RXDMAD_C queues do not hold page-pool buffers. Freeing them
again in mt76_dma_rx_cleanup() causes double-free warnings on rmmod.

Skip all MT_QFLAG_WED_RRO queues unconditionally in
mt76_dma_rx_cleanup(), which also subsumes the separate WED/NPU RRO
guards.

Fixes: b1e58e137b61 ("wifi: mt76: mt7996: Introduce RRO MSDU callbacks")
Cc: stable@vger.kernel.org
Signed-off-by: Shayne Chen <shayne.chen@mediatek.com>
[Yanghan Ye: consolidate the now-redundant WED/NPU RRO continue guards]
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/dma.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/dma.c b/drivers/net/wireless/mediatek/mt76/dma.c
index f5203f3..14cec48 100644
--- a/drivers/net/wireless/mediatek/mt76/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/dma.c
@@ -908,17 +908,10 @@ mt76_dma_rx_cleanup(struct mt76_dev *dev, struct mt76_queue *q)
 		if (!buf)
 			break;
 
-		if (mtk_wed_device_active(&dev->mmio.wed) &&
-		    mt76_queue_is_wed_rro(q))
+		if (mt76_queue_is_wed_rro(q))
 			continue;
 
-		if (mt76_npu_device_active(dev) &&
-		    mt76_queue_is_wed_rro(q))
-			continue;
-
-		if (!mt76_queue_is_wed_rro_rxdmad_c(q) &&
-		    !mt76_queue_is_wed_rro_ind(q))
-			mt76_put_page_pool_buf(buf, false);
+		mt76_put_page_pool_buf(buf, false);
 	} while (1);
 
 	spin_lock_bh(&q->lock);
-- 
2.43.0

