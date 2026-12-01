Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.198.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125347;
	b=y8WakX0KH9c3fZOlz181xz87DDasbquL5cM8RMpCmPl6GomP8y3mf2pfzlE8L4wxySqP
	 wGxH12HmaPJ9+uxeL0XdWphxupxmEcB4p3dFFkosBlhsKCS/FH7km+EdveODtdNTQ9L2t
	 BChbGwaUgZe9Alpicf28sY6bLFWi4GI8nfG0cLxZxb74+AFntXWyE9gAHkqIG2tIiRLv+
	 9uSRojop/X7Z+4a3GNv4nwC/rfVaVz5PyroQYuQkSrTegCpWAakWoh2S8T8tpKGxQrziD
	 z+Pk0H3eSX4i639+ahX81I6y7oZvQ06+UT6h8JjovlbTU35FHuU6uji1kfd4OV8dAXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125347;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Spam-Status:
	 X-Spam-Checker-Version:X-purgate:X-purgate-type:X-purgate-ID;
	bh=SCY8oDwI7wR7aWMqLVpOo+gWosopcA24H5h3KLpjwl8=;
	b=BSgn0eRvwrPehyZFsLD16Dr6sSAzukeG4mpBOCAiYdAs4VHPh7a/2NvNs2Ow2DxPXzVg
	 MIH/aSDzDvmVQdX4bE6o+B0LYkmWxdCiftx99mwzBSomBkhh/tqCYXSm9mf62f//J8o4p
	 w2WFRQB7E6srkMOU09k/BVJaB55gi2ZOkBffEwgHREn7wJ/QrhUz3AJca1pCo0/JY1z3L
	 9Cvc+smasE0p9UYsRna4IM//0TL4cp8grRzy4ZxcN+4VdnjIOmx8wQoOlqMBUNvsgSnrB
	 /y0vMge2F6mnfbnVYaDdw4yfYYxCcVkdsh9P6d/kpr0WT+x8TJyC5twUgQG8+2W4XXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=MAM7kaW0;
	arc=none smtp.remote-ip=91.198.224.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [91.198.224.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44FB606A31A;
	Tue,  1 Dec 2026 11:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=MAM7kaW0
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=6809d4f748=ms@dev.tdt.de>)
	id 1xYMFP-00EIF9-7H; Tue, 01 Dec 2026 12:42:11 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xYMFN-008AzG-R5; Tue, 01 Dec 2026 12:42:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796125328;
	bh=SCY8oDwI7wR7aWMqLVpOo+gWosopcA24H5h3KLpjwl8=;
	h=From:Date:Subject:To:Cc:From;
	b=MAM7kaW05oexBGsPA7kwpPLkRO2rWd+9/RCpGOIlMdrcr8cofKjFUhFt7hCoiy6EM
	 hQba66CSJR2n73XTsD3/XLFHuHJAyVepRXYDT1C+fi/DVY7OBsheuw+qUhHPiSZewm
	 MlINCgM2PniXsSiwkbLtHckmj0iv3X+JCBRv6NpDSaJnCIoTj7LA7SgQj2W8BRNpfN
	 io4mkIjkP/GuSdroy3hfCOtj8nlpp3NhKcv2mFIrO18ZrdYiWGE6ID3q/4OYDXxpWl
	 f9IG5jG0x1LELITMYiC0pRHw7Nfuj6dV/ePP2IfbuVQtEvv2d50KqE97clcnI4+jm8
	 orldC/s/yNz0A==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id D2691240040;
	Tue,  1 Dec 2026 12:42:08 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id C8899240036;
	Tue,  1 Dec 2026 12:42:08 +0100 (CET)
Received: from [127.0.1.1] (unknown [10.2.3.19])
	by mail.dev.tdt.de (Postfix) with ESMTPSA id 7565F2B315;
	Tue,  1 Dec 2026 12:42:08 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
Date: Tue, 1 Dec 2026 12:41:47 +0100 (CET)
Subject: [PATCH net v3] net: wan: lapbether: validate the frame length in
 lapbeth_rcv()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-lapbether-length-v3-1-97ab596a6714@dev.tdt.de>
X-B4-Tracking: v=1; b=H4sIAHqyDmsC/3WNTQrDIBhErxK+dQ1qSvqzyj1KFhqnUQgmqEhL8
 O4V912+GebNSRHBIdKzOykgu+h2X2G4dLRY5VcwZyqT5HIUYuBsU4dGsghsg1+TZWpY+ENd7xq
 jojo7At7u05Qv8kg019C6mPbwbTdZtuq/MUsmmNGj1EZAQt0mg9wnk3oDmkspP2K8j/62AAAA
