Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166158;
	b=Ujxd0IwCCaqM6Wtx1TbZYghnmk1DDnYCe7OBLAOO6M4jSjzewXNGq/3XO2b9dHAy2+in
	 bFTO1bf5QREadjXT8O2gEwq0LrcUkDfKfoMYTNuUt7A6AZn1cH4k+K7zLQuOpRr7Uucsr
	 liEyPzG31O6MeZky00Yf5wEbJeJWzj7qrrXYbB3tr0THG+6zwsu9Slv4aGefYNOsXbIEP
	 6983DSH+WUrfeBKlmTipJmIDUz2i8sNoV6uvdd4m2fQ8IPqxU9mHgL0N53JQSBwMqFjfD
	 89nmyJlmmKtNVsiId7PQT9vi/UEva5AqM3f8hgkNbPR9ncJ54n/5qcEAikfoZfqGYxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E93lkHn5AIivabH5o49N5gbXfHQFpNRdd0lUAW34DCE=;
	b=LOq0Pp0Lbb61ImCwkMrUnIGmtTFRr+91mz7pRREs+o1uYIBEyruFL8qxiW9Rnn17P9eF
	 HuCLezfxHRRk6icBa3FDRKQWyC+7OzjFaW+BxHmZC683M0L0AWWpqeBb5JGGHlW2g6UhY
	 UaTDvDy2H/OgUFOPfU7KDSKMW04qR8Y+FP43YrKA3CLjV7UXi+rErahR3TyAJzD+CrWI6
	 4X2r2XpqUEU7mtRQXrchOxVw+RAWApYoNWNJcFDUTIDNV88WrCgiejMvkgvofJec9bB1Y
	 Hl0AHYM+AhpYkZ04tALSU860bPZvaQ97q90JXBnrZz1nptv2wDX+WXRt2/ifYvSrqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWLKUG4j;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAB4606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEAB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWLKUG4j
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab8092b33so5206138eec.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166156; x=1798770956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E93lkHn5AIivabH5o49N5gbXfHQFpNRdd0lUAW34DCE=;
        b=QWLKUG4jL1/7xxzX3CVnvFBTARcYmwl+hgAeQqiMWPa+EercRv66SuGTsL7l7QtYLy
         AlkPwNuj9bM7BX3rK3d1VKKpY0Ae9MRbKG2Uu3uU1j0Jkm9j7YA0zACpQfkKBeM41+64
         qf6NFEHQM1Z8qfHkZ3OYxiR4Druv9u8Y4jH6/S9NXCxPqBskW+tjUYA78VHNvk/gomNO
         i7r55xaDuTOfZaZcV+E0k2tIE7haUsGFY8lFpEcEjRrZhoRE9SuZGHp7mNlkSkO2jS0e
         FUnES9IR+Mybo+Oo/7Zzj/IbsHu9C0o14zkHRzXHZ+9+F6v47fVMJu1RNqlNaUkGn5Yi
         MSkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166156; x=1798770956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E93lkHn5AIivabH5o49N5gbXfHQFpNRdd0lUAW34DCE=;
        b=XS9FUMCt8zmk/7TKzbzzTem5IzKMdZHmUstvmao+fsihr9e0zJzR6PPFFM7xAB709q
         bsrMZIDIEtZ/oxeYXTWhdZsde46fH63SF3SVo1F9NSjd15uHpFFwVtuQsIYP7TWsyd0Y
         z9OBipKNWyoy8qwsobvNu0adeBZGr+l1pHQpGph9IGz4M4bwkBVN2DovqpMA+0zuy2cH
         weAAcxODoJOPbM5oxeRS5tmEkVxcc4ucwSvn3I7+fhWu7sjprrzCLVOFr/bIUJi8I6WA
         tbBP+oQIWjw2vmYI6mJcKtvd7IXTWXC5dVW0ptUU42z0wGwQHGY3FBV8w58z/29H5Xeh
         iukQ==
X-Forwarded-Encrypted: i=1; AL+hErGTi6glIOTK7BQPuwBC6qozhMvd2EcNgA5gyxp8xaIp3fAMxJdC/QdD/MjZ05Rd5rJg0w7mqNs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrenoc/7kYanfC/L9wymKhDNlKQTl3WqX+PSQin8bbmdfK87tt
	+DOeikFzK4wiMhkdzA9nGDn0/apg32drywUDBStvals9wPgWaNYxQQB9
