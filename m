Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868999;
	b=bY36ZgoWJaHu9F4bS5kms4UMLjK3jK1/l+p30YIANqTVaZB5hORbtvshAaf5Y/66cvwa
	 /NLjqOcGHX8xQ5hFmrARGBSZHoUJR7BF+DToZWnO2G69mIpGPG6BaJu+y+H0gXFGCMMoo
	 LuWf/wz0v4IZjALzPh+mEDutrQfW/SN8Kg4bO6Lf3ZJt+Yn72+P7ePXq83f9f8lJeWf+9
	 bAe7tjojMybSMCLUdcDFidb6YOmiM2UcWv2PmqwPOQpKD6Y/knmcnvtBz42/yjVxNaLBy
	 h5yv5LZUFPfebd9OjWVgO/8Q5oW6eAj3UrSaP0Mvkv4BmWxbzAZJNpeQawofOHjx5VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868999;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Dw7Zig2z+jTXum9gAjnLcj1dvsWsURm907J2wbQt/x8=;
	b=zpcC6bkMz2LQCnNZVeDVUTXLuwxGutvpqr/ZfbcWkpEQlk9MQo8N4kz2N9zP9c8ZZfEu
	 LHqHm9KPGZVvWGFN/6rMLhfWxVnA7mG7VTJm+tN+GxyRy5z74HSP2ZUNJeUM/oD7pb2mB
	 Pt1fxqp7zWZVA+81yMKb6gNHqMVSPCuCXE2OYPliKb8kmMXoGLeiJ+JhJb5CPPU6yyZaF
	 TMojZprrLSvP8wZ7aSW1wF3ESiHbfjGqeluBJfGAojWbypkdrqWdrfz4BSDiYQ1XNv8iZ
	 t88bOULSj/S+ZT2Eb/hfnqctrmNcsaLGFkReuibV1/WuwG2TAdTxQn4CVzqCDA/4rOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lm+6zk9w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2740F606A337;
	Mon, 21 Dec 2026 16:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lm+6zk9w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C6081F000D9;
	Mon, 21 Dec 2026 16:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797868998;
	bh=Dw7Zig2z+jTXum9gAjnLcj1dvsWsURm907J2wbQt/x8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Lm+6zk9wffIhsVL+OuLOPZioXG3NLv7Yt+Xso5v7/e6BmQXDjy3MZkguhmGjIkhGU
	 Rb4LWIHN5j8XzkIyBj1Rp9KZp0RTIxl3oc2tmF/88HjbTeXmtOlx2o88J5QFVV0IxM
	 fWc/PfknkoY1Yabfp7xEhJot8QSMmB6ivQLApe+adQSdqHb2KYytSirMrwbuODunQo
	 UijJL6qTGEh7g1nK2XZC1Or6D02+xJS629IfyoDlSJkCbYOBFJ+pyeKXJmgtqHqRhc
	 4WPp3hT5vyzDgfaVx9yK4e0VzRg9yf4D7JIZW/tniC6z0hWLOHButYx2dkFcPG4NuI
	 GHr9HLZ66YxDw==
Subject:
 Re: [PATCH net 1/2] rocker: Drain OF-DPA FDB users before freeing a port
From: netdev-bot+sashiko@kernel.org
To: runyu.xiao@seu.edu.cn
Cc: jiri@resnulli.us, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, qikeyu2017@gmail.com,
 horms@kernel.org, netdev@vger.kernel.org, jianhao.xu@seu.edu.cn,
 ziwenwang@seu.edu.cn, stable@vger.kernel.org
Date: Mon, 21 Dec 2026 16:03:17 +0000
Message-ID: <179786899761.3147.10184320762264059312@kernel.org>
In-Reply-To: <ef871bfd5decef0f4029d9e245a0adcb40be7ac9.1797520957.git.runyu.xiao@seu.edu.cn>
References: <ef871bfd5decef0f4029d9e245a0adcb40be7ac9.1797520957.git.runyu.xiao@seu.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The FDB purge can be undone by the device event IRQ, so the
  use-after-free this patch targets can still happen.
