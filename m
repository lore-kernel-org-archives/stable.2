Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616033;
	b=oiADVR+UbQPNinP5PtnTPAXuXwguc/GhF/09uVmgcVDgKGiZ/yDn+9CbBELiEYOymz4s
	 +3nqLP5w87ZykaX67oCuc3sXC+oFFtq8IGHjNAnF7Ep2ghQw75xFYGiWEnP/13z5CHjqm
	 msz10o8fHh5lLiCRzRv455pmXcAHZWnEezbBouFFthZTCZPrVVuVmml70kJ22IvXCJNmM
	 iGekQ4hN5Iwwe6GJkKK1yEfmd0+8X5qlohF0wAPZ/1jkHUMwPwYchIb8V6nQUDB9D3gMj
	 34M+9tRp4FZvOcCf0HdoKSwnqelIg8+ctkS/AngD9/GFbkZz5qZpxfcBCl3azszKIdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616033;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ban0HeenFqIh6CdMH0TSom1CSNgKpo/fy6Rt5/hVJ+8=;
	b=4Qr5vW0XjPTn9nJewo6m45ZqvqjlFTEoJlFKYyKDZjZz/250byy/SaZBp9WEewxRCxjF
	 J/1SstXoAwFSuUH6MIOxTVT0fihbSzQr0PD7FrH6C14ojWYIaS38zTD2UlOAJGqswmasY
	 fDkSDqzkr3QoyKx6YjCzXyL+kiDuf2LpSxikrG2+7Sph4cAVZM1+AbuMxiviLAZVN08u2
	 4tcMqTXxfn5w7UP1CWMovVR47i8VMmC1Vw7OY1d4gzy9UiT+jxfXb5ivLhDYiNhk+doks
	 zZ64DHSsKHyrzTLz3i0+MVAJ23oUHKZ+zPZ1zpEeZeVx2u8DOAr1KgNqGaU7g/t1yTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jRDYYM7/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5769606A31F;
	Wed, 30 Dec 2026 07:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRDYYM7/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841721F000D9;
	Wed, 30 Dec 2026 07:33:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616033;
	bh=ban0HeenFqIh6CdMH0TSom1CSNgKpo/fy6Rt5/hVJ+8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jRDYYM7/O4sQ7A2F1v3I+KjT6KTZxmrvokCl0Su9bgPywRR0oagQ4knPbmShVrRc5
	 oVzR/rEIC6+mtEOQk6jLHLkIGdFGVRjEq07uvJVNoxm3HTolWw7gDg9XDrr54hHtCF
	 jyJE5LZG6FCYNv2atSQhKDKzbBRsa3E237jsTOJ0+ZR4r35+gy9lKIcIKU60Qz1jdn
	 l/dwSoZ5+eu7DAVGy+Kn4IBCGwlnO7Bu2Q88DzxPPpNeQsSbXq+4E7xWjynP1dhhRV
	 f/Nk77eHv6QX/luhbB3ibMc3/z319Fco4oLBDkQ4QacrCp/GnRZCWL/eYxDbGowdZd
	 0A2VndDOH3uOA==
Subject:
 Re: [PATCH net] net: xilinx: axienet: fix ethtool stats buffer overflow
From: netdev-bot+sashiko@kernel.org
To: zhangminghui01@kylinos.cn
Cc: radhey.shyam.pandey@amd.com, suraj.gupta2@amd.com, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, michal.simek@amd.com,
 linux-arm-kernel@lists.infradead.org, sashiko-bot@kernel.org,
 stable@vger.kernel.org
Date: Wed, 30 Dec 2026 07:33:52 +0000
Message-ID: <179861603202.2435140.15249522542620579111@kernel.org>
In-Reply-To: <20261228073152.586872-1-zhangminghui01@kylinos.cn>
References: <20261228073152.586872-1-zhangminghui01@kylinos.cn>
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

Critical: 0 (1) · High: 1 (2) · Medium: 0 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The ethtool stats buffer overflow that this patch claims to fix
  is still reachable when the core has no statistics counters.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  dsa_conduit_get_ethtool_stats() uses a negative get_sset_count()…
- [High] This problem wasn't introduced by this patch, but axienet_open()
  discards the return value of axienet_device_reset(), so the interface…
- [High] This problem wasn't introduced by this patch, but on PREEMPT_RT
  axienet_get_stats64() can take a sleeping mutex in atomic context.
- [Medium] This problem wasn't introduced by this patch, but
  axienet_open() leaks the legacy DMA descriptor rings, the RX skbs and…
- [Medium] This problem wasn't introduced by this patch, but
  __axienet_device_reset() re-bases the statistics incorrectly after a…

--

net: xilinx: axienet: fix ethtool stats buffer overflow

This commit changes the data[] indices in axienet_ethtools_get_ethtool_stats()
so that the PFC and user defined counters are stored in data[4] to data[8],
matching axienet_ethtool_stats_strings[]. Previously data[4] and data[5] were
skipped, and data[9] and data[10] were written past the end of the buffer.

