Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348137;
	b=3Lzex2TC3HAMomT87zC3Svw1DlsiHTXE5JZ9QCQYS47D4fRPzacKhMepLQsIFzEvZ4rQ
	 mM7kV80XGDBMCasMxRZO6Hyag/x4g260t6z7UF/PufafCov2ieE5irM59QIjgozd+2RJE
	 lyQ7IDJ66gjlXGMHs31ZhvexJMWnW7eDFQM3kH8KR7BCg0EDkBpQqO8tXwBQZ+5jtWq7z
	 Qi8H+7ihkZJLHCWLC/ozqh/z/ovafbXy1q3NVl1ZXQ8E8ooIkqI4hsKCHAtfw3s1wdK6v
	 IaxdlKoNgo0uDTnFfuqN5CSsj4KhRPMNDWu2GJqn3nYdAU/ha/y3dgThQFcxZ7BM7Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348137;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CbONrOGNqKvPysE5j+mzxiE+aGoio/O/5dHPjHVB2nE=;
	b=lpPx+KbQTT1N6+1gtL0aaUPDpczJ69Xz5XXw2GbYcXrb4y0Q7sHVCn+lYlYldJNaicDS
	 g5tdAsnZccXlMV6a3isAwYeD1csvnr4KlaKUvrQVP4wr4ODBXN3byJ7Z1KF9SlnIsfeti
	 39zVHqfoA3LESRfeVgsUb/rLpIH6frdji2dFULQmiPzyMVjKg+QJ1p9o6X4XXXZj1qZvG
	 ay45QHJa6Xdcm5ymPHfcxKkHtS0hcZYS6Q8PnT+FBXkgfaJNe2rVXeAVCf/w2qQEogrM6
	 OfDbSkUe8aWMe0yCCFDI1kBB57pjK6aGln4a2IXBK438qeFNpuN+wlpyYjTok4OEFIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaCY2EtD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DF4606A332;
	Tue, 15 Dec 2026 15:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaCY2EtD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5231F01D5E;
	Tue, 15 Dec 2026 15:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348137;
	bh=CbONrOGNqKvPysE5j+mzxiE+aGoio/O/5dHPjHVB2nE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VaCY2EtDuBwxxxLommo4XFR0YgX/9cg8p8ACfDRjqXUwiwIL7FWP9xeugEn4n13qm
	 TYBDka4oYOQYGVKr/NxRgM1xrWSNfzJg2g5bvlM34LRjmHqcPEyNeTlBVuKNxT761o
	 e6V+1FT7VrJB44L9Bh/olqF5H6I3N1sl+yUFUO0mrTXdo9zVJl7XMJplxsBOTI5iRh
	 yUUrROWORi9EFu8vsD0eBbFJ4pxYEmWBaP4SZLy2vPLSM8iXTsH66bmONi2e8UFcqI
	 /279BWkwyJsIN9c1dbgZ8wk61sg1pRDiCk7+tyDUExHzESbLUKX06MAku0Vjtrvwd1
	 AtPrJJE2Yo1Zg==
Subject:
 Re: [PATCH net] rionet: initialize per-net state before register_netdev
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 alexandre.bounine@idt.com, akpm@linux-foundation.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 15 Dec 2026 15:22:16 +0000
Message-ID: <179734813627.3136.2044909817035695854@kernel.org>
In-Reply-To: <20261211145715.1650779-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211145715.1650779-1-yuanfuxie@stu.pku.edu.cn>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 (2) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch moves `nets[netid].ndev = ndev;` before
  rionet_setup_netdev().

Pre-existing issues:
- [High] rionet_remove_dev() (drivers/net/rionet.c) never checks that
  nets[netid] was set up before it runs…
- [High] rionet_start_xmit() takes a 16-bit destid from bytes 4-5 of the
  packet's destination MAC (RIONET_GET_DESTID).

--

rionet: initialize per-net state before register_netdev

This patch moves the initialization of nets[netid].peers, .lock, .nact
and .ndev in rionet_add_dev() so it runs before rionet_setup_netdev().
That way rionet_open() can't run against zeroed per-net state after
register_netdev(). The patch also clears nets[netid].ndev on the setup
failure path.

> diff --git a/drivers/net/rionet.c b/drivers/net/rionet.c
> index 64b5d0a8ae4a4..4da4bb69c83de 100644
> --- a/drivers/net/rionet.c
> +++ b/drivers/net/rionet.c
> @@ -579,18 +579,19 @@ static int rionet_add_dev(struct device *dev, struct subsys_interface *sif)
>  			goto out;
>  		}

[Severity: High]
This isn't a bug introduced by this patch, but rionet_remove_dev() has
the same problem of using per-net state before it is initialized.

rionet_add_dev() has two earlier exits: the !is_rionet_capable() check
and the alloc_etherdev() failure just above. Both return before
INIT_LIST_HEAD() and spin_lock_init(), so nets[netid].peers and
nets[netid].lock stay all-zero.

The driver core ignores the return value of add_dev.
bus_remove_device() and subsys_interface_unregister() (from
rionet_exit() on rmmod) still call remove_dev for every rio_dev:

drivers/base/bus.c:
	list_for_each_entry(sif, &sp->interfaces, node)
		if (sif->remove_dev)
			sif->remove_dev(dev, sif);

Before it uses the per-net state, rionet_remove_dev() only checks
dev_rionet_capable(rdev):

