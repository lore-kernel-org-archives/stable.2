Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816265;
	b=1wtiDZ8VLz/OZm9s1TO2QXP9CYuwTVHL61bHxRSwYgPsMptAyFay7g5P5AamKsCjtie5
	 rTmrWS/ccv8wpGsJVqsVJLlHjBYqvCqOF2ThAuIKW1PQjoo10K50jiRY/mnUESCqdL761
	 AJAVSC2A+XvDkibNveOw52CAeJT9DT7MtRITzVM2sVQVN0Go0xwiGXA4gtSTGlm1RDhZw
	 3GkSQjSknai2tq0GitzWgXPMfdo6f+HkcS7KFBSFkoDDjs6gys8zJ9dlGdVwJfYF+PUE3
	 cGsAPYyCbrVTlGDlx3arXkXwOqRiqUbNOKOe1ICcd9QZc/H1uOHaJhHoMOWMr2LZysg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VNKbycTQbsxltkt3AZrjlBeemEdBpVMivEQcrZXtlBs=;
	b=W6wfByvfU/2+nFn8vIwLlA+hE+wW/BmRb0BY6XGDyvmcTMmlrQds0NBrA6taPjlssDG3
	 K3YhVV1Wby9WK6BgkWCHu005LzFSxIH/I/mXML+aqiq9btPC2dnrJnKcJ9nnFR9G120O8
	 BM2q85tKJyZIOOnxu4hHUE3bJl6UcDymadKNnZp+GBt0mEimNZE7lJFtq2Z3+6/0sEzhH
	 gsVf1AdFBEvMz178IaQRgp20bZa9cNG1wctKnmq4fQqh3lNcyQbx5k/7YLd5gOq2W0t1B
	 QQ3A/ol/0YZvKKYaC58jp3GIDqYs96wekOQa2OglZy8PLQ2zAuKhl7Ofev5utjO+orw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUaivajH;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD9E606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 15:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD9E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUaivajH
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1080660766b.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 07:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798816263; x=1799421063; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VNKbycTQbsxltkt3AZrjlBeemEdBpVMivEQcrZXtlBs=;
        b=rUaivajH8dv9p8U35iNwubrtuaDgvaaxgCLjPl+PePc6u8B6aw5UqIRK900/NqxkX3
         bzIVIvOSmRQZ1yLvrFtpyjVUWBTEzjIivPw1ALfRzLtXpEVRX6VJycW8nayM5QewCgzq
         6mLykwOsDWwVadRHVgyyCe4l0HqZDi8AWwlTuq9NaXcMmrlfrlywrdty9YWqUjRbKsHc
         H1pCAy+GB2XJKHvZBJSJ+EPuvS9PyH4zYwAGpxHduYIRIWs1eFh3U9GymWs0qtiwPUJB
         54uTVhWmPmU2BheR1xE2uWEiA8iVY9vtXx0ZrJFm07N7c9zaDbj3tvw8mD8nVWFYe3TY
         tOqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816263; x=1799421063;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VNKbycTQbsxltkt3AZrjlBeemEdBpVMivEQcrZXtlBs=;
        b=IrYHtflY6HTaV4SEPOKGIRaJesBEclxGrAxj+PzIHSBxvaYcnU42mPgWs0nV9ciS16
         Qe4XjhUAPCxooyFuBGMBAGOP3WkQoLpaf3Lq1vysC8rpV4xhGZSmXXYRU9JnTVhWMKBn
         jbm4VLvnTxgznaZRPr09YuzWTL/fYXrUBlK/YZOw9VQCuCJshGTLu+Gir82Sp38iFZ8g
         CeVvgoGlU1mflImT4c9qufXWkSsLLuilquMGcbyx2Hw8ij/a5t5sjZfgD19fWZQ/3ndK
         jN0OWo/SpnfaQNWBIvO+n6q9gcVerAxTmHl3xgyxQWugFlVeivdrsPu59r21MymjJkCm
         YSJw==
X-Gm-Message-State: AB4q+uG8lVKWK62Hgwhd/QmyH54TpIDYC/LYk+9rIR0bXrL52t9TsFVU
	Z46t4BU39SXvrYpRmaU1CwnEXHmw1CHNEfPSaMaoqL3rEjnj50u3jO87
X-Gm-Gg: AZFdTZcSB/pM5xJKMDQOIxU7AFwWiuunyVHst9zCsE7gRPPeqF0hJMBRxT9ti8iC9pG
	MHau0Nl1d5Ai/ijkz70SoLa1FwlDzhEWS0/sWtYvKPiiMF1RCwnHA42zoICmNWaupylVU0/VpwI
	mSmXshEVNlr/UdL422rdqnfKTMrc/6TwenuPiH0qUaxE9yRiieEJ1Jshav+I2E97oe/4Zvw1J8w
	EXqIApPR5K0TvEkqN//V1SJfbOtfcoM1tiGykjRzYlvxBKXTXvBthuRAMcvpFQ4psjnTkSy/ADH
	9KrstrXiVv+g9k4kczLnQS9trLnti5AYMJ22b6H3gn1toS69co6r9ccyFWche0uQpz4O7P4b+l1
	I4IEgo5vMDMEZwJ3LMZcM8UJmNjYuVygAJJZr1cchjdDR0rkavlVYG58zx+zA4BD6Ln4M06ph+Q
	YjiPm7qCKj1mZab30bnLL3fS0OP437FUzvpRsil9Mcu1oRhXxY+QEJ+XHCTC8k3AUynEHJwiLaR
	uOjju/LfvHYCFfUdhY/h3F6voq/7X9BGnFkAEX9tfF8YTQOL4aFMyHP779YiwGpWGKTSZrNTf/Y
	bSIfbV4SzOH8V88FTBI9oV+VgwJib4zxIWZv14A3sCyVp5ee
