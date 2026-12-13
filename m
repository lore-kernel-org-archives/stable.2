Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204540;
	b=E3b5ZtgByGiOc91iJ3RgTv2izXSOaAW0OTgc8UkJVM2CGFTqnvVEveK0ZwMgwGqbSiYd
	 Oj5V+PcFLvBWdOAkC/FrBBk/CRGihbUtHxKU92PAlxFHJvntLIBmutD83HBwzRoF3ogeG
	 wNLy6KN7066veJu4qIcUsijpb+c9uYhwIuyKIasv2niuFbk/iyvFS/ydu33uTKv00R27Y
	 wZfsvsMfq5zVHeqRZ/+0brqMN/oAxJTnWrsi8W/svWIJ7Txg33KrFfS58UQzgC4f2R7Id
	 Kr18AFNSYws1ISkpLN0UAnnsdkW5UIeVqmUhDDJc0TALoft+AJZqLBiCqPgMh0xNomQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LCUzQLETmdLABByZzx4IJ+vFtvVCfKl8J5QubG6wJa8=;
	b=islcZlTaIgkigXIOajFxHMGe2xNYVsfPRYOfKBTAUJnmYoN4fXHCaSMUWm9cP8aTqgTM
	 wqFiZh9ecHwVO1c3fPWguKTz6AKxMrJqRQ4M9OhTtTwugTN9Zoh8Ujm1c5Usbzs4bCGlx
	 pNTYkUi3dIJLeexZXzIkI5NJ0k0e0OQSwxi64YtG/a8jAVBTDqwellAZzCD4qIQ9aWEl9
	 epxb2WQQKZJcORm9J/roKE+LkU1TGmeZrsEQJX5wk53FYngZPaUN7lcimD94NPE9GmMH3
	 RTG0a26e1vOurwUSkiKSrQx8Vem0Ug8gRRGj2vsmgMHmdFzmGwj9CsIg/kFLZys9iig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TF95/XXg";
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA25606A32C
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 23:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA25606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TF95/XXg
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1525052a1so900844a12.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 15:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797204539; x=1797809339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LCUzQLETmdLABByZzx4IJ+vFtvVCfKl8J5QubG6wJa8=;
        b=TF95/XXg8d0cLGhshRQ9zD3QvwWZYk9Aqib3LLmfgnlctmMe9wt5Oj7s5cUongz5aO
         4dBtg0fle7ZeUZEnjnTzw5EU6iOvsOGFAMXCgvrlOOCsLeZfNhNsXzvVO16iiLCrPQ3h
         Vkvd/MliVwCqV9gAZXvatmMnaU/Pj0tebNUXtkPSTqs17QTllGEtT5X4gMhobPv1AILA
         SCi8oqB1LzYPxQipU85HnrJExF7JGFZweUBeB5K9STp4P4karWKYv4Vpym4MD/79Ek9g
         o832fXjrJEWYf/E0QPztr13HHWoVay642Y8kcAjKBNu6o4b8OIBALIych06PeAcrvz3V
         t8ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797204539; x=1797809339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCUzQLETmdLABByZzx4IJ+vFtvVCfKl8J5QubG6wJa8=;
        b=nZaL32eASW/M7oISbTUPvyeeTD9Za52MoxRSX8LYtuPGnG2XSpDtOJWXEh+QhoJCI3
         xxxuK39tyWb7B2sRtionVRGNgqWszMoJYYNtcDNDYFZ1QppLL4vEYGlMzJ4Htq0mx10L
         k/TAQfA1MLCf0iAnzqGYndy42RbFvUDutMybIXRAucZuqhxI1zuP/KZiywBA3KmgpHvp
         FK08PG0JE3xu66iMGDpnR3LP/6XXZWE4GxmBHbrmEY/jpw+eEUZNfegAZRdljTZkZU/f
         uahxoZH40yrR9RBhDai5akPNVMfgbR+tGxHiIUuF8dnvk/3LqCbUbA1yAdnT2Vahmet1
         Ba+g==
X-Forwarded-Encrypted: i=1; AL+hErF1XGWrFu0g7hlA752Bq607L4l45dKdHLHSDmr+tY2AyVuMShqynuoCAfgjWc1PFDb138vOmNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+e7u1K+PdcyMZ36eLv6z6jbyz5rdEJjJEfVZBs1Ik90ZVtQBq
	BquhN8lkPzNuSNehb37YpHtmrllwrsNsBk/ZrH3qWPB/exwt9HY0wKdE
X-Gm-Gg: AZFdTZcgRqd5ngbvsA/b0wmyUgDNNE10z2xqnunGoOsdhYXWShLT6zYUEsRAWBxyOve
	0LbTKHMaNTB4fyvEZca4VdmyjdRklSE0yRD+Dl1sn8zxNqP/SfIjmYc3r+DbX0srCLQyi427FD3
	ennpsJ3VZOtA2ChSfbfdBsr6xLmcRCq3L6n6fVJTnqPRQm5o7mzadLQ0CxlLeaxjjLgpvMoLLTP
	hI/WUf0BBV6Vf0A35x7zpYfq7DH3afe+EdoZKVNFdFBCprkLMHLCYdCR/wkdS80Sg5EMPQtGpoe
	EaaK3MPLLC2ZtQ+kDgywrkRpr8C31pL826Z4cCYOZmtZrvygCtEd4gsuG+AhjUhhRyT7IK4nUs0
	MI9efhmOr9DnW1nUw90XrNvuVWShVhMsJhywhSfLyDtRcXxWnBB+V9nAXpg7dwuTpahX9IXsfXZ
	Wu+U849NdX5J+LTEzFrPxV0948lWrhD03//PkeRaS60FJSsFjEENr+Z9vFa0fWIe/dafrdADEuj
	6fXgtzUHEtaiU6x+uRrqlqpbW2DsdGKsjKqtoIsy59CDbJqZ5ShWPk6IK59vXRD8klJn5ZtL3rb
	7vpZuJbMw2feo0BnMT9i2MN+nh+SXPJPpAxY9gskdpO5lexrbQioyBAYfoIf4pbJtR0T9NmM9nb
	Eq+8YLjg97kW3qJPvnQDfAS4OYN1d6Q==
