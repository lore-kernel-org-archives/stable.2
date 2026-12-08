Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727206;
	b=MWQYHVxA5yBRsvOk2wlbYrZNmdpl8zdFw6Q0Biv1DfW5XTFsbHzYAT8RbgidXj5yUdlh
	 hI0HtvfcqH0sreYRtLycPNTLfJEte2KYmzsrHtmMXQrCJQquM6pWxwUiJ0vXGaqPETtfF
	 2+8M8idKKQt9IaskqTXhAEf9Gn2cGfJot5Nf51LKIf9kjJJ7qBfZ4LPXA/apbZsu/PmUr
	 HlCQuqeSwLFnL8FG3VODonVUTF9CDK2oeVBGjjzIbFqpJaW0kl8Jdg/ajxlJaE5vARoIe
	 hgDEVE9ZnbYx8b6LAaMDvpHtNtqbv+88hconWRs+QXL9m9pT9Ejx7e+inBFimrJFTBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mcHtBI76Rs9F7GDFn+ogbO8KOp6NlNOmBcNR5uQLgN0=;
	b=xDl/b0AgnIBp7P4o1y6mTXn5ZyOoOmQecPoSmdHpfmETqcCle1oX3A81/1WLx0HkAi58
	 7gj3b0LFIPFfJ0wBWT0q2K6fYVSzsPJ4bWLtlAI6bwuWXVpeCB1JAsWRdxUoZojQBPGa8
	 h6UJaccdxl0ZqpqGkWgvYDfUHkVxFz9X7D3jgArru2P+LHNK3kVJdCIxhBaym3CU2Al9L
	 hEgjmX1SPQVc6BUORv06hH1LJ4I1Tt9n7Wp3aQ40TaWpK/oK3t4jdgYqZmN20jyfaElxu
	 ARgLRFpcuALEJbPwkG/xGxMJGEJJ657t+tI5U1VjNfVY1D8cJBq0UmAtmFg6UZZZq8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oJ//Vaz1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4EE606A31D;
	Tue,  8 Dec 2026 10:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJ//Vaz1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0C001F00A04;
	Tue,  8 Dec 2026 10:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796727206;
	bh=mcHtBI76Rs9F7GDFn+ogbO8KOp6NlNOmBcNR5uQLgN0=;
	h=From:To:Cc:Subject:Date;
	b=oJ//Vaz1Z8CJ5NRJgfvbOnVpCKMElK0INi3Bz1ijVAslAKKiXPn4C0odbLfESDyLb
	 9m/kfUgZFArGrsx85htk3MxPwv6/+wSnd6jNMDULSMM4jeZSkQQZHnsYbOuDD/R/y6
	 vdeXKxJVvC9n361mWqGPELgRf1CWTcJLkQxxpOLFhNO1wBNQb8oaVrL6NPX5GswyeL
	 GEOyY4z7SeXiPp1zHz2fSIA+Xc4RrFs5GpYVYxmy4iEGqdJVVt40cf0X853JGmJ12L
	 cfpeDPw9EkF0Yvae0LfSC7zzJMoO5kY2M+lmdopxmu5hU+2WxMdvADGhybVrzrh9qv
	 tUMS7bo6NtD1A==
From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: niklas.soderlund@ragnatech.se,
	paul@pbarker.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	sergei.shtylyov@cogentembedded.com,
	mitsuhiro.kimura.kc@renesas.com
Cc: claudiu.beznea@tuxon.dev,
	netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH] net: ethernet: ravb: Stop TX queues synchronously before freeing the rings
Date: Tue,  8 Dec 2026 12:53:19 +0200
Message-ID: <20261208105319.3734439-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Testing suspend to RAM on RZ/G3S with an SSH connection active led to a
crash once (see the stack trace above). The crash was later reproduced
by running suspend/resume in a loop with an iperf3 server running and
an SSH connection active; it took ~2 hours of testing to reproduce it.

ravb_suspend() calls ravb_close() directly, without going through
dev_close(), so the qdisc stays active while the device is closed.

ravb_close() stops the TX queues at the beginning, but ravb_poll()
unconditionally wakes up the TX queue it serves through
netif_wake_subqueue(). If a NAPI poll runs after the queues were stopped
but before napi_disable(), the queue is woken up again. A packet sent
afterwards (e.g. a TCP ACK from the delayed ACK timer) then reaches
ravb_start_xmit() after ravb_ring_free() has freed the TX rings, leading
to a NULL pointer dereference on priv->tx_skb[q]:

