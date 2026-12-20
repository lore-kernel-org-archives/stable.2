Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795397;
	b=czi0dC9J04qYxbpVme/PMF8ke8yItft7yBXpBFfXhFvgXnNhrQW62GNBfflKXKN7Jptg
	 yqM80ghUN3aWjhl+RNQTx1m2gQC84DtqfFduPjOcuRobB72HqDqf/tS5XXaqWXMyyZOGB
	 nI9gjAy1w+VoiEtDI1D3a1n8Vwk+pkWUxfa8UVlk5y9KrltEAsN8FKgpZjk+ya3D/kwWb
	 cSx+SLc+eI9HoUMIFqrRov2zzejJDkrGDAGkTd6uC5IODZbArntA5jbczX8okG1fvz+cE
	 iEufKz+5x+7571EZ3/be7jXgydQmtu+PU3wZ9t2LS0kOZv8Ne/lRcirYvranxw7d4Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795397;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=d4iM2xrNbU74Qhw4FRQgXa77I5++e7Ue2xQw4NAc6mo=;
	b=vgiL2CRvomCvWTO5PrTlvFplwW89VkCNKZXEbPv2+RL1YNYOCHptOv4Enx4tF9IlwyD8
	 +/44C8wtNBgJ7wZikzcXlfKDj4uncuM0dhICoh1NSyO7mZce687Sy6UCo8lxJcicZ2XYb
	 ip/tMhqQO4ks/xUvFVvQNyvwwGClc4CZhByLoFS9IdeH8iDqrv/oBW1OzBDC3Dmrbh8Q+
	 i9H0Lfl8/4XfdyrROHjztlvw4QF4rq2Qnq3UI9OhtLCfbiVv/4MDWn3Sxh5riue0BBE1e
	 KYnk5M2OjqXpAlwiFawT2izShslWOqJsqhWZIExsWZSOrUWGk9047d81pQvLAxD+wNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qq3gQ0wI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24164606A33C;
	Sun, 20 Dec 2026 19:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qq3gQ0wI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 374431F000DA;
	Sun, 20 Dec 2026 19:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797795397;
	bh=d4iM2xrNbU74Qhw4FRQgXa77I5++e7Ue2xQw4NAc6mo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Qq3gQ0wI66NCVx03JHplyvpKF7GUHt8hRORhr96Y57XwaSf+M8z+CXoiyt4zpUkhP
	 hdUhQcIsTWseid2DS04K6Dr1fy+8ZvOg2I26doKcH//vqPXOOEiFvuFHhjK8EWlnLm
	 paquG5ceUZoQm3qoFOkMZlXR1EqsjI/ekUczE51fetiMoG6M+BF/qsW0TJ8QMHR9Bh
	 J/WQ6ecDaxf/PsTWIa2suaBSOuousM4OM0HNHTTirSpgz6xqjSQSmWKR/6SBeJofW9
	 YN7lFv4/BDSe/hXX4yOgTeGQnzXrxameJxTUYIgB0xKv/eELN2hjsBJupzPFPMXxOE
	 uu0vcNUliVlwg==
Subject:
 Re: [PATCH net v2 2/2] net/ncsi: bound filter indices by the bitmap width
From: netdev-bot+sashiko@kernel.org
To: aambrozewicz@nvidia.com
Cc: netdev@vger.kernel.org, sam@mendozajonas.com, fercerpav@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, gshan@redhat.com, joel@jms.id.au,
 michael.bommarito@gmail.com, stable@vger.kernel.org,
 netdev-bot+sashiko@kernel.org
Date: Sun, 20 Dec 2026 19:36:35 +0000
Message-ID: <179779539578.3147.15347686385082765163@kernel.org>
In-Reply-To: <20261216191048.1672042-3-aambrozewicz@nvidia.com>
References: <20261216191048.1672042-3-aambrozewicz@nvidia.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] When a controller reports more than 64 VLAN filters, the new
  clamp in ncsi_rsp_handler_gc() (net/ncsi/ncsi-rsp.c:826-843) sets…

