Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241534;
	b=GGHf6GI9CCoA5rc6oWp0kO0JGUqlozzW/UgV37qR01uOeFng3BDZMJAjPOtBLqoQv2D8
	 yJQ3MCt/a6yE9UwQ1XXBnIb76dut6aZVnAChzZrbsvDLi9jvhHFfkzf6FdK83QUr/yfhU
	 hvIMfPsqqq30JljCAymBvD/xIrA9XibmycH4xBOcPZ6c8CZdqpGdTtGb2bjzrAR6uqXb+
	 bkOQSN/347uAbdZN8WJiRjv2BCKiGvVmiqUVrrl+KR3Hp7rBZn4gRXXGP5857Qm4S3LhF
	 EXRo85akorC9qEiK4PJBeRPCiqRZGyWFeuEfg3yXogR61f4eAFFnfOCPWmqWp9HLckg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241534;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9Bn5XDELwi5R7EP2LhMit34Jm4rYKJ3LNBFn0jcIR00=;
	b=DcFMSiRvHfNndOoxnipgQVrGKMwTsSv8/QTF2A9dahdEXUCuu14IgnTtqJcaWt6d+qdH
	 SrFdt8zSrsWbufASdprqd9iyPJ6v5bm1UZAFwZhdyi2XJijA1gN9lVlfobUYipD3BqDud
	 hAFP8KKjKOdRns/pbkzfq/rnQ4S4nAx2GoZ6JJdcaEynQks/0ws45pZ1uxZwY34UnEQG+
	 7NMbw0xXBn8oi9pI6PuMJ9bJhG6hSpw7pUvPaKUIfJIL38DrvggnXCZDRnkR/+nLNgE2t
	 ZPJ1s0Btkjl0Huxp1g7kthUouk73KXB608QinaXROyl0ZXXFJ2+5tWDIlh6F8/p2SJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQtjkFBR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3217E606A329;
	Mon, 14 Dec 2026 09:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQtjkFBR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1904C1F01564;
	Mon, 14 Dec 2026 09:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241533;
	bh=9Bn5XDELwi5R7EP2LhMit34Jm4rYKJ3LNBFn0jcIR00=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OQtjkFBR85h+2MwFtPp/Xxf39vv8IUJ3uM5fmkh/qZHfe8QaN4CoiWVLrfKkcBEkw
	 QpA+0ZB3txUikRhX/zN80jOLK9o/hPit61QBiD7ViO1Hinnzm+x1QkbjmKFsgwP0OU
	 Rcyg54g96m1VQksu2miNXMrFvInx18gpjYD7757J/w3ei6IdypQYi6iwiFRe6T31SC
	 YZxZpCqqdJJxNyox9DrBAlvZ3sjylxzNx9Zd85hbqTPkUtkzV7emB4ZYbZYwq0FWh6
	 S/ZXa4F2nxD4ALomRmtHE1gKMDDpaK1ReeLDV8f65QOJWaNBITLqDTosEXJvQ8gtul
	 sDEHA+de+KViw==
Subject:
 Re: [PATCH net] xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
From: netdev-bot+sashiko@kernel.org
To: atharva.a.vartak@gmail.com
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, davem@davemloft.net,
 horms@kernel.org, netdev@vger.kernel.org, ipsec@lists.linux.dev,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 14 Dec 2026 09:45:32 +0000
Message-ID: <179724153265.3136.13963963696474814314@kernel.org>
In-Reply-To: <20261210081220.971668-1-atharva.a.vartak@gmail.com>
References: <20261210081220.971668-1-atharva.a.vartak@gmail.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 1 · High: 2 · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] xfrm: UAF in xfrm_dev_resume() after ndo_stop() and
  ndo_uninit()
- [High] If the TX queue never wakes up, the new device reference on an
  skb in the per-CPU xfrm backlog is never released.
- [High] validate_xmit_xfrm() assumes every -EINPROGRESS from
  x->type_offload->xmit() means the skb will come back through…

Pre-existing issues:
- [Medium] This problem was not introduced by this patch, and no concrete
  driver is shown to be affected.

--

xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto

