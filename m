Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072095;
	b=s8zOL3QfnAuOU4SnerVmR9BpE67CzijZaPXfUSl3V4Tkz6NyMqNy3UTWdEv2JRHIjfh1
	 XokMKOr/OxKT7+kJ01NIJ/pU//r9xG5Mm1kWq4OJq+J3rE5XXRwoEKZp7Ub8HWldqDsD7
	 8+JT7jlTP8wOVfljbg1CbYjHpo8Jujo+bLyaXuohlQin0A89h/zxXksMUJS3bXiOG3cgY
	 8dX2KYwQLX2TaL3ITNTwr+OHnqM/DIg+/zI/1Lb0uCUI8iHzYKHUsI+KhH+iBgH5FS3Co
	 EPQcDEXxXkM2LItmuQIiK0rrGTG9rr4NJh4l5XSUXmEKnTs0nFazgljklgMV4B2cG8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072095;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iHemmekAF0Ivnsl4sCNmuGEnmuCWOWyH8PXvtwyjB98=;
	b=SYGV2sJSHh2YW3fuVEhnT7jrOGiSb0zYTy7KU4MK8dtu+0OC0c5vaEJAZT5HIzELx3Wl
	 R4ZmRLJzlnHoOJDmsF5gKzGJOGcrE/j4dTaUe40M1ZR4w026KO10azjZ24aw1wyztMOdT
	 +KMn9+FCEclVZcrZSpi00QUVYCJ7QbxGTi3kGo4cY25Nn3Rkr/14BflZgc9gGz7jL3J/Q
	 IgRdih60uXNlwbuKlP2GDKUlzhFwpnpqbDhGjMCnvX42GXr9EHaPEic4RaSpG42f0jRFt
	 nsPN0+5UeaXbXvfRl0pIXPs48qoJNLzmt04/PyTQp2z0JFfDKMga1PQXTgcH5QW/BBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTMpQAJ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E7F606A681;
	Thu, 24 Dec 2026 00:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTMpQAJ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF7E11F000D9;
	Thu, 24 Dec 2026 00:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798072095;
	bh=iHemmekAF0Ivnsl4sCNmuGEnmuCWOWyH8PXvtwyjB98=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YTMpQAJ7isPOt2iGOzERlyzcH1FXRurUG0CbB4eNNoAYMzr3c50xBCHtqbndWmwO5
	 aIXD/0hjdQlLNCzBgaguIjI5M5pxoNeVoCVnpu6mUmcttDSo9ga2vlrTfV32Mh7seL
	 JAmI41LREt//7ku1SnLBmbj6w6mXbznDHl/5bY/afMcaXlbeUS75GNrAPXtSKws9X7
	 Hd5pJKATkr6CCmHy2IhzpO6bxBD2Nlf4NNgEqtJ8sFXNcbKTP8u8GhvhGsgIKPD5dy
	 +cGwC1rjto6ClR+0D8kezH9PcLhgqZ0iq7WXog/R3jPpOpqHkUM0SJd8c/Wei37z6R
	 PuLMOvneyVozg==
Subject: Re: [PATCH net 2/2] net_failover: Use rtnl_dereference() in
 RTNL-protected paths
From: netdev-bot+sashiko@kernel.org
To: runyu.xiao@seu.edu.cn
Cc: sridhar.samudrala@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, jianhao.xu@seu.edu.cn,
 stable@vger.kernel.org
Date: Thu, 24 Dec 2026 00:28:14 +0000
Message-ID: <179807209441.179043.11342353351700849928@kernel.org>
In-Reply-To: <20261220102809.4083760-3-runyu.xiao@seu.edu.cn>
References: <20261220102809.4083760-3-runyu.xiao@seu.edu.cn>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete and the commit message claims more than it
  does.

Pre-existing issues:
- [High] This patch did not introduce this problem, but it is a reachable
  use-after-free with the same root cause.

--

net_failover: Use rtnl_dereference() in RTNL-protected paths

This patch changes rcu_dereference() to rtnl_dereference() in
net_failover_vlan_rx_add_vid(), net_failover_vlan_rx_kill_vid(),
net_failover_compute_features() and net_failover_destroy(). It also takes
rtnl_lock() earlier in net_failover_destroy(), before the
failover->failover_dev dereference. The goal is to remove the suspicious
RCU usage warnings seen under CONFIG_PROVE_RCU.