Pre-existing issues:
- [Medium] ncsi_rsp_handler_gc() (net/ncsi/ncsi-rsp.c) stores each new
  allocation directly into nc->mac_filter.addrs (line 818) and…
- [Medium] Each time ncsi_rsp_handler_gc() (net/ncsi/ncsi-rsp.c) runs, it
  stores new kzalloc() buffers in nc->mac_filter.addrs (line 818) and…
- [Medium] ncsi_rsp_handler_gc() (net/ncsi/ncsi-rsp.c:818-843) sets
  nc->vlan_filter.vids, then bitmap = U64_MAX, then n_vids = vlan_cnt,…

--

net/ncsi: bound filter indices by the bitmap width

This commit limits the VLAN filter count from Get Capabilities to the
64-bit width of the vlan_filter bitmap and logs a warning when it does.
It also makes the Set MAC Address response handler reject indices past
the mac_filter bitmap width. Both changes stop bitmap operations from
flipping bits in the table pointer that follows the bitmap.

Closes: https://lore.kernel.org/r/179717027905.3136.17962750747770288452@kernel.org

> diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
> index 3187513d62e15..3e410ba6864a7 100644
> --- a/net/ncsi/ncsi-rsp.c
> +++ b/net/ncsi/ncsi-rsp.c

[ ... ]

> @@ -820,15 +822,25 @@ static int ncsi_rsp_handler_gc(struct ncsi_request *nr)
>  	nc->mac_filter.n_mc = rsp->mc_cnt;
>  	nc->mac_filter.n_mixed = rsp->mixed_cnt;
>  
> +	/* One u64 bitmap tracks the VLAN filters; DSP0222 allows 15 */
> +	vlan_cnt = rsp->vlan_cnt;
> +	if (vlan_cnt > BITS_PER_TYPE(nc->vlan_filter.bitmap)) {
> +		netdev_warn(ndp->ndev.dev,
> +			    "NCSI: Channel %u reports %u VLAN filters, using %zu\n",
> +			    nc->id, vlan_cnt,
> +			    BITS_PER_TYPE(nc->vlan_filter.bitmap));
> +		vlan_cnt = BITS_PER_TYPE(nc->vlan_filter.bitmap);
> +	}

[Severity: Low]
When a controller reports more than 64 VLAN filters, n_vids becomes 64
and bitmap is U64_MAX. The first configuration state then only clears
selectors 1 to 64:

net/ncsi/ncsi-manage.c:clear_one_vid() {
    ...
	index = find_first_bit(bitmap, ncf->n_vids);
	if (index >= ncf->n_vids) {
		spin_unlock_irqrestore(&nc->lock, flags);
		return -1;
	}
    ...
}

What happens to NC filter entries 65 and above that are already
programmed? They could come from firmware defaults, an earlier boot
stage, or raw netlink Set VLAN Filter commands. No Set VLAN Filter
disable is sent for them.

When VIDs are registered, ncsi_configure_channel() then sends Enable
VLAN:

	nca.type = NCSI_PKT_CMD_EV;
	nca.bytes[3] = NCSI_CAP_VLAN_NO;

Would this enable filtering while those untracked entries are still
active, so tagged traffic that matches them keeps reaching the BMC?

This only affects controllers outside DSP0222. Could the clear phase
send a disable for every selector up to rsp->vlan_cnt? If not, could the
warning say that the extra hardware filters are left as they are? Right
now it only says "using %zu".

> +
>  	nc->vlan_filter.vids = kzalloc_objs(*nc->vlan_filter.vids,
> -					    rsp->vlan_cnt, GFP_ATOMIC);
> +					    vlan_cnt, GFP_ATOMIC);
>  	if (!nc->vlan_filter.vids)
>  		return -ENOMEM;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch. What
happens if this GFP_ATOMIC allocation fails when ncsi_rsp_handler_gc()
runs a second time on a channel that is already set up?