X-Change-ID: 20261130-lapbether-length-a3c09a48be6a
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Martin Schiller <ms@dev.tdt.de>
Cc: Hui Peng <benquike@gmail.com>, linux-x25@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796125328; l=3937;
 i=ms@dev.tdt.de; s=20260220; h=from:subject:message-id;
 bh=rlXQG3M/lxgMM8z6QlQWf1bcJONDCgj3NKsp8mcaVCk=;
 b=q8Z+kdAgrsF+9jKjjEWARtjYWkMxB7p+JuIC9alkdEzM1U4kdrrI1KuG+mB+KSJJ1G7jKqX5V
 cSkBaOgZ9IFB8CIxMReYv709ubrLeA5sDMdQw3zczoeX7JMgORdvb4y
X-Developer-Key: i=ms@dev.tdt.de; a=ed25519;
 pk=MAojd7D5IafMnqCYSFC7hY/u/jppX58CLIEhsEsSOYE=
X-purgate: clean
X-purgate-type: clean
X-purgate-ID: 151534::1796125330-DA4F871F-76742059/0/0

From: Hui Peng <benquike@gmail.com>

lapbeth_rcv() takes the length of the LAPB frame from a 2-byte field in
front of it and trims the skb to that length with skb_trim().
skb_trim() only works on linear skbs: a nonlinear skb hits the
WARN_ON() in __skb_set_length() and is not trimmed at all, so LAPB
gets the Ethernet padding as part of the frame. A length field that is
larger than the received data is not caught either.

Use pskb_trim(), which trims nonlinear skbs as well, and drop frames
whose length field is larger than the received data. Count a frame in
the statistics only once it has been accepted. The checksum handling
of pskb_trim_rcsum() is not needed here: the length bytes are removed
with a plain skb_pull(), and neither LAPB nor X.25 looks at skb->csum.

lapbether handles every ETH_P_DEC frame, so any peer on the Ethernet
segment can send such frames, and NIC drivers that build skbs from page
fragments deliver them as nonlinear skbs. As the WARN_ON() fires for
every such frame, a remote peer can flood the log, or take the machine
down with panic_on_warn.

It is also easy to trigger locally without kernel changes: a packet
socket with a virtio-net header and a small hdr_len builds a nonlinear
skb for a frame larger than a page, and a veth pair hands it to
lapbether unchanged. With a length field shorter than the frame, an
unpatched kernel warns:

  WARNING: ./include/linux/skbuff.h:3347 at skb_trim+0xf/0x18, CPU#0: x25test/26
  Call Trace:
   <IRQ>
   lapbeth_rcv+0x130/0x178
   __netif_receive_skb_one_core+0x3e/0x44
   process_backlog+0x85/0x1c5
   __napi_poll.constprop.0+0x1f/0x107
   net_rx_action+0x134/0x26c
   handle_softirqs+0x14c/0x2e5

With this patch the frame is trimmed without a warning.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hui Peng <benquike@gmail.com>
[ms: use pskb_trim(), drop short frames, rewrite the message]
Signed-off-by: Martin Schiller <ms@dev.tdt.de>
---
Changes in v3:
- use pskb_trim() instead of pskb_trim_rcsum(), which could drop frames
  because of their checksum state
- mention the remote trigger, add Cc: stable
- v3 was prepared with the help of an AI assistant (Claude, Anthropic)
- Link to v2: https://lore.kernel.org/r/20261130-lapbether-length-v2-1-db62bd1e2ea7@dev.tdt.de

Changes in v2:
- also drop frames whose length field is larger than the received data
- new subject and commit message that describe the actual change; v1
  also mentioned pskb_may_pull() and headroom changes that were not
  part of the patch
- add how to trigger the warning
- drop the Assisted-by line; v1 said an LLM was used, without naming
  which
- v2 was prepared with the help of an AI assistant (Claude, Anthropic)
- Link to v1: https://lore.kernel.org/all/20260919223433.3882618-1-benquike@gmail.com/
---
 drivers/net/wan/lapbether.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wan/lapbether.c b/drivers/net/wan/lapbether.c
index c3630a82913bfa300d6e9add078b9bfab51755cc..7099a613be1bb84d2283272ba5a54a8385436760 100644
--- a/drivers/net/wan/lapbether.c
+++ b/drivers/net/wan/lapbether.c
@@ -133,11 +133,14 @@ static int lapbeth_rcv(struct sk_buff *skb, struct net_device *dev,
 		goto drop_unlock;
 
 	len = skb->data[0] + skb->data[1] * 256;
-	dev->stats.rx_packets++;
-	dev->stats.rx_bytes += len;
 
 	skb_pull(skb, 2);	/* Remove the length bytes */
-	skb_trim(skb, len);	/* Set the length of the data */
+	/* Drop frames that are shorter than their length field */
+	if (len > skb->len || pskb_trim(skb, len))
+		goto drop_unlock;
+
+	dev->stats.rx_packets++;
+	dev->stats.rx_bytes += len;
 
 	err = lapb_data_received(lapbeth->axdev, skb);
 	if (err != LAPB_OK) {

---
base-commit: d73525e6950b982fb67c74a1a64163529305a003
change-id: 20261130-lapbether-length-a3c09a48be6a

Best regards,
-- 
Martin Schiller <ms@dev.tdt.de>

