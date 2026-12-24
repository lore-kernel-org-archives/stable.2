Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101515;
	b=M/ZmfCbzI2631M78YZolTxS1gDf/O8akdtvmuaiHZPn5S1FbZ2uH+qdPwqPqTea/r9n4
	 +PqeSxrmljyNkwit0ocjmFq+MMKPdd9WU0xyHme5q6afE3G2u/IBwUHge+8QMhDRFAj0s
	 VixYYDY8mqSa23LRkUc4bb6PikSaUB3M4NehKNQ8hUkr6CbciWey1PWDNdli/5brXsLn5
	 5J7Th/zfV9ycC/8My2Txe6tR2vLqCRivA9tGiyRUIRKP8U1qOO43LZDgs4wkhQYwm9iXO
	 XhMbmbSx6zTja66OeKqjGkVmuUvFEoOjyIZZzY6ju6avaoptC2bzPeyMvkCZMyohYtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101515;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=waafCKhHKLvqmYSIDxXjLD4+JgQe80xE6scNtSwrCvo=;
	b=MQ21L6HOhGa2JymBNOolJ7B3To0toFeQj18Jbqo1lN8T+aWfEomlXfHgCMu5dhQNfTeo
	 bbCZwkhnOr4CSR0Ks7SmmktrSm8MUIljmAwYhZ87aywm+9FWxgqpS3picNl9HOd92W3Fd
	 kQf0HUwiGxrhdiJqtzACB0ZxhgZdBLYAx4M7nwgM9AswcMRph3AFlugQhoPQ0MOutoxbk
	 Eb2CusrqU/wPMzIExoa3tRJvxzez5Lqa5MduTn6GwggUtHAU/cf4xqtV40i0Wz2pg00as
	 DUVYWBfMQT7IZEGOeN4KeFMoIaaZOdrZmtdSYnFKtKgAbw7O8svZTyWeonRW4YRaBIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=lfVGT40S;
	arc=none smtp.remote-ip=115.124.28.3
