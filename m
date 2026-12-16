Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398756;
	b=lpSim9SJj6bRvqu81U5FIO/C3PSvw+PRsecC8pqFn8YzkiVsINFGafDVVNZ8leMxFzeG
	 BhQrq31wh6OFb5Ns6sGtZ80bnzvFGM8yW8Zx4+TzOecX+ECgZQlJuw9x7C4uaGSD6JLhQ
	 NGwdmsx6W08xbPSbg6y/3NjTN9bs6ounYEfDvwbCKhLchS/AzgwzPxMqh6xrVUAjmqCAW
	 5yZ0foCWl4j8rGA+7qH/0rYgKaT6/jTj8qDLI8u2jmpTOXf9P2YGenAjdLLR/qq1PxwgJ
	 QF7ZDZpVemZR+H/SIxXHAi86D37gY79Z5Bx7VC2zja6LsPBZU1fy1ga3YBwb0colz+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5wwQgPh9TLnR6bCcvOdIBLWok5o/mYl8UkAtXAyZJck=;
	b=VdVG4fMqrghfyfUv7nrzj1o78Jl9k3BpSorzDfCYjmvvBfuntD5vKzgamyK0SkE82W2j
	 QAstboD/4QZ9L3yuv/RHIeFlc5m1VI1NxVhu9S7F7jJhTtWkhD/L3IEhaGIG50pDyeAje
	 rP0x14nsDXWHUzHM1fc2sF72Uhcd3RI2zaGFeqzlpOnr/B4iOt0tMIITy+BjqkUjAkDPV
	 +wR/IOapNtfZuoyRz6srdpIY2YKKaAqzapSWtjp5HLAiJ3qsbCwrtNgoMm3VKKvqp1pG6
	 XEuJwpSF7pxFYTaAMfBXqh9/vmOYK4Fb41IhegYXnjn6xzQVk2L6tKdln34AG14cb8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahtkGPwh;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B2F9606A32C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B2F9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahtkGPwh
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-843cf077f10so1352191a34.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398755; x=1798003555; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5wwQgPh9TLnR6bCcvOdIBLWok5o/mYl8UkAtXAyZJck=;
        b=ahtkGPwhk8wUao3c+SdF7bk1305dt2jlllrCUdFyNUTYiWO5Es8Sq7/WYja054fUTX
         R9foxntByTpHp54kqKcHDuKIkGz10UWAVZS2AwYzjPBpb3kjJZCzDE8ZQ5CIyeBQlgyQ
         0LStGj4LRTHMs2AdVOgQ451AQO+P6FVDOUjHhHZWjAqmhfhqwdPIC74Fph37m1/6ilT4
         zlxvuYSO1pyo7DDVrjWAjp+hHOanLnobCdgG/p3tgJwGw9G6teB9xyiKTpUhBTRjLsSL
         kyAuB2J1trRhlqQ/ILkcvGr3NNN/YZvsJn2mlGcyYE7zrOrPCeQpLGgC3Lt5Q5n9C6ZY
         n/KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398755; x=1798003555;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5wwQgPh9TLnR6bCcvOdIBLWok5o/mYl8UkAtXAyZJck=;
        b=g0Hdb4oX+lRO0v2qDTPmpqjXCou4VZsa+B0E6iDQXmDkNljKVf+EL+TiRGD8HBAUKa
         w6ReMO07jGR2RVryFO7RDvKKkVlZVEsksk2w9mq1Wg2qRyErcUon5Muq1vZsXD23+Q2d
         KZUP3PmbcqsHAKE3IrYBeZy79fWG+xeVGvmg+2vwU6YATg9kIFcR4BESxUz/AHb6MEIX
         JTlEE1NX/eFK/a3qJ1CxvYLH44DrkR4AiFhr/nsVHZfud+HUEVoLk/6nQ22OOu2gdVZy
         Q/HrdJcWH+6JPIp+agnmntvuzQR8ynO1/Y3sb+GMaQHItTc6tVflNLqN1CiRyRojpU/4
         BglQ==
X-Forwarded-Encrypted: i=1; AL+hErF1bfmk9/U51qBj3WOFQ4V4cg143FG8hlQGVM7BIr7Z5ccPrDB6zBsyr9wl/m7Wf/We4b7nlbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnODHrEpQB1fJC1rnKxZl3Pjx8gbRAMA81aUae3u50rh2qHnzC
	qOHyTdCsxwOuQ6pnzsb5UjlMV2K35bhyLdwu3xDAz7zz39cBGWC+MYFi
X-Gm-Gg: AZFdTZe+i3Rz/TGCdcfjepxK2DTSZwkv4gyftttrdzzWRFsZT2d3Wa26olXaXbYMyyS
	8athZTr55Ot56K0NcT+74n9hrYw7qp2BYwVnJHPamSn0+ioyLtl0uzzbF6J+nkn41AHVLkPkZyQ
	qdE5fkZ1sM6bDOO0U15GuMMqIAT0zBftmt6vFt3No3G/N2gZM+mvdD0hpjg1+n1l2LmnJbYUVhb
	vmpIYeAFGY9lN4vdc0RS6/jt62FT6JIAuBosQCGaFL7VPYQidPlMHO09h2jYZVM1ly3UUV1q5mv
	ighof5XVvAy98jujDCEhDLeHa1l6l4s56MJixoT3oln3H88ENnpw5H32OU2SDaDdZfB2p1aw1Qq
	Ral2o4YND+x/NvFdzrooXyHm0xnT2e9YbtY4LtXwQg8sQ2mLHHUuOT3BDHc2GAil/RVMq4haDdl
	2l2aIALVLwkVpOxnzRLaLsx8Z5NmY/vbQJxw/mwqrJT625jz+ReoBKMQzTajzzYAn3IdjBNgG1T
	WDY3xbZvUBUQ9g/x0AN+pOLDpaQ9BPBBs3/m25xDrWO+sJgSSjDtIyDPjyCUDbuV43vUnFuHALo
	y8tB/imnAGNDScDNn9ZSwL2dvotRPpAUwD4xiFExjPOHq84Cls17roRvOXzjI+7ZF1nwh7swmiN
	xBNeWaUlgA6cbNx7sNIlGKz5ew7IyfqpK27QJTmMoeLRbXVt+WkPcQ9NgeProoMXg9u6QKy70Rl
	MbhXhFjUXCiZmOB8WFvzbp00HqPo5MEB1DQM6hUU8fPZbfBGYjhn+azSFstKTdM40lharBZEvGw
	+SF
