Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934254;
	b=NC//GHBzWHqrnZa5edjLt49+Z6jhpl0hRiLdzmSYfz9/3ynnlI7EcQj50ee21SWTOZ3e
	 yhhcnnSLAEXSf77m3RhHaHXdqbE0efEUWNuyjswq0127rgKZrc5XVbOVNQy+7LLt6qASp
	 kaQAKIo7dGDpx9cyiEgc019t8RoSzVsqmNH5npoXMlbCj+YbXC3FlvIU3cTy9X+vIBiuH
	 LzDG8A/Mu3WLKEpjUdA4Z1u+vHa6xZppmM7oM4iuIPE5EpIfqOXJ9m0DMq9kI5aOavqkk
	 JeGz8xjdMlXM7eDCeMLmRIvNx6sGtCfv3mDi5ewDH+A4+lg43PBaCE5c0AaKxgIb+IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934254;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=xNau6CZ5OxDn7G/EU0r0FcJa0rMb8JEertZKiVqwzYs=;
	b=rYQWrnEveljvOQ3EPzhKduhAFV3J8j4g1m8phaoLgImFY1rKB+5OmHoFDWvd4sd6fqTw
	 mHL59J3YhC5PCqUyDyF2VhLBTH95gwdOETzAU7sGs9UT5n3qzN7OMl7zEhZ5SxYeXePW2
	 OQ0svK/KqnUPGJj5QP3t4fhiz1lFvCKgj/g4dbML/Mri4BKAniHxz94CI9upKnfcZAty3
	 dBvOJfYiAHzg78NzQCoqp1ddgVnVa4Xkp/wtLvK81luPPUII8Kph1uz28E+fc0Ofee5L2
	 Z8+/mtS/ab8AZqLYGVUNQFsHfeF28rq3V3BXT2axwxlxVvMrrOdOC/AXYXWe3KjBi8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=59XYBWkZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="i/xT94Bm";
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA399606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 20:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA399606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=59XYBWkZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=i/xT94Bm
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 6730E1D002F7
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:24:13 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 15:24:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796934251;
	 x=1797020651; bh=xNau6CZ5OxDn7G/EU0r0FcJa0rMb8JEertZKiVqwzYs=; b=
	59XYBWkZ8LjgRPW6NEvO1yUzIM66nMtl35z9cA6WX4AUIMNrOes/nlaKEeITkKK1
	hdFver7fzTinLdfqPmldtGzsqrMl1EBTC/UfeK7UTqKVbW+HDoVJ7m4w21fwb6rK
	3fqckmgcqN4CLB0dRACO7v/F1gBvlZZEtD/vdp4qhpd2fwp85gCDgj5250sVWKc8
	fl8e1ow5oMQqU+PCAi8kiHlMd3luJdt0KQk3W2MXlZsh4XDprbIpterFP3zRlfuz
	yvpdLvfEY3PzmS9uHM3YQJNnJ/K6SqQ1Vc1VEz7Q6b/CDT5J9OAbATBufvuDeT0h
	QN3XD0+cm5Czf61MMBAa6w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796934251; x=
	1797020651; bh=xNau6CZ5OxDn7G/EU0r0FcJa0rMb8JEertZKiVqwzYs=; b=i
	/xT94BmilklD+kVT3LR+GAQiFxPSep7mRQ7BQNH4FFaY4vwHyAuui3CH2IpXMWAx
	1Y+4BJZymqlvdd01kJ7LRoTkLo5juZgz+kxspDbw44dda6DNkStN/xH6i5nHUipr
	s8RjQJIvbFgczPlpG2Nq3yculEWXt9J/C+VmwZtVTjCxzfYy6R2JtiU/gozrPr+k
	hCszPxBfJN+WISx3eD0S+84OS9I3zFKCUqy5QJ6VAYk031cOL/cMSPe5n9GKjkcM
	uG5V9qNsGyaY2Z2ndTna7LFvHGp5DfcK61ojoMJ7mlKC+jkKO2NDVDECBnGybyEW
	LbpKSGKK9Coxw2oVrCmhw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796934251; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:rgqdrBPtgKyyRSmUiQvIvL6I7F5UzWJn5jSyc0+QKm3h+eL
	p3c9c0eOwTLblCO73qjzjtc4iilap+SXkpWVfltlHxvmZXgrpxVwzc7WEus3L1BG
	y9+qxjGqH6SmZMgOl881/c0tAy6ZU7xmsVphsKx2eLzk3OzOpd6GfjR7f51cUxvb
	iRV6KtrxtaI/uITqx7iAuiwJL/w9+dj6KdjilDfl0Gz/zG2YRbrVyeWZPMr7Qbz0
	Nd2KjYat1+cWEyIaeg+FkbIt2IHXLnq0ZLhM4EVD51gKNdBPEd3yCDPerWUSzt71
	HiZJbXloI1Vs5+7H9HcM5+SlMTffMj9Ei1Hsv/w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:AnSk6ucKFK5Jg/50lx/CEv61ho1hRvSNJwSdyckDuag=:6FbyuWkSqYteDfF4PHr3ODcp523h/iWkr13Sp2Keg0g=;
