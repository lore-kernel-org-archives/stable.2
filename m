Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980703;
	b=Gv0bL7btb+W7vWw5GPxjk6LbW0meqgdDQrLISMrXKW/bdfx7QBmxjrFJrGn/Pq2z87rT
	 CSHNuAscUoBfDsl38xLHCfpLrmwDfz4FGSsQqzoinS2chFL8WSRXnnwZq+OQmWKwtpkAb
	 mMtfAfEMwRLJ2beswgvMhzKeJ20SWsMBODOulehZKDIG+yznxespnUvDLsfNEx/1vL6jN
	 VN+DoyThCtAludLKKYS0JQYSCajRwSKGZ8Bmmc34Yaj5sujGx2s676vpNUzT8OYTfFCy1
	 TpZWxZE38T/GpdQy7aDak0LTmAyBvX74JhVxx/2zBMEZUIZ12LXDmokcXJo4bX07I4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980703;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Om96uEm+cqOp26E8FK8s0NyrRKfCv378GcWZ8o8lh8E=;
	b=eXz2oqdkmzRSS1ehBa+XOL4ask7GZprzdcZPCyURO46iD5tZWNOeTOGequZ2kvnO4idw
	 /Agm4m3PFaXubd22IDqI8Q5AahBOwZ37I0JsdAUawK/B3Dl8jf+i2afSH484wJ/DkuIB0
	 aq5xTntKksm2c9xvYy1mMFRXVvn69cq6GOWGozmTFj4EUPenSV/DXMTQWOtx5iLB+YmgZ
	 z08NSlM9VyrxLM5C4aQBR0IWd+aMeeFbHXTCC1x3g1aP1abYAA6dlegoT/kyNjwuS7yuT
	 MTCnnwEeSRYn00LMR+5I42Nv5oS7E6BDXT/r5axe2xLAnLfRhJzY85V/fzYRE+7gPzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=HmlHRNpc;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D42606A33C;
	Sun, 29 Nov 2026 19:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D42606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=HmlHRNpc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Om96uEm+cqOp26E8FK8s0NyrRKfCv378GcWZ8o8lh8E=; b=HmlHRNpcNQ7TRMYwgZtWraAock
	wmWJ1GZp2QcuMdHaYDGlIhD45O/jE/4QRuP5Gm9IPNgzDYmxsp07AkSi2FtHnsnAjxZJD5SA7UN2O
	1OsfLnSdPMgnLZfVozNG1McTUc4t6I0Yw6E1DhQzZZoQh/pvbpBN9H3ag34iXpZizeiM=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkcZ-009vfL-1V;
	Sun, 29 Nov 2026 20:31:35 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH mt76-next 13/20] wifi: mt76: mt7915: drop RX frame with a header gap past its end
Date: Sun, 29 Nov 2026 20:31:23 +0100
Message-ID: <20261129193131.3367661-13-nbd@nbd.name>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129193131.3367661-1-nbd@nbd.name>
References: <20261129193131.3367661-1-nbd@nbd.name>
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

mt7915_mac_fill_rx() does not check hdr_gap against the linear data of
the skb. A frame of several DMA buffers is not linear, and the hardware
sets the length of the first buffer. If hdr_gap is too large, skb_pull()
hits the BUG() in __skb_pull(), or fails and leaves no headroom, so the
__skb_push() in mt76_insert_ccmp_hdr() writes before skb->head.

Drop the frame if hdr_gap is not within the linear data.

Fixes: e57b7901469f ("mt76: add mac80211 driver for MT7915 PCIe-based chipsets")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
index dc23b8fcd216..334af60f543e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -471,6 +471,9 @@ mt7915_mac_fill_rx(struct mt7915_dev *dev, struct sk_buff *skb,
 	}
 
 	hdr_gap = (u8 *)rxd - skb->data + 2 * remove_pad;
+	if (hdr_gap >= skb_headlen(skb))
+		return -EINVAL;
+
 	if (hdr_trans && ieee80211_has_morefrags(fc)) {
 		struct ieee80211_vif *vif;
 		int err;
-- 
2.47.3