Call trace:
 ravb_start_xmit+0xb4/0x7b4 (P)
 dev_hard_start_xmit+0x90/0x140
 sch_direct_xmit+0xe8/0x31c
 __dev_queue_xmit+0x414/0xe34
 ip_finish_output2+0x430/0x574
 __ip_finish_output+0xac/0x184
 ip_finish_output+0x34/0x120
 ip_output+0x6c/0x108
 __ip_queue_xmit+0x168/0x41c
 ip_queue_xmit+0x14/0x20
 __tcp_transmit_skb+0x540/0xe34
 __tcp_send_ack.part.0+0xe0/0x174
 tcp_send_ack+0x28/0x38
 tcp_delack_timer_handler+0x9c/0x108
 tcp_delack_timer+0x14c/0x198
 call_timer_fn.constprop.0+0x24/0x80
 expire_timers+0xa0/0xd8
 run_timer_base+0x124/0x144
 run_timer_softirq+0x1c/0x44
 handle_softirqs+0x144/0x2c0
 __do_softirq+0x14/0x20
 ____do_softirq+0x10/0x1c
 call_on_irq_stack+0x30/0x48
 do_softirq_own_stack+0x1c/0x28
 __irq_exit_rcu+0xa8/0x118
 irq_exit_rcu+0x10/0x1c
 el1_interrupt+0x40/0x60
 el1h_64_irq_handler+0x18/0x24
 el1h_64_irq+0x78/0x7c
 console_flush_one_record+0x2cc/0x390 (P)
 console_unlock+0x7c/0x150
 vprintk_emit+0x210/0x2a4
 dev_printk_emit+0x90/0xbc
 __dev_printk+0x3c/0x88
 _dev_info+0x60/0x88
 dpm_run_callback.constprop.0+0x64/0x134
 device_suspend+0x148/0x464
 dpm_suspend+0x160/0x280
 dpm_suspend_start+0x74/0x7c
 suspend_devices_and_enter+0x70/0x764
 pm_suspend+0x1f8/0x2c4
 state_store+0x8c/0x110
 kobj_attr_store+0x18/0x2c
 sysfs_kf_write+0x7c/0x94
 kernfs_fop_write_iter+0x134/0x1cc
 vfs_write+0x358/0x414
 ksys_write+0x68/0xfc
 __arm64_sys_write+0x18/0x24
 invoke_syscall+0x54/0x10c
 el0_svc_common.constprop.0+0xc0/0xe0
 do_el0_svc+0x1c/0x28
 el0_svc+0x30/0x198
 el0t_64_sync_handler+0xa0/0xe4
 el0t_64_sync+0x198/0x19c
 Code: f945b2c0 1ac20869 1b028d29 1ad30921 (f821781a)
 ---[ end trace 0000000000000000 ]---
 Kernel panic - not syncing: Oops: Fatal exception in interrupt
 Kernel Offset: disabled
 CPU features: 0x0,80000000,00800050,02300a02,0800e21b
 Memory Limit: none
 ---[ end Kernel panic - not syncing: Oops: Fatal exception in interrupt ]---

The TX timeout work cannot restart the queues in this window, as it
requires rtnl_lock(), which is held by all callers of ravb_close().

Call netif_tx_disable() after NAPI is disabled and the TX timeout work is
cancelled, so that the TX queues are stopped synchronously with any
in-flight transmission and cannot be woken up anymore before the rings are
freed.

The fix was tested by running suspend/resume in a loop for ~17 hours,
with an iperf3 server running and an SSH connection active.

Fixes: c156633f1353 ("Renesas Ethernet AVB driver proper")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 drivers/net/ethernet/renesas/ravb_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
index 5a07cc0180d8..89ee2baf145c 100644
--- a/drivers/net/ethernet/renesas/ravb_main.c
+++ b/drivers/net/ethernet/renesas/ravb_main.c
@@ -2386,6 +2386,8 @@ static int ravb_close(struct net_device *ndev)
 		napi_disable(&priv->napi[RAVB_NC]);
 	napi_disable(&priv->napi[RAVB_BE]);
 
+	netif_tx_disable(ndev);
+
 	/* Free all the skb's in the RX queue and the DMA buffers. */
 	ravb_ring_free(ndev, RAVB_BE);
 	if (info->nc_queues)
-- 
2.43.0

