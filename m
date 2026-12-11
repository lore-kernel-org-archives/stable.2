Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979726;
	b=r5f0o5ApmS8ebM+BvaSPvPFLpPlwoWJCEaUE1/t0Wsl0jiGU6cpZLSidwAHiwbWIQ4nP
	 vX+A6D3vwUKnVidrl1oS9E2WL6CurFzVHdNH/6kIDmnzUIRHmSzEb9QKIahlLF2CLnEov
	 uWkibBy3AQ4xiDn6hyz+GF028bWMED2S+osR1hy7hpJLjRVygBDqHo4EXDUboDIjrJ1V3
	 6dw6iogE7VxEhTqXlOxJyJLFzj8hk7aOp40uZQ+MDKGgT0PDaf2Fxn+8RXrV+zfniXekp
	 FTMvC0v9YHlwZYYBsrFHIkyPaaH3d6KWv+cU2FFj03zq/QWaYHFJc90XgAT3KSIKCdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979726;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-QQ-SENDSIZE:
	 Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=t3uzV6FMckcAoRxRJg42DMpNOOID1VGqC7L3Ch/GovI=;
	b=nixOFSfPo9QaRsGMvEV2BZ0Pf4Mhr2JPi2yfSVS/LwAGP5a2om5QUZf6XCohGoUh0cPp
	 Rifu0DXeLfT0luicv0ENmS75SF8zJysuUqhVT63VPSCswTByaNjRZfeZrogrwQ1XzqMQM
	 mi1lEgq0pp6ZutWXSuQbEaAnftkKCfmA64WkEaYrhOEvQwPgdwuJQQSeskm7dJsLZpi3E
	 xH0SmJAG9ZARaszlqBo9Pxlh6sCqqxO33g26CcYT2AFje/UCV+GoOg8Gv7aajzxzuENEN
	 uB4x2dFwXa82GY//RUkx3Z4ZRCr2O/TfXP5e6yHcioglt51WkEbe0TvNyvgsCti38JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ugreen.com;
	spf=pass smtp.mailfrom=ugreen.com;
	dkim=pass header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b="LYxa8/wK";
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5721606A680;
	Fri, 11 Dec 2026 09:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5721606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ugreen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ugreen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ugreen.com header.i=@ugreen.com header.a=rsa-sha256 header.s=pkvm2402 header.b=LYxa8/wK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ugreen.com;
	s=pkvm2402; t=1796979577;
	bh=t3uzV6FMckcAoRxRJg42DMpNOOID1VGqC7L3Ch/GovI=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=LYxa8/wKtUGhx8Ep1l541UtRWoYiP3bOm+pJhJihm+jU4F2/PXorD3odO/hvSaG8X
	 TpO+DSKkheBOPoEmmWYeITX1rrKXwqspbviDw2x/NG8YTsj44pXJPn7BCvsKs6C36C
	 4/wl30W15cgn3/Ry1i2jAL7XNAadeH/QC/V9uk0o=
