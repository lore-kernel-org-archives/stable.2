Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060851;
	b=dW8AJUD3gr08Hj+O2AhNzwiOPXHSpL1cuYUpdMnMWKRJMKHO7Wj7GpJaj8J2Gv2mdRhT
	 GxWjLMS846jZGBnsl2p+FlxCku/23AH6EGb/uNQHGGB09nD/cXZ5lgMw7cV2pgwUYK81K
	 qJLcUxaTe0xKNzsMo03NCJ192Te+/VauTdtJBC+B4Am4jcp5h4u5wGxhnMQqQU6KNM/Pa
	 lWqQQTaZybrqRgmM5g+gbeHeu3rAB5lvK9MGBS/sppPQTZnGKQORAFS8XHLOfsYvCXsWo
	 /LJzGuroA5pp8NWcq9A2nIALhJ3QH+8+eTpJI9Fjz7U8rd9HG+D01ky3wRyUSl3gf3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060851;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=sjHJRj97C7AZ+LbTquBoUqDaH8Y4zQZbzLHTvxW7wjk=;
	b=qsYilSn1oZsEGkftsaZsX6EXhVcECLo12P93e6BlmB53GCeScYdPF2G9vqTVSITCGqXi
	 c4z3/px5sHdvK4hyO2HkCDYuT9Y6zgWQMeSFKWeLFtBzExcWlkUNRd7J9iOFd9Ygq0M8i
	 ztMbufbJVWjWg4YdwWeINAEef0+N+etlLx1ZWPuBrrFiJ7WxpmR7f409y6aVx5dss+GyO
	 9xaBvx8pAu5FN+PAXw6Eg7zM1Bx5Qt9SLVhQx2yOvKOY60SI6DZp6/JnTAViKrbUaN/Ku
	 d4mvV5t5eG/1B/Cg1aMz9J4j/d6T3c8aewyMowmK1Qp6UlYCPmG32VuFtND02Nh1OQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bbtig+FS;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05530606A31A;
	Sat, 12 Dec 2026 07:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05530606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bbtig+FS
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac37bb9;
	Sat, 12 Dec 2026 15:34:05 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: linux-wireless@vger.kernel.org
Cc: Kees Cook <kees@kernel.org>,
	Solomon Peachy <pizza@shaftnet.org>,
	"John W. Linville" <linville@tuxdriver.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: cw1200: allocate debug counters before starting BH
Date: Sat, 12 Dec 2026 15:34:03 +0800
Message-ID: <20261212073404.3131033-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2692c60ff03a1kunm3cf2550d10b8b4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDS0JOVksfGEhCS00dS0JISFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=bbtig+FSpv2nAmkaEjU/fohbcHr7Qi5xKjh2BPblkKOWLG5JuLZQc8hJ2AqkE20Medqp8J5v7OjL6TOsHHpFowZwniAqTguZyAQrEKuXtkIQXlLmw3FI8XQgiI5mcmXtvddi5TWZSF1ns/QEGuXSS/XslZNJvnpnXVOTlzridCM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=sjHJRj97C7AZ+LbTquBoUqDaH8Y4zQZbzLHTvxW7wjk=;
	h=date:mime-version:subject:message-id:from;

cw1200_core_probe() starts the BH workqueue at main.c:556, and
priv->debug is only allocated much later, in cw1200_debug_init() at
:443; cw1200_core_probe() calls cw1200_register_common() at :581.
The BH thread runs for that whole span and consumes WSM messages:
wsm_handle_rx() hands WSM_MULTI_TX_CONFIRM to wsm_multi_tx_confirm(),
which calls cw1200_debug_txed_multi() without any check (wsm.c:393,
then debug.h:46).  Unlike the TX and RX data paths, that function has
no priv->mode test.  priv comes from ieee80211_alloc_hw() and is
zeroed, so priv->debug is NULL and the counter increment writes to
offset 0x18, the offset of tx_multi.

The window stays open while a WSM command is in flight: the BH RX path
releases one TX buffer for a confirm (bh.c:319-321), and WARNs and drops
the message when none is accounted for, so a confirm only reaches
wsm_multi_tx_confirm() while the probe-time MIB writes at :576 and :579
still hold a buffer.