X-ME-Sender: <xms:agoba4YyqfLdCqGzhlsTQc9FlDDJEsCU4ty6ojXakpOreSVwTo8aQw>
    <xme:agoba9z7K6SVeIYpLhgH16wjXHi3UDRBCYErUmiln-4WBexWvE2gZbrNWZjGPqe5h
    icptax4uYT_Wxnocgp-6NfZxEoKooXkIXiW_wFaziP47mJuXGACRXW6>
X-ME-Received: <xmr:agoba5GEmA4SLvg9V0lq6RFOHRJNKA2PAyB_qex2gRAD86EHonyvZ6aMeYYjJQut3M-NE3BXd5trfoJbWwj9g5g0A2PaKKM>
X-ME-Proxy-Cause: dmFkZTGLnMFkUxZCdHyJqQVFqnjwtyIR6CYEDtaKh8m6sSrD6fR7ajJD0Xg/O5cBGBFU0f
    pRzjLKGWp9tY5hdHNm0fqSq+Ohj9zGYQt6uLH20NVIIYgd6+yXKze5xiIiLeFRm5ycoxk1
    IvOABiNmrCwSfwMhMejgP2xP0mXgGufX8D643jBZSMO4/OiTKIL22q1fYvnXaQfve0xidt
    krGD36q7wHovJ131YSYREpM2jQXuy6xGqcrtGELHCHnRnZUGxsQFbTpp3FYve52vA6pYxj
    rcmaozD1Bfyv/6cRRmvbdt3AmQWHBTuJAbV9WvqPXwY6xwkQAdiH9jZCV84A0PEW3Bwpb6
    sZsjlhJesteRMolDn2jIzkB3O24K6FO2sa3JXm0CtyzeA5tjaePwV/vJd6qhX9QcesiLY6
    F1+bzjAGx6wWtNIr/xTCeXp/I6wbPa9RQmZjoNlEaKciypD7leQrzC9Pp9GPhhiowdbPJq
    g+P0f/QyCpNHv9/ETqwdlAPvAK5WtODIqrUQ8z498pr3fQV+zrPC0+Ig+03/nPDW86K2+T
    jkUMmC/96NQB4XVZnwr4Hr7EM/qjrmsMko2DLKJY6OdHrDTphYEWkck0qa8mQP6M2rdRS2
    3GkjRoux1io+qphc+V4F7f+yYvsWZjfFfZPuyuq00zoLK0yek1B5xd05VliQ
X-ME-Proxy: <xmx:agoba9zbHU34WFHKGfDTZ2hy4XhWyt-1mgoJwsBSq_8q-8rjrBp3Yw>
    <xmx:agoba8NJObQIEANIPvBu7tzPqsAmFpIG4y_w7He0txgQBLcb83_Yjg>
    <xmx:agobazYNGIKoYfmIYN0zYJ_hJXuRq5CmkJyLyQX8JgnJZWckEYsedQ>
    <xmx:agobazCUx2I__ncFZdQRP2AAwySYfQQgie55ByNjViquATKmGIWEAA>
    <xmx:awoba7a26wMdadzu3Um-ptlA5HmFnR1ckJOPg-zLZnlMgPU8s3x7MWNq>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 15:24:09 -0500 (EST)
Date: Thu, 10 Dec 2026 21:24:07 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Claudiu Beznea <claudiu.beznea@kernel.org>
Cc: paul@pbarker.dev, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com,
	sergei.shtylyov@cogentembedded.com, mitsuhiro.kimura.kc@renesas.com,
	claudiu.beznea@tuxon.dev, netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] net: ethernet: ravb: Stop TX queues synchronously before
 freeing the rings
Message-ID: <20261210202407.GA2981378@ragnatech.se>
References: <20261208105319.3734439-1-claudiu.beznea@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208105319.3734439-1-claudiu.beznea@kernel.org>

Hi Claudiu,

Thanks for your work, and nice catch and persistence producing this ;-)