X-Received: by 2002:a05:6830:44a2:b0:865:b0ad:48e2 with SMTP id 46e09a7af769-8661cc1bda9mr1026764a34.8.1797398755340;
        Tue, 15 Dec 2026 21:25:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:25:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:53 -0700
Subject: [PATCH v10 1/9] dmaengine: dw-axi-dmac: keep cyclic mode in the
 descriptor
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-1-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

dw_axi_dma_chan_prep_cyclic() sets chan->cyclic before allocating all the
hardware descriptors and leaves it set when preparation fails. The flag
also survives cyclic transfer errors and channel resource release. A
subsequent noncyclic transfer then takes the cyclic completion path,
leaving its cookie incomplete and its descriptor on the issued list.
Its zero period_len can also cause a division by zero.

Resetting the flag on failure or channel allocation is not sufficient:
preparing cyclic work while an ordinary transfer is active changes how
that transfer's completion interrupt is handled.

Store the mode in each descriptor and use the completed descriptor's
mode in the interrupt handler. Cyclic preparation sets only its own
descriptor's flag, while the zero-initialized noncyclic descriptors keep
it clear. Error recovery and channel reuse then use the next descriptor's
mode without relying on channel-wide cleanup.

Fixes: 1deb96c0fa58 ("dmaegine: dw-axi-dmac: Support device_prep_dma_cyclic()")
Closes: https://lore.kernel.org/r/sashiko-outbox-208213@kernel.org/
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 35 ++++++++++++--------------
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h          |  2 +-
 2 files changed, 17 insertions(+), 20 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 940b196b69d1..ccb3c96c935d 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -801,7 +801,7 @@ dw_axi_dma_chan_prep_cyclic(struct dma_chan *dchan, dma_addr_t dma_addr,
 
 	chan->direction = direction;
 	desc->chan = chan;
-	chan->cyclic = true;
+	desc->cyclic = true;
 	desc->length = 0;
 	desc->period_len = period_len;
 
@@ -1117,25 +1117,23 @@ static void axi_chan_block_xfer_complete(struct axi_dma_chan *chan)
 		goto out;
 	}
 
-	if (chan->cyclic) {
-		desc = vd_to_axi_desc(vd);
-		if (desc) {
-			llp = lo_hi_readq(chan->chan_regs + CH_LLP);
-			for (i = 0; i < count; i++) {
-				hw_desc = &desc->hw_desc[i];
-				if (hw_desc->llp == llp) {
-					axi_chan_irq_clear(chan, hw_desc->lli->status_lo);
-					hw_desc->lli->ctl_hi |= cpu_to_le32(CH_CTL_H_LLI_VALID);
-					desc->completed_blocks = i;
-
-					if (((hw_desc->len * (i + 1)) % desc->period_len) == 0)
-						vchan_cyclic_callback(vd);
-					break;
-				}
+	desc = vd_to_axi_desc(vd);
+	if (desc->cyclic) {
+		llp = lo_hi_readq(chan->chan_regs + CH_LLP);
+		for (i = 0; i < count; i++) {
+			hw_desc = &desc->hw_desc[i];
+			if (hw_desc->llp == llp) {
+				axi_chan_irq_clear(chan, hw_desc->lli->status_lo);
+				hw_desc->lli->ctl_hi |= cpu_to_le32(CH_CTL_H_LLI_VALID);
+				desc->completed_blocks = i;
+
+				if (((hw_desc->len * (i + 1)) % desc->period_len) == 0)
+					vchan_cyclic_callback(vd);
+				break;
 			}
-
-			axi_chan_enable(chan);
 		}
+
+		axi_chan_enable(chan);
 	} else {
 		/* Remove the completed descriptor from issued list before completing */
 		list_del(&vd->node);
@@ -1204,7 +1202,6 @@ static int dma_chan_terminate_all(struct dma_chan *dchan)
 
 	vchan_get_all_descriptors(&chan->vc, &head);
 
-	chan->cyclic = false;
 	spin_unlock_irqrestore(&chan->vc.lock, flags);
 
 	vchan_dma_desc_free_list(&chan->vc, &head);
diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
index d8dd07efe60f..3c86e5d468ea 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
@@ -50,7 +50,6 @@ struct axi_dma_chan {
 	struct axi_dma_desc		*desc;
 	struct dma_slave_config		config;
 	enum dma_transfer_direction	direction;
-	bool				cyclic;
 	/* these other elements are all protected by vc.lock */
 	bool				is_paused;
 };
@@ -105,6 +104,7 @@ struct axi_dma_desc {
 	u32				length;
 	u32				period_len;
 	u32				nr_hw_descs;
+	bool				cyclic;
 };
 
 struct axi_dma_chan_config {

-- 
2.53.0

