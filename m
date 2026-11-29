Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.4.11.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980703;
	b=DgEkLRn9nfUesT+aauGDjLEWPXXQVzB+oHl86MNzF4QKGSjIiSCBxQ+p/fq02moZE9i6
	 xvx29/6sbSAO4hIPwhRLLfWdSLko9xhyyp7Jvobmv+nQi+HuOSM4K7F4QYI/iQQKG1IS+
	 wviieXBqJHnsuFoCgXh2aX2+2pQogbSKyZ+3qTC3u0qC8I2rxkHB7AflSZsG4RYmK9ZrU
	 34RmjeljrhbRlvUOeeCJu0jsMFfA1GHSa41/Ctm/8L9K3Cf5xImYfEiqZC637mNOCeeOr
	 XPjtAeGgo/tG389pDinq0AcKL9xi5Imsf1VMeTPzsjwlVd64ngjYKNB/gZbjVFbbsJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980703;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qsZpYPDlOCtJ/G5U57AmRB8IvQl+wb6G4U3qMpBJFBQ=;
	b=uAhSTMpfi3HmRsvU9Wo/pPhQCwnDi3GdDVwnbStEQkl9hkpkwWNammhyiFrTCA5Kz7/d
	 5BdVPiIqlsAeX4fFG9OkI3CPODS19Xb7J7yKqW+2NUbVBabIdbCq05IE/M0xyNvrrzDbm
	 rm5KaStVjfX3BJioO9r4AV4GDCbQuIycCzm2b+uOwxY+07g5mXop7LOuvDpYjIjxal6/L
	 vFyM7yNk8SYo+GpvWSNeVvph2RKV6Fvq0U1CMKpNuxTvGJxV/m9FVaJVIQW2S725EU19F
	 l/NLgrJ53mmxLQJMAdWMlt5cUAVB+Jl26kplb7NcmNEE77lRL8iTsqElvfu30SWvAEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nbd.name;
	spf=pass smtp.mailfrom=nbd.name;
	dkim=pass header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=rNtm1a+n;
	arc=none smtp.remote-ip=46.4.11.11
Received: from nbd.name (nbd.name [46.4.11.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BCF606A69C;
	Sun, 29 Nov 2026 19:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BCF606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nbd.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nbd.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=nbd.name header.i=@nbd.name header.a=rsa-sha256 header.s=20160729 header.b=rNtm1a+n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nbd.name;
	s=20160729; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=qsZpYPDlOCtJ/G5U57AmRB8IvQl+wb6G4U3qMpBJFBQ=; b=rNtm1a+nwGGUi6cTJflROSjH0/
	38PEXGKZA8LJQH/SSGzqmnycRad13fU0IIsTwwTRwR0s7NCEa48HS11p8PLGDQjlQfBQiy2CVcFb3
	xoaZH/TQwWlcnQG8TeeaRfj49ltnqZpqvSsFz/WVp6bWZibj5XUOeX+skIRv2KxmNwMs=;
Received: from p200300cadf03580000000000000005bb.dip0.t-ipconnect.de ([2003:ca:df03:5800::5bb] helo=localhost.localdomain)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <nbd@nbd.name>)
	id 1xXkca-009vfL-0a;
	Sun, 29 Nov 2026 20:31:36 +0100
From: Felix Fietkau <nbd@nbd.name>
To: linux-wireless@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH mt76-next 17/20] wifi: mt76: mt7921: fix out-of-bounds read in mt7921_mac_add_txs
Date: Sun, 29 Nov 2026 20:31:27 +0100
Message-ID: <20261129193131.3367661-17-nbd@nbd.name>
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

mt7921_queue_rx_skb() walks the TXS entries up to skb->len. An skb from
the USB scatter-gather RX path in mt76u_process_rx_entry() is not
linear, so skb->data only covers skb_headlen(skb) bytes, and the loop
reads past the head buffer of the skb.

Bound the walk by skb_headlen(skb). For a linear skb both lengths are
equal.

Fixes: 0d2afe09fad5 ("mt76: mt7921: add mt7921u driver")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Fietkau <nbd@nbd.name>
---
 drivers/net/wireless/mediatek/mt76/mt7921/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/mac.c b/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
index 23bc0d946c56..1eb33d75c35d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
@@ -588,7 +588,7 @@ void mt7921_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 {
 	struct mt792x_dev *dev = container_of(mdev, struct mt792x_dev, mt76);
 	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *end = (__le32 *)&skb->data[skb->len];
+	__le32 *end = (__le32 *)&skb->data[skb_headlen(skb)];
 	enum rx_pkt_type type;
 	u16 flag;
 
-- 
2.47.3

