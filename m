Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797746956;
	b=jX+z6Vb/uL+hkXnCIOmxcEJQChKsCLxzdxb04bwgXawvSytDZVS/4BN+/2aCXCKva5ES
	 gLKUcMT2KwMeaYOPkFDn6azEFu6rr5T3m2lnJNGiK1vWuoMopxJC2QtY8wIOhyxtID/Hg
	 5MTBBxbqZsBurOJwnlYOsS66DW6S0CTJlrWJrYl+bxldrWFC56nUL99keGmf+qR43eDpK
	 4V2dh0x5ZpJ9OnTXx44LeFcP07BdH6SrSQMZwUBxPFAQQXUvOFiK4YjUjfYlKilsNmQOm
	 Ta8Xc0pP2atP5F2kWtke+pV8P5Tvc+nKocP5E2DbSgMXPv1QTkkRQe9RkpOvvU4/ZFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746956;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9GN9vmLt9C/b84PM1mdRmCqQBWDSSJ4mkNrapHeQFvs=;
	b=zTjAYPje/dPEWuWp3FGG0y/DQCIdL53pOOB2BurlaWyqoa0vy0HWuLahN8AiAkHVL8sU
	 HoE18mpw/qmvNpBxX+2LjrwfXdkIx/7x3RJAZ0FYDSXVDTEC+N00NjlWQTXbCcMue1Nwf
	 XU81e7LA0/JO25lls8y/lNSmDk64MLZlxRnUZsQg7/X+3QLtgpdE+LSdHeTAFUQi4g5mc
	 xURtLVqE8AYh8aDIa7UgdJ1wmH52Dn57Lef+o93SfcJ1YeOLdH9BrZofia+X9ob1UOaSd
	 y/UGaaYgesKqMLahoMsBiDhZJezz2owKXXyjfvx2G4WeubGdCd2PaZGNF+UCn2Cuwmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=quiAizHg;
	arc=none smtp.remote-ip=115.124.28.194
Received: from out28-194.mail.aliyun.com (out28-194.mail.aliyun.com [115.124.28.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D5A0606A31A;
	Sun, 20 Dec 2026 06:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D5A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=quiAizHg
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797746947; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=9GN9vmLt9C/b84PM1mdRmCqQBWDSSJ4mkNrapHeQFvs=;
	b=quiAizHgJNKrDDS5dN13OK4jGPPElXUp4j9qR3++r/Fk77dNmMZTJ+fizJN3YPpj78wMSL3oFd4zPf3REtdKF3ieCoYdnkNhjU/U272OAW44lseRrreVLlRXaRdiKwXlMorGPVQ3Hr+dHOnJS8ZS1LmcK/bcsbCRFuKQLHoMAWM=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07533383|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00236056-0.000185376-0.997454;FP=13786911797890600626|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kRz18ie_1797746945;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRz18ie_1797746945 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:09:06 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: David Dillow <dave@thedillows.org>,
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
Subject: [PATCH net] net: typhoon: validate the receive descriptors before using them
Date: Sun, 20 Dec 2026 14:09:05 +0800
Message-ID: <20261220060905.1692872-1-liuc63@xiaopeng.com>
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

typhoon_rx() trusts two fields of the descriptor the device writes:

	idx = rx->addr;
	...
	pkt_len = le16_to_cpu(rx->frameLen);

idx indexes tp->rxbuffers[], which holds RXENT_ENTRIES entries, and is
only 32 bits wide, so a descriptor with a larger value makes the driver
read the skb and DMA address of whatever follows the array and use them.
pkt_len is only bounded by being a 16-bit field, while the receive
buffers are PKT_BUF_SZ bytes, so a descriptor reporting a larger frame
makes skb_put() move the tail past the end of the buffer.

Drop descriptors that do not describe a ring entry or a buffer, in the
same way as the error descriptors handled above them.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/net/ethernet/3com/typhoon.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/3com/typhoon.c b/drivers/net/ethernet/3com/typhoon.c
index fadc86907ec2..4cbedf86f913 100644
--- a/drivers/net/ethernet/3com/typhoon.c
+++ b/drivers/net/ethernet/3com/typhoon.c
@@ -1666,6 +1666,10 @@ typhoon_rx(struct typhoon *tp, struct basic_ring *rxRing, volatile __le32 * read
 	while (rxaddr != local_ready && budget > 0) {
 		rx = (struct rx_desc *) (rxRing->ringBase + rxaddr);
 		idx = rx->addr;
+		if (idx >= RXENT_ENTRIES) {
+			typhoon_inc_rx_index(&rxaddr, 1);
+			continue;
+		}
 		rxb = &tp->rxbuffers[idx];
 		skb = rxb->skb;
 		dma_addr = rxb->dma_addr;
@@ -1678,6 +1682,10 @@ typhoon_rx(struct typhoon *tp, struct basic_ring *rxRing, volatile __le32 * read
 		}
 
 		pkt_len = le16_to_cpu(rx->frameLen);
+		if (pkt_len > PKT_BUF_SZ) {
+			typhoon_recycle_rx_skb(tp, idx);
+			continue;
+		}
 
 		if (pkt_len < rx_copybreak &&
 		   (new_skb = netdev_alloc_skb(tp->dev, pkt_len + 2)) != NULL) {
-- 
2.50.1