Link: https://lore.kernel.org/all/20260724141729.1126E1F000E9@smtp.kernel.org/

> diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> index 5b4998e2ca148..650bc1e48fc86 100644
> --- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> +++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> @@ -2402,11 +2402,11 @@ static void axienet_ethtools_get_ethtool_stats(struct net_device *dev,
>  		data[1] = axienet_stat(lp, STAT_TX_BYTES);
>  		data[2] = axienet_stat(lp, STAT_RX_VLAN_FRAMES);
>  		data[3] = axienet_stat(lp, STAT_TX_VLAN_FRAMES);
> -		data[6] = axienet_stat(lp, STAT_TX_PFC_FRAMES);
> -		data[7] = axienet_stat(lp, STAT_RX_PFC_FRAMES);
> -		data[8] = axienet_stat(lp, STAT_USER_DEFINED0);
> -		data[9] = axienet_stat(lp, STAT_USER_DEFINED1);
> -		data[10] = axienet_stat(lp, STAT_USER_DEFINED2);
> +		data[4] = axienet_stat(lp, STAT_TX_PFC_FRAMES);
> +		data[5] = axienet_stat(lp, STAT_RX_PFC_FRAMES);
> +		data[6] = axienet_stat(lp, STAT_USER_DEFINED0);
> +		data[7] = axienet_stat(lp, STAT_USER_DEFINED1);
> +		data[8] = axienet_stat(lp, STAT_USER_DEFINED2);

[Severity: High]
Can axienet_ethtools_get_ethtool_stats() still write past the ethtool buffer
when the core has no statistics counters?

The commit message says "axienet_ethtools_get_sset_count() reports 9", but
that only holds when XAE_FEATURE_STATS is set:

drivers/net/ethernet/xilinx/xilinx_axienet_main.c:axienet_ethtools_get_sset_count() {
	...
	case ETH_SS_STATS:
		if (lp->features & XAE_FEATURE_STATS)
			return ARRAY_SIZE(axienet_ethtool_stats_strings);
		fallthrough;
	default:
		return -EOPNOTSUPP;
	...
}

The plain ioctl path is fine, since ethtool_get_stats() bails out on a
negative count.

If the netdev is a DSA conduit, dsa_conduit_get_sset_count() clamps the
negative count to 0, so the buffer is sized for the switch port stats only.
The axienet callback is then called anyway:

net/dsa/conduit.c:dsa_conduit_get_ethtool_stats() {
	...
		mcount = ops->get_sset_count(dev, ETH_SS_STATS);
		ops->get_ethtool_stats(dev, stats, data);
	...
}

data[0] to data[8] are written with no slots reserved for them. If the CPU and
DSA ports report fewer than 9 stats in total, this goes past the requested
size. For example, vsc73xx_get_sset_count() returns 8, so with one CPU port
data[8] is out of bounds. The page rounding in vzalloc() would keep an overrun
of this size within the same page.

The other stats callbacks in this file, such as axienet_get_stats64() and
axienet_ethtools_get_pause_stats(), start with:

	if (!(lp->features & XAE_FEATURE_STATS))
		return;

Should this callback have the same check?

axienet_ethtools_get_strings() has the same gap. It copies all 9 strings even
when the count callback returned an error. Could it be covered as well?

[Severity: Critical]
This is a pre-existing issue and was not introduced by this patch, but can
dsa_conduit_get_ethtool_stats() in net/dsa/conduit.c use a negative count as a
buffer offset?

With an axienet conduit whose core lacks XAE_FEATURE_STATS, the count callback
returns -EOPNOTSUPP. The value is stored in mcount without a check and passed
on as size_t start:

net/dsa/conduit.c:dsa_conduit_get_ethtool_stats() {
	...
		mcount = ops->get_sset_count(dev, ETH_SS_STATS);
	...
		count = dsa_conduit_append_port_stats(dp->ds, dp->index,
						      data, mcount);
	...
}

net/dsa/conduit.c:dsa_conduit_append_port_stats() {
	...
	if (ds->ops->get_ethtool_stats)
		ds->ops->get_ethtool_stats(ds, port, data + start);
	...
}

With -EOPNOTSUPP being -95 on most architectures, data + start points 760
bytes before the vzalloc() buffer, and the switch driver writes its port stats
there. Running ethtool -S on the conduit is enough to reach this when the
switch reports at least one stat, and ETHTOOL_GSTATS does not need
CAP_NET_ADMIN.

dsa_conduit_get_sset_count(), dsa_conduit_get_strings() and
dsa_conduit_get_ethtool_phy_stats() all clamp a negative count to 0. Should
this path do the same?

A feature check in the axienet callback would not cover this case, because
mcount would still be negative.

[Severity: Medium]
This isn't a bug introduced by this patch, but is the subtraction reversed
where __axienet_device_reset() re-bases the statistics after a reset?

drivers/net/ethernet/xilinx/xilinx_axienet_main.c:__axienet_device_reset() {
	...
			lp->hw_stat_base[stat] +=
				lp->hw_last_counter[stat] - counter;
			lp->hw_last_counter[stat] = counter;
	...
}

The earlier axienet_stats_update(lp, true) call has already added the
outstanding delta to hw_stat_base.

If the reset cleared the hardware counters, hw_last_counter is then added a
second time. A counter at 100 with base 0 becomes base 100 before the reset,
and reads back as 200 after it.

If the counters kept running and advanced by k during the reset, the u32
subtraction wraps and 2^32 - k is added to the u64 base.

Only a counter that did not change across the reset comes out right. This
affects everything read through axienet_stat(), including the nine ethtool -S
values re-indexed here.

>  	} while (read_seqcount_retry(&lp->hw_stats_seqcount, start));

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but on
PREEMPT_RT can axienet_get_stats64() in
drivers/net/ethernet/xilinx/xilinx_axienet_main.c take a sleeping mutex in
atomic context through this same seqcount?

