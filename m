Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990693;
	b=Bs4TlqHZO8Zssw11EjP7ESo7isZyvHqWFzQHOuviHlLex3MM1kHmVg71F3GkEQCsl4nq
	 r+QZmeQjtZG9ceF7sZFm6ocLvIEieSEjFaAqKmJVDItqM6OlOwZK7vizLll4nT3oBUEa8
	 ApmOKFHWULItvTgv61huFGJE2f6bv3b5mUQXvywAXRgRchc29fjv4edo7J61iYKa4ho+k
	 yKU9H7U4P896+uOtpmTg0W2lTR2vfkFCuZYAyvqJ1nlavBwdR/4jop7ODZ0OwnEsjTCwb
	 jlUWeFbFKYcpNea5Vgi6jVh9ATYjtwEqRmH/lq8sYnDJxBzyD2U1uPtBLw8Z9On5LGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990693;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LnyAUkMpqVdFWhvc6zfla1MCmxUROi/qhAOJlxsPVHA=;
	b=vtWk1SA8uygTyzHfVPqc0zeMp3o7flQBZImWHhpE6JJpogOOZAqM4AVKlbXT7TjWTeAa
	 FfL7z5wCxiIioWo9DZT9G+2NDmhNR/ewTPwfZvJo/+j4j3pIdkaNNNYV/oBxoDEI+AZmg
	 gfVpho5Z8ktGaGEND4W9RuVCHpmWB2aLMEREZMh+RYLB14R0ozsX747h399fR5S/O5s5X
	 N6dR+qUuxlORyxSzdgYNl/zMNiboENsZLyl+6abFvpXHGhgGQ0x5zt5PoKVs0viWdO+rh
	 CnsUpRnuUPJ37gDSkq6ytG8pYN7jSK3n2VgSg+HdFdwZ3hA2YEMeR9fMPfIijgQvKPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F1Rv5FPM;
	arc=none smtp.remote-ip=95.215.58.167
Received: from mta1.migadu.com (out-167.mta1.migadu.com [95.215.58.167])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5C6606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 01:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5C6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F1Rv5FPM
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vyF0vrfCUImQ/q11XsIimHKtjStpyBFUb5yz8zaw45E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797990689; v=1; x=1798595489;
 b=F1Rv5FPMO7OMy4/a5OpPlSgR0M29sfZF9czQRXtedjw0IKGXACXQCrNRQbwxQtzZ6olj7nYR
 MfaJ0s/3k/vxuo4aUEPTeGhFeBh1x4JHyPkb4/eCA1ZrQI+5bVp2snkF+/B4ShaQPZomzTM+Nmw
 8RVy6OBG70PEpjxagJs6me5U=
X-Envelope-To: stable@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 7db4f925f04a0103;
	Wed, 23 Dec 2026 01:51:29 +0000
X-Mizu-Trace-ID: 7db4f925f04a0103
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 09:51:16 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Xiang Mei <xmei5@asu.edu>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	co+f777b57e052ecd7e@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH net] vxlan: cap the headroom inherited from the lower
 device
Message-ID: <aysoyyisTZm50a0n@fedora>
References: <20261222001522.2075833-1-xmei5@asu.edu>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222001522.2075833-1-xmei5@asu.edu>

Hi Xiang,
On Mon, Dec 21, 2026 at 05:15:22PM -0700, Xiang Mei wrote:
> vxlan_config_apply() inherits the lower device's headroom without a bound.
> Stacking vxlan on vxlan is limited by MAX_NEST_DEV, but a bridge moves the
> value sideways: it pushes the largest port headroom onto every port, and
> veth mirrors it onto both ends of the pair.  A vxlan created on an enslaved
> veth and then enslaved to the same bridge therefore feeds its own lower
> device, so needed_headroom grows a fixed step per round with no nesting.
> 
> Once it approaches 65535 the 16-bit skb header offsets can no longer hold
> the reserve it asks for.  skb_reset_mac_header() and
> skb_reset_network_header() then truncate silently: packet_rcv() pushes
> 64 KiB of unwritten skb headroom to an AF_PACKET reader, and
> neigh_resolve_output() passes a negative skb_network_offset() to
> __skb_pull(), whose unsigned int length advances skb->data ~4 GiB before
> eth_header() dereferences it.
> 
> Cap the inherited value with ip_tunnel_limit_headroom(), which already
> guards the same computation in ip_tunnel_bind_dev(),
> ipip6_tunnel_bind_dev() and ip6_tnl_link_config(), and widen the
> accumulator so the sum cannot wrap before the cap applies.  The hint need
> not be exact: vxlan_build_skb() already calls skb_cow_head() with the
> headroom each packet requires.
> 
>   BUG: unable to handle page fault for address: ffffed102543c001
>   #PF: supervisor read access in kernel mode
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>   CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Not tainted 7.4.0-rc6+ #32
>   RIP: 0010:eth_header (net/ethernet/eth.c:86)
>   Call Trace:
>    <IRQ>
>    neigh_resolve_output (net/core/neighbour.c:1632)
>    ip_finish_output2 (net/ipv4/ip_output.c:236)
>    __ip_finish_output (net/ipv4/ip_output.c:296)
>    ip_finish_output (net/ipv4/ip_output.c:324)
>    ip_output (net/ipv4/ip_output.c:437)
>    ip_local_out (net/ipv4/ip_output.c:131)
>    igmp_ifc_timer_expire (net/ipv4/igmp.c:870)
>    call_timer_fn (kernel/time/timer.c:1749)
>    __run_timers (kernel/time/timer.c:2375)
>    run_timer_softirq (kernel/time/timer.c:2406)
>    handle_softirqs (kernel/softirq.c:669)
>    __irq_exit_rcu (kernel/softirq.c:786)
>    sysvec_apic_timer_interrupt (arch/x86/kernel/apic/apic.c:1062)
>    </IRQ>
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> Cc: stable@vger.kernel.org
> Fixes: 0a35dc41fea6 ("vxlan: Add needed_headroom for lower device")
> Reported-by: co+f777b57e052ecd7e@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>
> ---
>  drivers/net/vxlan/vxlan_core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
> index d11028b37472..d3e219d8104e 100644
> --- a/drivers/net/vxlan/vxlan_core.c
> +++ b/drivers/net/vxlan/vxlan_core.c
> @@ -4020,7 +4020,7 @@ static void vxlan_config_apply(struct net_device *dev,
>  			       bool changelink, bool lowerdev_changed)
>  {
>  	struct vxlan_dev *vxlan = netdev_priv(dev);
> -	unsigned short needed_headroom = ETH_HLEN;
> +	unsigned int needed_headroom = ETH_HLEN;
>  	struct vxlan_config *old_cfg;
>  	int max_mtu = ETH_MAX_MTU;
>  	u32 flags = new_cfg->flags;
> @@ -4061,7 +4061,7 @@ static void vxlan_config_apply(struct net_device *dev,
>  	if (flags & VXLAN_F_COLLECT_METADATA)
>  		flags |= VXLAN_F_IPV6;
>  	needed_headroom += vxlan_headroom(flags);
> -	dev->needed_headroom = needed_headroom;
> +	dev->needed_headroom = ip_tunnel_limit_headroom(needed_headroom);
>  
>  	old_cfg = rtnl_dereference(vxlan->cfg);
>  	rcu_assign_pointer(vxlan->cfg, new_cfg);
> -- 
> 2.43.0
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
