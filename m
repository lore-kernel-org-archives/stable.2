Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820507;
	b=5oDt969o/CTTfH0r4BmHyrttT+REE8ESvw406wdWAXtBNVbITmodQiE1zLgDLoZarGWR
	 pE8G15sEn0HB4y/evDg4NrkI316KL78JNloKktJJ35svE7/3MQRW47Y0Oqfb6V6+YQD4I
	 ACDQucO+lkQzJK8/b4qfSjjUzLZt11crR6rchaJNGqYzGzVMV62DjqUpUz8sOXUSroi8g
	 Zbllon3RJ8DOC21PaXzizwjW6HZa6bXhXQErKIkBoFW5MvPkw7jaEzSwGcfMo0owvvjB3
	 gfcBfRExNY52jZTVLL8O0SdIQH7E/7iOWJh1GDSdyh99G5gsxSr5RrCxjzFAbjeIKIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SqNjyI7bjOEvxEeHcvjTyP5TgV6O93ndS3Cq4WmWI+Y=;
	b=LyJH+usFE73r8y0TvhTjnh22TzwNbWaDyWTITVjxmMl6GvpE/RXfPY5/vP+jA2H1jDWq
	 gVIEgXe5EASkk80Y/58bZPE4tIGrxNbkjwwrw05Pk+ctZ3odc+1y/9UVABitt3xlmIZQA
	 5ekV4NNZqkhZz9vcIEX0gmp4UqlE7gUfqSRkE/pFqRrmYJQKgiVAFkhaFCVJ3XQyzujNv
	 Mf8A5BrqaYlwMvTWaf46QmkpnwRv5oqN7pT3/cH+YEUF4m4qAJFANsUEgcyAW/iLXEQfB
	 0T4iKmmSyn031yMwMKaGsKnGAgjFr22TGy1uB+R6dOw8GQx8lHrYOHPoAWMRHe9DvEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hd0/hWtD";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB89606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 16:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hd0/hWtD
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so4642574f8f.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 08:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798820506; x=1799425306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SqNjyI7bjOEvxEeHcvjTyP5TgV6O93ndS3Cq4WmWI+Y=;
        b=Hd0/hWtDsEpRo9srHr4sZs+OLzOYvFQQ9xQGgh4fGADZcPIFAGLXsauudDDU4o3kly
         5t4d42YIoQmfDs00pYWW8xCYqerrNCErndl0nbHFQf/kGa2SbW3OVeoR47uInSSGqRkn
         W9zXhUGZbAE3psIRZBo/pu2O1troia3thtWI8jhJ1Q6nb4q5m43oQb/i+hEssRWHU7hv
         zjwqWZwZLaGCvuPN+axLI9aJrXEQ5NiThvOErpJ+GESVdWR1483RwEWXhu1IYtWEj6pY
         aT7iTwNF9Y9UNJrcizCD4ETD+e1zEf71tGIY4HTzF+oPo8X6orychIaQyBBEHZmtbGiX
         v3Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798820506; x=1799425306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SqNjyI7bjOEvxEeHcvjTyP5TgV6O93ndS3Cq4WmWI+Y=;
        b=Bw8Td4Lf4VcZ7qBnGfeD5231BYh34vRZH+DLbxtzf/efxSFB18+u8B0amSnf1w4ysf
         93xuSmhH0HStYIdu9j/jWuWP+MEb3ED0rSgJjACIqLZJJAIx7WZdnK/lNMH6QTdUNpuD
         QvnF67g+bArbV25RmRVz4/F5T2hnn2x2leV5vYfEyDJaxT0jKoGj15WKM6TqAQsjkM4i
         QJU+NdAHeiUT13irixUNMfg/O1RXxGZBFYFDa1G74HC8NkhP9FEw1pMjWMCPjffUdERe
         D9CACxZdTv0PrwyTpAUXrUKZ3kCoFK8vzs5ysB8KfzsiQSdY6bmvlmqnchfu2mwcs6hw
         Qx1g==
X-Gm-Message-State: AB4q+uFF6RvDolpXbjexrm2yw8UOfVC9iMFBENKwyMfePdTENtYW2a7I
	H0HWRyU/PZpZscXNIGrE1Yn1dzoI+S66cQHsTpA9XgGoLmCgcwuOXpWc125SIdU+3DSSTA==