hw_stats_seqcount is tied to a mutex in axienet_probe():

	seqcount_mutex_init(&lp->hw_stats_seqcount, &lp->stats_lock);

On PREEMPT_RT, read_seqcount_begin() locks and unlocks that mutex when it sees
an odd sequence:

include/linux/seqlock.h:SEQCOUNT_LOCKNAME() {
	...
	if (preemptible && unlikely(seq & 1)) {
		__SEQ_LOCK(lockbase##_lock(s->lock));
		__SEQ_LOCK(lockbase##_unlock(s->lock));
	...
}

ndo_get_stats64 can be called where sleeping is not allowed. dev_seq_start()
holds rcu_read_lock() while a read of /proc/net/dev calls dev_get_stats(), and
bond_get_stats() calls dev_get_stats() on its slaves under both RCU and a
spinlock.

One possible sequence, on a core with XAE_FEATURE_STATS:

writer
axienet_refresh_stats() or __axienet_device_reset()
   mutex_lock(&lp->stats_lock)
   axienet_stats_update()
      write_seqcount_begin()        <- sequence is now odd

reader
dev_seq_start()
   rcu_read_lock()
dev_seq_show()
   dev_get_stats()
      axienet_get_stats64()
         read_seqcount_begin()
            mutex_lock(&lp->stats_lock)

If the writer is __axienet_device_reset(), the reader can stay blocked across
both read_poll_timeout() calls, each with a 50 ms limit, because stats_lock is
held for the whole reset.

Non-RT kernels are not affected, and the ethtool callback changed here runs in
sleepable context.

>  }

[Severity: High]
This isn't a bug introduced by this patch, but can axienet_open() bring the
interface up with NULL descriptor rings?

The result of axienet_device_reset() is overwritten before it is checked:

drivers/net/ethernet/xilinx/xilinx_axienet_main.c:axienet_open() {
	...
	ret = axienet_device_reset(ndev);
	axienet_unlock_mii(lp);

	ret = phylink_fwnode_phy_connect(lp->phylink, dev_fwnode(lp->dev), 0);
	...
}

In legacy DMA mode, axienet_device_reset() returns an error in two cases:

- __axienet_device_reset() times out, so axienet_dma_bd_init() is never called
- axienet_dma_bd_init() cannot allocate the rings or RX buffers, so it
  releases them and leaves the ring pointers NULL

axienet_open() can still go on to enable NAPI, request the interrupts and
return 0. The first transmitted packet then reaches
axienet_start_xmit()->axienet_check_tx_bd_space():

	cur_p = &lp->tx_bd_v[(READ_ONCE(lp->tx_bd_tail) + num_frag) %
			     lp->tx_bd_num];
	if (cur_p->cntrl)

and dereferences the NULL lp->tx_bd_v. axienet_rx_poll() has the same problem
with lp->rx_bd_v.

Should axienet_open() return the error from axienet_device_reset()?

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but does
axienet_open() leak the legacy DMA descriptor rings, the RX skbs and their DMA
mappings when a later step fails?

In legacy DMA mode, axienet_device_reset()->axienet_dma_bd_init() allocates
both rings, fills the RX ring with mapped skbs and starts the DMA engine.

If phylink_fwnode_phy_connect() then fails, axienet_open() returns directly:

drivers/net/ethernet/xilinx/xilinx_axienet_main.c:axienet_open() {
	...
	if (ret) {
		dev_err(lp->dev, "phylink_of_phy_connect() failed: %d\n", ret);
		return ret;
	}
	...
}

If axienet_init_legacy_dma() fails, for example because request_irq() fails,
the unwind only handles the work items and phylink:

err_phy:
	cancel_work_sync(&lp->rx_dim.work);
	cancel_delayed_work_sync(&lp->stats_work);
	phylink_stop(lp->phylink);
	phylink_disconnect_phy(lp->phylink);
	return ret;

Neither path calls axienet_dma_bd_release(). The next open overwrites
lp->tx_bd_v and lp->rx_bd_v, so the earlier allocations can no longer be
freed.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228073152.586872-1-zhangminghui01%40kylinos.cn