nc->vlan_filter.vids is then NULL, but n_vids and bitmap (U64_MAX from
the first run) keep their old values. The same happens to
nc->mac_filter.addrs a few lines above, where n_uc, n_mc and n_mixed
keep their old values:

	nc->mac_filter.addrs = kzalloc(size, GFP_ATOMIC);
	if (!nc->mac_filter.addrs)
		return -ENOMEM;

Later users check indices only against those stale counts, then write
through the table. For example, ncsi_rsp_handler_svf():

	if (cmd->index == 0 || cmd->index > ncf->n_vids)
		return -ERANGE;
	...
		ncf->vids[cmd->index - 1] = ntohs(cmd->vlan);

and clear_one_vid():

	index = find_first_bit(bitmap, ncf->n_vids);
	...
	vid = ncf->vids[index];
	clear_bit(index, bitmap);
	ncf->vids[index] = 0;

ncsi_rsp_handler_sma() and set_one_vid() do the same with addrs and
vids. Of these accessors, only ncsi_rsp_handler_gp() checks for a NULL
addrs or vids.

Can this end in a write through a NULL pointer from the rx softirq or
from the NCSI work item?

There are two ways the handler can run again. ncsi_rcv_rsp() picks the
handler from hdr->type and the request from hdr->id only, so a GC-type
response matched to any outstanding request runs it. A Get Capabilities
sent with NCSI_CMD_SEND_CMD over netlink also reaches nrh->handler(nr).

Would it help to allocate into local variables and update the channel
only after both allocations succeed?

[Severity: Medium]
This is also a pre-existing issue and not something this patch
introduced. Does a repeated Get Capabilities response leak the old
nc->vlan_filter.vids and nc->mac_filter.addrs tables?

Both pointers are overwritten without a kfree(). The only place they are
freed is ncsi_remove_channel(), which frees only the current pointers:

	kfree(nc->mac_filter.addrs);
	kfree(nc->vlan_filter.vids);

A CAP_NET_ADMIN user can send Get Capabilities at any time through
ncsi_send_cmd_nl(), which sets nca.type = hdr->type. A controller can
also answer any outstanding request with a GC-type response, because
ncsi_validate_rsp_pkt() does not compare types.

Each extra response leaks up to 255 * ETH_ALEN bytes plus the VLAN
table, and the memory stays lost until the channel is removed.

>  	/* Set VLAN filters active so they are cleared in the first
>  	 * configuration state
>  	 */
>  	nc->vlan_filter.bitmap = U64_MAX;
> -	nc->vlan_filter.n_vids = rsp->vlan_cnt;
> +	nc->vlan_filter.n_vids = vlan_cnt;

[Severity: Medium]
This is a pre-existing issue as well. ncsi_rsp_handler_gc() sets vids,
bitmap and n_vids (and addrs and the MAC counts) from the rx softirq
without taking nc->lock. clear_one_vid(), set_one_vid() and the SVF and
SMA handlers all access these fields under
spin_lock_irqsave(&nc->lock).

Suppose a second GC runs while the NCSI work item is in clear_one_vid()
on another CPU, and the controller now reports fewer VLAN filters than
before. Can the reader see the new, smaller vids array together with the
old n_vids and bitmap?

CPU0 (work item)                    CPU1 (rx softirq)
clear_one_vid()
  spin_lock_irqsave(&nc->lock)
  index = find_first_bit(bitmap,
                         ncf->n_vids)
                                    ncsi_rsp_handler_gc()
                                      nc->vlan_filter.vids = <new, smaller>
  vid = ncf->vids[index]
  ncf->vids[index] = 0
                                      nc->vlan_filter.n_vids = vlan_cnt

Would this write past the end of the new vids allocation? On weakly
ordered BMC CPUs, these stores can also become visible out of order.

Should the GC handler update these fields under nc->lock?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216191048.1672042-1-aambrozewicz%40nvidia.com