drivers/net/rionet.c:rionet_remove_dev() {
	if (!dev_rionet_capable(rdev))
		return;

	spin_lock_irqsave(&nets[netid].lock, flags);
	list_for_each_entry(peer, &nets[netid].peers, node) {
		if (peer->rdev == rdev) {
	...
}

With peers.next == NULL, the first entry is peer == NULL. That isn't
equal to &nets[netid].peers, so peer->rdev is read at address 0x10.

Can this oops on hot-removal or rmmod for a rionet-capable remote
device on such a net? With CONFIG_DEBUG_SPINLOCK, the zeroed lock would
also report spinlock bad magic first.

Would it close both this case and the rionet_open() case to initialize
every nets[i].peers and nets[i].lock once in rionet_init()? Checking
nets[netid].ndev in rionet_remove_dev() might also work.

>  
> +		INIT_LIST_HEAD(&nets[netid].peers);
> +		spin_lock_init(&nets[netid].lock);
> +		nets[netid].nact = 0;
> +		nets[netid].ndev = ndev;
> +
>  		rc = rionet_setup_netdev(rdev->net->hport, ndev);
>  		if (rc) {
>  			printk(KERN_ERR "%s: failed to setup netdev (rc=%d)\n",
>  			       DRV_NAME, rc);
>  			free_netdev(ndev);
> +			nets[netid].ndev = NULL;

[Severity: Medium]
The nets[netid].ndev = ndev store now happens before
rionet_setup_netdev(). The pointer is published before
nets[netid].active is allocated and before register_netdev() runs.
Could this widen a race with rionet_remove_mport()?

rionet_remove_mport() treats any non-NULL nets[id].ndev as a live,
registered device:

drivers/net/rionet.c:rionet_remove_mport() {
	if (nets[id].ndev) {
		ndev = nets[id].ndev;
		netif_stop_queue(ndev);
		unregister_netdev(ndev);

		free_pages((unsigned long)nets[id].active, ...);
		nets[id].active = NULL;
		free_netdev(ndev);
		nets[id].ndev = NULL;
	}
}

It runs from rio_unregister_mport()->device_unregister(&port->dev)
under the rio_mport class mutex. rionet_add_dev() runs under the
rio_bus subsys mutex, so the two are not serialized.

rio_net_remove_children() walks device_for_each_child(&net->dev). A
device being added is only linked into the parent's klist_children
after bus_probe_device() returns.

So the first rio_dev on a net could still be inside rionet_add_dev()
when rionet_remove_mport() runs. One example is a device added through
the rio_mport_cdev RIO_DEV_ADD ioctl, which mport_cdev_remove() does
not drain.

In that window, could rionet_remove_mport() free a net_device that
rionet_setup_netdev() is still setting up or registering?

On this failure path, free_netdev(ndev) runs before nets[netid].ndev is
cleared. Could rionet_remove_mport() then unregister and free an ndev
that was already freed? The commit message says "so no dangling
net_device pointer is left behind", but that only holds once the NULL
store has run.

The code before this patch had a narrower version of this race. This
patch makes the window wider and adds the free-then-clear ordering.

rionet_open() only depends on nets[netid].lock and nets[netid].peers.
The if (!nets[netid].ndev) check in rionet_add_dev() is serialized by
the bus mutex. Would it work to keep the ndev store after a successful
rionet_setup_netdev()? If not, could nets[netid].ndev at least be
cleared before free_netdev() is called?

>  			goto out;
>  		}
> -
> -		INIT_LIST_HEAD(&nets[netid].peers);
> -		spin_lock_init(&nets[netid].lock);
> -		nets[netid].nact = 0;
> -		nets[netid].ndev = ndev;
>  	}

[ ... ]

[Severity: High]
This isn't a bug introduced by this patch, but rionet_start_xmit()
seems to index nets[].active without a bounds check:

drivers/net/rionet.c:rionet_start_xmit() {
	...
	} else if (RIONET_MAC_MATCH(eth->h_dest)) {
		destid = RIONET_GET_DESTID(eth->h_dest);
		if (nets[rnet->mport->id].active[destid])
			rionet_queue_tx_msg(skb, ndev,
					nets[rnet->mport->id].active[destid]);
	...
}

destid is the 16-bit value from bytes 4-5 of the destination MAC.
rionet_setup_netdev() sizes active[] as sizeof(void *) *
RIO_MAX_ROUTE_ENTRIES(mport->sys_size). That is 256 entries when
sys_size == 0, which is what tsi721 sets.

Can a destination MAC of 00:01:00:01:xx:yy with destid >= 512 read past
the page that holds active[]?

If the value read is non-NULL, it is used as a struct rio_dev pointer
in rionet_queue_tx_msg()->rio_add_outb_message()->
tsi721_add_outb_message(), which dereferences rdev->destid.

The destination MAC can come from the neighbour table. A RapidIO peer
answering ARP over rionet could set it, and a local CAP_NET_RAW user
could send such a frame directly.

The multicast branch in the same function already limits its loop to
RIO_MAX_ROUTE_ENTRIES(rnet->mport->sys_size).

rionet_dbell_event() uses the u16 doorbell sid in the same unchecked
way:

	} else if (info == RIONET_DOORBELL_LEAVE) {
		spin_lock(&nets[netid].lock);
		if (nets[netid].active[sid]) {
			nets[netid].active[sid] = NULL;
			nets[netid].nact--;
		}

Could this turn into an out-of-bounds write if the mport driver reports
a sid >= 256 on a small system?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211145715.1650779-1-yuanfuxie%40stu.pku.edu.cn
