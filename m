Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730016;
	b=MnmLbjI89yJ1/TQ7CGvXLeRTfgPbT6p1G+BltOc2/kwUskrEZJyovukoHbb5OAEZzG24
	 eiaPcdw0g8tQq3+l5E1MiTLL5+2eluz4kiroMdKFwGBWWpfDBGSVd5M9GFO1AiFxIlUHi
	 EjznSZfsaoMbqicl4smuFluYvelCdk+doh3WmJfZMIBepZtifAkouKYSWpqXECc2HOc2y
	 pvKQcDXFcZprvJYaMkhAEKwB/pKULTwuucfW8UzIRllu8BbKMo+s+pPXbbSVsyOt8JggI
	 W/+yNo3vI44kNe7+dOMBU4lRH4gBKT0+Ugm/ywXaqXlBhZjEPXTfj4ECcgaXuaTda3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
	b=lCafQEhdj3HUHaNcjGd9ji0WJyYcoT5NxH+NA0zpzhNT9laPbYVo/qsXOHsM8bMI1GbP
	 N5z4wws6G8tQukcKzp9SK565Te4BQRe2YP3YQCA+9iQLMQPaQtx4kE6mHp8ABRoSG/i0n
	 gzNaCFMdJcTnbPQYZqCvqGBFkJd/0d0058h305rZS+oUoSMGJZD/MlA3Tqbd3KGAmhdbf
	 8hDx5W+uu9kSK7vXLsYW3JVBds29UVta2pz1ZQC4kDRRaEV8Zc8EuZmcDKh3ubbDjxuPX
	 QrUMTtmIOBYYO1XvnfizmRz/ASstC9UT0dSdcbFYM8qtlgiE6xMr8WSNpNk66mPftUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Femxqwhn;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894A5606A683
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 01:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 894A5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Femxqwhn
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86579a5c818so1898722a34.2
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730015; x=1798334815; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=Femxqwhni/Wd32QUarlEHjIZ9A2g79qjErSmnkihbejHGCnrmYxhOplsTGpKNjS8j1
         sEoINZqP8Ts0KrGh2RcROwy7Tg8RFIVCS47VRudWdPY7WkeIwFWwJnnp/sB/8VOmeFhe
         lOLtPPgTP6j4opxgNZmM6Pwnlf13NdoQY+L4afL5NPI27mdkhEwW5G7sorgLQvVxDpO6
         uz1drwbA5AifKrks/Z03VDgn2S3kJkoWCR/u+/ZjlyPaJfCCAyYeUabJtSFwf2JB9OPg
         LHXZGu+oKiEHkpNTv3tqyRRaQLs7Rb4bmaEGdhl+3FaG/8LOBOIWMT2lrOyZadB5oLkq
         CNbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730015; x=1798334815;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=OvKRH3cIuoC1kmiodtgP1u7TK+vn9qPAWjWWYNBmLBp1h+BEqZgUdaUYcdNM+edrTi
         eWEHm4pt0kmaTlqy53P2DfM9x9Hmatzq/3KBpLqODMlfc2B7hwafZLLA7jBL/SzkeqwL
         Tpm3cAgRACQGPx6TVL8wwpadT7lhurIFA0NsryqHmIGe0zlgpdeHPMqjZ/kn7p0Lc2T7
         pPnEV7UYX025Uju9PVVcOM5kKkmNLgwqJmf2sy2W3VDk1pwItjj2JReEsY4D5Z7NnB9l
         PHgC0NGltlLOspsmz6NiWPaBvwSHJ9fU5uNNlROt1txq6t9MUGDRTiZVZDOjbn2qAJDT
         Sh9g==
X-Forwarded-Encrypted: i=1; AL+hErGH+Shk5cpZR7J4z9Pr0EbMNLSlOxd9xPMkNm4NDUZZNJaqIDqMUM8eQe7E5rVrIfWb6ik/oMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnj/ZoHrm7+bq6vjAiUsJuo2d8fbmIckga4Js5BtSg5NB+P28B
	ZF+cDNrwHjaY3MP2o7XHDpDpalQ+eRphwnye6O9ZWEj/q3r9evqbyWwx
