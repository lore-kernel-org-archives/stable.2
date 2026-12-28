Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798417968;
	b=3gi+ArEBD1T+I9NJI4ingFLbRb+PcPvOpC0riX43kmTONfZzzSeVC6weEHbAZyc+Plz3
	 iXzew6U3J0Pw5LbbDwdD/kPaZeMfOBKNW4dJ3uS5nzAMO6L7jOmYVdu86YFqj2gatu+Jw
	 OD58NGzFtOullqYLjxNFlD4+lK1m0Lz7YWJCl7ypgvB9UnaGtENjpk12qB2KM21VAuzth
	 xbvpcu4qcVz3YY5b2jhk6VxAQJt7yS8mg9dGggO6ZWJq9g1WQ7neQaKUwu9yBYm0BRZA0
	 wS/GAWAWFTyBD6mcE2X1MWJmIo4x7T7zzj+tuwUrQIarF+bDVubaVL5XpRvcV5dr7Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798417968;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FeKLzwU2CwqCgqaRZxtDps+Uq/mq6lXVeRGimfvkTT0=;
	b=yLUtdEU+br5TO6S1YLwmJi2PbUJNjXFHLdxtQHovz39jZSDaYPZ/IvqGMs17rZ7A9YWy
	 fZ70vRBRae0r3MvW+UBY89wHMEpDqzIQUOoL6y5XUbqiJ75qLQk3/oSfbuwFLjtHPU6CY
	 IqO43wfLEh6WQ+dd9mV1xgXZEYyGhbnvx955bvJgq8j3PkOrthm1kCOd/upeYGLBcHnNg
	 uqzQGoOGK8T2Yb2FCuu29B3+Jzvzea2pf0z6U598qEXndD/uQFf5Df3nfad0ak+oKUPAG
	 3uB2gme4Hw9ToQxoPsxQXML+aGWGeqY0j0sBG05/vGZ+n0TFGNb1mILEwXoKxEEJ+bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDwh99Wi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A42606A31F;
	Mon, 28 Dec 2026 00:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDwh99Wi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E08C1F000D9;
	Mon, 28 Dec 2026 00:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798417967;
	bh=FeKLzwU2CwqCgqaRZxtDps+Uq/mq6lXVeRGimfvkTT0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CDwh99WifQY57bqGuydfsLpnMwi0K/rLLbd8W29+IrojGCkKXR46oJbcwy9M/PyKv
	 ByUJqR7jq9lr8a3pBIDsnN6EgryKqLvpX1uHEzY5iz0aH7tDEK6FgfXBvGinQBOGhe
	 ZRuyyvW/HsEiagFEcHX/flUIJsT1Lype3ofg/8X+sIGArNQINjHQApaBDeKXkn3vNV
	 ics2z+L0nUHav5UvYiQtIPG0tWEMF+DN2nEdeZZfZga0KdJCSyJu5qZcfJG9F3NSZX
	 bEwz/ivc7kujNBtHJuNUfLu7+iAImcD1xk4zc77jEJ8sC/sstiQ9dm8avqIw5vrajn
	 wYA27FyNWXHyA==
Subject:
 Re: [PATCH net v2 2/2] gve: Move XPS configurations to preserve user settings
From: netdev-bot+sashiko@kernel.org
To: joshwash@google.com
Cc: netdev@vger.kernel.org, hramamurthy@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 jordanrhee@google.com, willemb@google.com, przemyslaw.kitszel@intel.com,
 maolson@google.com, amaan.cheval@gmail.com, nktgrg@google.com,
 horms@kernel.org, jeroendb@google.com, awogbemila@google.com,
 csully@google.com, eugenehlee@google.com, stable@vger.kernel.org
Date: Mon, 28 Dec 2026 00:32:46 +0000
Message-ID: <179841796616.179043.9278933439432256707@kernel.org>
In-Reply-To: <20261224001915.287248-3-joshwash@google.com>
References: <20261224001915.287248-3-joshwash@google.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The default XPS maps and the MSI-X vector affinities in gve
  can diverge after CPU hotplug, so the 1-to-1 TX/IRQ CPU match claimed…
