Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341234;
	b=pLbPBcURf6FrtcU+femJCWU/FTf63SNi3482nu38sBB+Syz/0zg0mmnkrcPKQxzMlPno
	 RwGU6TSaMI1dsIS96c519hUDUzc6YoVTilV1doSD7CWWHdcmGKUvQTuyPKlY+ConI+/nB
	 zkBfaEiDhittpa4/xETVrLa7fwrlkxogDjUcvNkfM/0Cu2xy2z0vEmUVXE2oS9gl4SVsW
	 n6G4LzYMXOfeRAU52qm0+e6fOJJB8IPtJ/dTIrODfQlZ0A51ujC0uWkdIXbiz2uN5R5eq
	 OPHInDEO+M3AHSxYTMVU5PeXgZK5OOETWko/N5PIAtOsRN+NuiprxDYR429+y5TOdIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341234;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=EHgiggUVwv5/z/H5m+P2m0u5XJLl6V/liSp9VO8AA/E=;
	b=TrnAvqkvJvyX0VAXHtm+iN+Z2FmT/Hc2fCX3Ue1JbjBKETXA9gUnIcsS98P32D/y1/sY
	 20ZcNQKSIza2OBdF78shDH4vfnUS0VIHnF3lLLCDcG2ep7TcdoZdDHf9YWYMJmfwTSpKe
	 ixxL/Hz1M82RFPLYuz2FNkv9eUmEAgSbQAgl6gRzBmi+gjzqxR5p0zDTFzXrFxq4m56mG
	 pgG1TgDhYSfEnS7s/o9DEBEF0AmvKAGuaIRCX2j3lscXFsTiWaLln1fYkSpF0nDN7h+/3
	 vogbHHezDup3Tfa4vr7ThGwpDLxzneddKuTUnNlbXHG3bgva1+uS59Fy5zm0IUgKNiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52492606A31D;
	Tue, 15 Dec 2026 13:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52492606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=EHgiggUVwv
	5/z/H5m+P2m0u5XJLl6V/liSp9VO8AA/E=; b=nBVWaQLggEK41ngy4hGKZEhrW5
	c6olWKgFEDnrV14cD8Rm9C4Ok4WOE5nsBGGn50ZKRUotBiLyPW0+IaZRztWNa7I2
	05VQ1EU5pNXQ51l7TsinF/8wAM+MQbZFRJtj/8UVVgVwyK9aasG6Z4ptckRDrnSR
	lwv9HpYwuBPYZYe1Q=
Received: from localhost.localdomain (unknown [113.200.174.117])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkAW3ZPwPyFrCAZPAA--.61391S3;
	Tue, 15 Dec 2026 21:26:58 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Elad Nachman <eladv6@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: [PATCH] net: marvell: prestera: Zero SDMA buffer arrays before ring setup
Date: Tue, 15 Dec 2026 21:25:02 +0800
Message-Id: <20261215132502.241580-2-23159100078@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BLQMCkAW3ZPwPyFrCAZPAA--.61391S3
X-Coremail-Antispam: 1UD129KBjvJXoW7uF1DCw4rCw13Xw4Duw15urg_yoW8tFy5pF
	WqkryYkFyktrsru3yDJa18ZF1rWay5urW0krWDAw1Svr45KrZaqryUXFnFgr17CFZ5ur10
	yr4Yyw4fCF45Aw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHY14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr4l82xGYIkIc2
	x26xkF7I0E14v26r1I6r4UM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84
	ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1U
	M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYx
	C7M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW5
	GwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r
	1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij
	64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr
	0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF
	0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUwjjkUUUUU=
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAgUICWsgA2CqkQABsU

QEMU fuzzing reported a fault in dma_pool_free() while unwinding RX
ring setup. If descriptor or skb allocation fails, the cleanup loop
visits uninitialized slots and can free invalid pointers. The TX
descriptor allocation loop has the same problem.

Zero both arrays so cleanup skips untouched slots. As in the TX path,
check the RX descriptor pointer before freeing it since zero is a
valid DMA address.
AI assisted with review and drafting. Compile-tested on x86_64 only.

Fixes: 501ef3066c89 ("net: marvell: prestera: Add driver for Prestera family ASIC devices")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/net/ethernet/marvell/prestera/prestera_rxtx.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/marvell/prestera/prestera_rxtx.c b/drivers/net/ethernet/marvell/prestera/prestera_rxtx.c
index c4ea247d247032f446724ff3419830eb857ecd69..d86f92110917730084b6ae7a38b42ac199672e4e 100644
--- a/drivers/net/ethernet/marvell/prestera/prestera_rxtx.c
+++ b/drivers/net/ethernet/marvell/prestera/prestera_rxtx.c
@@ -348,7 +348,7 @@ static void prestera_sdma_rx_fini(struct prestera_sdma *sdma)
 		for (b = 0; b < PRESTERA_SDMA_RX_DESC_PER_Q; b++) {
 			struct prestera_sdma_buf *buf = &ring->bufs[b];
 
-			if (buf->desc_dma)
+			if (buf->desc)
 				dma_pool_free(sdma->desc_pool, buf->desc,
 					      buf->desc_dma);
 
@@ -379,7 +379,7 @@ static int prestera_sdma_rx_init(struct prestera_sdma *sdma)
 		struct prestera_sdma_buf *head, *tail, *next, *prev;
 		struct prestera_rx_ring *ring = &sdma->rx_ring[q];
 
-		ring->bufs = kmalloc_objs(*head, bnum);
+		ring->bufs = kzalloc_objs(*head, bnum);
 		if (!ring->bufs)
 			return -ENOMEM;
 
@@ -529,7 +529,7 @@ static int prestera_sdma_tx_init(struct prestera_sdma *sdma)
 	INIT_WORK(&sdma->tx_work, prestera_sdma_tx_recycle_work_fn);
 	spin_lock_init(&sdma->tx_lock);
 
-	tx_ring->bufs = kmalloc_objs(*head, bnum);
+	tx_ring->bufs = kzalloc_objs(*head, bnum);
 	if (!tx_ring->bufs)
 		return -ENOMEM;
 
-- 
2.34.1

