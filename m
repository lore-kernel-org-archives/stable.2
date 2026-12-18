Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560998;
	b=M4y5llUjBLuk08+qVcA6jwrwAsC+/2iR6Kuxf12NHSbHEzaBxJSFEQz4TkpjGJr+ulNC
	 We184fQWp8VgAyseK7PzeRB5cZkqzgQnglyaXrAJGipztFiSSV4QGRdt65ZkAIIw8jcuJ
	 jZ3opsEyj4FYIgH3JAgnXhYKHtJOR/Q18lJlsHCnDESs2/tlG04OUwMl6Da1eYfTd2WU6
	 03/Fp2econLFgUVBZooQlE+6wCL2y5RajJ483iNwuc+Dz3mV8VwnHspH3SI7NabSL3Kxq
	 7B7ER5JeCDMN9yFXqmNNLOR7rl+vAAA6YiXb2mVJomFMviU0WgvU/u1rfmpoGluedOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560998;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Message-ID:
	 Date:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=2UY2rp4lsJ8wZ9WAAo5T1AvnIrAzs/W6U3Wmmv3T+H0=;
	b=L6xfMLhbuvWi092xOhNWR8UaXftdhdxJIiUubcf+aZwYjvsTF+Dip37RQipZi16yxl1W
	 xFbic3X1XodX8AE+DKf2Hh/xPd2AKdK3JWxXCA34eT6uoSsVy3/xTQ1McKDCzGnrGxnqm
	 DXdc9VHOOlXwZlPQhtEkspSe4VoadQq4a5x9I08xWwrtB90ajmdAwMg01elBQY9/urzDE
	 HIx96qyFUhM7RW+PJ2Hjf89nY105pt9XG7HoJD/yA6lAHAsH9MMRl1T+PPKOnQWoPEoN6
	 SxDaD8BhKUD56LGMprq6imsVrKFnuVe4gYu0clKhc/isnks8b23Sh/1NuRH1Hvv/gEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CD82606A31D;
	Fri, 18 Dec 2026 02:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Message-ID:Date; bh=2UY2rp4lsJ8wZ9WAAo5T1AvnIrAzs/W6U3Wmmv3T+H0=;
	b=D0h+TRxDFxRughjULnRmZ4VAakwrH9ozlqb1lLhUL4m3MBMLqjh+TPYUn0p7Rh
	aUA469CVcmQ3eEkKh3/xCVxN8lMHUcqbuEo1INII7GLHBxVPE1Th5nyE/prTj3ex
	e+RwAnAXUOAO0sHPXdvW4kwViyG8vl6cotri3kP95j1eE=
Received: from [127.0.0.1] (unknown [113.200.174.23])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkDmiJuMmiRrFAAHAA--.5376S2;
	Fri, 18 Dec 2026 10:29:32 +0800 (CST)
From: Shuo Qin <23159100078@stu.xidian.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    XinCheng Wang <26031212453@stu.xidian.edu.cn>
Cc: netdev@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    stable@vger.kernel.org,
    Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH net] net: fddi: skfp: unmap RX buffers only once on queue
 teardown
Message-ID: <179756096374.20816.10042392164559759538@stu.xidian.edu.cn>
Date: Fri, 18 Dec 2026 10:29:23 +0800
X-CM-TRANSID:BrQMCkDmiJuMmiRrFAAHAA--.5376S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGr47tw1ftw4kXrW7XrW7twb_yoW5Cr4fpa
	95ArW7Cayvqw4Duw4DWrWxWr98K3s8XF40gryfG3s0krn8ZF9FvF93tF1UXr4DJryvkF13
	Xwn8uF4kGFn0qrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBC14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4j6r
	4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Gr0_Cr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_Gr
	1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWU
	JVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7V
	AKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42
	IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfU54EEUUUUU
X-CM-SenderInfo: ystrkmqrqqiluy6v33wo0lvxldqovvfxof0/1tbiAQULCWsj9gFRDwABsm
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

When draining the RX queue, mac_drv_clear_rx_queue() calls
dma_complete() for each descriptor. For an skb with a nonzero DMA
address, dma_complete() unmaps the buffer and clears the address.
mac_drv_clear_rxd() then calls dma_unmap_single() again with address
zero, which does not match the original mapping.

Drop the dma_complete() loop from mac_drv_clear_rx_queue(). Unlike
normal receive processing, draining the queue does not require access
to the packet data. Let mac_drv_clear_rxd() unmap each buffer using
its original DMA address before freeing the skb.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
---
 drivers/net/fddi/skfp/hwmtm.c | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/drivers/net/fddi/skfp/hwmtm.c b/drivers/net/fddi/skfp/hwmtm.c
index 145767d98445c291ba49398379908d708cec3e0b..dc6d3ff667e965be9c927a7786bf2b46969150c3 100644
--- a/drivers/net/fddi/skfp/hwmtm.c
+++ b/drivers/net/fddi/skfp/hwmtm.c
@@ -1439,9 +1439,8 @@ void hwm_rx_frag(struct s_smc *smc, char far *virt, u_long phys, int len,
  *		mac_drv_clear_rx_queue is called by the OS-specific module
  *		after it has issued a card_stop.
  *		In this case, the frames in the receive queue are obsolete and
- *		should be removed. For removing mac_drv_clear_rx_queue
- *		calls dma_master for each RxD and mac_drv_clear_rxd for each
- *		receive buffer.
+ *		should be removed. mac_drv_clear_rxd() unmaps and frees
+ *		the receive buffers.
  *
  * NOTE:	calling sequence card_stop:
  *		CLI_FBI(), card_stop(),
@@ -1455,10 +1454,8 @@ void hwm_rx_frag(struct s_smc *smc, char far *virt, u_long phys, int len,
 void mac_drv_clear_rx_queue(struct s_smc *smc)
 {
 	struct s_smt_fp_rxd volatile *r ;
-	struct s_smt_fp_rxd volatile *next_rxd ;
 	struct s_smt_rx_queue *queue ;
 	int frag_count ;
-	int i ;
 
 	if (smc->hw.hw_state != STOPPED) {
 		SK_BREAK() ;
@@ -1469,9 +1466,6 @@ void mac_drv_clear_rx_queue(struct s_smc *smc)
 	queue = smc->hw.fp.rx[QUEUE_R1] ;
 	DB_RX(5, "clear_rx_queue");
 
-	/*
-	 * dma_complete and mac_drv_clear_rxd for all RxDs / receive buffers
-	 */
 	r = queue->rx_curr_get ;
 	while (queue->rx_used) {
 		DRV_BUF_FLUSH(r,DDI_DMA_SYNC_FORCPU) ;
@@ -1491,18 +1485,12 @@ void mac_drv_clear_rx_queue(struct s_smc *smc)
 			frag_count++ ;
 		}
 		DB_RX(5, "STF bit found");
-		next_rxd = r ;
-
-		for (r=queue->rx_curr_get,i=frag_count; i ; r=r->rxd_next,i--){
-			DB_RX(5, "dma_complete for RxD %p", r);
-			dma_complete(smc,(union s_fp_descr volatile *)r,DMA_WR);
-		}
 
 		DB_RX(5, "mac_drv_clear_rxd: RxD %p frag_count %d",
 		      queue->rx_curr_get, frag_count);
 		mac_drv_clear_rxd(smc,queue->rx_curr_get,frag_count) ;
 
-		queue->rx_curr_get = next_rxd ;
+		queue->rx_curr_get = r;
 		queue->rx_used -= frag_count ;
 		queue->rx_free += frag_count ;
 	}
-- 
2.34.1

