Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980703;
	b=qe8ZSbwzIIuQdBmk+TUZYjpc5R6dU2T9VHTsDftgfZiCX/kX6pki8K4JXkdtLlQ//7Vp
	 h6eGd3Hg893iBfV006bd4+h67+Gw/92xkeFvKt1RmLfR8nj++oaXRh+sEk6XzEC8fpuKa
	 mmWD7K4VuyGzfLpWS/hWarcY4/sr6J99fLDLEcRiLLkcbN2fI3EAmi3o2xV9UcqKsObbh
	 QI4VR+gBbE89NFlAi33V0IUIshMNCeJwGkRrfTO/P/GNTPjwy1Z7ecJoRexrKj7ib5e4D
	 P5ldvM8T3CqkF85jF15+rwmV2yiUXGj5qskUSj3z9rh30w8qyoEsQy2OU/Btu9fyZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980703;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EDfExOGeHUhAf2fhbd+ft4a/0yM6fkPr6hEk+iHw6m4=;
	b=gdymiL21/XwxpMvsUFDNd6a4khhxIj7SPK1jOD013GD8uwfsK44O3FtpDEUL3tDE4fom
	 GcPII64lES08c0sGIV1t8AVvRkhqeZazyO+Svi4zQeRisuq2g4lcd4ylAoEIo3gexz+nK
	 ptokiAZ5juDDkpRGvuN8g8MzIuOQEIKFVOV2p0vQvN77EKfzs6Nfptaprv7dsBFAo0wYT
	 XpZJM58Gisi86jj2s+9XIRHLORehDDsESL6E3LvCVEDiHcR+sjnSMmGF06/h6x4lbNSKy
	 ZZdYYrRBKEEiMqFjh9vxhCeJrLNoqfiSuX3q8rqPEsibxVNoTYqTsh8/EJzKL+bW5Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=Z8ZP+D5i;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26580606A69A;
	Sun, 29 Nov 2026 19:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26580606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=Z8ZP+D5i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=EDfExOGeHUhAf2fhbd+ft4a/0yM6fkPr6hEk+iHw6m4=; b=Z8ZP+D5iwjr+gS2Ic89nY1+nhw
	lzeTbjM8OwNhVRGunnj8out55v4pqaKOZZDK22NLnWa1/Bx0vBP28YqGnrq0+6qL9g8ewGfVsPtAe
	BGhKnu+ldqS/H3O5clRWFPIDFMqAqWnO51PGqDeL1DM4d+DGA2eUFD/taGuv08osYYTA=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkca-009vfL-18;
	Sun, 29 Nov 2026 20:31:36 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH mt76-next 18/20] wifi: mt76: mt7925: fix out-of-bounds read in mt7925_mac_add_txs
Date: Sun, 29 Nov 2026 20:31:28 +0100
Message-ID: <20261129193131.3367661-18-nbd@nbd.name>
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

mt7925_queue_rx_skb() walks the TXS entries up to skb->len. An skb from
the USB scatter-gather RX path in mt76u_process_rx_entry() is not
linear, so skb->data only covers skb_headlen(skb) bytes, and the loop
reads past the head buffer of the skb.

Bound the walk by skb_headlen(skb). For a linear skb both lengths are
equal.

Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for mt7925 chips")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7925/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index 09156e73df1a..6d5abedcd507 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -1501,7 +1501,7 @@ void mt7925_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 {
 	struct mt792x_dev *dev = container_of(mdev, struct mt792x_dev, mt76);
 	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *end = (__le32 *)&skb->data[skb->len];
+	__le32 *end = (__le32 *)&skb->data[skb_headlen(skb)];
 	enum rx_pkt_type type;
 	u16 flag;
 
-- 
2.47.3