- [Low] gve_set_xps_mappings() ignores the return value of
  __netif_set_xps_queue() and then unconditionally sets…
- [Low] gve_probe() now sets the real TX/RX queue counts to the initial
  configured counts before register_netdev(), so only those queues get…
- [Low] On reset paths that do not hold rtnl_lock, gve_queues_start() can
  silently overwrite an XPS map the user has just written for a newly…

--

gve: Move XPS configurations to preserve user settings

This commit removes the default XPS setup from gve_tx_add_to_block() so that
user XPS settings survive a soft reset. Defaults are now installed in
gve_probe() before register_netdev(), and in gve_queues_start() for newly
added TX queues only, tracked by priv->num_xps_queues. The default CPU now
comes from gve_get_numa_cpu(), so that XPS follows the NUMA-local IRQ
affinity.

> diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
> index 2902988fd270c..deb3fc451c5a9 100644
> --- a/drivers/net/ethernet/google/gve/gve_main.c
> +++ b/drivers/net/ethernet/google/gve/gve_main.c
> @@ -1474,6 +1474,41 @@ static void gve_turnup_and_check_status(struct gve_priv *priv)
>  	gve_handle_link_status(priv);
>  }
>  
> +static void gve_set_xps_mappings(struct gve_priv *priv)
> +{
> +	u16 num_tx = priv->tx_cfg.num_queues;
> +	int i;
> +
> +	/* Removed queues are cleared by netif_set_real_num_tx_queues(). */
> +	if (priv->num_xps_queues < num_tx) {
> +		cpus_read_lock();
> +		for (i = priv->num_xps_queues; i < num_tx; i++) {
> +			unsigned int ntfy_idx = gve_tx_idx_to_ntfy(priv, i);
> +			unsigned int cpu = gve_get_numa_cpu(priv, ntfy_idx);

[Severity: Medium]
Can the default XPS maps and the vector affinities diverge after CPU hotplug?
The commit message says the defaults "match NUMA-local IRQ affinities 1-to-1",
but the result of gve_get_numa_cpu() for a given index depends on
cpu_online_mask at the time of the call.

gve_setup_notify_blocks() in gve_main.c recomputes the affinity of every
vector on each probe, reset and resume:

	cpu = gve_get_numa_cpu(priv, idx);
	irq_set_affinity_and_hint(priv->ntfy_blocks[i].irq,
				  cpumask_of(cpu));

gve_set_xps_mappings() only programs queues at or above
priv->num_xps_queues, so existing driver defaults are not refreshed.

For example, probe with node-local CPUs 0-3 online and 8 TX queues. Queue 4
wraps to CPU 0 for both XPS and its IRQ. CPUs 4-7 are then onlined, and a TX
timeout or ethtool --reset runs:

gve_reset()
  gve_recover()
    gve_setup_device()
      gve_setup_notify_blocks()      <- queue 4 vector moves to CPU 4
    gve_open()
      gve_queues_start()
        gve_set_xps_mappings()       <- num_xps_queues == num_tx, loop skipped

Does the XPS map for queue 4 then stay on CPU 0?

The reverse also looks possible. After the same hotplug event, raising the TX
count with ethtool -L goes through gve_adjust_config(), which calls
gve_queues_start() without recomputing vector affinity. The new queues get an
XPS CPU from the current online mask, while their vectors keep the affinity
from the last probe or reset.

Before this patch, gve_tx_add_to_block() rewrote the defaults on every queue
setup. Could the driver track which entries are still driver defaults and
refresh those when the vector affinities are reprogrammed?

> +
> +			__netif_set_xps_queue(priv->dev,
> +					      cpumask_bits(cpumask_of(cpu)),
> +					      i, XPS_CPUS);
> +		}
> +		cpus_read_unlock();
> +	}
> +
> +	priv->num_xps_queues = num_tx;
> +}

[Severity: Low]
What happens here if __netif_set_xps_queue() fails? gve_set_xps_mappings() in
gve_main.c discards the return value, and num_xps_queues advances to num_tx
regardless, so the failed queue is recorded as configured.

Later resets, ring resizes and down/up cycles then skip that queue with no
warning. The default is retried only if the TX count shrinks below that index
and grows again, or if the driver is re-probed.

