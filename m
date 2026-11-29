Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980703;
	b=t5y+jIQAq5Dcb8c0ZmOmoIJA7e58GGPxR6z3+iyk9U4PVfd+bbGBFDcxkEjFieSW+/fW
	 3UG6D1AApRNpSAtgg2qyX4pU0KzjGPuIyxU+W7TMveb1l/RtQ7tN7x2eoUNzwdEIOPBNB
	 rsTUSFWxILVgAbBvizkanXc5i+K0FZpa+B1fyAGHKrWFoMEXAwokxSIJvyEzfXsLckfqR
	 MAAqF2JQ5CFDeKdQeiIj2HAfwZuXYEpTCOfs9+78DxKYkeZhKukMLA9OGzcWaEwCW2go0
	 +AUDKCIC4eYs1aI1S/kQJ7mYq0M/+1XXU4dvfbQYvsNwC7GR3i5KvcamaVMalAMSx2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980703;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Aqa2SNGgrhK7Tr7daB9hnewe4QIt40jRXnfFSEZpVag=;
	b=kiYY8hRyyjiE4Jb+bkgR1uLGRbh0LUuTXmbMM1rASOCR/9xrPtRXS96hPXey3gCgovKv
	 O2Hv0EdgNEWaIHEthIPPFZ7S2GuKhiBxQTtXb1W0aJtY+jaMXy8dnE6t8Cr2Wd1snWU43
	 ZDK8AES8c4WR8Gkn5HT6eWkmHdmSo21uKy8FHDkpuo6YGjHbuIyDq3sPnVqNJzlJDp1Bm
	 72FZrCiQLHgumOgZ9QVP+EBuA0vo68AybUtQhhMuGwKjyzOC7wpiJpf6EQ2x83BE2y4Jd
	 hy2dTwK0//WJU21pPTAUxVDlOB26Y8lIshhKP0WWJqhLx0EG/58xx2V3c99Mn6Wai3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=iSZmnK7v;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8FE606A680;
	Sun, 29 Nov 2026 19:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A8FE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=iSZmnK7v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=Aqa2SNGgrhK7Tr7daB9hnewe4QIt40jRXnfFSEZpVag=; b=iSZmnK7vla0i9zaqKjMC++NYvy
	28eRHFnZMgTluviUxDRlwa7xtWTkMoQBUOqIvlsnbZdeBsRUwN6y9TSalxBbVOWY4jBCzD2IiZ5Y1
	hnFl6JNnnooIu7zoy5KWJQRYF5vlYu1hZcCJG8W402WaYlIBaDX2P3pDhDAlR+W4jLXc=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkcZ-009vfL-0F;
	Sun, 29 Nov 2026 20:31:35 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH mt76-next 11/20] wifi: mt76: mt7615: drop RX frame with a header gap past its end
Date: Sun, 29 Nov 2026 20:31:21 +0100
Message-ID: <20261129193131.3367661-11-nbd@nbd.name>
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

mt7615_mac_fill_rx() does not check hdr_gap against the linear data of
the skb. A frame of several DMA buffers is not linear, and the hardware
sets the length of the first buffer. If hdr_gap is too large, skb_pull()
hits the BUG() in __skb_pull(), or fails and leaves no headroom, so the
__skb_push() in mt76_insert_ccmp_hdr() writes before skb->head. For a
first fragment, mt7615_reverse_frag0_hdr_trans() reads an Ethernet
header after hdr_gap, and a frame too short for it makes the skb_push()
of the LLC header hit skb_under_panic().

Drop the frame if hdr_gap is not within the linear data, or if a first
fragment holds no full Ethernet header there.

Fixes: 04b8e65922f6 ("mt76: add mac80211 driver for MT7615 PCIe-based chipsets")
Fixes: dc5399a50b45 ("mt76: reverse the first fragmented frame to 802.11")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7615/mac.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
index ff9c16977858..52c65c50bb60 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/mac.c
@@ -257,6 +257,9 @@ static int mt7615_reverse_frag0_hdr_trans(struct sk_buff *skb, u16 hdr_gap)
 	struct ieee80211_hdr hdr;
 	u16 frame_control;
 
+	if (skb_headlen(skb) < hdr_gap + sizeof(*eth_hdr))
+		return -EINVAL;
+
 	if (le32_get_bits(rxd[1], MT_RXD1_NORMAL_ADDR_TYPE) !=
 	    MT_RXD1_NORMAL_U2M)
 		return -EINVAL;
@@ -594,6 +597,9 @@ static int mt7615_mac_fill_rx(struct mt7615_dev *dev, struct sk_buff *skb)
 	}
 
 	hdr_gap = (u8 *)rxd - skb->data + 2 * remove_pad;
+	if (hdr_gap >= skb_headlen(skb))
+		return -EINVAL;
+
 	if (hdr_trans && ieee80211_has_morefrags(fc)) {
 		if (mt7615_reverse_frag0_hdr_trans(skb, hdr_gap))
 			return -EINVAL;
-- 
2.47.3