X-Gm-Gg: AZFdTZd1ITklZVSUaLmJsOESDFhTi/q39rvn3HEtMbWDZo70KeQu6jBo3koefbZmNBL
	GGVEHNsbsCKaaheaHWZShWuQaJsNAAlx4HFK2gqhRUaPYAXi8K4hNfv5wPwqPpON6YFplOoQ/lD
	I2rzhZ8T4dtzlII9UhdXQ/irE+wqM/hRKT2ejf6tiR/u+pEdXJuGzCHxiJptgm6mAooXWo7TIp6
	pBGKUTc5eYFFNxnqJ7HxiQXd+pVJ6F646J0gerkXDANs7DGNgnZwBmzzTntz0NuYMu3CL53Ve00
	pm+YLyWw5DxQqLFnaL4eO9YiLPpx0neujVpQhAnlkEPSfvQrZI35+fjWb0PB8LwVVdRR9T5lGpG
	tIB4zL9a4RUxlAR1Owv1akH3cEyIeZlCn0mSHcxo4u/ZwdnM+qJOLifkI+lG04LaKq0pqOR26XI
	dhUdrVbZexg43K8WvgJTxpZTLo9OG710oVesfwdPc0B5l7odMfeIY/PZ4AhHV7nnfrti+Er5xHI
	xVpNMnnRAfMd8IxACdUBV93bBNZgidrHYhlBK2LWUz8H0GsFzlneVWMmblwsg9ei6RYEngGobIr
	TFas/uewAKtnA6KjESjY0js0t703Z6G3pRiA85mro2yn8pZNnOOj3imrqQ2mvG0UvSv7aKTn2Wn
	AK91GtNFAyrUfYDT3ztiIm2OzM+YBBnknQkC9VHuA0kDNSljNIg1isJw0
X-Received: by 2002:a05:7300:2148:b0:38d:1c2:d945 with SMTP id 5a478bee46e88-38d01c2dae6mr13476081eec.17.1798166155658;
        Thu, 24 Dec 2026 18:35:55 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm52647896c88.9.2026.12.24.18.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:35:55 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Gris Ge <cnfourt@gmail.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	JB Tsai <jb.tsai@mediatek.com>,
	Quan Zhou <quan.zhou@mediatek.com>,
	Charlie-cy Wu <charlie-cy.wu@mediatek.corp-partner.google.com>,
	Mark Anthony Agarro <markanthonyagarro@gmail.com>,
	Leon Yen <leon.yen@mediatek.com>,
	Ming Yen Hsieh <mingyen.hsieh@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: mt76: mt7921: fix use-after-free in CSA worker
Date: Fri, 25 Dec 2026 10:35:28 +0800
Message-ID: <20261225023530.75263-1-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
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

`mt7921_csa_work()` reads `dev->new_ctx` under `dev->mt76.mutex`, but
`mt7921_add_chanctx()` and `mt7921_remove_chanctx()` update the pointer
without holding that mutex. The worker therefore races with a concurrent
teardown: mac80211 frees the reserved channel context (calling
`drv_remove_chanctx()`) before `drv_abort_channel_switch()` cancels the
worker, so it can use a context that was just cleared and freed.

`mt7921_channel_switch_rx_beacon()` is serialized with the writers by the
wiphy mutex; the worker is not.

Protect `dev->new_ctx` with `dev->mt76.mutex` in add_chanctx() and
remove_chanctx(), and validate it under the lock in `mt7921_csa_work()`.
Keep a local pointer so the context can neither become NULL nor be freed
while it is being used.

`mt76_connac_mcu_uni_set_chctx()` tolerates a NULL context by falling
back to the current phy chandef, so this race does not always crash, but
it can still dereference a freed context and silently program the wrong
channel.

Fixes: 8aa2f59260eb ("wifi: mt76: mt7921: introduce CSA support")
Cc: stable@vger.kernel.org # 6.14+
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
Compile-tested only; I do not have MT7921 hardware to exercise the CSA path.
Reference: https://lore.kernel.org/linux-wireless/20261025140123.12056-1-cnfourt@gmail.com/

 drivers/net/wireless/mediatek/mt76/mt7921/main.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/main.c b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
index 9b13e9c25cf3..6a575a2763f0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
@@ -1394,7 +1394,10 @@ mt7921_add_chanctx(struct ieee80211_hw *hw,
 {
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 
+	mutex_lock(&dev->mt76.mutex);
 	dev->new_ctx = ctx;
+	mutex_unlock(&dev->mt76.mutex);
+
 	return 0;
 }
 
@@ -1404,8 +1407,10 @@ mt7921_remove_chanctx(struct ieee80211_hw *hw,
 {
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 
+	mutex_lock(&dev->mt76.mutex);
 	if (dev->new_ctx == ctx)
 		dev->new_ctx = NULL;
+	mutex_unlock(&dev->mt76.mutex);
 }
 
 static void
@@ -1501,6 +1506,7 @@ static int mt7921_switch_vif_chanctx(struct ieee80211_hw *hw,
 
 void mt7921_csa_work(struct work_struct *work)
 {
+	struct ieee80211_chanctx_conf *ctx;
 	struct mt792x_vif *mvif;
 	struct mt792x_dev *dev;
 	struct ieee80211_vif *vif;
@@ -1512,8 +1518,14 @@ void mt7921_csa_work(struct work_struct *work)
 	vif = container_of((void *)mvif, struct ieee80211_vif, drv_priv);
 
 	mt792x_mutex_acquire(dev);
+	ctx = dev->new_ctx;
+	if (!ctx) {
+		mt792x_mutex_release(dev);
+		return;
+	}
+
 	ret = mt76_connac_mcu_uni_set_chctx(mvif->phy->mt76, &mvif->bss_conf.mt76,
-					    dev->new_ctx);
+					    ctx);
 	mt792x_mutex_release(dev);
 
 	ieee80211_chswitch_done(vif, !ret, 0);
-- 
2.98.0

