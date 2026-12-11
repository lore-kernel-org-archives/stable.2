Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021089;
	b=IvnSIZzrCkwVHPEDvpY0bDpSht0HgRbE3fOrew9eZF99bZpbtmMNsRcv7UeLD97Lrxtr
	 2hrlDUHniurzh/jjIHpqUg6W9hjn5SSfG4X8gpNr5ejDkFqUdTFTUgZaLwNLJefCF8YyJ
	 5+8XtxrSjoKHVaWZA3Tx3LOWuvYQCEPCDyGf0YisuP7K7GIfZhe8YFUQ3Zj51Hj8n49h4
	 RAyRh3fN16wnH0G42CRV6LW0whXtpLFmKGKyVyhcKxiTClU/BlSz+9QcB/pwQlC7rAj1g
	 X61366VFB0qUiJraPN3AdtroQHlBZOi9h6DF3F7dwtXNx4jGrLb3VKxxB2HUoOEAG1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021089;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2WzGMGhRKVxohBeLt6GAKOTvHurXzCRMDFmKfHWkKDw=;
	b=1LUopHpjPzi79xSECkfJBXlHAqypG/MzreNcn+EX/XhFSACXW+9HD8wwHuqrELvN7X+t
	 3uPHOTY6AQoz/CH6ILSTCrPDn3RMCI+Wid22PP0sy9yQVoX7hQjCoY5iX/AX4YckCpgCn
	 8kx09bp5VxbajXDKTpeKLb/9/+Fm4E73xKzlUyMl/5r62HpuQksLq5UNfvvsBKpEYcWab
	 vL08dS/dMOn9jMOoTvppW0E2SDrcPBw0Q0qkJW0qc/nMbCtQ4UQbm5E8yoZPaj+qqNbkC
	 wWDtzO74ErPkPKyuashBgAlIOT2vqeLyL4XMxij0W6RUPVbiRohSL+5w1L+wIe4Q8LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKA1dcG5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9183606A6AB;
	Fri, 11 Dec 2026 20:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKA1dcG5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021088;
	b=gPKGUHH0Y9Uj6ZnMA4EsSBmH0TdYenh+wwHE+YIKyll5VdOdLG44zeF1giV4vRJHicUu
	 Y+UjaiJXpmmbZvPtX9hJiziebtwoEJ41ApdPZY1ynAcjz1voEcD+Ujj3ailR9c0DEIADm
	 cz86qDJtUR41PtcsDqG59CKXNtxuMzi7xZrX5vpM0vYSidlg/ZWfVjiiyxH/F5Gwq8zWQ
	 +E0zkLrC3+1J4oHnmu+mRs7+uELdI/Ary964ROAHbGzy+8NhseSxMBkO9FJlOQ2+IgxRU
	 reZJ6b6cDAr6AEmb0yDFQtwBxoN7cWwdHWaeRFDb5oGQYkAJ26fliT2bR6aLBM941iw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021088;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2WzGMGhRKVxohBeLt6GAKOTvHurXzCRMDFmKfHWkKDw=;
	b=CTYE69nOIowQqW24Qvabka7Y/QSdaiI4PxWIbaGxIduGPcA6vBORfiUDIwxs2hyqbVWP
	 iy6MIx83bMNAfByjUh61zKsoaYqzY4efpFCHiY+9X174XAtCk0t17ngwinVy/MBc+yzqH
	 uInlv6E4JyKayYc4rjJ6RDWe9663Ox0uE0KUka8g+q7+XthxlW5NkXZ2ZqZHPgs8RBsb6
	 cSL+dNtSSNKL3QqBCxvrpSOGkj7jlQdY2vn9WefwtL72LVwNLmQLwuS1QRxJcyWdrstoV
	 0kkgUjFArq+Dnp1BCfIZHylDkQlNeJNzme4LFO4UyxgWgL+taA17OH8rDnfZR9b7ySg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F0B31F01564;
	Fri, 11 Dec 2026 20:31:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021088;
	bh=2WzGMGhRKVxohBeLt6GAKOTvHurXzCRMDFmKfHWkKDw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JKA1dcG57iMyhCaJgQb9j5uc6iOnBWe4mY3K3Oq7KZUwLu0MMyItv8pvgtZggov+B
	 Bejvrntg30IfFHkUUhWhi9KzunP4Vyod8AMuK562Ltu0bRBS6cN01p6ypyuV2zq5uQ
	 xakETh99+nWkn25x+2djGMwzJ3B0Bsbl4f2AH3DyoMcUAWzevpFLAyF7xAHRqkbo8m
	 KaUuOZVVZtFdQ9YHoJa/5UD29HRQobfXQs3VSiZvjKUdYQz/V0C6lTqb/KtFJ51WHx
	 S9vXxAyelmb6rmr7vUagMqAqdBuB4rT+DwGE5KNLZT+JjgATgI5nyrgAJUkC+kyKyx
	 seF48TE8XTADQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2CCAB52A5A;
	Fri, 11 Dec 2026 20:31:26 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 00:31:30 +0400