On 2026-12-08 12:53:19 +0200, Claudiu Beznea wrote:
> From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
> 
> Testing suspend to RAM on RZ/G3S with an SSH connection active led to a
> crash once (see the stack trace above). The crash was later reproduced
> by running suspend/resume in a loop with an iperf3 server running and
> an SSH connection active; it took ~2 hours of testing to reproduce it.
> 
> ravb_suspend() calls ravb_close() directly, without going through
> dev_close(), so the qdisc stays active while the device is closed.
> 
> ravb_close() stops the TX queues at the beginning, but ravb_poll()
> unconditionally wakes up the TX queue it serves through
> netif_wake_subqueue(). If a NAPI poll runs after the queues were stopped
> but before napi_disable(), the queue is woken up again. A packet sent
> afterwards (e.g. a TCP ACK from the delayed ACK timer) then reaches
> ravb_start_xmit() after ravb_ring_free() has freed the TX rings, leading
> to a NULL pointer dereference on priv->tx_skb[q]:
> 
> Call trace:
>  ravb_start_xmit+0xb4/0x7b4 (P)
>  dev_hard_start_xmit+0x90/0x140
>  sch_direct_xmit+0xe8/0x31c
>  __dev_queue_xmit+0x414/0xe34
>  ip_finish_output2+0x430/0x574
>  __ip_finish_output+0xac/0x184
>  ip_finish_output+0x34/0x120
>  ip_output+0x6c/0x108
>  __ip_queue_xmit+0x168/0x41c
>  ip_queue_xmit+0x14/0x20
>  __tcp_transmit_skb+0x540/0xe34
>  __tcp_send_ack.part.0+0xe0/0x174
>  tcp_send_ack+0x28/0x38
>  tcp_delack_timer_handler+0x9c/0x108
>  tcp_delack_timer+0x14c/0x198
>  call_timer_fn.constprop.0+0x24/0x80
>  expire_timers+0xa0/0xd8
>  run_timer_base+0x124/0x144
>  run_timer_softirq+0x1c/0x44
>  handle_softirqs+0x144/0x2c0
>  __do_softirq+0x14/0x20
>  ____do_softirq+0x10/0x1c
>  call_on_irq_stack+0x30/0x48
>  do_softirq_own_stack+0x1c/0x28
>  __irq_exit_rcu+0xa8/0x118
>  irq_exit_rcu+0x10/0x1c
>  el1_interrupt+0x40/0x60
>  el1h_64_irq_handler+0x18/0x24
>  el1h_64_irq+0x78/0x7c
>  console_flush_one_record+0x2cc/0x390 (P)
>  console_unlock+0x7c/0x150
>  vprintk_emit+0x210/0x2a4
>  dev_printk_emit+0x90/0xbc
>  __dev_printk+0x3c/0x88
>  _dev_info+0x60/0x88
>  dpm_run_callback.constprop.0+0x64/0x134
>  device_suspend+0x148/0x464
>  dpm_suspend+0x160/0x280
>  dpm_suspend_start+0x74/0x7c
>  suspend_devices_and_enter+0x70/0x764
>  pm_suspend+0x1f8/0x2c4
>  state_store+0x8c/0x110
>  kobj_attr_store+0x18/0x2c
>  sysfs_kf_write+0x7c/0x94
>  kernfs_fop_write_iter+0x134/0x1cc
>  vfs_write+0x358/0x414
>  ksys_write+0x68/0xfc
>  __arm64_sys_write+0x18/0x24
>  invoke_syscall+0x54/0x10c
>  el0_svc_common.constprop.0+0xc0/0xe0
>  do_el0_svc+0x1c/0x28
>  el0_svc+0x30/0x198
>  el0t_64_sync_handler+0xa0/0xe4
>  el0t_64_sync+0x198/0x19c
>  Code: f945b2c0 1ac20869 1b028d29 1ad30921 (f821781a)
>  ---[ end trace 0000000000000000 ]---
>  Kernel panic - not syncing: Oops: Fatal exception in interrupt
>  Kernel Offset: disabled
>  CPU features: 0x0,80000000,00800050,02300a02,0800e21b
>  Memory Limit: none
>  ---[ end Kernel panic - not syncing: Oops: Fatal exception in interrupt ]---
> 
> The TX timeout work cannot restart the queues in this window, as it
> requires rtnl_lock(), which is held by all callers of ravb_close().
> 
> Call netif_tx_disable() after NAPI is disabled and the TX timeout work is
> cancelled, so that the TX queues are stopped synchronously with any
> in-flight transmission and cannot be woken up anymore before the rings are
> freed.
> 
> The fix was tested by running suspend/resume in a loop for ~17 hours,
> with an iperf3 server running and an SSH connection active.
> 
> Fixes: c156633f1353 ("Renesas Ethernet AVB driver proper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

Reviewed-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>

> ---
>  drivers/net/ethernet/renesas/ravb_main.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
> index 5a07cc0180d8..89ee2baf145c 100644
> --- a/drivers/net/ethernet/renesas/ravb_main.c
> +++ b/drivers/net/ethernet/renesas/ravb_main.c
> @@ -2386,6 +2386,8 @@ static int ravb_close(struct net_device *ndev)
>  		napi_disable(&priv->napi[RAVB_NC]);
>  	napi_disable(&priv->napi[RAVB_BE]);
>  
> +	netif_tx_disable(ndev);
> +
>  	/* Free all the skb's in the RX queue and the DMA buffers. */
>  	ravb_ring_free(ndev, RAVB_BE);
>  	if (info->nc_queues)
> -- 
> 2.43.0
> 

-- 
Kind Regards,
Niklas Söderlund
