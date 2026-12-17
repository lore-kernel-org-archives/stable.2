Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492092;
	b=wbns5CfUZPhLeTGbZAMKb3mUbTNIisIgIk+1/QqulEqk8YJipTO6MQITe3CTCWKcGIM7
	 X1frvwJcndxKNWZfxavNRJYiFZj7Pl0oCdWRLsXZbvRh1mVIPb074L4SIMvOWdz4cJLdk
	 gNSTiTrP4vFp8/ZYludmtI+p/oDjdaF9pK53WsmfyD3YEzHmXqLmasFg/CmycvO5QodQ/
	 0MtX+KR5Vc9xaJyDJxxVEkG5Fys1pT2Aotp3EXXFh+plF9fZeiZ96zCXOL6y0acBsag4Y
	 0peymQVP9TqFtmx7LtGiKMsZWc99/zbjI+aYOUpR3upAvLdlaasFu8HM/XGDMjCqidg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492092;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=83i7gbEiTfol5b+VjMZb75U5WKqVJXL8/LHax9pMbpY=;
	b=y2fmJrU0vlPwa3eZstt4CDEjbNPb3pIiddpHz76rhWvG4Ry2td5k64VtS9UiQTmJULxv
	 BNhtZF1ZfWyvdS6LbZCL3dnVKniW4bpnfGGTFPiXrL7aSyWqvY2heqjgRoL/WrjhqdjtB
	 PgrRldsAByw6yN/MYv6RSIn9zvhrKFg/8yvvV0BASggjT1ryOAnYIV454T0uK68ubEpC6
	 rUkMKtepucKxjz+BbVOvfgmedwggjyOtPi2NYOZ1Y2pDNwhi7OzMxg1+QDGNmzoQKzKIy
	 9RL9hR/ALYMv6RO5RDtncF46eZoR4K2cjUQ7UatGTP2NRT9WInjhtmtCRjIJzgd/ICg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=WCo+2x4U;
	arc=none smtp.remote-ip=115.124.28.53