Subject: [PATCH net 7/9] net: wwan: t7xx: Linearize TX skbs that have an
 empty frag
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
Message-Id: <20261212-b4-t7xx-fm350-s1-v1-7-733ff4626976@proton.me>
References: <20261212-b4-t7xx-fm350-s1-v1-0-733ff4626976@proton.me>
In-Reply-To: <20261212-b4-t7xx-fm350-s1-v1-0-733ff4626976@proton.me>
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, 
 Liu Haijun <haijun.liu@mediatek.com>, 
 Ricardo Martinez <ricardo.martinez@linux.intel.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Maksim Kukuruza <cyeteam@proton.me>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021083; l=4089;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=jBMVveNR7m+dn55udIq4BfAeHKq+J5i9Ks4yq1t5Dwg=;
 b=OvQnmLrUCMQD4O821ahLd3w5K7rCoS9f6iBkoEn14r9iC13ssH2n12Y+MTevuA/+P5BNL9+zd
 mTuMv//LHn1ClngfJhycBSmTI8kyu0P/d+QHnCglZXOVGrxiGDEleJ+
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me
Content-Transfer-Encoding: 7bit

From: Maksim Kukuruza <cyeteam@proton.me>

t7xx_dpmaif_add_skb_to_ring() maps every frag of an skb to a payload DRB
of its own, frags of zero bytes included. Such skbs reach the driver
whether NETIF_F_SG is set or not, because skb_needs_linearize() looks at
skb->data_len, and an skb whose frags are all empty has none. r8152
builds them. When the NAPI budget is used up, its rx_bottom() puts
rx_copybreak bytes in the head and the rest of the frame in a frag, and
for a frame of exactly rx_copybreak bytes (256 by default) that frag is
empty. My machine forwards traffic from an r8152 NIC to the modem.

On my FM350-GL the UL engine stopped for good three times while I was
tracing the driver's doorbells. Each time the hardware read index froze
on the message DRB of a packet with more than one payload DRB (3, 7 and
3 DRBs in total). Packets with data in their frags had gone through by
the million before, and the trace only recorded DRB counts. The third
stall came with scatter-gather and GSO turned off through ethtool, and
its packet was the only one with a frag in 4.2 hours of trace. Without
NETIF_F_SG the core linearizes skbs that carry data in their frags, so
that frag was most likely empty. An out-of-tree build that dropped
NETIF_F_SG and linearized every skb with data in its frags stalled once
more, on 2026-12-04.

Linearize an skb in t7xx_ccmni_start_xmit() when one of its frags is
empty. __skb_linearize() drops empty frags, and an skb whose frags are
all empty has no frag data to copy.

I found this by tracing the doorbells on a machine in real use and
analyzing the traces and the code with an AI assistant, Claude. I can't
prove that empty frags caused the stalls.

Claude Opus 5.5, running in Claude Code, wrote this patch and this
message.

Tested on an ASUS VivoBook S14 M433IA (Ryzen 5 4500U) with a Fibocom
FM350-GL (14c3:4d75, subsystem 1cf8:3502, firmware 29.23.30) that is the
5G uplink of a home router. Since 2026-12-04 my out-of-tree build also
linearizes skbs with empty frags, and the UL hasn't stalled again. On
the same day I raised r8152's rx-copybreak to 2048 on that NIC, which
stops it from building such skbs, and on the current multi-day boot no
skb with frags has reached the driver at all. So the quiet days don't
tell the two changes apart. That build also turns NETIF_F_SG off. This
patch keeps it, since packets with data in their frags went through by
the million. This exact patch was only build-tested on net, and no
kernel selftests cover this driver.

Fixes: 05d19bf500f8 ("net: wwan: t7xx: Add WWAN network interface")
Cc: stable@vger.kernel.org
Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
 drivers/net/wwan/t7xx/t7xx_netdev.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/net/wwan/t7xx/t7xx_netdev.c b/drivers/net/wwan/t7xx/t7xx_netdev.c
index ddafc1111a52..2dcab76a6a49 100644
--- a/drivers/net/wwan/t7xx/t7xx_netdev.c
+++ b/drivers/net/wwan/t7xx/t7xx_netdev.c
@@ -128,6 +128,19 @@ static int t7xx_ccmni_send_packet(struct t7xx_ccmni *ccmni, struct sk_buff *skb,
 	return 0;
 }
 
+static bool t7xx_skb_has_empty_frag(const struct sk_buff *skb)
+{
+	const struct skb_shared_info *shinfo = skb_shinfo(skb);
+	unsigned int i;
+
+	for (i = 0; i < shinfo->nr_frags; i++) {
+		if (!skb_frag_size(&shinfo->frags[i]))
+			return true;
+	}
+
+	return false;
+}
+
 static netdev_tx_t t7xx_ccmni_start_xmit(struct sk_buff *skb, struct net_device *dev)
 {
 	struct t7xx_ccmni *ccmni = wwan_netdev_drvpriv(dev);
@@ -140,6 +153,15 @@ static netdev_tx_t t7xx_ccmni_start_xmit(struct sk_buff *skb, struct net_device
 		return NETDEV_TX_OK;
 	}
 
+	/* Every frag gets a payload DRB of its own. Don't send the hardware
+	 * one of zero bytes: __skb_linearize() drops empty frags.
+	 */
+	if (unlikely(t7xx_skb_has_empty_frag(skb)) && __skb_linearize(skb)) {
+		dev_kfree_skb(skb);
+		dev->stats.tx_dropped++;
+		return NETDEV_TX_OK;
+	}
+
 	if (t7xx_ccmni_send_packet(ccmni, skb, DPMAIF_TX_DEFAULT_QUEUE))
 		return NETDEV_TX_BUSY;
 

-- 
2.56.1


