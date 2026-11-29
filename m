Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980704;
	b=RdSHY1L9eR8fKAxNEOcrW2xqUL39N1rGAiFx4aUdxhqFzU7SvLPX4X1X6t5eonuliM0i
	 Cia2b2R+bEylqmikifayDTPwtkkNnH4DvArxrt7cWz52oa7sgb/pimF4TlfoMoPrYz8Db
	 ewJB64qgl/aqCSYAbk0WoLeodh3Hd7KV0Ulkr1jmMlkML0vcr2hrCmAkVXIpn+IBfZ5vM
	 QPDuWnu1+ueDSua3OSrLUcKHAOTx792wABexXkGqOWWwY/9gu1CFf0lmaHBdLzJ6+TnB6
	 T7bvJ36VBsDPtv4WxhsJf1e/Jfun9KQpMBTWlsK60S3i6bsYlGNCK7Lg7/zqydOoT+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980704;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fKu5a2mIJP5VNiEXwFFNVb/sVdnTHU62LA7OJt/PX6k=;
	b=h96+HDXBd6kPLMW9eVhoEPxoJbGUAicZN36i9GdqLLtCdu1MWjDJhBWhk7iPAir/ZdTY
	 d/KYmAp/hBFj0bxCloZbCu6lGTuDc/3k6Pj3uObT+O/9wOyUrHeXJx3CWKZ6h9/8C1xlK
	 6oZb0sp8rU64jsFdAcH2sOTyKpSgbx5zzN9LPdFjxnQwa+8zghfiOGNE5SOsTol23szrw
	 ilSBBZECk7IAfirgxD8XegGThAhkG891KUyx8ze0IuT67lmmOVLuIbI9HaJen/GThO79/
	 LSSGejdqH7RVkbJc3ncq8LHMDSfo75x4d3v80L9ZL1RuUv9fQ4bTuLZlj2AMB24c/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=mZol7uN7;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4A4606A696;
	Sun, 29 Nov 2026 19:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B4A4606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=mZol7uN7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=fKu5a2mIJP5VNiEXwFFNVb/sVdnTHU62LA7OJt/PX6k=; b=mZol7uN7ME65zvnCUoOPFUqpL8
	aDh5jzyisw75mQPvVkyiWeOjl/DpHTl/fWfj+8qztcgmdDTlPQ0cCZkru7y01oqh41uN0TwDGTjAN
	KBJw2ytdzZRjsUsmEjVnHQ0tKGRfjiOn3yUClWKA3b4DkxNhXRyyLNeUX9Kg1+2I5lOc=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkcZ-009vfL-2f;
	Sun, 29 Nov 2026 20:31:35 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH mt76-next 15/20] wifi: mt76: mt7996: drop RX frame with a header gap past its end
Date: Sun, 29 Nov 2026 20:31:25 +0100
Message-ID: <20261129193131.3367661-15-nbd@nbd.name>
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

mt7996_mac_fill_rx() does not check hdr_gap against the linear data of
the skb. A frame of several DMA buffers is not linear, and the hardware
sets the length of the first buffer. If hdr_gap is too large, skb_pull()
hits the BUG() in __skb_pull(), or fails and leaves no headroom, so the
__skb_push() in mt76_insert_ccmp_hdr() writes before skb->head. For a
first fragment, mt7996_reverse_frag0_hdr_trans() reads an Ethernet
header after hdr_gap, and a frame too short for it makes the skb_push()
of the LLC header hit skb_under_panic().

Drop the frame if hdr_gap is not within the linear data, or if a first
fragment holds no full Ethernet header there.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index b2e871b679dd..dfce362a0cc9 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -203,6 +203,9 @@ static int mt7996_reverse_frag0_hdr_trans(struct sk_buff *skb, u16 hdr_gap)
 	struct mt7996_sta *msta;
 	u16 frame_control;
 
+	if (skb_headlen(skb) < hdr_gap + sizeof(*eth_hdr))
+		return -EINVAL;
+
 	if (le32_get_bits(rxd[3], MT_RXD3_NORMAL_ADDR_TYPE) !=
 	    MT_RXD3_NORMAL_U2M)
 		return -EINVAL;
@@ -642,6 +645,9 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 		return -EINVAL;
 
 	hdr_gap = (u8 *)rxd - skb->data + 2 * remove_pad;
+	if (hdr_gap >= skb_headlen(skb))
+		return -EINVAL;
+
 	if (hdr_trans && ieee80211_has_morefrags(fc)) {
 		if (mt7996_reverse_frag0_hdr_trans(skb, hdr_gap))
 			return -EINVAL;
-- 
2.47.3

