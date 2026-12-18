Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560654;
	b=eior5vXQd65Lk5VYB/yK3KMpYi93VzCGWl3G1GL0ooetJOa1piC7BKV53VSiujCaSJ6O
	 Ygs5bGClOIXnUZGWqPCmXJ+VsTTPnZe4BBapB4pQ3Hqixs846AFl7L/i7+xLVTxKM6pHO
	 YAQ8I7REWK5BeUI5wT4N5t5V0Ls1CWdQ2785HFNEuBSzy640Pf/n5fFytupQVE0qgIIPD
	 1HHP7T0topw38BRchXuxUOIc0uNPLP6OiJjrJJg+bB6xaD5tnxiYGSyHRzbwo5uqB7spF
	 GSPwwGZmxFB/zKsrOQEwU82g+cjZkWEbSjNh8DDwLsZGqyRMfr9mjvWX7oJszcgGFKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560654;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ypWF7e3ATCsO8kSRbmYtaJ+b5eSWJbOtsV2HlGoMaCk=;
	b=GlT7LC+QfP/IhRuO32sUUQ0mdMUzcC5X6iCAu+H6JuIXFj2Kl2cE2v8hkDgQFTiAqQv3
	 +R85Rih0gFmgnwPP778gWPeOaUw0yUymAAN45fQggU+E9AwY4rymSwj8J4Asfi9uj7+a7
	 pNtMSkQVocOZCj4dH1AUnRyPeG/SMOMOAQmGNJF+RuZxW8NakbC5s4PO70npgMKSM4fyC
	 4TxBIF/95UQE2e6nYyTrdbW+t9rWWvA8y/UCfurD9V+gFxs77JTZ0oW954lHcvobAKup9
	 umKdHpluYdQuw2AfUT70HpdB904j/RRNyXKVbUXdyoNUVHveVeVvASwGn/wY98zSprw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=CftHXHsJ;
	arc=none smtp.remote-ip=115.124.28.122
Received: from out28-122.mail.aliyun.com (out28-122.mail.aliyun.com [115.124.28.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A2F606A6A6;
	Fri, 18 Dec 2026 02:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A2F606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=CftHXHsJ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797560645; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ypWF7e3ATCsO8kSRbmYtaJ+b5eSWJbOtsV2HlGoMaCk=;
	b=CftHXHsJpCt0CEsfmkhbgv34S55SNbpHRbiNnRd1AjETc566f5N/HugkAQ1RlZS6bbBra+j1sEa6HAFA0a3OWfnGQ9boNYIQ8n9/asJQBRtwqR+8lpqrdwu8nlB+nWgDI5U4Qt5QU4LZ7YASYJ3cJfwrusUA+VWwFbpdoXOyqQc=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1095912|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00213071-0.000846236-0.997023;FP=1907242273467428089|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kQaDYUP_1797560643;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kQaDYUP_1797560643 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 10:24:04 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Andreas Larsson <andreas@gaisler.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: greth: keep the TX rollback inside the descriptor ring
Date: Fri, 18 Dec 2026 10:24:03 +0800
Message-ID: <20261218022403.136060-1-guozh23@xiaopeng.com>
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

When a fragment cannot be mapped for DMA, greth_start_xmit_gbit() has to
unmap what it mapped so far.  It walks from tx_next towards curr_tx, the
descriptor it stopped at, but adds the loop counter to the ring index
instead of masking it:

        for (i = 0; greth->tx_next + i != curr_tx; i++) {
                bdp = greth->tx_bd_base + greth->tx_next + i;

tx_next and curr_tx are indices into a 128 entry ring, so a transmit
whose fragments wrap around the end has curr_tx numerically below
tx_next.  The sum then runs past the end of the descriptor array without
ever being equal to curr_tx: dma_unmap_single() gets addresses read from
beyond the array, and greth_write_bd() clears status words there.

Walk the ring with NEXT_TX(), like the rest of the driver, so that the
rollback stops at curr_tx and stays inside the array.

A userspace copy of the rollback loop, given tx_next = 120 and curr_tx = 5,
walks past the 128 entry descriptor array and is reported by
AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 4
  4 bytes to the right of 1024-byte region

Fixes: d4c41139df6e ("net: Add Aeroflex Gaisler 10/100/1G Ethernet MAC driver")
Cc: stable@vger.kernel.org
Reviewed-by: Weibin Liu <liuwb@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/net/ethernet/aeroflex/greth.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/aeroflex/greth.c b/drivers/net/ethernet/aeroflex/greth.c
index a593adc16c78..550c32f28c19 100644
--- a/drivers/net/ethernet/aeroflex/greth.c
+++ b/drivers/net/ethernet/aeroflex/greth.c
@@ -564,8 +564,8 @@ greth_start_xmit_gbit(struct sk_buff *skb, struct net_device *dev)
 
 frag_map_error:
 	/* Unmap SKB mappings that succeeded and disable descriptor */
-	for (i = 0; greth->tx_next + i != curr_tx; i++) {
-		bdp = greth->tx_bd_base + greth->tx_next + i;
+	for (i = greth->tx_next; i != curr_tx; i = NEXT_TX(i)) {
+		bdp = greth->tx_bd_base + i;
 		dma_unmap_single(greth->dev,
 				 greth_read_bd(&bdp->addr),
 				 greth_read_bd(&bdp->stat) & GRETH_BD_LEN,
-- 
2.50.1