> diff --git a/drivers/net/net_failover.c b/drivers/net/net_failover.c
> index 9ed10ac78db93..6d294346237e0 100644
> --- a/drivers/net/net_failover.c
> +++ b/drivers/net/net_failover.c

[ ... ]

> @@ -798,13 +798,13 @@ void net_failover_destroy(struct failover *failover)
>  	if (!failover)
>  		return;
>  
> -	failover_dev = rcu_dereference(failover->failover_dev);
> +	rtnl_lock();
> +
> +	failover_dev = rtnl_dereference(failover->failover_dev);
>  	nfo_info = netdev_priv(failover_dev);
>  
>  	netif_device_detach(failover_dev);
>  
> -	rtnl_lock();
> -
>  	slave_dev = rtnl_dereference(nfo_info->primary_dev);
>  	if (slave_dev)
>  		failover_slave_unregister(slave_dev);

[Severity: High]
Is the unbind path really free of RCU warnings after this change?

Further down, net_failover_destroy() calls failover_unregister(failover)
while holding only rtnl_lock(). That function still reads the same field
with a plain rcu_dereference():

net/core/failover.c:failover_unregister() {
	...
	failover_dev = rcu_dereference(failover->failover_dev);
	...
}

No rcu_read_lock() is held on this path, and holding rtnl_mutex does not
satisfy rcu_read_lock_held().

With CONFIG_PROVE_RCU, wouldn't every teardown still print a suspicious
RCU usage warning? That covers virtio-pci unbind through
virtnet_remove()->net_failover_destroy()->failover_unregister(), and the
virtnet_probe() error paths as well.

failover_get_bymac() in the same file already reads this field with
rtnl_dereference().

The commit message says:

    Before this patch, all seven dereference sites triggered "WARNING:
    suspicious RCU usage" during device registration, VLAN add/del (ip
    link add/del type vlan id 10), and virtio-pci unbind. After applying
    this patch, all operations completed with zero RCU or lockdep
    warnings (debug_locks=1).

The companion patch "net_failover: Initialize stats_lock in
net_failover_create()" says its zero-warning result also needed "the
failover_unregister() fix". That change is not in this two-patch series
and is not in the tree.

This patch is tagged for stable. Should failover_unregister() also be
converted to rtnl_dereference() in this series? If not, could the commit
message mention the dependency?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. The
same root cause shows up in the data path, in net_failover_select_queue():

drivers/net/net_failover.c:net_failover_select_queue() {
	...
	primary_dev = rcu_dereference(nfo_info->primary_dev);
	if (primary_dev) {
		const struct net_device_ops *ops = primary_dev->netdev_ops;

		if (ops->ndo_select_queue)
			txq = ops->ndo_select_queue(primary_dev, skb, sb_dev);
		else
			txq = netdev_pick_tx(primary_dev, skb, NULL);
	...
}

Can this run without any RCU read-side section held? With
PACKET_QDISC_BYPASS, packet_xmit() does:

	return dev_direct_xmit(skb, packet_pick_tx_queue(skb));

packet_pick_tx_queue() calls ops->ndo_select_queue() from preemptible
process context (tpacket_snd()/packet_snd() via sendmsg). This happens
before __dev_direct_xmit() disables BH. Nothing on this path takes
rcu_read_lock() or holds a reference on the slave device.

Meanwhile, unregistering the primary VF (the normal hot-unplug flow during
live migration) runs net_failover_slave_unregister():

	RCU_INIT_POINTER(nfo_info->primary_dev, NULL);
	...
	dev_put(slave_dev);

The synchronize_net() calls in unregister_netdevice_many_notify() do not
wait for a reader that is outside any RCU read-side section.

On CONFIG_PREEMPT_RCU kernels, could a sender be preempted right after
loading primary_dev? If the slave is freed in that window, the sender
would then read primary_dev->netdev_ops from freed memory and make an
indirect call through it.

On the regular __dev_queue_xmit()->netdev_core_pick_tx() path, only
rcu_read_lock_bh() is held. That keeps the object alive, but it does not
satisfy the lockdep check in rcu_dereference(). So PROVE_RCU would also
warn on multi-queue transmit through the failover device.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220102809.4083760-1-runyu.xiao%40seu.edu.cn
