Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820560;
	b=SlZH5Id+vRu2yr8l5cNmQdS9vtgpC2w4881fLvBgHyJDz9cBBdxm544iLCL4hos6ebE6
	 a8XWhHtZUheW8DHG2LDynCrsrEt32q/hsh3sPwSD3jGSwkzCyF/69XSej1LXuqRnuYLWh
	 e4Ik6cjxKjhfTKIoOwHTarI1mQxcqFHs+2YxNQqbf9WNffe0t4TdxVmU6YCAxuCdtUKDJ
	 d4ty9feEb8ku13bxGeBeYpiMonzPW6TDmscTqpZWGp2C1I2TwtsPP0A8uko8y6jbxd3d3
	 LYh3ocP8f4utHZ9D5oAclSR9l2y3ygkH+qrkhO3GejLpPU7oj7AGj/I1TUn4E9FbjMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xrBycLSGaDkrSTxe/mkF8HJ9R8uhapMuP58I+c/c924=;
	b=Fxfo6mV4gAkfpWc4Og91d9xGaS8cc4gwrVj6e69l+QeWDCe050lhPqdlFdg1M1A5TTxi
	 8+yeRiauPxRJ35rLojuaHKmCn9LDlFa2La+KnoneplOrdz+F+SuHu/3xnkw4zCnIFY1Zt
	 1NU/8mkpxReAfHmx0PT78FoAJnwHRurAMkznstqaBbMlEJwsemYTVzMkygA9uaKJr+GF8
	 VXDmlf6mbN/GnfnQc0n0Uqy73ZBQg968PUJhVvTDoF7DIDSp2dEEqFeh+68tPWOlcfC3z
	 keQRn0ye3jyt3aVdx8WpUpYxoG153ZQH6L8hFjL4KNWhh/M7Q0m4pvCVYf8f5cB9ePg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrHVFyoP;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A893C606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 16:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A893C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qrHVFyoP
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efce28383aso5447252f8f.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 08:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798820558; x=1799425358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xrBycLSGaDkrSTxe/mkF8HJ9R8uhapMuP58I+c/c924=;
        b=qrHVFyoPgoDl57peYTHlUAWGADv3/DTCmv5K3B2Ol7n/STdg9ETRBDFdx8+6oj5Iia
         aRU8OrW5ow/qx9YAAWfD7uNckA9bxB+xtZuOQv4WbHOxFsyUIcL6dagRp84sC5Sel4jE
         SMoU0lSQEJmPZp1yICfi9jsuoiSOWGf+JdGfl4T3ahP+WIbu6qJagPyszG0LPkxUDTUh
         zRebGTe3CoRVbEs+xPmgXda5joFM6gjYAI7M+RtlDAk6ld60qgqIH9HzLW3tIMUOhVyn
         d5bNuGrZN6CtnazWzEDjbYK6HoRKN7uIyhjQs94uYmBYnYKkLW8sX7YkzbNrM01iPF5I
         AsEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798820558; x=1799425358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrBycLSGaDkrSTxe/mkF8HJ9R8uhapMuP58I+c/c924=;
        b=qTtdFUaOx33ktZdQcN7qfpG/hiDLwbFG55ZDaFx8diD7CtFYewKOCHrTZdc5YPF6Nn
         BHDJPWm1hgv/nnGn3Wen19BQ4ddkVT8kmVpRfIYFL8tXE/tlq5D9RO1IlyuIeXxFBgh2
         lcAyqOWdsPZjrlM1CCPoW4D5lW/G0mqunHCBvWOIbSogyOW7LhcxX7AiZAJf0Ub1dKzM
         NILvtMuhGLnBxu0NQoskqUQ9S9fjuBvQcBFWL30/WBqLCX8Kr3JS4xbThV1i75Z8z+rH
         OIjoprBJRo6NTNb3+mf50QPChEVrY4jUJPnd75YeaKiLeb8SYQb+MR744kgdEX5IUdQn
         QQmg==
X-Gm-Message-State: AB4q+uHFDAs3XBQCz/+8rz+3I/WjMkcWfe9kF2lHeSFkLtghXMPTstTE
	LNYslyLo8DUxIJvO9qH0QFjmapyN3CBbWRO8KGlffvM4YjMR8OAX3SU/Wr7dqu4IySTrRA==
X-Gm-Gg: AZFdTZdi4I3HXsMyIfYviKtzXIiMKToyzsPD7WdoNMpNqszD7Ss33WT/d9CpBNouonN
	0an3Ffl8G6MluDXIFSCfGfs9WbjJeM9iEvLxgUNc7OkoW3MhtEZIHecOzWriM2maEql5TV59yUq
	z1HwBpUeP9FMbiFs0SSmQaOOy37/qV2Jv2N2eMU7Y04g9nUUiGPyNHeMPnWzMSq67Pgs+5eYdGi
	pyq93dfMSn/ddyPvv6rXf3BUMd7MZwTmZvdGirbsI8cP2dJC3TTQZCaD+rL70oy3rZ+LMiz3EwH
	eV/yHYAyt6LdnXbgiz93oX/s4LuEruEEshPMHRc75YMhsX+2ZO4criKDB2INFEYqL+57ADQS/h6
	RwXz8b1C5IPaQKPhWzV4Q8BFiUXrHA8K3Viv0ps03UPavzELGUZUlRK0j0yIQHQwKC64iYwSGod
	SkMyYM//q4Ug2tbVPcJggSZoxgomRC4X3LlEZ5DbskmqaeGsjThfJgdO6BWqHHtB3uA+dYsy5/2
	jxXaiQPuxaRgimb5ntVJgnsOxGlgqBWJfJsgAolIbMgvOCBXM9Fk5a5xgZtZYVQNoxLCW9x1K0l
	FHCM6+ItCzWLTI62K2OzvMj5PAOA0tOXG813OEp/QB+34aLmlVgC2pgtu2B5JXXq8p6TqNR0Zdq
	daL3HVSlLvzidt/Yc3eq+WQ==
X-Received: by 2002:a5d:5d07:0:b0:4f1:5e4f:8af9 with SMTP id ffacd0b85a97d-4f18d8f7682mr2487897f8f.29.1798820557882;
        Fri, 01 Jan 2027 08:22:37 -0800 (PST)
Received: from localhost.localdomain ([2a0d:6fc0:13a6:8200:ace3:e063:cf32:6854])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm57219136f8f.29.2027.01.01.08.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:22:37 -0800 (PST)
From: Aviel Zohar <avielzohar123@gmail.com>
To: stable@vger.kernel.org
Cc: nbd@nbd.name,
	Aviel Zohar <avielzohar123@gmail.com>
Subject: [PATCH 6.6.y] wifi: mt76: mt7915: validate skb length in txpower SKU query
Date: Fri,  1 Jan 2027 18:22:06 +0200
Message-ID: <20270101162207.46353-1-avielzohar123@gmail.com>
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

[ Backport to 6.6.y: the TX_POWER_INFO_PATH branch does not exist in
  this tree, so only the rate query needs the check. ]

Signed-off-by: Aviel Zohar <avielzohar123@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7915/mcu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
index 8e2ee4e..f398dc5 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
@@ -3341,6 +3341,11 @@ int mt7915_mcu_get_txpower_sku(struct mt7915_phy *phy, s8 *txpower, int len)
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

