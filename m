Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980703;
	b=MuYyuyi06xa8UyLfQ+p7x1DaInRgnviRXWQBbVt1j0RRJfwSssx/TjcGiEnWhwRX/aND
	 r2AiNDGI3xDh65vLR7WD8PdZ2Zqdll9kTjR1bjp08L7hDgJ1V/CUS9aWd0Eh7Ow2BOt0Q
	 AyOekSPwY8D5xh+oDDG7u71bycDlDP41o50DSy/LqQAf8wVx1Sk1NtyXIn1UKONM6mV/k
	 4fOvJIY/w4rfIIhXZS6BU3BFPk0EMRoRU38n2YSYke7Jawrv4mseEnJyXlzO10JmnlxxF
	 WARUNTTl+jJesUqObqMmKAxtwlI++H2HdMOJtDGw5M9weBnmvxdygSdJRhGp14QOwZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980703;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jGXMRh0T7+Vi5EsPYlb71pldHKteO8eokq9f1n0NVeY=;
	b=rowf07prPQQyb1ziwuPxWWXD1W4JbUv/t7tlNUn8Ql7R8szh4TJ7Mfsyvv3OUqsQXPKm
	 behuV6x6qoKedQxhN8GuMfvbJF5titC6eTsZME7iM7hJwVhvyc39e//+FlBBG9z6xCFMj
	 q44/RUOGjWBDn8g++7ZaPmWOo72GRRewIKRbiN1yV3/fE/yW8JtWyEHDoo8hFi3cKHbku
	 sXWRu8m3TS5ukkyBuekr5K8WeyEhRvW8FLo4IjRBcuJ3nXO1nzyKvQcyqhNXoSnlDNjf4
	 LElLPwh6jqgRObsbVqzaCPpPZ5TkIhJtMVQN3DWOcfdrBv//lVDC59QLQ3ruY8rhUhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=hN+edKTR;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28784606A69D;
	Sun, 29 Nov 2026 19:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28784606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=hN+edKTR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=jGXMRh0T7+Vi5EsPYlb71pldHKteO8eokq9f1n0NVeY=; b=hN+edKTRuXseJSDbGeAknMIvc+
	rq5A7V8+nxltvDIYY9wWgipxz5+m3MwTizI6q2lDGH0LSjX1SPwvEi5ipcjeqo/0LExgfOyesxp8u
	qoVkHK/mdVi70dz8Dwdlno+4Qp0HMavmwavoR41vc+YPh1Nr4GBTm5p592140TjEF3UA=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkca-009vfL-01;
	Sun, 29 Nov 2026 20:31:36 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH mt76-next 16/20] wifi: mt76: mt7925: bound the header gap by the linear data of a frame
Date: Sun, 29 Nov 2026 20:31:26 +0100
Message-ID: <20261129193131.3367661-16-nbd@nbd.name>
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

mt7925_mac_fill_rx() and mt7925_reverse_frag0_hdr_trans() check hdr_gap
against skb->len. A frame of several DMA buffers is not linear, and the
hardware sets the length of the first buffer. A hdr_gap past the linear
data thus still hits the BUG() in __skb_pull(), and the Ethernet header
of a first fragment is read past the linear data.

Check hdr_gap against the linear data of the skb.

Fixes: 211a71c64347 ("wifi: mt76: mt7925: drop RX frame with a header gap past its end")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7925/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index d83a9fcb1bb0..09156e73df1a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -215,7 +215,7 @@ static int mt7925_reverse_frag0_hdr_trans(struct sk_buff *skb, u16 hdr_gap)
 	struct ieee80211_hdr hdr;
 	u16 frame_control;
 
-	if (skb->len < hdr_gap + sizeof(*eth_hdr))
+	if (skb_headlen(skb) < hdr_gap + sizeof(*eth_hdr))
 		return -EINVAL;
 
 	if (le32_get_bits(rxd[3], MT_RXD3_NORMAL_ADDR_TYPE) !=
@@ -604,7 +604,7 @@ mt7925_mac_fill_rx(struct mt792x_dev *dev, struct sk_buff *skb)
 	}
 
 	hdr_gap = (u8 *)rxd - skb->data + 2 * remove_pad;
-	if (hdr_gap >= skb->len)
+	if (hdr_gap >= skb_headlen(skb))
 		return -EINVAL;
 
 	if (hdr_trans && ieee80211_has_morefrags(fc)) {
-- 
2.47.3