- [Low] The Fixes: tag (8d7ba71e4621 "rocker: fix memory leak in
  rocker_world_port_post_fini()", Jan 2026) understates how far back the…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but OF-DPA FDB
  entries are unlinked without being freed in several paths.
- [Medium] This problem wasn't introduced by this patch, but
  rocker_remove_ports() frees each port's wpriv and net_device without…

--

rocker: Drain OF-DPA FDB users before freeing a port

This patch adds an OF-DPA port_post_fini callback. The callback removes
the port's FDB entries under fdb_tbl_lock and flushes the ordered
workqueue before the port is freed. Learning work now goes to rocker_owq
and skips notifications for unregistered devices, and ofdpa_fini() uses
timer_shutdown_sync() for the cleanup timer.

> Fixes: 8d7ba71e4621 ("rocker: fix memory leak in rocker_world_port_post_fini()")

[Severity: Low]
Is this the right commit for the Fixes: tag?

8d7ba71e4621 only made rocker_world_port_post_fini() call kfree(wpriv)
unconditionally. Before it, struct ofdpa_port was leaked rather than
freed. The use-after-free described here already existed before that
change.

rocker_port is netdev_priv(dev). So ofdpa_port->rocker_port and
ofdpa_port->dev point into the net_device that free_netdev() releases in
rocker_remove_ports().

Stale FDB entries for a bridged port survive removal for the reason the
commit message gives: rocker_remove() unregisters the switchdev notifiers
before it calls rocker_remove_ports(). The cleanup timer can then reach
freed net_device memory:

ofdpa_fdb_cleanup()
  ofdpa_port_fdb_learn()
    ofdpa_flow_tbl_bridge()
      ofdpa_flow_tbl_del()
        rocker_cmd_exec(ofdpa_port->rocker_port, ...)

Learn work queued with schedule_work() was also never flushed during port
teardown. ofdpa_port_fdb_learn_work() could therefore pass the freed
lw->ofdpa_port->dev to call_switchdev_notifiers().

The deferred FDB learning and the notifier-before-port-removal ordering
come from these commits:

  726fd42fc1e3 ("rocker: Add support for learning FDB through
  notification")
  c6fa35b2370a ("rocker: Handle SWITCHDEV_PORT_OBJ_ADD/_DEL")

Would one of those be a better Fixes: target? 8d7ba71e4621 has its own
Fixes: e420114eef4a tag and is likely in most stable trees, so the
practical impact may be small.

> diff --git a/drivers/net/ethernet/rocker/rocker_ofdpa.c b/drivers/net/ethernet/rocker/rocker_ofdpa.c
> index 1e0558bd78c3b..813c4d5c2a1ed 100644
> --- a/drivers/net/ethernet/rocker/rocker_ofdpa.c
> +++ b/drivers/net/ethernet/rocker/rocker_ofdpa.c

[ ... ]

> @@ -2372,7 +2374,7 @@ static void ofdpa_fini(struct rocker *rocker)
>  	struct hlist_node *tmp;
>  	int bkt;
>  
> -	timer_delete_sync(&ofdpa->fdb_cleanup_timer);
> +	timer_shutdown_sync(&ofdpa->fdb_cleanup_timer);
>  	flush_workqueue(rocker->rocker_owq);
>  
>  	spin_lock_irqsave(&ofdpa->flow_tbl_lock, flags);

[Severity: High]
This is a pre-existing issue, but are the entries in these tables leaked?

ofdpa_fini() empties the flow, group, FDB, internal_vlan and neigh tables
using hash_del() only:

	spin_lock_irqsave(&ofdpa->flow_tbl_lock, flags);
	hash_for_each_safe(ofdpa->flow_tbl, bkt, tmp, flow_entry, entry)
		hash_del(&flow_entry->entry);
	spin_unlock_irqrestore(&ofdpa->flow_tbl_lock, flags);

The same pattern shows up on paths that run often. ofdpa_fdb_cleanup()
unlinks each aged-out learned entry but never frees it:

		if (time_before_eq(expires, jiffies)) {
			ofdpa_port_fdb_learn(ofdpa_port, flags,
					     entry->key.addr,
					     entry->key.vlan_id);
			hash_del(&entry->entry);

ofdpa_port_fdb_flush() does the same for each learned entry of a port
that leaves LEARNING/FORWARDING.

ofdpa_port_fdb() allocates these entries with kzalloc_obj().
ofdpa_port_fdb_learn() only copies entry->key.addr, so nothing else frees
them. Learning is driven by MAC_VLAN_SEEN events for new source MACs.
Can remote traffic make this leak grow without bound?

The new ofdpa_port_post_fini() calls hash_del() and then kfree(), which
doesn't match these other sites.

> @@ -2452,6 +2454,27 @@ static void ofdpa_port_fini(struct rocker_port *rocker_port)
>  	ofdpa_port_ig_tbl(ofdpa_port, OFDPA_OP_FLAG_REMOVE);
>  }
>  
> +static void ofdpa_port_post_fini(struct rocker_port *rocker_port)
> +{
> +	struct ofdpa_port *ofdpa_port = rocker_port->wpriv;
> +	struct ofdpa *ofdpa = ofdpa_port->ofdpa;
> +	struct ofdpa_fdb_tbl_entry *found;
> +	unsigned long lock_flags;
> +	struct hlist_node *tmp;
> +	int bkt;
> +
> +	spin_lock_irqsave(&ofdpa->fdb_tbl_lock, lock_flags);
> +	hash_for_each_safe(ofdpa->fdb_tbl, bkt, tmp, found, entry) {
> +		if (found->key.ofdpa_port != ofdpa_port)
> +			continue;
> +		hash_del(&found->entry);
> +		kfree(found);
> +	}
> +	spin_unlock_irqrestore(&ofdpa->fdb_tbl_lock, lock_flags);
> +
> +	flush_workqueue(ofdpa->rocker->rocker_owq);
> +}

[Severity: Medium]
Can a MAC_VLAN_SEEN event add a new FDB entry for this port after the
purge above?

The EVENT MSI-X handler stays registered for the whole of
rocker_remove_ports(). free_irq() runs later in rocker_remove(), and
rocker->ports[i] is never cleared. This path is therefore still live:

rocker_event_irq_handler()
  rocker_event_process()
    rocker_event_mac_vlan_seen()
      rocker_world_port_ev_mac_vlan_seen()
        ofdpa_port_ev_mac_vlan_seen()
          ofdpa_port_fdb()
            hash_add(ofdpa->fdb_tbl, ...)

The only check in ofdpa_port_ev_mac_vlan_seen() is on stp_state:

	if (ofdpa_port->stp_state != BR_STATE_LEARNING &&
	    ofdpa_port->stp_state != BR_STATE_FORWARDING)
		return 0;

For a port that was bridged, stp_state appears to still be
BR_STATE_FORWARDING at this point. There are three reasons:

  - ofdpa_port_fwd_disable() returns early for bridged ports.
  - The bridge STP disable never arrives, because the switchdev
    notifiers are already unregistered.
  - ofdpa_port_bridge_leave() only calls ofdpa_port_fwd_enable() when
    IFF_UP is set.

An event can arrive in either of two windows:

  - It waits on fdb_tbl_lock while the purge runs.
  - It is handled after the unlock but before
    rocker_world_port_post_fini() frees wpriv.

In both cases the table keeps an entry whose key.ofdpa_port points at
freed memory.

ofdpa_fdb_cleanup() stays armed until ofdpa_fini(), which only runs after
every port has been freed. It then reads:

		ofdpa_port = entry->key.ofdpa_port;
		expires = entry->touched + ofdpa_port->ageing_time;

Isn't this the same KASAN report the patch is meant to fix?

If bridge_dev is still set, ofdpa_port_fdb_learn() can also queue an lw
after the flush_workqueue() above. ofdpa_port_fdb_learn_work() would then
read lw->ofdpa_port->dev->reg_state from freed memory.

Could learning for the port be stopped before the purge? Some options:

  - Set stp_state to BR_STATE_DISABLED, or a dying flag that
    ofdpa_port_fdb() checks, under fdb_tbl_lock.
  - Clear rocker->ports[i] and call synchronize_irq() on the event
    vector.
  - Reset the device and free the event IRQ before removing ports.

This race needs the device to deliver a MAC_VLAN_SEEN for the port inside
that window. rocker_port_stop() has already disabled the port, so it
would take an in-flight or delayed event descriptor.

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens to an event
for a port that has already been freed?

rocker_remove_ports() frees each port without clearing rocker->ports[i]:

		rocker_world_port_post_fini(rocker_port);
		free_netdev(rocker_port->dev);

The event IRQ is only freed after rocker_remove_ports() returns:

	rocker_remove_ports(rocker);
	rocker_write32(rocker, CONTROL, ROCKER_CONTROL_RESET);
	destroy_workqueue(rocker->rocker_owq);
	free_irq(rocker_msix_vector(rocker, ROCKER_MSIX_VEC_EVENT), rocker);

rocker_event_mac_vlan_seen() only checks that port_number is in range:

	rocker_port = rocker->ports[port_number];
	return rocker_world_port_ev_mac_vlan_seen(rocker_port, addr, vlan_id);

rocker_world_port_ev_mac_vlan_seen() then reads rocker_port->rocker from
the freed netdev_priv area. After that, ofdpa_port_ev_mac_vlan_seen()
reads stp_state from the freed wpriv.

Could a delayed MAC_VLAN_SEEN descriptor for a port that is already
removed cause a use-after-free in the IRQ handler before free_irq()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797520957.git.runyu.xiao%40seu.edu.cn