Received: from out28-53.mail.aliyun.com (out28-53.mail.aliyun.com [115.124.28.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE07606A68B;
	Thu, 17 Dec 2026 07:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE07606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=WCo+2x4U
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797492081; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=83i7gbEiTfol5b+VjMZb75U5WKqVJXL8/LHax9pMbpY=;
	b=WCo+2x4U815tOiTFKjcg12R+EpLrWxzBytorzbj3LTaQNXUjzrUi3DLE1xhcmE8ZND1Zwj35a28hcWhsefIBr9rGyx4BkNGKKJwougA3LdnZnf5zBDQ5sci86tIZ2LE3ULQ8dpg/L8t0KsgFJAhEbOXXhRBmL0R/Ju9g9mn0tig=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0743626|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0247369-0.000682679-0.97458;FP=13647864094753563827|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.kPzvdrc_1797492079;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kPzvdrc_1797492079 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 15:21:20 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Arthur Kiyanovski <akiyano@amazon.com>,
	David Arinzon <darinzon@amazon.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: ena: reject RX buffer lengths that do not fit the RX buffer
Date: Thu, 17 Dec 2026 15:21:19 +0800
Message-ID: <20261217072119.2322363-1-guozh23@xiaopeng.com>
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

ena_com_rx_pkt() stores the length reported by the device in each RX
completion descriptor into ena_bufs[i].len without any range check; only
the request ID is validated against the queue depth. ena_rx_skb() then
uses that length as the amount of valid data in the buffer it refers to:

 - the copybreak path copies len bytes with skb_copy_to_linear_data();
 - the build_skb path derives the skb buffer size from it and fills the
   linear part with skb_put() and further fragments with skb_add_rx_frag().

Each RX buffer is only ENA_PAGE_SIZE - headroom - tailroom bytes long, so
a larger length makes the driver read and write past the end of the RX
page.

Validate the length reported for every fragment against the size of the
buffer it refers to before any of the fragments is consumed, and reset
the device if a descriptor is inconsistent.

A userspace copy of ena_rx_skb(), given a completion descriptor that
reports 4000 bytes for a 3648-byte RX buffer (4096-byte page, 128 bytes of
headroom and 320 bytes of tailroom), builds the skb with a 4480-byte frag
size over the page and is reported by AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  WRITE of size 292
  64 bytes to the right of 4096-byte region

Fixes: 1738cd3ed342 ("net: ena: Add a driver for Amazon Elastic Network Adapters (ENA)")
Cc: stable@vger.kernel.org
Reviewed-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/net/ethernet/amazon/ena/ena_ethtool.c |  1 +
 drivers/net/ethernet/amazon/ena/ena_netdev.c  | 18 ++++++++++++++++++
 drivers/net/ethernet/amazon/ena/ena_netdev.h  |  1 +
 3 files changed, 20 insertions(+)

diff --git a/drivers/net/ethernet/amazon/ena/ena_ethtool.c b/drivers/net/ethernet/amazon/ena/ena_ethtool.c
index 2455d6dddc26..d64818688b79 100644
--- a/drivers/net/ethernet/amazon/ena/ena_ethtool.c
+++ b/drivers/net/ethernet/amazon/ena/ena_ethtool.c
@@ -128,6 +128,7 @@ static const struct ena_stats ena_stats_rx_strings[] = {
 	ENA_STAT_RX_ENTRY(dma_mapping_err),
 	ENA_STAT_RX_ENTRY(bad_desc_num),
 	ENA_STAT_RX_ENTRY(bad_req_id),
+	ENA_STAT_RX_ENTRY(bad_length),
 	ENA_STAT_RX_ENTRY(empty_rx_ring),
 	ENA_STAT_RX_ENTRY(csum_unchecked),
 	ENA_STAT_RX_ENTRY(xdp_aborted),
diff --git a/drivers/net/ethernet/amazon/ena/ena_netdev.c b/drivers/net/ethernet/amazon/ena/ena_netdev.c
index 7eb6456ed0d5..d5be6ab496e7 100644
--- a/drivers/net/ethernet/amazon/ena/ena_netdev.c
+++ b/drivers/net/ethernet/amazon/ena/ena_netdev.c
@@ -962,6 +962,24 @@ static struct sk_buff *ena_rx_skb(struct ena_ring *rx_ring,
 	void *buf_addr;
 	int buf_offset;
 	u16 buf_len;
+	u32 i;
+
+	for (i = 0; i < descs; i++) {
+		rx_info = &rx_ring->rx_buffer_info[ena_bufs[i].req_id];
+
+		if (likely(ena_bufs[i].len <= rx_info->ena_buf.len))
+			continue;
+
+		adapter = rx_ring->adapter;
+		netif_err(adapter, rx_err, rx_ring->netdev,
+			  "Invalid RX buffer length %u > %u. qid %u req_id %u\n",
+			  ena_bufs[i].len, rx_info->ena_buf.len,
+			  rx_ring->qid, ena_bufs[i].req_id);
+		ena_increase_stat(&rx_ring->rx_stats.bad_length, 1,
+				  &rx_ring->syncp);
+		ena_reset_device(adapter, ENA_REGS_RESET_RX_DESCRIPTOR_MALFORMED);
+		return NULL;
+	}
 
 	len = ena_bufs[buf].len;
 	req_id = ena_bufs[buf].req_id;
diff --git a/drivers/net/ethernet/amazon/ena/ena_netdev.h b/drivers/net/ethernet/amazon/ena/ena_netdev.h
index 006f9a3acea6..36375dfc245a 100644
--- a/drivers/net/ethernet/amazon/ena/ena_netdev.h
+++ b/drivers/net/ethernet/amazon/ena/ena_netdev.h
@@ -208,6 +208,7 @@ struct ena_stats_rx {
 	u64 dma_mapping_err;
 	u64 bad_desc_num;
 	u64 bad_req_id;
+	u64 bad_length;
 	u64 empty_rx_ring;
 	u64 csum_unchecked;
 	u64 xdp_aborted;
-- 
2.50.1

