Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304252;
	b=GB3dEGCG+n58uXjDkdgCwmt3jHKAB2JgMmiQVUQQzMijMQQIeXEq18DXqrR1I7+muoEP
	 OTlVjODJCS3GWCsN0Q+E6kajcDqxbeNlr8/5mx6YB7RO8+mCq1+a3v7kVZddLrzLgZlDt
	 +JH4vQ2SdtKcrwIb/KUS5cCJbWCBjTRAkNivONcLjlzTSMwXVhAbVYF38rPDbFeZ5t4dT
	 PgPLKN7+4RzNQkLBFUzqgHTSkyG9tLllnDJEBHtYKNvFQChSsrbaTWvn9BH686ju7NQ8G
	 YGujF9CCv6RXygFnCrKnbdFXW9xRQypbNpuGruodpaJimo1EOhSfAcbpgY5YM9ndj9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304252;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=BK4sdcxlh6GobxcOW32cxmiS4gT4Yl/s7UjLh5liA8o=;
	b=PIynqzUPktRn1rGYWdKahpJnDFOHiWbI+gAj335x5y+SfInDFX9s+olGGjcwmD33jIxA
	 LUz/fYWMupBQl/Gg9AkmbLWu3bmKfNGEeR18rItEk4aUNA+ZExQ/IjcXwzqi3sObxKMj6
	 MD8/A4E97Fazko7Cxy8u4uQSDsG+LvcmwbDHm8zLTolmnmlyEYHld9iYSLfmgpUvB1L28
	 72X8N4XFGBbA5W/FRg/DSJM/llnbgGtLhp/qHVtGaWrttiqIBw5n2vuOaDO5UxiPL6vVk
	 RRvQIU/3ZJ4gc0rzEol4ubAKOiEKqwl/qxSOaRmgQn2ru5ukKYKLc/bdxyq3nSj0ZRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4hLw6+my;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C77A606A31D;
	Tue, 15 Dec 2026 03:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C77A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4hLw6+my
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BK4sdcxlh6GobxcOW32cxmiS4gT4Yl/s7UjLh5liA8o=;
	b=4hLw6+myVhUgFozryzYpWZv5BL51c5EgKmwZlY3dH0ZRzDhlugCE2wkIdt2nSgnr/C/d+99ri
	023SmuLIsxj4u1Twy1VQU0y1iCG9vt55xX+w6WeyvzBc5u1gS/ENvpQ/KyqOK1V/OrBWhuZWrjt
	c0n24yQl/mGG3yubMOJscYc=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jpMTH0sbTznTVr;
	Tue, 15 Dec 2026 11:09:07 +0800 (CST)
Received: from whupemo500017.china.huawei.com (unknown [7.152.184.243])
	by mail.maildlp.com (Postfix) with ESMTPS id 919374058A;
	Tue, 15 Dec 2026 11:10:47 +0800 (CST)
Received: from huawei.com (10.67.174.49) by whupemo500017.china.huawei.com
 (7.152.184.243) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 11:10:46 +0800
From: Ye Weihua <yeweihua4@huawei.com>
To: <stable@vger.kernel.org>
CC: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>,
	Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Stefan
 Ghetu <stefan.ghetu@nxp.com>, <linux-sound@vger.kernel.org>,
	<linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>, Ye Weihua
	<yeweihua4@huawei.com>
Subject: [PATCH 6.6.y 2/2] ASoC: fsl_easrc: fix lock leak in release_context()
Date: Tue, 15 Dec 2026 02:40:37 +0000
Message-ID: <20261215024037.2817460-2-yeweihua4@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215024037.2817460-1-yeweihua4@huawei.com>
References: <20261215024037.2817460-1-yeweihua4@huawei.com>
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

The 6.6.y backport of the upstream context ownership fix converted
upstream's guard(spinlock_irqsave) to manual
spin_lock_irqsave()/spin_unlock_irqrestore() locking, but the new
"context is not owned" early return returns with easrc->lock still held:

	if (easrc->pair[ctx->index] != ctx)
		return;

This is precisely the ownership check the commit promises to support, so
when it is taken the lock is never released and the local CPU keeps IRQs
disabled; the next easrc lock user deadlocks.

Guard the whole function with guard(spinlock_irqsave), as upstream does,
so every return path releases the lock.  This is a 6.6.y-only fix;
mainline uses guard() and is not affected.

Fixes: a8da2b929a20 ("ASoC: fsl_easrc: fix context ownership on repeated hw_params")
Signed-off-by: Ye Weihua <yeweihua4@huawei.com>
---
 sound/soc/fsl/fsl_easrc.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/sound/soc/fsl/fsl_easrc.c b/sound/soc/fsl/fsl_easrc.c
index 9fc67b1e79f0..9a0febbddcda 100644
--- a/sound/soc/fsl/fsl_easrc.c
+++ b/sound/soc/fsl/fsl_easrc.c
@@ -1341,30 +1341,27 @@ static int fsl_easrc_request_context(int channels, struct fsl_asrc_pair *ctx)
  *
  * This function is mainly doing the revert thing in request context
  */
 static void fsl_easrc_release_context(struct fsl_asrc_pair *ctx)
 {
-	unsigned long lock_flags;
 	struct fsl_asrc *easrc;
 
 	if (!ctx)
 		return;
 
 	easrc = ctx->asrc;
 
-	spin_lock_irqsave(&easrc->lock, lock_flags);
+	guard(spinlock_irqsave)(&easrc->lock);
 
 	/* Nothing to release if the context is not owned by @ctx */
 	if (easrc->pair[ctx->index] != ctx)
 		return;
 
 	fsl_easrc_release_slot(easrc, ctx->index);
 
 	easrc->channel_avail += ctx->channels;
 	easrc->pair[ctx->index] = NULL;
-
-	spin_unlock_irqrestore(&easrc->lock, lock_flags);
 }
 
 /*
  * Start the context
  *
-- 
2.34.1

