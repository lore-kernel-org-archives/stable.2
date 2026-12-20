Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730018;
	b=WTIrHJp5fa6+iOx5Vi5ice+RZu+Blrx7LSDeZmwharzaXh38aoJF8OQTWgiEpJiVi5gw
	 /q/saCtk7s36XCAbkzMat66m09svJFeh1ycivV1HtP6RN9SR9ObAehDRCGHIwZfRT/PDO
	 yrfVXlW65eBpJzNx4CFdxRSDEmWDbz+JXJ6Ri0IzfijCNu4yJ1Oi2Hnr7H2ZCA3A/lubh
	 VNIK20GJhHWN3JBx4rMhmTLqFSkmNvpM6zuNtTSD050gtMibSz5lq6/QQX+fAKbq9h6W1
	 Xkr+p4MdrRsuAvaQdtHyYRJa/U9MH20mILxEUO07mLRm0r0uns2uCunp5Gjn5MaSlXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
	b=CwXVDMcdiOkXQy99B6rMD5ovFIrC2bsH7hK2dFZeSdgymEJHfkCAYPpikrCNzernFVSV
	 3pSlt4xIYEiPoG3H4V3/nFOMmCu9Tb4Afw7UmKTg330dzHSwmNdu6WMxdcjbsvexpELvi
	 YF0LR1QnMQAOFoSGG3EYizX7u85dxy3WfpyjeeM3/hpncLJSpebppetljUgTFSRrQ3rJi
	 rlYCWZGooUWBF1aZC+zuFNJnVGJkGv13aSd2TsMhZ3Xa3l7YefwZq7FAQDVHvi+H3E5dr
	 egI1yPT5ryUW5u5lLzuLk0g9aVS72+zq2G9KFZAredPpyhEdJVBqLSEPGZauJY7/vNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rQDyxDa;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BD1606A68F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 01:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BD1606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rQDyxDa
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-486f013db83so1189801fac.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730017; x=1798334817; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
        b=0rQDyxDanK59njb/Kd/DtnH9hkwG2JAXQCFUa69G3pQqb4AP63nwhe3JCgWgnn9Y8d
         cVJHOyp5hmE1dB7ZT6nDCpCX7eOlTmZpfJLmHdJh2CslLJT+9ctWUyNFv4qbdS2zD5eE
         0j7Lr1UvL826+l34z3myNqiSQCuMoPyjecW29pZ+gJiarbinV+HgV3GS9SN0m/16Prpj
         /Ao5Jgtw+3TNRBuNC0gyaBKLe3gIchPCfLiBk3kniBU5k8oRRUc4pKg4T84hgsARy+VS
         mpdSa6ryPH3SB58IIU1SL2VTNm9++pP1xZfiYi6Wbba4g2gPC/SPWTem1IAETYZT21eQ
         CbqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730017; x=1798334817;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
        b=nywprDxN/GzXouxWfEtr7CdoOubr80Nw8Je9S8DOM1N/vlnyR5qP1fbLAvRWj1DMxT
         BLSg1PinzNmdrfFS/8KsLSeK8dpBfepdMCSzKF53/2gFJXvsdf2jxELCITVlGaJyaIJm
         5CyRnMB1Nfx1006iO2nOvZiSPcUVWBG3nSvJ4cfPVBheoROBMCyf1BTAUc7MkHbvYSlR
         pCYL1/rHpWv0TUcblZxIzErkXYuw5knGARief+jl96TeC5njpV6PjqSoCgKiC8hBgwZj
         hz0D2oKMOD30jkQMBVCaKIvL6sAwoMXQbh8D6figz2/X8Kk17tvWMF0nf9PcMc77lftD
         b6Sg==
X-Forwarded-Encrypted: i=1; AL+hErG39gggpppYGGqk4BmKF2IOmYfPsiJ1qg1h6aj0PX9rur7LtaRJJoMS7r5pRRxFps5GhjzBW2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBnHjG2M4ApHo3vZeYampbvtTwwM5IFFxpzp6z4QmGUZKTp77x
	Ebd7pbp6QXvioYbC1uYi7v+h0KYfFE4T0RacOACWM5nT4UYYYKLW5SUa
X-Gm-Gg: AZFdTZeFH6wk5qV0O4b3y03VqknMBmmtgRxjNFMyeA4WZCY2zC3VkTF2XLMKvUYNMpb
	lOOQ7pfWeMuU0F1mjDKRiA3gZzqLB+IYCm9837y9giKA/bkriVy6zhoj/N30wDSC5od+cap3ZC/
	UkR8NMCgpZHE3cPaO5ZkKW7Psl4keWqMOb1QzYT+bsIdOmcj3aGrupK2X3Tre3PTnefQnE5xveD
	OnvDuOL8Be2FgGEzsrobffgHpogKJAzgymkJqmHgwF/+lCD9tLjoEbsK1imXUQy1O20paleDUIH
	cfYD3srNuvFoaGIICWvRC6dmiFH7LBB8leYOW5h1ecUJwYIeTgZbLBu5yGV2b0u9d7hh0zRbIVx
	hh1P8uH0Q5I0xkUirBUcLt6BcroP6NSsrdbGbdFF8cBPOmKmWAgBaFaK2XIU/D5iDZUGYhRCBCD
	4X5fb0SrbHS51eCkxKhBVXDGYWKAkWhOU+o23aqEJEf3hpfilDg4eygYyCeLdVADSKKIBjKAFaM
	aO9o7N3481z4CyZWXxtalyuBA+SLyym7xiYvYg2jgXClw9Bz4I8s5fH9VjmliAigI0V7mQ2Gj5U
	InOGN8u3Yw2ggN6s4arrFofdfzTCTeFBjtpZE5T4G+6RcZQhtiHQLrX5rMsgFa2k7HC7xt1C1pg
	RAXzyYkljRfJrZSjPQJRV5nMSxvxsUZ8t3Ka3AK2gzakBhmfKyT4HjciLMReT+os9SbMhap+gM2
	hqQccXYXIDhwhf/tUUfFPF4KoFyIEjALyKRF5cg5kPrFzLqXhSTDrR8L4Syty1w7zTlnnRYx53o
	ROQ
X-Received: by 2002:a05:6820:188e:b0:726:96af:b8d with SMTP id 006d021491bc7-72ee2be37fbmr1629063eaf.85.1797730016675;
        Sat, 19 Dec 2026 17:26:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:11 -0700
Subject: [PATCH v6 02/16] dmaengine: sun6i: fix physical channel index in
 interrupt handler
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-2-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

From: Hongling Zeng <zenghongling@kylinos.cn>

The interrupt handler iterates over register banks in the outer loop,
but the physical channel lookup uses only the inner loop index. It
therefore handles every bank as if it belonged to the first channels.

For controllers with eight channels per bank, interrupts from channels
8 and above are routed to channels 0-7. On A733, each bank covers one
channel, so every interrupt is routed to channel 0. This can falsely
complete descriptors for unrelated channels and corrupt their data.

Use the absolute channel index, calculated from the bank number and the
controller's configured number of channels per bank.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
[james: use the configured bank size and describe the A733 case]
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 495bf2e239de..6fc3a587d622 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -605,7 +605,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 		sun6i_write_irq_stat(sdev, i, status);
 
 		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + j;
+			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0

