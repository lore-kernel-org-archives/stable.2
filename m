Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820474;
	b=ITZc1RPF4lM+PGBGFQcF+anEARQpx9rwi/58T1/aBx/NDMEOpx9ypE6/5q3cy+aSpKW+
	 Y+y84AkAalxCIiiBAN/OmTprbLLnfaIC2CCBZKTxPv0SCoHwLR/K2X4AiR82VwTqt2cu9
	 gLzFJCmld4eNRIANfxRuZBChLT3DbwZ5k3TM0EapZ1BzJqpsswLoVXVe0tMVXsTxSTnO4
	 OpoMXiMbFmudjvKdyPcHY59UaJW6VUAgWOOE3FngRrI454Jnh55ojTwZUy5iSyBC3hoxc
	 NOiOFv0Xb+9xeXtRsAdjruaoWe2U3sZdMG7mJS7pttsu2NhV5YAiFAwT29bl8tMN5QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nkEJzKOfkk43hsGMpzn37Q7WciO1CeGKpE5HZWG/1c8=;
	b=tlZH3TnRxItBtqoJjFBCNk7wnoM4SxxPjcxhBhTZ+WA+GdaCv4YUjp+/zAGb3PKlhsLt
	 +rAdqE9Gz9viw7rKyETAwT5AMQpAbHRPHDDkoB7LGL+VMB3E8BRT59gplVxg5tREBI4uC
	 0smQx3a0r1+7cqGryth3DM3Gr6dDVA5LGoRCfS4FUo1sfcGSoS0/Agy0AaL1XpNZmlf/s
	 KhHsPaxfaaYTF7cTArgs8YcBOqvOt9x8oJ4OY1WHrHr5HfPW9y6hkXHQTgAY5dFq+OaEJ
	 133m+tbn3/Br+UnzfUyD/IZmR2kvMM4QIdE4cfsCPwn3BdYw2paadsiHAeWkrek1juA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1nOlAVt;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839AA606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 16:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1nOlAVt
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1507310a7so4038576f8f.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 08:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798820473; x=1799425273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nkEJzKOfkk43hsGMpzn37Q7WciO1CeGKpE5HZWG/1c8=;
        b=c1nOlAVt5vXy/FlSI7hx12QBb3lxg1pbKbYufJKiG5Y/OzNKo9hJF3sPbUkb6vVlmK
         Wdi8jH1PXbmw3tvaEyO3tsDxBpuThn/RNgJ9y86gRUxXWQoRBqfKIj6Yf0oEzxq8oDwL
         YHNtuiVDv1/TaxIDjAsQ6X8ahqDNDRNiymmnFI6Z6A+sFOTfOfGlQUSkYq3MV9DpGf0m
         HnVo3yoEi4jfTH3Kc5fmVkKnkrPoA7gVGtdNE+aCRfj7jHcmxhSKmWiAQL/JPv+C7+zH
         vghOWPyyloCFQkS6GGsyBSHXyQvbLXTYk8je4emlQ+EZoceL/Lcbqo3EfgGQnIW+IkjR
         FFCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798820473; x=1799425273;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nkEJzKOfkk43hsGMpzn37Q7WciO1CeGKpE5HZWG/1c8=;
        b=OJryCBc3PzUmDqITGL6MXsSQvaEOWV4oqM/qYov5whj1EmfubrfpfWVEj+K6EUMwiB
         5BbxjwF4iReBkWH6YeDhL9dL6jqyK5WHwaNPAn4MsFo9q6scA56ueH9CWhE/2/dAzjkx
         qUphTq6fG3e/zU2cVPsP7ld/NbipV+6PWV8sAyLJOMECTeOabRzX/NYb/2W5TMj+DXNH
         9554fci7JiKcudAYiyMRV3NczPhRndeUeCQfYu4QleMT4Wv7V84egXITD2vT2ZhvZFMi
         /X6Sj2F/ylm1WOqq1PyT60Ol6pnRH9TokwsgaxSm9A/rY/UsyWjDeh6TD7n6+/in9KOE
         6kOw==
X-Gm-Message-State: AB4q+uEOVtSM875ZHLCRs7Wm9Duwd8Bvir6WouQgo08boIxqnrM9CXFY
	r9cqu8LLF+IgjcIHq7xM6LQ499N1rY6ZyFW7TTzeSK2AzpiMn2LCuqbjY6cS+OCSvhe4nA==
X-Gm-Gg: AZFdTZd+03q2svMR1euY11sSYdjT4eD/GkOQe1Nu2quN4Iyr/3vbHq2lbKR/dT5VlRg
	3dzUfL47oXOp/KMWuV+zZOWgtpkamUPJQ8+/izG0Hx6kDuh3IBHryY4NcbggjRx6Ouel0XAoV95
	lFFhw5QQdpCdySlu7g+vkZqiKTPqoLr6i4rIdH520xMuAG5spdLAPWdlRRbCXsY1GYI+ZTuvW5y
	Iv0oUbxLXnZdPhLIL4/P6jUr08gK+J8ISx3ywd8e2jJ6PAcOijPX46RwlH9+wECHU+xcUbsOU2e
	xala8GsdQp+x6C9FNCFd/pPEgDV8OXXb4C66Ukq+64dk9r4zfjLm338GPYRAjYevyHezkv5MhOt
	Lsp6sXPHU1gHyMexIjlm10zUgFbGB5l6MaK7Pgc7krQUsMrTyK5wW5nu+qLg/UhEBNWyjCgQVtt
	oEPQULDQZFNEA8CYrWmNkrAjIcLifSzmjVZh+/BIYXnGqAv+lNaXZY780tngedSN8fqa7MzSm1d
	SzWkDPHP6b9M6z6bBTgjGdW+rIoky93BZbPSxRcz0PKv4ZzAo3Xn9fRXwrmPQfGG+xpPSfijrAD
	5YupSckKpTK9FKNbg+o0c7wgIW8XieC7jfFucGRBYW/9G1S6XOvK4uJ70oyb4e1tERuvzI6ZtTK
	bH78LKVOuRbbBBFIM9Ylt0g==
X-Received: by 2002:a05:6000:1789:b0:4f1:377f:70a0 with SMTP id ffacd0b85a97d-4f1377f71f4mr55446963f8f.30.1798820472447;
        Fri, 01 Jan 2027 08:21:12 -0800 (PST)
Received: from localhost.localdomain ([2a0d:6fc0:13a6:8200:ace3:e063:cf32:6854])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1c3867ef2sm961691f8f.34.2027.01.01.08.21.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:21:12 -0800 (PST)
From: Aviel Zohar <avielzohar123@gmail.com>
To: stable@vger.kernel.org
Cc: nbd@nbd.name,
	Aviel Zohar <avielzohar123@gmail.com>
Subject: [PATCH 6.18.y] wifi: mt76: mt7915: validate skb length in txpower SKU query
Date: Fri,  1 Jan 2027 18:20:43 +0200
Message-ID: <20270101162043.46209-1-avielzohar123@gmail.com>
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

[ Backport to 6.18.y: the TX_POWER_INFO_PATH branch does not exist in
  this tree, so only the rate query needs the check. ]

Signed-off-by: Aviel Zohar <avielzohar123@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7915/mcu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
index 29b3f0cda..5481165bf 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
@@ -3461,6 +3461,11 @@ int mt7915_mcu_get_txpower_sku(struct mt7915_phy *phy, s8 *txpower, int len)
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