X-QQ-mid: esmtpsz16t1796979571teac5ef44
X-QQ-Originating-IP: xri5pjHiDcZaiyYX/F0/zEjiQHeQIo7+1uUidRh+n78=
Received: from exmail.qq.com ( [113.88.79.169])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 16:59:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8514937870315687621
From: Hanson Wang <hanson.wang@ugreen.com>
To: netdev@vger.kernel.org
Cc: Sukhdeep Singh <sukhdeeps@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	stable@vger.kernel.org
Subject: [PATCH net v4] net: atlantic: quiesce queue wakeups before stopping TX
Date: Fri, 11 Dec 2026 16:59:22 +0800
Message-Id: <20261211085922.1100692-1-hanson.wang@ugreen.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:ugreen.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MHmIA/tGZNQSMkdm9ygrcihUNmNNrTcK3NBRF1hNFGP7vmNizuvWQEzq
	EeWAHeIqGPVZ6hCV233fa+9aYFFD6viM+bvutk6v1fXuChpnjrW45Y4A0wjK83UtmfW8mqh
	/k7UpRFbLdfLC1+iqda74JyZ1YiX1uNvbmfgM8sx4Ace8XBwoiAu3Nwm8bsREk3Rxfn1kVq
	omZ17s4rz2VFmqF0EokZtSmNDCMPagkTZ144OPU0seEJk0oT8xhRY6CHvRhgGP7f84kkW4z
	C/KLYi/WorEKDa70YIV8jTke/NmZbYli769chJfWOxJBhvYPwwMV1+n9rXy34eQdEX+2mAu
	W/WgH06Ppvk7daI1bIYdE8qAM+7PDscdMGq0g2wsGlSmu4Y5akbfSwCi/tWKSx1ZVaFZ+EG
	iXZxs961YWq9+o0+I0EGCWzxumgRFDQZf8fLvLkAQOQl1dycFYCIBq2EqFaNGSu7ELZ/vW9
	pq/NTl8GCfkkb1UPNAQutT/VWIb8cMvTGnR/Dfe8a/Oo3R3qkduYkhiucRp5xSGJF0z8Z+n
	Qh9GmsBaOyU+7zAf2yUvVYuqW83/2nPPB3vMHPI+xzQNdT0zcm5S0p33Ksh3cL1k2CqvIFr
	fNm/tjuxxej1WA1qS36l9LXHN6pIfwYvsInQNPDP6q6Xbj3eLHZl+AHH/iYLmZ2ZsWlF95u
	xotyrBYmLsQsMRws+EByfUgHbWmQ8eAr/VFIyPdsBPEdHKUmH5n9HZ4+emFQyOwTX1LDicW
	RkXBWtO0oSbkBPYnLpy4Pt4QTmXqzDBvSoW5YiTg68Jlxi6kScqzNhco7FeP+6uWbOycHBh
	xmbWN2NItNUNwTbarSU5iLPPam/SQzCx9WTvmLrDwYgc275QOdosBO1m9yg9VRhKPAspdCm
	inkasA6Ky7dop03uSqzIoZbLY5taZ9R6KRuw80ucKtwtpx3SnqvzsU1Ubeaqv1ZF154ySGw
	BNEAoJIGE7qvrNUaXm4qiIKPi2sM141uLtosDCs0QvOedGadCmn0kY88+4v6At8uKrB2eA1
	b/1qjmFDC4hTfVVw5RB/5ydtRKw6yhlcSJ9hlcrA==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

Changing LRO while the interface is up can panic in aq_nic_map_skb().
A DXP4800 Plus report captures an IGMP timer transmitting on one CPU
while dockerd is in aq_nic_init() on another:

  aq_ndev_open
  aq_ndev_set_features
  __netdev_update_features
  netif_disable_lro
  dev_disable_lro
  devinet_sysctl_forward

The faulting store clears dx_buff->flags with buff_ring NULL and
sw_tail still nonzero. aq_ndev_set_features() calls aq_ndev_close()
and aq_ndev_open() directly, so qdiscs remain active during this
internal restart.

aq_nic_stop() stops the TX queues before cancelling service work,
freeing the link IRQ and disabling NAPI. A pending link update or
TX completion can therefore wake the queues again. SKB transmission
can then reach the rings after aq_nic_deinit() has freed them.

Move the queue stop after those wakeup sources have been quiesced.
Keep the rings allocated while draining them, then use a single
netif_tx_disable() to drain SKB transmit before hw_stop() and deinit.

Also block external ndo_xdp_xmit before looking up configuration or
rings. Internal restarts leave IFF_UP set, and XDP transmit can wake
queues through aq_nic_xmit_xdpf(). Publish the gate only after ring
initialization, and wait for readers that passed it before stopping
TX. The internal close only disables NAPI; it does not delete the
normal NAPI instances or otherwise wait for an RCU grace period.
Thus synchronize_net() is needed to drain external XDP transmitters.

The unpatched driver reproduced the oops after about 30 iterations
of the aging test. With this patch applied, 1000 iterations completed
without the oops on both mainline and 6.18.15.

Fixes: 3aec6412e007 ("aquantia: Fix Tx queue hangups")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/netdev/20261109071935.2945421-1-hanson.wang@ugreen.com/
Signed-off-by: Hanson Wang <hanson.wang@ugreen.com>
---
Changes in v4:
- Move the single TX queue stop after service work, IRQs, NAPI and
  admitted external XDP transmitters have been drained. Do not stop
  the queues twice.
- Explain why synchronize_net() is still required: the internal close
  disables the destination device's NAPI but does not delete it, and
  external XDP transmitters can run from another device's NAPI.
- Include the new DXP4800 Plus report showing an IGMP transmit racing
  with dockerd disabling LRO through devinet_sysctl_forward().

Previous version:
https://lore.kernel.org/netdev/20261109071935.2945421-1-hanson.wang@ugreen.com/

Validation:
- GCC 12, x86_64, W=1: all atlantic objects compile and link into
  atlantic.o with PTP and MACsec enabled, and with both disabled.
- The same change builds against the affected product's 6.18.15 tree
  with its saved configuration, except BTF generation is disabled.
