Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953773;
	b=SsHHRkEYKTAg7bOeA+IazBlxX3W5LEFXTd0T9yiYtsMtkn3bKBdub02rhcdArJAE/cND
	 lurJPCec8rHLyvPZ0xoAiPrMHbGIoimUuFftHj67KmEVA9vDx8bNUDtJUtV61RJ89VswA
	 fp3LZ3+Ivydfckw4GlNjtG6fd3nFCMvWon4FmAvd1qjIj2F/ojLSUWk4OeFDZ2ZbtBzts
	 QsShqdVZUWHB0qM27QNTp1FyhJyDI6i6G5TINGe1DcGBRx9q4EA7Cb8sqsRr1jdjHoP2l
	 9Mjvu/rlOHvjvn9HdftXEHRT3LCnSE15vAZ2ooMJPAdlVOe4JI6g6tii/lOxG8WuEkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ml4xcXEM7M1VpXHR4DlNvQvCsLPsxD6qLmec727ZpQo=;
	b=C4p7uuAglf977e8n1YLUGdtMKEaasgW/l7MPe7qocvnhzVmsCEw5XIw0/LhhCyfRQ573
	 pNB8ZKyruBLBf7CmZ3iV5KYDFHuQ3KJr5Up+bS8lqlVlHEnXNOuWC32oRMrJXAoBvxrdq
	 5KzjA/oSDwiPaawv8LDd/17iCqcgih9Hu4p9OuxwExkEEI/snStlSE+Yax+QRD6Pte3Ip
	 tHwrdovzZQh9F7gdi9qT9Exh/ueg0hZF4SP/9/h7aU4ueBjX5trvfRANjUaRAkKw6CD0v
	 X0LIGU/je5Yzw/SIS3ahtqTfLWZ/nDxhwcOvWE7ME0g5qBFpco9zVwTxtshcc5neNkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQHPte0E;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CDF606A32D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03CDF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQHPte0E
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so611191eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953772; x=1797558572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ml4xcXEM7M1VpXHR4DlNvQvCsLPsxD6qLmec727ZpQo=;
        b=UQHPte0EqTW08EMGRhIF/1Qvp+tiOGgWRLP5H3l4/nPpEY9jKH99as4p8vqhggJKpK
         hbYvjbmQYbhwWhlR2BVwW1fOX1w8+MhSiZyPyCYJiq8oCK9Q6bhZrur2XCc3RjqIir07
         OQuIBxk+sq4NXORv7qmzQhFy8p3/VA6ODoz3tB7mM5lX0zWxeOXkgE84/riIktVucUju
         1VrARcM9l7MHnuLMxxa+PY4kCtKboYdjkZR3MuTWclSE+Tv6JjFozAbYLgi5iAamWKRK
         UTZPmBpuiXFW22euT4aHRxmpzAjN3JT/v8Twud+Fdp6EWc+1aY3eDyNvYJAG7ZG/Wc1w
         9ypA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953772; x=1797558572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ml4xcXEM7M1VpXHR4DlNvQvCsLPsxD6qLmec727ZpQo=;
        b=qwGgVHA3LUgR15afLVZJrQxNoGQVcwNjwJjHt3grutT1Ayeq3JUvurGH9thAsiwFew
         1IXjjYx17b8XO2Wm8abu3Xjn+shEU6Ed7Y2D/R6aeAsO2TjDhzrQzhZ8eDEEPBFrToks
         2ErwtXlO/nOOYjjRTx1CaibjeLGiaQ5yeulBA3Jhw7iphwLYyVrz9/kc7NQwRmHKtyjp
         Bzu8rMPF1888A91r4phN+LUzSRs0D+S1J1JcyxTlPhSAM783HOH6ybhX4NBtCuprZX9x
         5T6TMtZh3oCwZR84zquW3HWLrck2s573n8sSXfmA00eOm3ZsN9hbGhWns9nFut3AQ17z
         97yA==