From an unmodified cw1200_core on a KASAN kernel:

  BUG: KASAN: null-ptr-deref in wsm_handle_rx+0x72c/0x1400 [cw1200_core]
  Read of size 4 at addr 0000000000000018 by task kworker/0:1H/59
  Workqueue: cw1200_bh cw1200_bh_work [cw1200_core]
  Call Trace:
    <TASK>
    wsm_handle_rx+0x72c/0x1400 [cw1200_core]
    cw1200_bh_rx_helper+0x24c/0x330 [cw1200_core]
    cw1200_bh.isra.0+0x101a/0x1160 [cw1200_core]
    process_one_work+0x59e/0xd00
    worker_thread+0x30f/0x5b0
    kthread+0x1dc/0x220
    ret_from_fork+0x3ca/0x530
    </TASK>

Without KASAN the same write faults at NULL + 0x18 and oopses the BH
worker.

Allocate the counters in cw1200_init_common(), before
cw1200_register_bh(), so they exist before any callback can run, and
release them from cw1200_free_common(). cw1200_debug_init() now only
creates the debugfs files, and its allocation failure, whose return
value the caller ignored, goes away with the allocation.  The
failure path releases wsm_cmd_buf and the other resources already
initialized.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/wireless/st/cw1200/debug.c |  7 +++----
 drivers/net/wireless/st/cw1200/main.c  | 14 ++++++++++++++
 2 files changed, 17 insertions(+), 4 deletions(-)

Tested on a v7.3 kernel with KASAN and lockdep, cw1200_core built out of
tree from unmodified v7.3 sources and probed through a stub hwbus module
(the driver itself is not modified).  The stub fabricates a cut-1.0 part
(CONFIG register, DPLL readback, AHB CUT-ID) and a firmware download area,
and it deliberately never answers the two probe MIB commands at main.c:576
and :579, so the probe thread sits in the command wait until
WSM_CMD_TIMEOUT (2 s); the WSM_MULTI_TX_CONFIRM frame (0x041E, count 1) is
injected 20 ms after the frame leaves the host and the stub pokes the IRQ
line: 3/3 runs reported the KASAN null-ptr-deref above in wsm_handle_rx.
With this patch applied to the same sources and the same stub: 0/1
reports, the stub's read-side marker shows the confirm was consumed, and
probe returned 0.  Both builds are warning-free with W=0 and W=1;
checkpatch --strict is clean apart from the missing Signed-off-by.  The
patch applies cleanly against master b3b75d4f18c4.

A reproducer is available privately on request.

diff --git a/drivers/net/wireless/st/cw1200/debug.c b/drivers/net/wireless/st/cw1200/debug.c
index 7dad6d3ba239..cdeb3dd16725 100644
--- a/drivers/net/wireless/st/cw1200/debug.c
+++ b/drivers/net/wireless/st/cw1200/debug.c
@@ -359,11 +359,10 @@ static const struct file_operations fops_wsm_dumps = {
 
 int cw1200_debug_init(struct cw1200_common *priv)
 {
-	int ret = -ENOMEM;
-	struct cw1200_debug_priv *d = kzalloc_obj(struct cw1200_debug_priv);
-	priv->debug = d;
+	struct cw1200_debug_priv *d = priv->debug;
+
 	if (!d)
-		return ret;
+		return -ENOMEM;
 
 	d->debugfs_phy = debugfs_create_dir("cw1200",
 					    priv->hw->wiphy->debugfsdir);
diff --git a/drivers/net/wireless/st/cw1200/main.c b/drivers/net/wireless/st/cw1200/main.c
index 5d569eeb353f..c058e89a2db6 100644
--- a/drivers/net/wireless/st/cw1200/main.c
+++ b/drivers/net/wireless/st/cw1200/main.c
@@ -413,6 +413,17 @@ static struct ieee80211_hw *cw1200_init_common(const u8 *macaddr,
 	priv->wsm_cmd.done = 1;
 	tx_policy_init(priv);
 
+	priv->debug = kzalloc_obj(struct cw1200_debug_priv);
+	if (!priv->debug) {
+		wsm_buf_deinit(&priv->wsm_cmd_buf);
+		destroy_workqueue(priv->workqueue);
+		for (i = 0; i < 4; ++i)
+			cw1200_queue_deinit(&priv->tx_queue[i]);
+		cw1200_queue_stats_deinit(&priv->tx_queue_stats);
+		ieee80211_free_hw(hw);
+		return NULL;
+	}
+
 	return hw;
 }
 
@@ -448,6 +459,9 @@ static int cw1200_register_common(struct ieee80211_hw *dev)
 
 static void cw1200_free_common(struct ieee80211_hw *dev)
 {
+	struct cw1200_common *priv = dev->priv;
+
+	cw1200_debug_release(priv);
 	ieee80211_free_hw(dev);
 }
 
-- 
2.43.0