- checkpatch.pl --strict: no errors, warnings or checks.
- Aging: the unpatched driver oopsed after about 30 iterations.
  With this patch, 1000 iterations passed on mainline and on 6.18.15.

 drivers/net/ethernet/aquantia/atlantic/aq_nic.c | 17 +++++++++++++++--
 drivers/net/ethernet/aquantia/atlantic/aq_nic.h |  2 ++
 .../net/ethernet/aquantia/atlantic/aq_ring.c    | 11 +++++++++++
 3 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c b/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
index 42e0fe9248f28..8f53e5364fb69 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
@@ -597,6 +597,8 @@ int aq_nic_start(struct aq_nic_s *self)
 
 		netdev_set_tc_queue(self->ndev, i, self->aq_vecs, offset);
 	}
+	/* Publish the initialized rings to external XDP transmitters. */
+	smp_store_release(&self->xdp_tx_enabled, true);
 	netif_tx_start_all_queues(self->ndev);
 
 err_exit:
@@ -1428,8 +1430,7 @@ int aq_nic_stop(struct aq_nic_s *self)
 {
 	unsigned int i = 0U;
 
-	netif_tx_disable(self->ndev);
-	netif_carrier_off(self->ndev);
+	WRITE_ONCE(self->xdp_tx_enabled, false);
 
 	timer_delete_sync(&self->service_timer);
 	cancel_work_sync(&self->service_task);
@@ -1448,6 +1449,18 @@ int aq_nic_stop(struct aq_nic_s *self)
 
 	aq_ptp_ring_stop(self);
 
+	/* Internal restarts disable NAPI without deleting it, so there is
+	 * no implicit RCU grace period. Drain external XDP transmitters
+	 * that passed the admission gate before stopping the TX queues.
+	 */
+	synchronize_net();
+
+	/* Service work, IRQs, NAPI and external XDP can no longer wake
+	 * queues. Drain SKB transmit before aq_nic_deinit() frees rings.
+	 */
+	netif_tx_disable(self->ndev);
+	netif_carrier_off(self->ndev);
+
 	return self->aq_hw_ops->hw_stop(self->aq_hw);
 }
 
diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_nic.h b/drivers/net/ethernet/aquantia/atlantic/aq_nic.h
index ad33f8586532b..84ac097ba1240 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_nic.h
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_nic.h
@@ -136,6 +136,8 @@ struct aq_nic_s {
 	unsigned int packet_filter;
 	unsigned int power_state;
 	u8 port;
+	/* Admission gate for ndo_xdp_xmit, drained with synchronize_net(). */
+	bool xdp_tx_enabled;
 	const struct aq_hw_ops *aq_hw_ops;
 	const struct aq_fw_ops *aq_fw_ops;
 	struct aq_nic_cfg_s aq_nic_cfg;
diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_ring.c b/drivers/net/ethernet/aquantia/atlantic/aq_ring.c
index e1193c6719d9d..6ff916fe25e42 100644
--- a/drivers/net/ethernet/aquantia/atlantic/aq_ring.c
+++ b/drivers/net/ethernet/aquantia/atlantic/aq_ring.c
@@ -19,6 +19,7 @@
 #include <linux/bpf_trace.h>
 #include <linux/netdevice.h>
 #include <linux/etherdevice.h>
+#include <linux/rcupdate.h>
 
 static void aq_get_rxpages_xdp(struct aq_ring_buff_s *buff,
 			       struct xdp_buff *xdp)
@@ -422,6 +423,14 @@ int aq_xdp_xmit(struct net_device *dev, int num_frames,
 	struct aq_nic_cfg_s *aq_cfg;
 	struct aq_ring_s *ring;
 
+	/* Cover configuration and ring lookups as well as transmission. */
+	rcu_read_lock();
+	/* Pair with aq_nic_start() to observe initialized rings. */
+	if (unlikely(!smp_load_acquire(&aq_nic->xdp_tx_enabled))) {
+		rcu_read_unlock();
+		return -ENETDOWN;
+	}
+
 	aq_cfg = aq_nic_get_cfg(aq_nic);
 	vec = cpu % aq_cfg->vecs;
 	ring = aq_nic->aq_ring_tx[AQ_NIC_CFG_TCVEC2RING(aq_cfg, 0, vec)];
@@ -433,6 +442,8 @@ int aq_xdp_xmit(struct net_device *dev, int num_frames,
 			drop++;
 	}
 
+	rcu_read_unlock();
+
 	return num_frames - drop;
 }
 

base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
-- 
2.34.1