One way to get there is -ENOMEM from the map allocations inside
__netif_set_xps_queue().

Another is a software mqprio qdisc covering the current TX queues, followed by
raising the TX count with ethtool -L. The new indices belong to no traffic
class, so __netif_set_xps_queue() in net/core/dev.c returns -EINVAL:

	if (tc < 0 || tc >= num_tc)
		return -EINVAL;

The old code also ignored the return value, but it reapplied the default on
every queue setup, so a transient failure corrected itself.

Should num_xps_queues stop at the first queue that failed, or should the
failure at least be logged?

[ ... ]

> @@ -1508,6 +1543,9 @@ static int gve_queues_start(struct gve_priv *priv,
>  	err = netif_set_real_num_tx_queues(dev, priv->tx_cfg.num_queues);
>  	if (err)
>  		goto stop_rings;
> +
> +	gve_set_xps_mappings(priv);
> +

[Severity: Low]
Could this overwrite an XPS map that userspace has just written for a new TX
queue? In gve_queues_start() in gve_main.c, netif_set_real_num_tx_queues()
makes the new tx-N objects visible before gve_set_xps_mappings() installs the
defaults.

xps_cpus_store() in net/core/net-sysfs.c is serialized by rtnl_lock only.
gve_ethtool_ops.op_needs_rtnl covers only these commands:

	.op_needs_rtnl = ETHTOOL_OP_NEEDS_RTNL_SCHANNELS |
			 ETHTOOL_OP_NEEDS_RTNL_SRINGPARAM |
			 ETHTOOL_OP_NEEDS_RTNL_GLINK,

ETHTOOL_RESET and the flow-rule timeout resets therefore reach
gve_queues_start() with the netdev instance lock but without rtnl_lock.

The window exists only when such a reset itself adds queues, for example:

1. ethtool -L raises the TX count on a running device. gve_queues_start()
   stores the new count in priv->tx_cfg, then netif_set_real_num_tx_queues()
   fails. tx_cfg is not restored and num_xps_queues keeps the old value.

2. ETHTOOL_RESET runs gve_user_reset() -> gve_reset() -> gve_recover() ->
   gve_open() -> gve_queues_start(), and the new tx-N objects appear.

3. udev or an administrator writes xps_cpus for one of them.

4. gve_set_xps_mappings() sees i >= num_xps_queues and replaces that map with
   the default.

Would it be possible to install the defaults before the new queues become
visible, or to hold rtnl_lock on these reset paths?

>  	err = netif_set_real_num_rx_queues(dev, priv->rx_cfg.num_queues);
>  	if (err)
>  		goto stop_rings;
> @@ -3108,16 +3146,28 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
>  	if (!gve_is_gqi(priv) && !gve_is_qpl(priv))
>  		dev->netmem_tx = NETMEM_TX_DMA;
>  
> -	err = register_netdev(dev);
> +	err = netif_set_real_num_tx_queues(dev, priv->tx_cfg.num_queues);
> +	if (err)
> +		goto abort_teardown_device;
> +	err = netif_set_real_num_rx_queues(dev, priv->rx_cfg.num_queues);
>  	if (err)
>  		goto abort_teardown_device;

[Severity: Low]
With the real queue counts now reduced in gve_probe() before
register_netdev(), what happens if the channel count is raised with ethtool -L
before the interface is first opened?

register_queue_kobjects() now creates sysfs objects only for the initial
configured count. When netif_running() is false, gve_adjust_queues() in
gve_main.c updates just the private configuration and returns success:

	priv->tx_cfg = new_tx_config;
	priv->rx_cfg = new_rx_config;

	return 0;

gve_get_channels() in gve_ethtool.c then reports the larger count, but the
added tx-N and rx-N directories do not exist until gve_queues_start() runs on
open. Writes to xps_cpus or rps_cpus for those queues would fail with ENOENT
until then.

Before this patch, registration used the allocated maximum, so these
directories were present before the first open. The same mismatch could already
occur after an open/close cycle.

Should the interface-down branch of gve_adjust_queues() also update the real
queue counts?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224001915.287248-1-joshwash%40google.com
