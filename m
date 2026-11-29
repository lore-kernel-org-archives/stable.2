Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980703;
	b=1bJkq1ua+mkEOpSsMmluqRaz4icgv6m1TxBvWHnqhZYeySvS0Fko9H80IYxb1KZlBjit
	 E5cZA/AaY6Rbt6WGgxkthkdKTyL6elRjyiOAkf5ZCAfKjBLGO+6Ndf1CpJDyHbq3mdUdl
	 Qdkc3Jb2I9E9tdCwxmuaiz8jJy3k1Q3yQaNXhGaF0tm34bEVlZXHKqx+DtVd9F9i+ZukQ
	 rBEgjnVLGPiMnMXDKejZt0e/qM/h9WTSsV1R3X/jzy+14xHFzIag5Mse66Ta6+YWiS0J2
	 MdDy8xXmxo4QPIcoZG9G4XXIgPAzr3XbvQfgOdZTJytzI9DmmWl8YwFMoeZaFHDGgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980703;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qx0au7tINXjnE2cHQJlDXEasL8Yo3kwrFPfaFUXPh6E=;
	b=ulE2kNmMFa/fV0ia5HSBbyETTI01Rnja6npffgM/+K6wsMc8OWZ47pLi7b1o8oJAqM/a
	 wqOeejlHxN6sVJxIWOWHAZZCnUSjlfR9WN9yV6iNa3fFh60o5/lotyUySeHvDSTyeynZP
	 JQEviM8J2jVX4rI8PtE9bYBSc4skSro2cHBlvXTgrj2N5QL9uDGlT15HOi1eYiD/4PmRe
	 iUYq0I7duvp4OMakjuixvR+/C5Z4qmSpP3JjGIpfx1gfwMDpkGteoooLjc25quJlxpjsI
	 3ZrNL1AiexegYZ0wjxN4ERPmpOfX63Obj9GMW26ot06lMpv2Dt/LTOSNWleE3qVFwug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=G+TJnXtX;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F17606A33F;
	Sun, 29 Nov 2026 19:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F17606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=G+TJnXtX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=qx0au7tINXjnE2cHQJlDXEasL8Yo3kwrFPfaFUXPh6E=; b=G+TJnXtXFyYb9Y2LVk7orFmAUa
	w2ILjpfqlxkJEk6TFWjkvTUm7Qb93HMtjnaIx949bX1G+BpddSavj6l0IHEpkMH/8jIaIbCzF8Utd
	e3IK68usJDhyQnWc13+6u61v2nRwIUq0v78NEsWTkkumE/x1FVyIeUYqufQec6U1tDIU=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkcZ-009vfL-0t;
	Sun, 29 Nov 2026 20:31:35 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH mt76-next 12/20] wifi: mt76: connac: drop a first fragment without an Ethernet header
Date: Sun, 29 Nov 2026 20:31:22 +0100
Message-ID: <20261129193131.3367661-12-nbd@nbd.name>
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

mt76_connac2_reverse_frag0_hdr_trans() reads an Ethernet header after
hdr_offset, but does not check that the linear data of the skb holds
one. A frame of several DMA buffers is not linear, and the hardware sets
the length of the first buffer. For a shorter first buffer, skb_pull()
hits the BUG() in __skb_pull(), or fails and leaves no headroom, so the
skb_push() of the LLC header hits skb_under_panic().

Drop a first fragment whose linear data holds no full Ethernet header
after the header gap.

Fixes: dc5399a50b45 ("mt76: reverse the first fragmented frame to 802.11")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
index 6c2caade62d6..653d5162358e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
@@ -976,6 +976,9 @@ int mt76_connac2_reverse_frag0_hdr_trans(struct ieee80211_vif *vif,
 	struct ieee80211_hdr hdr;
 	u16 frame_control;
 
+	if (skb_headlen(skb) < hdr_offset + sizeof(*eth_hdr))
+		return -EINVAL;
+
 	if (le32_get_bits(rxd[3], MT_RXD3_NORMAL_ADDR_TYPE) !=
 	    MT_RXD3_NORMAL_U2M)
 		return -EINVAL;
-- 
2.47.3