X-Gm-Gg: AZFdTZfEZpcj/NuJijMzb5CDJVE5bn5WJguTG2RteUbs7ejrkfy38KEIInFE73F+9Aq
	Y6No+6oBNFyBEp5eiutJDvmKTvhec6RhepDM30WGTsf7Ln1g/IyYy/l6Kh8qBzaA8Dw/3qLV2UX
	7GaWbGMDzKEwRzXA6YSo49b4wZn1VuWTW7JprYYsJqQR40Wdtj/9qhFP1z9I0gvJ/7+gUhx0nMQ
	7ohXl10+RYb0OgFzTztSzoQTSt+jFVMd2pCzRYOebWElbHYmbItM3HuL1/q3aM9PQjv2hedHUO7
	PHLJANqVrym15YnpnxZE8dsXgrkc0Ibq5HsHB3eM8fmrQvt74oXLSutRH6hVlCwoOBZcXZnZe7J
	xrwlDwxob+lTcr060tmobHRIZM8ko28XBHIZXQvpmIUeNAp3LVszxSEUipi+tM/4YnUWMFH2eTw
	2XtTBvzqiOc8WNkju0dU5iV6CMlKshLIIe5lgtwqYb1hSafTdTPKIV1u6U2jMqm0NYJo4WAsd2p
	qqaoMrPkWRi6WtSDSwqMaK9fb8W50C4g97WrTxPfebznGvvRuML87yi30xM2peRfJpGz5sqpYTy
	xFaJAW1O3hbhipjpMx91U9Cjl/P1NfNcAeJr+3s+/WMy+Pe7p7OgwM0FSPImA7ahjqoEhBMtZUz
	K
X-Received: by 2002:a05:6000:2902:b0:4f2:1e86:f90d with SMTP id ffacd0b85a97d-4f21e86fafbmr393920f8f.2.1798820505554;
        Fri, 01 Jan 2027 08:21:45 -0800 (PST)
Received: from localhost.localdomain ([2a0d:6fc0:13a6:8200:ace3:e063:cf32:6854])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm72932175f8f.54.2027.01.01.08.21.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:21:45 -0800 (PST)
From: Aviel Zohar <avielzohar123@gmail.com>
To: stable@vger.kernel.org
Cc: nbd@nbd.name,
	Aviel Zohar <avielzohar123@gmail.com>
Subject: [PATCH 6.12.y] wifi: mt76: mt7915: validate skb length in txpower SKU query
Date: Fri,  1 Jan 2027 18:21:17 +0200
Message-ID: <20270101162117.46259-1-avielzohar123@gmail.com>
X-Mailer: git-send-email 2.47.0.windows.1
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

[ Upstream commit 4497665cf4f680f8befbe3c980c93917a195d26b ]

In mt7915_mcu_get_txpower_sku(), the response skb from
mt76_mcu_send_and_get_msg() is used in memcpy without validating
its length:

  memcpy(txpower_sku, skb->data + 4, sizeof(txpower_sku));

where sizeof(txpower_sku) is MT7915_SKU_RATE_NUM * 2 = 322 bytes.

If the firmware returns a response shorter than the expected size,
the memcpy reads beyond the skb data buffer. The data surfaces to
userspace via debugfs (txpower_sku).

Add a length check before the memcpy.

[ Backport to 6.12.y: the TX_POWER_INFO_PATH branch does not exist in
  this tree, so only the rate query needs the check. ]

Signed-off-by: Aviel Zohar <avielzohar123@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7915/mcu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
index e2c714f..14eca07 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
@@ -3410,6 +3410,11 @@ int mt7915_mcu_get_txpower_sku(struct mt7915_phy *phy, s8 *txpower, int len)
 	if (ret)
 		return ret;
 
+	if (skb->len < sizeof(txpower_sku) + 4) {
+		dev_kfree_skb(skb);
+		return -EINVAL;
+	}
+
 	memcpy(txpower_sku, skb->data + 4, sizeof(txpower_sku));
 	for (i = 0; i < len; i++)
 		txpower[i] = txpower_sku[i][req.band_idx];
-- 
2.47.0.windows.1

