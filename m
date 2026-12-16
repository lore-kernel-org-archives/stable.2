Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379412;
	b=Ft4tMYuGE/LT3XqYyQ0BcjZlEajxMxSTky4pRZ4XBbbRJmW/XKEEv706Gxp6MoMWZu57
	 bscSlIZx28sd4CgrMWgStnA53MIy3+ie0BRK7m3+pFLIRNbfC4/MAJwz2xLFnAiojL7bk
	 sTJGECYiqk4uALjYQvEPkevuts5f6I2YDiEked3qxDEwdB89xuLC5S2YYnY/uJ7XFbo8H
	 2BJPAV/kOqN5lBQQjP22LGIoU/YLGvFo/l5sUf1g8HEzcqt/OZ0aPe+o2k8fBJT44DyoE
	 zoXNXjg986EdT2Gk6nVHWfUdIaUQbA2Eeve+kahQrt3tjMI1ki3r3H9m0nBjQaM0vrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
	b=PkaO8oZ3wjVv1maJkq9ETVDAYCOYkP/ugzCJ3sNKyinvjkvo3QtvBpxDRpB1QKllpUAV
	 e608xtOfSXRFJhRNHXqjzTOh4yzdu45s/7zdADx7gkjdU0lHCOKc2iX4Zb/S/tEEBLP5d
	 Cw+Fp5vX36QoaQA7EuMFebzctc/7bIM3SYjKM2E0QlcC9kOWV93moytlObSdDBObmF+oW
	 h/kTtlYAsFUxqlhXPiOoycLu7ZGBO2Ah0t1h/aL1qUCzxBKeoDtgpOjkB3+Abe++9aiAm
	 yJwOSU2yYMtNaqMi5u/v3LdP+9frI16KVF0aK7MsM3gBf+S8WnAT7uMuXVfFmwVnDFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKN8EqSM;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA4C606A338
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA4C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKN8EqSM
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-7206decfbc3so14347eaf.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379411; x=1797984211; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=qKN8EqSMdE6KebqNeedNo838aOJdcRsnGPRUnCbC/BddIBKAEooit9wFU1y7AN5kRm
         rIL7ftvof6qNIyMYQ2HIc9wPYJkqLC/2x+lt9g8isHgf9dtNMaaps28zii/YSZfNB7yo
         4co5XjcvYcTdx1vk7PqtiXE1+tObuT51A8gWZuDxKC8Kc+USjYPXrzE9f31j7bxR+sye
         7mbRb9XMlI6lI3B/tba9x9+qRZe8/G835edrl2Bzwx2lSblQqylWPK7ffBa/5kEPvH9O
         H/rss/YIt69V8Azcoa+skzIZMTYogHnWUdVWoy5bDRtaDVJ4YODjUl1UKk10UYCwPCua
         SgMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379411; x=1797984211;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=g7TvCQ1vV+k1k05Nux6HNZ8SLehOChCUkp/sYQG/W3t5Uij43vU4dC6GyjwvC/3UT7
         D6vQt/R26Nl9KuWojtxdDgjLf+T72bcPtO86w0zZJB3hAaWk3u+f5/+UGD8Ju8CwYymE
         Wb2szYmnRDvLxxPeTdbeNAAjsIudA3iw05wtC/tyvjhGory7gTZXppbSEqfOxx15qvhO
         4sPVN2ZVDQueJh1VN2eQQX19pwZ9wBlOPPrJV/5pCUgcLij+Q8ZgQVw/fnS2z43iFOkN
         O4LM57BRciPcH6aEqfGy0UIl2Cr41NODFGaNafk2D0z7Ivkz+ZCBW5UZhs449rM2FvCJ
         5OVA==
X-Forwarded-Encrypted: i=1; AL+hErFE8e6+mUscPao4852kM6WcnlAZzcgyxSxZFk12l+vn4ebMQizRez3XoJf7ZyucrvD6dXngnM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQlfDgOfQq4gxkH4oUaFPJy/tuInqVrxsAuT81ewT/nPQTyFy3
	dTzt+qQ8xJALZWHr8aTVVmc63Ew6gfS8ut3yS8+ImKyezpSIjKQ2pLvy
X-Gm-Gg: AZFdTZdCbctMCS095kuB3KVp0zJCLKSvIzKt1ixPcTRBe7HY82XQm+A+dwrgw9ZwWG+
	ladptzKvWTG3uRO9QclEPdWIkHP4UzuCtFkpnAgbk5Kvfy775hp7ZWgc5OCt0XsBsSo1yW+dat9
	zBU1PObWm6mHMNj5oU6mFSUqlDoy3qlhmXK5zqXicSQLG2CpZ8neHJRvswqmjpAtlA2uhUFgRlS
	PofHmJgZ7QNyzgimkMsugAXxATUgqOHf2EmbeiQ37z2ljnacH9b5PfXSako48rbcPLob73fg2MB
	QbvNLk0ZBt2DYo3xv71wyUGkwYw8Jt36+6lkWUpHWrJcOinwQPCFKl2wueuqV6/LPdnwx8hNiY6
	47ppjqeHY0p0OdGCEHKBdJ4PXEsZraTrQjZ86qb5xZX6YRyZufAlHrWPL90EjK70BDkd+0k9HMO
	SXs5yTcAEumJ/BkV99DUzF3JTO2H4AUS5mv5iZlyM+2ISvWc8RIAuv8LdwduZT0prAtA1UpGUSv
	hoIdhucKfdqmuYtZLqBGmA4+Pz5sv0CSAZNyQmSN6labXRhNtxV67xH/ix6GFlVFPEGdKahnJ5O
	dKBjM8zctnI/sZJQ8u8bjJbKT1L22KczmD5aalTeHRKGZ7P1cU/3F8sJoW+alGpDtkd8ka65nU9
	ZI5OAlUaLVfhrZrdkhPCr1H+7i9fhQIS4ODL8UVeZq8TPnr2eoOGZPSJGByOXs9Pq6jQHv1+hQC
	W4CqCy1EpzC/mfYA5uNSgibj39wzvHjr9pRyMuIiZ9lJMYQBita1R/i4cqQyP1xE9Z7aN2mC5Qk
	7k=
X-Received: by 2002:a05:6820:c748:b0:71a:f2a0:a9c5 with SMTP id 006d021491bc7-71ff0dcf466mr284770eaf.23.1797379410772;
        Tue, 15 Dec 2026 16:03:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:00 -0700
Subject: [PATCH v5 01/16] dmaengine: sun6i: Fix potential deadlock on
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-1-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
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