X-Gm-Gg: AZFdTZfknDQZWOkLpoCmMqd5Ea/py2SAQjF4B+JlWApH41KDGCuGoENaDwyNLDB/BeF
	3OEfnUsHf+htAnFzpJ14WVN1MVv3svWxRuKifmgG5VWMmv+DVEZG9/1HCMAA+VoFGl4mLksNiP6
	17tj81wvV4nQtwmOvm5XY9WF7SYIxduT9aFoo1fQm4C4ymIsUxUfS5nWDQqBSBmVt1tBxT4M1gE
	AS9ec81st0E/Bqug/9sR4RXYlWEwdTzdZ40aOxGN4hFFFEBin8dwt6mrVyNi0PrHGH23KgM3/rM
	S0vhHMoFWUAx774MpE3FjZlX1iY9MI4ofzXGEanrTPGGt9p+4iNS4MldnE3YriUrAwUvEKfwcbt
	oz6cZS+/WKGDnjrZL5bcMJOvwWd4TLdHFMPBcZEubVah/F8Tj7fsZB5rhohDbxjvmGifUoAYVzc
	+BgxBi9ys17/XR6yxleRAcfh3nDxR8+7/SuNVpvNt/fA0fYgauPmRHWD+AkKdisQpzE/MWJEJof
	fhZk/1YNOL0Y6xi/smH8w1fXFEhx0eg4oMAjHIdAwIJqppNLLbEJAA+lI2kLp4NkMpXnmfiuGqH
	2+3b1Z1mhwb8DbDMH4gJcgX1agNb7AyKERyeTs09m/Yyhejavm53YUpQszdKrVTOBgl333EHCxN
	ITJFTzpA/vqJMgEKchfEuAoqRX1c/pAlkHyWCLMo3NvuYfZB31O0cEhJifkO8fZzrs6BH70Y8gm
	6d687qTCFEy+/3Y+sBp6+kb6HLc46lK9D2IVlgaeTGBjzbzk4BzHZnkghp6xhFDZGHtWXcncmGi
	RUM
X-Received: by 2002:a05:6820:a1a6:b0:71d:d780:c58c with SMTP id 006d021491bc7-72ee231aeccmr1570635eaf.85.1797730015346;
        Sat, 19 Dec 2026 17:26:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:10 -0700
Subject: [PATCH v6 01/16] dmaengine: sun6i: Fix potential deadlock on
 &sdev->lock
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-1-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, 
 Chengfeng Ye <dg573847474@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

From: Chengfeng Ye <dg573847474@gmail.com>

As &sdev->lock is taken by the tasklet sun6i_dma_tasklet() in softirq
context, other users of the lock in process context should disable
interrupts, otherwise the tasklet can preempt a holder of the lock on
the same CPU and deadlock. sun6i_dma_terminate_all() and
sun6i_dma_pause() take it without disabling interrupts.

This was found by an experimental static analysis tool for irq-related
deadlocks. Lockdep reports it too on an Allwinner T113, where the lock
is also taken inside the HARDIRQ-safe vc->lock:

  [  299.389380] WARNING: possible irq lock inversion dependency detected
  [  299.411196] c7109568 (&sdc->lock){+.-.}-{3:3}, at: sun6i_dma_terminate_all+0x40/0x2c4
  [  299.419137] but this lock was taken by another, HARDIRQ-safe lock in the past:
  [  299.426398]  (&vc->lock){-.-.}-{3:3}

Use spin_lock_irqsave() in both places, as
sun6i_dma_free_chan_resources() already does.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Chengfeng Ye <dg573847474@gmail.com>
[tien: rebased, added the lockdep report from a T113, Fixes and Cc stable]
Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Nguyen Minh Tien's notes from v3:

I ran into this on a MangoPi MQ-Dual (Allwinner T113-S3): with lockdep
on, stopping dmatest set off the report above in
sun6i_dma_terminate_all(), and a small test module set it off in
sun6i_dma_pause(). While looking for a fix I found Chengfeng's v2 from
2023. It never got a review and no longer applies, so I rebased it on
dmaengine next and added the lockdep report, a Fixes tag and Cc stable.
Chengfeng, I hope you don't mind me picking it up.

With it, lockdep stays quiet on both paths on 7.3-rc4, and dmatest on
four channels passes while another channel is paused, resumed and
terminated in a loop.

v2: https://lore.kernel.org/20230726051727.64088-1-dg573847474@gmail.com
---
 drivers/dma/sun6i-dma.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index cf06cd9bb385..495bf2e239de 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -932,6 +932,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan = vchan->phy;
+	unsigned long flags;
 
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
@@ -939,9 +940,9 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
 	} else {
-		spin_lock(&sdev->lock);
+		spin_lock_irqsave(&sdev->lock, flags);
 		list_del_init(&vchan->node);
-		spin_unlock(&sdev->lock);
+		spin_unlock_irqrestore(&sdev->lock, flags);
 	}
 
 	return 0;
@@ -980,9 +981,9 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	unsigned long flags;
 	LIST_HEAD(head);
 
-	spin_lock(&sdev->lock);
+	spin_lock_irqsave(&sdev->lock, flags);
 	list_del_init(&vchan->node);
-	spin_unlock(&sdev->lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 

-- 
2.53.0

