Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398757;
	b=CJ7YV/DLOdXkaCoxxadCuQmOWX+Sye3ckpJnQnZyoCuVAjm3/MLxM4h5NUbtOF9m6JoD
	 cVrRaEKJwloKd7e+2gQhtczRW8FZkdDebxmeHGQdTRkuTSCcyGvchGx7v40JqnRfTq2hl
	 0tcb+aFiZXnZ8RRWwj1LdKPi5McaRSJEQrSJje/JyaTnFq6k/RA5fQyRTQuX5A45N9jlG
	 4d8pVzyUwuncEwHAKoCWPYkpC8xzp/vGbUz2S8RXuyUCQ4JqztzU5wNrEpeSfpT2H5ioA
	 ibMpH9ow4u9Ue3na5jusHq+cL7GRdm7HLFviDH1wZsitDyJsrpctjWArbKziy5oAHNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5zrIfgc+ZDHkz57joqevAzZZ0Wiio2p2LucuUovn1qo=;
	b=0+S5gbRRlajqXA7zIrqpIqaVcmfaEfjfXlX9h6Ll4MXKaPlRJvkAKR6ppJk364C9Cw6P
	 p4ZknY22y1BSsYY6zoKY/0HPNVCZ+RZEnhUW4SmazooBL8RZciV7G5lLm7aY7NT2AM4fP
	 bqMTKDKEUo4Cm7vXtD+d7X7tUMy9yEGNArb6T4k04QQul6HD3RKFHsybrZfnbefN1Op3i
	 kaX6QJoZVleysqk5G6R9lDW98YtuUUu8lVyCd/WxgFcv1zSMFqYoeoIu36VcNuOhzMojB
	 l73v/qKAYWuuWUQq4mwqJxvjW2LAoq2EQRs9dKT4Tbp+6+C96IEDBHbn5fFqjq2A1lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRjQFxYp;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CF9606A33B
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 05:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CF9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRjQFxYp
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8661bde0190so231594a34.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 21:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398756; x=1798003556; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5zrIfgc+ZDHkz57joqevAzZZ0Wiio2p2LucuUovn1qo=;
        b=xRjQFxYp5FzmzF68qCHZnbKv+AR+u9pYbS7/jG3WsdLJOTFM9OlmCmn+YUJmci0nzA
         3K5KaSG7nP1+v0X2b7sK4srkkRthn17Ohccadoxd9adcEFz88rToDGbDhJISMTMUeWz/
         xi7JcwDvtogSouOqA5d/lmFHxo1s8wja6RvBPtRCFRzv/63HL28kgiqmbSWT7VpnfQgK
         HxOcT4yjfi09wjE2SdHQ3ZEuVl0v0TEg1sDYgaN9lDSxVsHGgCysTHaMjl4107okJZPY
         u5wT1ifhZchcqmbLMcFIRdhr+Kcj729t4AKKuanLLoEbsSocgEcsrE4iUhhEJhoiicHt
         Vj2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398756; x=1798003556;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5zrIfgc+ZDHkz57joqevAzZZ0Wiio2p2LucuUovn1qo=;
        b=Zxd51wv0r50e7zW5+0K/BKn72naM+x9rXwUCdd1sXr60PCJxYdP1/aKGV2CAVVAFb1
         /KUYmaAK/1T0/1kHgkYhCBKp6qicu5b+1UWTya2I/rWNSu4wH6Owu/wdg7+iOlQ57K5J
         NIvqZq4k53PbvhPXly9AL6GOy3m9I55+BoK/DHf/uh0vxd51OQDcCy6Br8MnXLJLxQUM
         rY9HyxOXuceeJGWlaba/Ynq4Gv6vQnDz6EHXtyvFwt6gyD9U3XLyfW9Eb+yJZ8exTtSJ
         odqhFPCtz15P4go8TxEm/g6//Gv+EqQ0Hn8lmREyC+s1pzvER5wYGSyOyMJL3EclYm7d
         cs2w==
X-Forwarded-Encrypted: i=1; AL+hErE+38zyJkzJD9YRPaA2qprrS2TyePfUeuOj5vxdsxtd+Tcnmy5vRhhXWoC0+0QrPdMZw1US6aE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0lnTa47U08Um7BWUtjOEWWP2rrSn/hppMoh45l7crGmqOm2vl
	C7rhebilBeHyoDowNYFItLZ4HCLFDr3DdvWg2utmgLazX+KsrtrzQSW/