Received: from out28-3.mail.aliyun.com (out28-3.mail.aliyun.com [115.124.28.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23ADC606A31A;
	Thu, 24 Dec 2026 08:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23ADC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=lfVGT40S
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798101505; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=waafCKhHKLvqmYSIDxXjLD4+JgQe80xE6scNtSwrCvo=;
	b=lfVGT40SM5yISR9eAc1HWblSAX0cMa/ubzkUi7AYoHLfIFet+1+LWreAKLpur58ypX8UAN6SNRybujIGqNmJsk1RU0uxDYZ3xQgPBeCIukAK8xncHxFs6qGb/JXGQhdqr2mBPEJxBVef2MudlCwnPYBHtwQ6pypBO6SfNhn8gjs=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.3545168|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00655629-0.000871161-0.992573;FP=15633644917961027446|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kV8uTVa_1798101503;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kV8uTVa_1798101503 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 16:38:24 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Lino Sanfilippo <LinoSanfilippo@gmx.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v3] net: slicoss: reject transmit completions that name an invalid buffer
Date: Thu, 24 Dec 2026 16:38:23 +0800
Message-ID: <20261224083823.2951452-1-guozh23@xiaopeng.com>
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

slic_next_compl_idx() derives the transmit buffer index from the status
descriptor the device writes:

        idx = (le32_to_cpu(stat->hnd) & 0xffff) - 1;

The value is only compared against SLIC_INVALID_STAT_DESC_IDX, so only a
low field of zero is rejected.  Every other result up to 65534 is returned
as an index into txq->txbuffs[], which holds SLIC_NUM_TX_DESCS entries, and
slic_xmit_complete() then unmaps the DMA address stored there and frees the
skb pointer stored there.

The handles are written by the driver in slic_init_tx_queue() as i + 1 for
i in 0 .. SLIC_NUM_TX_DESCS - 1, so a device that behaves correctly only
echoes a value that maps into the ring.  An index that does not name a ring
entry can only come from faulty or malicious hardware.

Return SLIC_SKIP_STAT_DESC_IDX for such an index and have
slic_xmit_complete() warn about it and continue draining the status ring,
in the same way as it already does for a completion that has no skb.  A
low field of zero, whose computed index is 0xffffffff, now takes this path
too instead of ending the loop.

The out of range index is produced by a userspace copy of
slic_xmit_complete(), not by real hardware.  Given a status descriptor
with hnd = 0x101, that copy indexes txbuffs[256] and is reported by
AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 8
  0 bytes to the right of 10240-byte region

Fixes: 60c140df15db ("net: ethernet: slicoss: add slicoss gigabit ethernet driver")
Cc: stable@vger.kernel.org
Reviewed-by: Weibin Liu <liuwb@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
v3: Limit the whole completion loop to SLIC_MAX_TX_COMPLETIONS iterations
    instead of counting only the completed frames, so the skip path added
    here and the pre-existing no-skb path cannot keep slic_xmit_complete()
    running (Sashiko).

v2: Report an out of range completion index as SLIC_SKIP_STAT_DESC_IDX and in
    slic_xmit_complete() warn about it and keep draining the ring, instead of
    returning SLIC_INVALID_STAT_DESC_IDX (which ends the loop) and losing the
    completions behind it (Sashiko).  Also say in the commit message that the
    handle is written by the driver, so only faulty hardware triggers this,
    and that the ASan report comes from a userspace copy.

 drivers/net/ethernet/alacritech/slic.h    |  1 +
 drivers/net/ethernet/alacritech/slicoss.c | 18 ++++++++++++++----
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/alacritech/slic.h b/drivers/net/ethernet/alacritech/slic.h
index f5bb2d9a61be8..0ca4d89f90d5f 100644
--- a/drivers/net/ethernet/alacritech/slic.h
+++ b/drivers/net/ethernet/alacritech/slic.h
@@ -264,6 +264,7 @@
 
 #define SLIC_NUM_STAT_DESC_ARRAYS	4
 #define SLIC_INVALID_STAT_DESC_IDX	0xffffffff
+#define SLIC_SKIP_STAT_DESC_IDX		0xfffffffe
 
 #define SLIC_UPR_LSTAT			0
 #define SLIC_UPR_CONFIG			1
diff --git a/drivers/net/ethernet/alacritech/slicoss.c b/drivers/net/ethernet/alacritech/slicoss.c
index c1949ca060ca8..a793f9c1a21a1 100644
--- a/drivers/net/ethernet/alacritech/slicoss.c
+++ b/drivers/net/ethernet/alacritech/slicoss.c
@@ -90,6 +90,8 @@ static unsigned int slic_next_compl_idx(struct slic_device *sdev)
 		return SLIC_INVALID_STAT_DESC_IDX;
 
 	idx = (le32_to_cpu(stat->hnd) & 0xffff) - 1;
+	if (idx >= SLIC_NUM_TX_DESCS)
+		idx = SLIC_SKIP_STAT_DESC_IDX;
 	/* reset desc */
 	stat->hnd = 0;
 	stat->status = 0;
@@ -347,15 +349,23 @@ static void slic_xmit_complete(struct slic_device *sdev)
 	unsigned int frames = 0;
 	unsigned int bytes = 0;
 	unsigned int idx;
+	unsigned int i;
 
-	/* Limit processing to SLIC_MAX_TX_COMPLETIONS frames to avoid that new
-	 * completions during processing keeps the loop running endlessly.
+	/* Limit processing to SLIC_MAX_TX_COMPLETIONS iterations so that the
+	 * completions arriving during processing, including the skipped ones,
+	 * cannot keep the loop running endlessly.
 	 */
-	do {
+	for (i = 0; i < SLIC_MAX_TX_COMPLETIONS; i++) {
 		idx = slic_next_compl_idx(sdev);
 		if (idx == SLIC_INVALID_STAT_DESC_IDX)
 			break;
 
+		if (unlikely(idx == SLIC_SKIP_STAT_DESC_IDX)) {
+			if (net_ratelimit())
+				netdev_warn(dev, "invalid tx completion idx\n");
+			continue;
+		}
+
 		txq->done_idx = idx;
 		buff = &txq->txbuffs[idx];
 
@@ -373,7 +383,7 @@ static void slic_xmit_complete(struct slic_device *sdev)
 
 		dev_kfree_skb_any(buff->skb);
 		buff->skb = NULL;
-	} while (frames < SLIC_MAX_TX_COMPLETIONS);
+	}
 	/* make sure xmit sees the new value for done_idx */
 	smp_wmb();
 
-- 
2.50.1

