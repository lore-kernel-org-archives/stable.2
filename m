Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304252;
	b=zlb8megwWrbAP2N/SR5W1o0517tHiUhbJUxqxnHVyBDnfiQRSs2mQT86x6g/ka/f5TwQ
	 jY2ViTxWVVLNdTFqT7ejguFS3WyTioYufO5u/vvOEKZIBu2lFOwgXG3mLl8kWPsQvscr5
	 UssutWOsBMWOhRF/rRiTM97GnpZcKHoOy9BOk24bMlKbVJ2lpIb46nsZYlSb6wwcmuot+
	 cvrQ8cyV6RMX4zvla0pLDloaD8BeAb/X43fd95ueVC82h88mHd8h6/uMCKWPdec5nK3zq
	 ZZHbyNzxbUTu9uKTnH7wSB/ivm0MkziKmJTHcNIqrc5ppUiVpwBA0OM5Z9OTmZSsFxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304252;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=cp86+aR6AmHO05hFB4ZokcpNFC2YqfmQ3bNEUFQLHSI=;
	b=CbfEsdA2vVZywJRQtSmrTYB267rYEGqoW7usD9bOMZK7LaTM3ojB0Wuu6YLbWl888Hgn
	 +ofUouGH+bZLCxrwR5GellAWkSACIM0GumrvDoh1cbx4g8jBaowOH1+5IWemK9MetjSAo
	 IRK8kbunFXeIYbmVzQfSoo5Sx/J9toc9LBKK7C+tvzqu1bB1+FWWVoy0GHIOiUanLMnwS
	 WqNCOj4ExVet4qsEBy7W8rCAPMLn1qzRdAk3QKwJ097Wbi6UwMLAIGAgysxJ5i19YjCAW
	 ZmdVwZVBhBer6ZN1qgyRpT/wcSvpCmhBFaLziWnRpJ59oC1v9SC2GOupyXMz9/MQHFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=apI43nQC;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF35606A31F;
	Tue, 15 Dec 2026 03:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EF35606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=apI43nQC
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=cp86+aR6AmHO05hFB4ZokcpNFC2YqfmQ3bNEUFQLHSI=;
	b=apI43nQC/8SdxyQLvqqT0Bj+5s9V5FlyXkoDCgrclZl1x5Pm64qHcn0v5VJVFk05uS/eLyUun
	jSEo/CMi0m9xxdZnLIgN56an1rhwoT6MOKRA0+ckFBbvniJYj6uvIuyduxU/oy6G7msRyyWLkyp
	Qzzf7QvcEjExzRhHCEAIr9k=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jpMTJ15MPzmVCp;
	Tue, 15 Dec 2026 11:09:08 +0800 (CST)
Received: from whupemo500017.china.huawei.com (unknown [7.152.184.243])
	by mail.maildlp.com (Postfix) with ESMTPS id 9C5D44055B;
	Tue, 15 Dec 2026 11:10:46 +0800 (CST)
Received: from huawei.com (10.67.174.49) by whupemo500017.china.huawei.com
 (7.152.184.243) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 11:10:45 +0800
From: Ye Weihua <yeweihua4@huawei.com>
To: <stable@vger.kernel.org>
CC: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>,
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Stefan
 Ghetu <stefan.ghetu@nxp.com>, <linux-sound@vger.kernel.org>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>, Ye Weihua
	<yeweihua4@huawei.com>
Subject: [PATCH 6.6.y 1/2] ASoC: fsl_asrc: fix lock leak in request_pair() on repeated hw_params
Date: Tue, 15 Dec 2026 02:40:36 +0000
Message-ID: <20261215024037.2817460-1-yeweihua4@huawei.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemo500017.china.huawei.com (7.152.184.243)

An already-owned pair can be requested again by a repeated hw_params()
issued without an intervening hw_free().  The 6.6.y backport of the
upstream pair ownership fix kept this tree's manual
spin_lock_irqsave()/spin_unlock_irqrestore() locking, so the newly added
early returns leave asrc->lock held with IRQs disabled:

	if (asrc->pair[pair->index] == pair) {
		if (asrc->channel_avail + pair->channels < channels)
			return -EINVAL;
		...
		return 0;
	}

Once this branch is taken the lock is never released and the local CPU
stays in IRQ-off context; any later fsl_asrc_request_pair() or
fsl_asrc_release_pair() on the same controller deadlocks.

Use guard(spinlock_irqsave), as upstream does, so every return path
releases the lock.  This is a 6.6.y-only fix; mainline uses guard() and
is not affected.

Fixes: d2f41139f27c ("ASoC: fsl_asrc: fix pair ownership on repeated or failed hw_params")
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
---
 sound/soc/fsl/fsl_asrc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/sound/soc/fsl/fsl_asrc.c b/sound/soc/fsl/fsl_asrc.c
index 01e3bab9a5d8..960b2bf02a26 100644
--- a/sound/soc/fsl/fsl_asrc.c
+++ b/sound/soc/fsl/fsl_asrc.c
@@ -216,14 +216,13 @@ static void fsl_asrc_sel_proc(int inrate, int outrate,
 static int fsl_asrc_request_pair(int channels, struct fsl_asrc_pair *pair)
 {
 	enum asrc_pair_index index = ASRC_INVALID_PAIR;
 	struct fsl_asrc *asrc = pair->asrc;
 	struct device *dev = &asrc->pdev->dev;
-	unsigned long lock_flags;
 	int i, ret = 0;
 
-	spin_lock_irqsave(&asrc->lock, lock_flags);
+	guard(spinlock_irqsave)(&asrc->lock);
 
 	if (asrc->pair[pair->index] == pair) {
 		if (asrc->channel_avail + pair->channels < channels) {
 			dev_err(dev, "can't afford required channels: %d\n", channels);
 			return -EINVAL;
@@ -257,12 +256,10 @@ static int fsl_asrc_request_pair(int channels, struct fsl_asrc_pair *pair)
 		asrc->pair[index] = pair;
 		pair->channels = channels;
 		pair->index = index;
 	}
 
-	spin_unlock_irqrestore(&asrc->lock, lock_flags);
-
 	return ret;
 }
 
 /**
  * fsl_asrc_release_pair - Release ASRC pair
-- 
2.34.1