X-Gm-Gg: AZFdTZfVQKXUpgnfK1r/jNW0deT3bUREJOyv5rtmYp4bFw/ntzfxLnw88KiOXI/lcUS
	Kb8PWnatYafUfFeLl3qh/DJ3ztH7GrBRyYj8X3VQovrKBCU9jjtKXWBJD0u+Ht5NCfADsYZJHO3
	G+tL+gtGz+R12kv45wFXgUbC+G9biMfPX2ComC2p9jCUScnqasauQ/n4Kb6x3v89tbE4Ou8DM9G
	6GLmjD5GLn8vj4RoAmv6i5/1mvPJya62+l2oxqE8ZKiyeEjv3CMcwSPu5Pj0Zns7kX+3e/3GLLA
	WLwrQ/TLmGCSPl8NwTsUmwB3kq1VwndF35jQrl7EOK7VUzBya3NSR9DXqTokHYkdzifVSMQH/X8
	pG/ZLN1Dv/o31xCPofMURJncM+tcIuidr7Dtcq+cI+A50IN5dl6s1iqYRgzJay3uxn55NsGLb/K
	f6sdhIaEFV1SbsG4WEEfjt+6Kd5EbMs4J6PWEje2IcKTSQEOVenjRhlRbVZFb1BVz0xCrabFQnc
	BVcqh2wCOtg6IC94JU7CprGGQiIgrOrAj9w4ujjcKxNaor8tiv43jqvJzPp13/RkXX5e1rEv06J
	eECZYLlh+CXXyq8y3PnVjb38xFFvSahxdapeqWVwNzem6SjCoGgfT4O6TP2MJvAoAsViONxQhFs
	tp45ZL38dmqOZLvJ8gm64F3FyMPU2f5YtUSOcZuwXJ32oEZ2+kz971+0IzEOWc1sqM9Ee33eme9
	CF/r9uSxupfWsZGnz+smhQrfKM96fBjmz2Ej9zUMp4M4CeG7Hib14B2omylaxFMJtaPjbuoMd8t
	0MX
X-Received: by 2002:a05:6830:91b:b0:862:a48e:24c7 with SMTP id 46e09a7af769-8661ce09cacmr929133a34.30.1797398756357;
        Tue, 15 Dec 2026 21:25:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:25:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:54 -0700
Subject: [PATCH v10 2/9] dmaengine: dw-axi-dmac: poll the correct enable
 bit during termination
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-2-ee1f07a2d5fc@gmail.com>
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

For channels 16 through 31, the channel enable bits occupy bits 32 through
47 of the extended DMAC_CHEN register. dma_chan_terminate_all() only reads
the low word and tests BIT(chan->id), so it can conclude that an upper-bank
channel has stopped while its actual enable bit remains set. Descriptors
can then be freed while hardware still owns them.

Poll axi_chan_is_hw_enable(), which already handles both register banks
and the smaller channel layouts, instead of constructing another mask.

Fixes: 495e18b16e3d ("dmaengine: dw-axi-dmac: Add support DMAX_NUM_CHANNELS > 16")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index ccb3c96c935d..44c188d6c437 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -28,6 +28,7 @@
 #include <linux/property.h>
 #include <linux/reset.h>
 #include <linux/slab.h>
+#include <linux/time64.h>
 #include <linux/types.h>
 
 #include "dw-axi-dmac.h"
@@ -1179,17 +1180,17 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
 static int dma_chan_terminate_all(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
-	u32 chan_active = BIT(chan->id) << DMAC_CHAN_EN_SHIFT;
 	unsigned long flags;
-	u32 val;
+	bool enabled;
 	int ret;
 	LIST_HEAD(head);
 
 	axi_chan_disable(chan);
 
-	ret = readl_poll_timeout_atomic(chan->chip->regs + DMAC_CHEN, val,
-					!(val & chan_active), 1000, 50000);
-	if (ret == -ETIMEDOUT)
+	ret = read_poll_timeout_atomic(axi_chan_is_hw_enable, enabled, !enabled,
+				       1 * USEC_PER_MSEC, 50 * USEC_PER_MSEC,
+				       false, chan);
+	if (ret)
 		dev_warn(dmaengine_chan_dev(dchan),
 			 "%s failed to stop\n", axi_chan_name(chan));
 

-- 
2.53.0

