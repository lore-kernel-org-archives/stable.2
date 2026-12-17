Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492089;
	b=ooJHYvav1V5gFbbeKvWFWUqeZNEYTYgnk0//4bTkhlqJ2/xrpLPQMC0CIH8zJkT+d73x
	 A9fE5fMGy+Rwzw4tONeoeQGiF/sbGPznaUtuxf8EQw55787wMhmoU0kYs3QgrEBpxEefd
	 odVvBWqUHYut078bEmAOtI4LPFvcEmmNRXAnM8ozXG3TAKsf1XJDExxmL0fpC1iqPfw/2
	 q0lGTN0bzVD+Qq5Uh/bCxEgApr1UAYjkcN6eiH+Ryad/+qtAMaE7SpDGBlwUqxleecfV3
	 wTs1OZXw2PfWDe2XhoniiIYEuYlEXsOxA68vJAOOxOlpK7ZBnFqvXQQJaRbja694uig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492089;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ctW76ZiZwRCiMI6Ro1yGXidSWSLNaj9NoQAs4ahX+6A=;
	b=AGvWny/pz+aoScWx1pypX0mUyUk7XFNzFm1Lzw9zgACmliC2DcNmCEzlPjHSlTEY4P09
	 pEGY4Ic5FFj5Ar+IUVEySzjT380HXxEzJ3dgtRKEXHM2mcoTzUqNWKL/hZTV7RVMiFwAP
	 rauEhzggq5yCA0t+5OSo5CSdMUZAGLlFXGgnYhzYToQW1LJFjJMbbDKhBqdfHp7FZ+bWG
	 BWIkFVti4VmWIItGHYhjZV409Zk/vqc2DIdtoKcIKFHb6sqjX5ge9SK43FM2+98LTrn/g
	 VU1dFR65LaBFO4dzaqdBYWQg4CeUFc1k8lIT1R1q1UYyQZ3sn/ti5JV7HbDLFQPQIug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="JYaBi9/Q";
	arc=none smtp.remote-ip=115.124.28.171
Received: from out28-171.mail.aliyun.com (out28-171.mail.aliyun.com [115.124.28.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910D9606A32E;
	Thu, 17 Dec 2026 07:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910D9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=JYaBi9/Q
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797492082; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ctW76ZiZwRCiMI6Ro1yGXidSWSLNaj9NoQAs4ahX+6A=;
	b=JYaBi9/Qiz0r3Q4pYAKPVUBzt3wv6B09GbKXI0sSpcR41GZK/LCtvHAWC03KWylax+U6G76fcAMkt1L727pkAXHzvN9Naqg6wWIgesqfB1sEFD0hvJxRuoWceyIs/YIswXZX5RFIREHUch7ETlPx0HdJF7Rd8/RxbGKld3ckqns=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.100292|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.00143748-0.000122504-0.99844;FP=10328147846840856432|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kPvVwDH_1797492081;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kPvVwDH_1797492081 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 15:21:22 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Iyappan Subramanian <iyappan@os.amperecomputing.com>,
	Keyur Chudgar <keyur@os.amperecomputing.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: xgene-v2: drop RX descriptors whose length exceeds the buffer
Date: Thu, 17 Dec 2026 15:21:21 +0800
Message-ID: <20261217072121.2322695-1-guozh23@xiaopeng.com>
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

xge_rx_poll() reads the frame length from the PKT_SIZE field of the
receive descriptor and hands it straight to skb_put(). PKT_SIZE is a
12-bit field, so the hardware can report up to 4095 bytes, while the
receive skb is allocated with netdev_alloc_skb() for XGENE_ENET_STD_MTU
(1536) bytes and the DMA mapping is set up for the same length. A frame
longer than that makes skb_put() extend the skb past the end of its
linear data and corrupt neighbouring heap objects -- and it is already
beyond the buffer the device was told it may write into.

Reject descriptors whose length exceeds XGENE_ENET_STD_MTU before the
skb is touched, and let the existing error path drop the frame and
refill the ring.

A userspace copy of xge_rx_poll(), given a receive descriptor with
PKT_SIZE 2000, calls skb_put() with 2000 bytes on an skb whose end is
1728 (netdev_alloc_skb() for 1536 bytes) and ends in skb_over_panic:

  skb_over_panic: skb_put len:2000 tail:2000 end:1728

Fixes: b105bcdaaa0e ("drivers: net: xgene-v2: Add transmit and receive")
Cc: stable@vger.kernel.org
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/net/ethernet/apm/xgene-v2/main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/apm/xgene-v2/main.c b/drivers/net/ethernet/apm/xgene-v2/main.c
index b51f320149e5..491b928e1457 100644
--- a/drivers/net/ethernet/apm/xgene-v2/main.c
+++ b/drivers/net/ethernet/apm/xgene-v2/main.c
@@ -323,6 +323,12 @@ static int xge_rx_poll(struct net_device *ndev, unsigned int budget)
 			goto out;
 		}
 
+		if (unlikely(len > XGENE_ENET_STD_MTU)) {
+			pdata->stats.rx_errors++;
+			dev_kfree_skb_any(skb);
+			goto out;
+		}
+
 		skb_put(skb, len);
 		skb->protocol = eth_type_trans(skb, ndev);
 
-- 
2.50.1