X-Received: by 2002:a17:907:1a8a:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c59ea81c4f5mr1907291366b.30.1798816263184;
        Fri, 01 Jan 2027 07:11:03 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a531e87e5sm553937666b.4.2027.01.01.07.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:11:02 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>
Cc: stable@vger.kernel.org,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [PATCH net v2] virtio_net: fix use-after-free between XDP xmit and tx ring reset
Date: Fri,  1 Jan 2027 18:06:29 +0300
Message-ID: <20270101151045.568829-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A tx ring resize or an AF_XDP bind frees and reallocates the vring.
sq->reset only keeps virtnet_poll_cleantx() away from it, so
virtnet_xdp_xmit() and the XDP_TX kick in virtnet_poll() can still use
the old vring.

Check sq->reset in both places. Dedicated XDP queues do not take the tx
lock, so also wait for a grace period before resetting one of them.

Found by Sashiko. Reproduced in QEMU by running "ethtool -G" in a loop
under XDP_REDIRECT load: KASAN reports use-after-free in
vring_read_split_used_idx() without this patch. With it, 250 resize
iterations complete without a report.

With dedicated XDP queues (8 queue pairs, 2 CPUs), KASAN also reports
use-after-free from virtnet_xdp_xmit() without this patch. With it, three
120 second runs with more than 370 resizes each complete without a report.
XDP_TX from an AF_XDP zero copy queue also survives 12000 resizes and does
not leak memory.

Fixes: ebcce4926365 ("virtio_net: support tx queue resize")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v2:
- Return 0 instead of an error during the reset. With an error,
  virtnet_xdp_handler() does not free the frame, which leaks a page for
  every XDP_TX on an AF_XDP zero copy queue
v1: https://lore.kernel.org/netdev/20261231104504.299749-1-omermetekaya0@gmail.com/

 drivers/net/virtio_net.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c3159..3dff743cdd 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1627,6 +1627,12 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 		__netif_tx_unlock(txq);                                 \
 }
 
+static bool virtnet_sq_in_reset(struct send_queue *sq)
+{
+	/* Pairs with smp_store_release() in virtnet_tx_resume() */
+	return smp_load_acquire(&sq->reset);
+}
+
 static int virtnet_xdp_xmit(struct net_device *dev,
 			    int n, struct xdp_frame **frames, u32 flags)
 {
@@ -1654,6 +1660,12 @@ static int virtnet_xdp_xmit(struct net_device *dev,
 		goto out;
 	}
 
+	/* Not an error, so that virtnet_xdp_handler() frees the frame */
+	if (unlikely(virtnet_sq_in_reset(sq))) {
+		ret = 0;
+		goto out;
+	}
+
 	/* Free up any pending old buffers before queueing new ones. */
 	virtnet_free_old_xmit(sq, netdev_get_tx_queue(dev, sq - vi->sq),
 			      false, &stats);
@@ -3081,7 +3093,9 @@ static int virtnet_poll(struct napi_struct *napi, int budget)
 
 	if (xdp_xmit & VIRTIO_XDP_TX) {
 		sq = virtnet_xdp_get_sq(vi);
-		if (virtqueue_kick_prepare(sq->vq) && virtqueue_notify(sq->vq)) {
+		if (!virtnet_sq_in_reset(sq) &&
+		    virtqueue_kick_prepare(sq->vq) &&
+		    virtqueue_notify(sq->vq)) {
 			u64_stats_update_begin(&sq->stats.syncp);
 			u64_stats_inc(&sq->stats.kicks);
 			u64_stats_update_end(&sq->stats.syncp);
@@ -3545,8 +3559,8 @@ static void virtnet_tx_pause(struct virtnet_info *vi, struct send_queue *sq)
 	 */
 	__netif_tx_lock_bh(txq);
 
-	/* Prevent rx poll from accessing sq. */
-	sq->reset = true;
+	/* Prevent rx poll and XDP xmit from accessing sq. */
+	WRITE_ONCE(sq->reset, true);
 
 	/* Prevent the upper layer from trying to send packets. */
 	netif_stop_subqueue(vi->dev, qindex);
@@ -3555,6 +3569,9 @@ static void virtnet_tx_pause(struct virtnet_info *vi, struct send_queue *sq)
 	u64_stats_update_end(&sq->stats.syncp);
 
 	__netif_tx_unlock_bh(txq);
+
+	if (is_xdp_raw_buffer_queue(vi, qindex))
+		synchronize_net();
 }
 
 static void virtnet_tx_resume(struct virtnet_info *vi, struct send_queue *sq)
@@ -3568,7 +3585,8 @@ static void virtnet_tx_resume(struct virtnet_info *vi, struct send_queue *sq)
 	txq = netdev_get_tx_queue(vi->dev, qindex);
 
 	__netif_tx_lock_bh(txq);
-	sq->reset = false;
+	/* Pairs with smp_load_acquire() in virtnet_sq_in_reset() */
+	smp_store_release(&sq->reset, false);
 	virtnet_tx_wake_queue(vi, sq);
 	__netif_tx_unlock_bh(txq);
 
-- 
2.43.0