X-Received: by 2002:a17:90b:5590:b0:3b4:ab19:ae01 with SMTP id 98e67ed59e1d1-3b8e0648d9dmr3705175a91.21.1797204539413;
        Sun, 13 Dec 2026 15:28:59 -0800 (PST)
Received: from jmaxwell-thinkpadp1gen4i.redhat.corp ([210.185.90.163])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm12234640a91.2.2026.12.13.15.28.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:28:58 -0800 (PST)
From: Jon Maxwell <jmaxwell37@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Jon Maxwell <jmaxwell37@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>,
	Dipayaan Roy <dipayanroy@linux.microsoft.com>,
	Long Li <longli@microsoft.com>,
	Aditya Garg <gargaditya@linux.microsoft.com>,
	Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v3] net: mana: Clamp the recorded RX queue in mana_select_queue()
Date: Mon, 14 Dec 2026 10:28:27 +1100
Message-ID: <20261213232829.3313276-1-jmaxwell37@gmail.com>
X-Mailer: git-send-email 2.56.1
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

mana_select_queue() falls back to the RX queue recorded in the skb when
the socket-cached TX queue is unusable:

	txq = sk_tx_queue_get(skb->sk);

	if (txq < 0 || skb->ooo_okay || txq >= ndev->real_num_tx_queues) {
		if (skb_rx_queue_recorded(skb))
			txq = skb_get_rx_queue(skb);
		else
			txq = mana_get_tx_queue(ndev, skb, txq);
	}

	return txq;

The bounds check only decides whether the socket-cached value has to be
recomputed; it does not validate the value that is returned.  The
recorded RX queue belongs to whichever device the skb was received on,
so when a packet is forwarded from an interface with more queues than
the MANA port has, an out of range index is returned and
netdev_core_pick_tx() complains:

  enPX selects TX queue 43, but real number of TX queues is 32
  enPX selects TX queue 42, but real number of TX queues is 32
  enPX selects TX queue 33, but real number of TX queues is 32

netdev_cap_txqueue() then forces every one of those packets onto TX
queue 0, so besides the log spam all affected flows collapse onto a
single queue.

This is easy to hit when traffic is forwarded out of a MANA port.
Other devices may size their queues differently and end up with more
TX queues than the MANA port has, so the index recorded on receive is
out of range by the time it reaches the MANA transmit path.

Wrap the queue into range, the same thing the generic path does in
skb_tx_hash() and that mlx5e_txq_to_ch_ix() does for mlx5e.  A single
subtraction is not enough: the recorded index can be an arbitrary
multiple of real_num_tx_queues, so use a modulo and keep it off the
fast path with an unlikely() check.  Read real_num_tx_queues once while
at it, so that all the tests agree on one value even if the queue count
is changed concurrently.

Guard the modulo by returning early whenever fewer than two TX queues
are visible, rather than only on the existing == 1 case.  A torn down
port can race the transmit path and report no queues at all, and a
modulo by zero there is a divide error rather than merely a bad queue
index.  Returning queue 0 matches what the single queue case already
does.

Clamp after the whole block rather than only in the recorded-queue arm,
because mana_get_tx_queue() is not bounded either.

Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
Cc: stable@vger.kernel.org
Signed-off-by: Jon Maxwell <jmaxwell37@gmail.com>
---
v2:
- Make comment accurate for current kernel revision
- Snapshot real_num_tx_queues into a local, so the bounds check
  and the wrap can't see different values if ethtool changes the
  queue count underneath us
- Wrap after the whole block rather than in the recorded-queue
  arm, so the mana_get_tx_queue() path is covered too

v3:
- Protect the modulo from a divide by zero when the adapter is torn
  down and num_txq is 0, by returning early on num_txq < 2
---
 drivers/net/ethernet/microsoft/mana/mana_en.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
index 95bf153c3e1a..707ce380163b 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_en.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
@@ -684,20 +684,32 @@ static int mana_get_tx_queue(struct net_device *ndev, struct sk_buff *skb,
 static u16 mana_select_queue(struct net_device *ndev, struct sk_buff *skb,
 			     struct net_device *sb_dev)
 {
+	int num_txq = READ_ONCE(ndev->real_num_tx_queues);
 	int txq;
 
-	if (ndev->real_num_tx_queues == 1)
+	/* Also catches a torn down port reporting no queues at all,
+	 * which would make the modulo below divide by zero.
+	 */
+	if (num_txq < 2)
 		return 0;
 
 	txq = sk_tx_queue_get(skb->sk);
 
-	if (txq < 0 || skb->ooo_okay || txq >= ndev->real_num_tx_queues) {
+	if (txq < 0 || skb->ooo_okay || txq >= num_txq) {
 		if (skb_rx_queue_recorded(skb))
 			txq = skb_get_rx_queue(skb);
 		else
 			txq = mana_get_tx_queue(ndev, skb, txq);
 	}
 
+	/* The queue was recorded by another device, which may
+	 * have many more queues than this port, so wrap it
+	 * into range like skb_tx_hash() does. Also take ethtool
+	 * txq changes into account.
+	 */
+	if (unlikely(txq >= num_txq))
+		txq %= num_txq;
+
 	return txq;
 }
 

base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570
-- 
2.56.1