This patch takes a net_device reference with dev_hold() in
validate_xmit_xfrm() before calling the offload xmit that may complete
asynchronously. The reference is dropped in xfrm_dev_resume() after a
successful transmit, or in the esp_output_done() error paths. The goal is
to keep xfrm_dev_resume() from using a freed skb->dev when async ESP crypto
completes after the device has been unregistered.

> diff --git a/net/xfrm/xfrm_device.c b/net/xfrm/xfrm_device.c
> index 3bbb970cd337f..d02b7b19e4a80 100644
> --- a/net/xfrm/xfrm_device.c
> +++ b/net/xfrm/xfrm_device.c
> @@ -179,15 +179,18 @@ struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t featur
>  
>  		xo->flags |= XFRM_DEV_RESUME;
>  
> +		dev_hold(dev);
>  		err = x->type_offload->xmit(x, skb, esp_features);
>  		if (err) {
>  			if (err == -EINPROGRESS)
>  				return ERR_PTR(-EINPROGRESS);

[Severity: High]
Can this leak the reference on dev when the SA uses TCP encapsulation?

This return keeps the reference because it assumes every -EINPROGRESS
means esp_output_done()->xfrm_dev_resume() will run later. However,
esp_output_tail() also returns -EINPROGRESS when crypto_aead_encrypt()
succeeds synchronously on an espintcp SA:

net/ipv4/esp4.c:esp_output_tail() {
    ...
	if (!err && x->encap && x->encap->encap_type == TCP_ENCAP_ESPINTCP)
		err = esp_output_tail_tcp(x, skb);
    ...
}

net/ipv4/esp4.c:esp_output_tail_tcp() {
    ...
	/* EINPROGRESS just happens to do the right thing.  It
	 * actually means that the skb has been consumed and
	 * isn't coming back.
	 */
	return err ?: -EINPROGRESS;
}

On this path no AEAD completion callback runs, so neither
esp_output_done() nor xfrm_dev_resume() calls dev_put().

esp_xmit() and esp6_xmit() reach esp_output_tail() on the CRYPTO_FALLBACK
path. That happens when validate_xmit_xfrm() strips NETIF_F_HW_ESP for a
rerouted GSO skb or on sequence overflow, or when esp-hw-offload is turned
off with ethtool. Neither xfrm_dev_state_add() nor drivers such as
netdevsim and ixgbe reject x->encap for crypto offload states.

The segment-list loop below has the same problem. Its final -EINPROGRESS
else branch also skips dev_put(), so one reference would leak per segment.
The IPv6 path (esp6_output_tail()->esp_output_tail_tcp()) looks the same.

Wouldn't the leaked reference leave the device stuck in
netdev_wait_allrefs_any() at unregister time?

[ ... ]

> @@ -495,6 +501,8 @@ void xfrm_dev_resume(struct sk_buff *skb)
>  		skb_queue_tail(&sd->xfrm_backlog, skb);
>  		raise_softirq_irqoff(NET_TX_SOFTIRQ);
>  		local_irq_restore(flags);
> +	} else {
> +		dev_put(dev);
>  	}
>  	rcu_read_unlock();
>  }

[Severity: Critical]
Does holding a reference on dev here actually make xfrm_dev_resume()
safe once the device is being unregistered?

dev_hold() only delays free_netdev() until netdev_run_todo() sees the
refcount drop in netdev_wait_allrefs_any(). It does not stop
unregister_netdevice_many_notify() from running __dev_close_many()
(ndo_stop), dev_shutdown(), the NETDEV_UNREGISTER notifiers and
ndo_uninit() while the skb is still sitting in cryptd.

When the completion fires afterwards,
esp_output_done()->xfrm_dev_resume() calls netdev_core_pick_tx(),
which may invoke ndo_select_queue(). It then calls
dev_hard_start_xmit() whenever the txq is not stopped. Nothing checks
netif_running(dev) or dev->reg_state first.

Looking closer at macvlan and vxlan, this doesn't seem theoretical.

macvlan_stop() does not stop the TX queues, while macvlan_uninit() does
free_percpu(vlan->pcpu_stats) and can call macvlan_port_destroy(). A
late macvlan_start_xmit() would then go through macvlan_queue_xmit()
using vlan->port and update this_cpu_ptr(vlan->pcpu_stats), which is a
write to freed per-CPU memory.