X-Forwarded-Encrypted: i=1; AL+hErHFhkfm/nacOAB2CF77FvXuJ2XK7ZhByofZMu18LAIK3Pi/Aj0UboIjTczs8rSJk7/QVNCn2mY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhu3fvAPqmZy3PEIDqu1Ylk29MsVUqNjwD9lYj5NS5etMdYFUS
	78SghbSZa/YvxxPQEAxnqFGLVl31FZUOSBEniFEk0DPgAAskKLbQDQIH
X-Gm-Gg: AZFdTZfX2u5fO909WnFHoPCxf5HSfblCSR9j3GWxcGjjDndPMmthcR+xwJQNMJKRN7B
	SmpXs1YmzJGJOTQffpSKBd6HiNiaQXXjKLeBTAZdnW9uTwG2Md0JOx2kHuA5u8N9x1yvadGMtsH
	oXiHfy92W37e66oa/XXuTRZsQfJIrhWWAoBjuP5bCvRaS3ldrQWkp+f0PgAxnLiISMJn2nBZoYF
	bEufAw6h6gYEUV4A8ekQT7MLtQmaDXn85F/buaoeVfSFGDjS9FpYGS92Nz4urQoh/7XaU8fZjZF
	LHxebz81MM1AoLSObN0whuK79Mks0SozWStl+MqfhMBcMjeFgIQzgfXmRzGLPEv9OvRJp5f5ikE
	557Oq9RhYauqgSzYLKtkQ81tJIm4sYEsDVH+Jja1eDWrWbwshiiUM0RxHE19CicF3D92V5R9Zh5
	/jTH9RhhI+pV9lYyb5vZAqJcKi4wxNdYJOef/ca9v4wPB4WZwkugkI24RnaK0H67d3zpCxvmkcs
	qfgBrBG1DMhQ/qv17/ddiAw8SU1d1F4frp5h7c7lPWJTfInjx6AG3dd7AxHQ0DEvql3JEbfipgB
	ayHIxUNSpxt7h4MfGAtE1YIShYcRX5X1qzcL
X-Received: by 2002:a05:7300:ec01:b0:373:5561:8d06 with SMTP id 5a478bee46e88-389e36af0c8mr1180385eec.37.1796953771888;
        Thu, 10 Dec 2026 17:49:31 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77968e2sm430341eec.16.2026.12.10.17.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:31 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: dma: avoid reclaiming unread TX descriptors on reg error
Date: Thu, 10 Dec 2026 17:49:26 -0800
Message-ID: <20261211014926.2957850-1-yyh94306@gmail.com>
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

In mt76_dma_tx_cleanup(), passing -1 as the fallback to
mt76_dma_read_dma_idx() when flush is false collides with the flush
sentinel (-1). When a hardware DMA index read returns an out-of-range
value (such as ~0U on bus/AER or NPU regmap read error), the cleanup
loop treats every queued descriptor as completed and reclaims live
in-flight TX frames.

Pass q->tail as the non-flush fallback at both mt76_dma_read_dma_idx()
call sites, matching the RX path in dma.c.

Fixes: 915672c5ae32 ("wifi: mt76: mt7921: Add PCIe AER handler support to prevent system crash")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/dma.c b/drivers/net/wireless/mediatek/mt76/dma.c
index f5203f3..67135c3 100644
--- a/drivers/net/wireless/mediatek/mt76/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/dma.c
@@ -432,7 +432,7 @@ mt76_dma_tx_cleanup(struct mt76_dev *dev, struct mt76_queue *q, bool flush)
 	if (flush)
 		last = -1;
 	else
-		last = mt76_dma_read_dma_idx(q, -1);
+		last = mt76_dma_read_dma_idx(q, q->tail);
 
 	while (q->queued > 0 && q->tail != last) {
 		mt76_dma_tx_cleanup_idx(dev, q, q->tail, &entry);
@@ -445,7 +445,7 @@ mt76_dma_tx_cleanup(struct mt76_dev *dev, struct mt76_queue *q, bool flush)
 		}
 
 		if (!flush && q->tail == last)
-			last = mt76_dma_read_dma_idx(q, -1);
+			last = mt76_dma_read_dma_idx(q, q->tail);
 	}
 	spin_unlock_bh(&q->cleanup_lock);
 
-- 
2.43.0

