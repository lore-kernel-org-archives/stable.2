Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980703;
	b=R59xT4Mkzlv3uUeex+C30253e50q8wbVsa4h8e/yiRHrmuv2MWZDAj+BsXr8Raoogc2+
	 xrs51gBKt3AgzDA6vbMcx72NeLrqiFqpInR4ViTbLPsWdESC99OKQNNEmyBK0PSqX6S8Q
	 gfoZf3rpSBbwPtRFJJFMxSMNRp6cAqOC/xMXG1uOWS+VNF2nnXzW5Jity6uj0myIQMdig
	 dWndWGhPFSAP08OAAwATE7zlXRfEjSi/mhmssvRufzePrmwGVWkM7hUXUcWbGDh0G8hQw
	 1iTLqygTGSsD0aU0JyGY8iF7pwMUC/iLqV1Givp83rb72bccyFqMbI3QGvjcVrHjAQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980703;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JMIwOb2dd4dOqqFHVeRnBHSijh5lTQhZppw91u/CTcQ=;
	b=yFAymrGRHQls2GE9dbqhU6hVjUSD3DRtcVajJEAIwZhrxOkutCA4H7w76PW+kIN+c0N0
	 chzJ6x2g69j6jORCT2QB3Ub/zyFiQ9YzOGaiI88G3mFpiukiotc8d6rJeaEL5r+bzRtWV
	 ziKjj3izhf4DMM/jOm01uFcqT6U9jRJbBkn2G1htrF+ahrCBHCcTLSqFhsh5vWZPqBIkv
	 tipw9roewefIUAddAP+AjrYxUyIyC2NNA1shhT3jJFyiNbjtj9iKYK0QYEVbdNMHEPFfx
	 1uLQ6/Nu/ljMvCOzBdxIB7p7P4rN08t5HWow6IaI0vptTSYt6DAOPtYAlPLmaTa2EoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=Xn5h3NT+;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A09B606A695;
	Sun, 29 Nov 2026 19:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A09B606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=Xn5h3NT+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=JMIwOb2dd4dOqqFHVeRnBHSijh5lTQhZppw91u/CTcQ=; b=Xn5h3NT+A8n7WWy/0RsRnxnr5M
	HrNNx4usL5TWLvufoHJ81+CW3Hh+iVq4vgmlRdbJbqIRQr+m4AhOYL1jD8Uw1KC0NZbch7Qt4BlFq
	TsxnmYrTE/M6gVhGh4GeJ2Br1HAR2t/U1aL0d0MuWjrcyZZ5V//ExilolFE+cjWjfvuQ=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkcZ-009vfL-26;
	Sun, 29 Nov 2026 20:31:35 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH mt76-next 14/20] wifi: mt76: mt7921: drop RX frame with a header gap past its end
Date: Sun, 29 Nov 2026 20:31:24 +0100
Message-ID: <20261129193131.3367661-14-nbd@nbd.name>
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

mt7921_mac_fill_rx() does not check hdr_gap against the linear data of
the skb. A frame of several DMA buffers is not linear, and the hardware
sets the length of the first buffer. If hdr_gap is too large, skb_pull()
hits the BUG() in __skb_pull(), or fails and leaves no headroom, so the
__skb_push() in mt76_insert_ccmp_hdr() writes before skb->head.

Drop the frame if hdr_gap is not within the linear data.

Fixes: 163f4d22c118 ("mt76: mt7921: add MAC support")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7921/mac.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/mac.c b/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
index 7f80ffbd278c..23bc0d946c56 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
@@ -383,6 +383,9 @@ mt7921_mac_fill_rx(struct mt792x_dev *dev, struct sk_buff *skb)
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