vxlan_uninit() calls rhashtable_destroy(&vxlan->fdb_hash_tbl) and
vxlan_vnigroup_uninit(), again with the queues left running, so a late
vxlan_xmit()->vxlan_find_mac_tx() would walk a destroyed table.

An unprivileged user inside a user+net namespace can create both
devices and a software ESP SA backed by cryptd. Deleting the device or
exiting the netns while encryption is in flight therefore looks
reachable without privileges.

So on these drivers the patch moves the UAF from the struct net_device
to the driver-private state. For drivers that do stop their queues in
ndo_stop(), it ends up in the xfrm_backlog retry loop described above.

Would it be enough to test netif_running(dev) inside the existing
rcu_read_lock() section in xfrm_dev_resume(), and drop the skb with a
dev_put() when the device is down? That would rely on the
synchronize_net() that follows clearing __LINK_STATE_START on the
close path. Or is there a better place to flush these in-flight skbs
at unregister time?

[Severity: High]
Does anything release this reference if the TX queue never wakes up?

The commit message says:

  When xfrm_dev_resume() re-queues the packet to xfrm_backlog because
  the TX queue is busy, the reference is kept until the backlog
  retry successfully transmits.

The only consumer of sd->xfrm_backlog is xfrm_dev_backlog(), called from
net_tx_action(). It just calls xfrm_dev_resume() again:

	while (!skb_queue_empty(&list)) {
		skb = __skb_dequeue(&list);
		xfrm_dev_resume(skb);
	}

It has no device state check, no retry limit and no drop path.

Nothing else cleans up these skbs either. flush_backlog() only walks
input_pkt_queue and process_queue. dev_cpu_dead() neither migrates nor
frees xfrm_backlog. So nothing purges these skbs when the device is
unregistered or the CPU goes offline.

For example, with a software ESP SA using cryptd over a tun device:

validate_xmit_xfrm()
    dev_hold(dev)
    esp_xmit() returns -EINPROGRESS
ip link set tun0 down
    tun_net_close() stops all TX queues
esp_output_done()
    xfrm_dev_resume()
        netif_xmit_frozen_or_stopped(txq) is true
        skb re-queued to xfrm_backlog, reference kept
net_tx_action()->xfrm_dev_backlog()->xfrm_dev_resume()
    re-queued again, indefinitely

Deleting tun0 or exiting the netns would then wait forever in
netdev_wait_allrefs_any() ("unregister_netdevice: waiting for tun0 to
become free"). In the netns exit case this would also stall cleanup_net().

Before this patch, the same sequence was the use-after-free being fixed.
On this path, the patch seems to turn the UAF into a permanent reference
hold.

Would this need a purge of xfrm_backlog entries for a device being
unregistered, and at CPU-dead time, with a matching dev_put()? The other
option would be to release the reference before re-queueing.

[Severity: Medium]
This isn't a bug introduced by this patch, but should xfrm_dev_resume()
check netif_running() or reg_state before calling into the driver?

xfrm_dev_resume() runs from the async crypto completion, outside the
original __dev_queue_xmit() RCU-BH section. The only check before
dev_hard_start_xmit() is netif_xmit_frozen_or_stopped(txq):

	txq = netdev_core_pick_tx(dev, skb, NULL);

	HARD_TX_LOCK(dev, txq, smp_processor_id());
	if (!netif_xmit_frozen_or_stopped(txq))
		skb = dev_hard_start_xmit(skb, dev, txq, &ret);

The synchronize_net() in dev_deactivate_many() does not wait for pending
crypto requests. So ndo_start_xmit could be entered after ndo_stop, or
after ndo_uninit during unregister, on a driver that does not stop its
queues.

The new dev_hold() only pins the struct net_device allocation and does
not order against teardown.

No in-tree driver has been found that actually dereferences freed
resources here. vxlan, ip_tunnel and wireguard looked safe, so this may be
theoretical.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210081220.971668-1-atharva.a.vartak%40gmail.com
