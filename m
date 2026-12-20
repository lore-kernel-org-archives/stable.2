Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797746962;
	b=mdlK78HDD4P1Dyj8Ve623BFk6PsUyzPttZmzBRCpbA/0VUXEehbtRuysHRCJ4sXaKdwV
	 /XxAipl+NIM98PDUf5ERTev+w5VONEfPY3hxoBgc9JeFz4UkrTIcdRhgr/ykv/iKJkvFq
	 ABjNe1WzV7rmeJP3Iv/EiJbgpYm0uUzUFvlNTZ5ez2qXjBg56KAqQTwuAudtNO/Kr9s9U
	 kD6L7afqxAyucn19ai3fsvgt379Rs1MEECKvWe54WFmQzSTqPY3jjPYcFedvCac96WMn3
	 yh2O/ILKGdEM7DRVVxLTiQ2C7BTuZ65ly9SzZsJ4En3BBjDxNJdSo0P9ph1ED/2Uudw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746962;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AH8gCCL2QvUqzUDOYKQBLxWZ7azFEkGJs7YGgxIAeYM=;
	b=sYXjfX0EPI1Th7LXnU80LUHuusTlF3VwpRmP5M/41iLEWmCyLq4nVAfDm21PvMpksdK5
	 3W+rIYvZpagCacaniWob0FiEiI5gw5JTMIHSY+mp2hs5Agc+7g8oyLbUGXl+zM2wvFCX8
	 rXrhAKsmfP4KaM17gazd1InO7fbAMQfVwxUrHidxCuW7QFSAUkvTpHylTCc5vIxVGIDWQ
	 xOkTotYH28696CTl4d8RIz2YK9FyXayotfRjPFsXwnSYhZK0TNGBO+4L7iz23KV/zD+Ad
	 hPW154bFEdU631kpGSw0ZVSk9Yyghwar+G6eF07d9uukMmj7Pu60m1WUA3mcQ3bgPPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=VjRaIZZJ;
	arc=none smtp.remote-ip=115.124.28.218
Received: from out28-218.mail.aliyun.com (out28-218.mail.aliyun.com [115.124.28.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD65606A332;
	Sun, 20 Dec 2026 06:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD65606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=VjRaIZZJ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797746958; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=AH8gCCL2QvUqzUDOYKQBLxWZ7azFEkGJs7YGgxIAeYM=;
	b=VjRaIZZJw0N9ihtH4BwJ321GVA1d757hfw43hB2t+UJagmmDSYV74QBWMnLiuowy7TCipV7eC5qAZGTWkhCFzLJkvfmA6qRlD2WgFebO/ALi576iAcOEHGurZy1+Hud6bdnzYiIYOUuVXD7sPYtOddMvXgmc459fjlj0bEv/eec=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08092026|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0102345-0.00283732-0.986928;FP=10114475682617101889|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kS1-9hB_1797746957;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kS1-9hB_1797746957 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:09:18 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Ion Badulescu <ionut@badula.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: starfire: reject receive descriptors with an out of range entry
Date: Sun, 20 Dec 2026 14:09:17 +0800
Message-ID: <20261220060917.1694293-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

__netdev_rx() takes the buffer index from the completion descriptor the
device wrote:

	entry = (desc_status >> 16) & 0x7ff;

which spans 2048 values, while rx_info[] has only RX_RING_SIZE (256)
entries.  The index is then used to read rx_info[entry].skb and
.mapping, so a descriptor with the upper bits set makes the driver
dereference whatever follows the array as an skb and hand it to the
network stack.

Drop the descriptors whose index does not describe a ring entry, in the
same way as the other error cases in this loop.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/net/ethernet/adaptec/starfire.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/adaptec/starfire.c b/drivers/net/ethernet/adaptec/starfire.c
index f1109d90e1fc..4145c80e697e 100644
--- a/drivers/net/ethernet/adaptec/starfire.c
+++ b/drivers/net/ethernet/adaptec/starfire.c
@@ -1450,6 +1450,10 @@ static int __netdev_rx(struct net_device *dev, int *quota)
 
 		pkt_len = desc_status;	/* Implicitly Truncate */
 		entry = (desc_status >> 16) & 0x7ff;
+		if (entry >= RX_RING_SIZE) {
+			dev->stats.rx_errors++;
+			goto next_rx;
+		}
 
 		if (debug > 4)
 			printk(KERN_DEBUG "  netdev_rx() normal Rx pkt length %d, quota %d.\n", pkt_len, *quota);
-- 
2.50.1

