Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332201;
	b=k+v/FbaG4e/vWqKJK0+IIVRxwPZXJ4wqgkVRNSczf/IiCIJ3gxXkP9MO60O151Zl/MiW
	 8K+9ZYfOnI+EbbAMfMmyX+cVcg2O9RzAasG6793QFqRMCFkA5damdqQJEZJWhTwYCmP3f
	 Y9PI/fnkUXTqB++2dr/10vTHkIWzYcpP+uLTKFZK6oOAIJ6E8K4kZmrCCPkM/SdCUt3ER
	 /VnNQA6Rs+k5o+dj6rkmk872Y25m0QLD92mWQVOX4xDIif6bPpwigwFIg/MrDXF+uRFsm
	 KBVNpd0KRMDZ239Qm3lT+C2TRW4ZEZDz+MTxirVkJdJCPMqmRcmEv7FudD7GirxnC6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332201;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wNiy9QMC0ne9E5VDiX2AQh0Aeo0yiU5ANXMyZ9K1FMI=;
	b=q5Sd4/IfEa8dfVsoTj5RtFXdWgD6kyXjGzKs5Aomwg7urWjQbQgKKSMJSokZVWXLMpni
	 v5OQcrtUNFhQTH3877k1BIHghU2ji0xKY+1UD9lb9ypBisLgsxDE79Vu2TF5p371orrmo
	 xlO6bv0kYY9VcgKJRFVSSxaeZuaIHhL/nKRfL92fnRGbcnAn/+u+O8K7oKuWRRrsd6ZKW
	 V0xvkRugk6+ZKiJAvcfDHiOM8lLlq4AuWyNrVk0fiEoTULN3QqwhpypUv/WWFBywIr7L2
	 uM0EKPWHl3wkqY1YPyRD74vma6VLAtRB4keIFt2hq6AwExBfhzaZRC6GCU+2LsK2mTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="GdqOm7/g";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0153F606A31D;
	Tue, 15 Dec 2026 10:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0153F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GdqOm7/g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797332201; x=1828868201;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wNiy9QMC0ne9E5VDiX2AQh0Aeo0yiU5ANXMyZ9K1FMI=;
  b=GdqOm7/gUElykNgilf1bA4LiGK41+rJ+Y/SBneUl9l/f3s736WwjdB2S
   VIsy8G2/qkzGG8Io7u2Rp7Wfk8WiFjXxjd1sOX7qybROJqpc8/zoghcvZ
   yvXBwDVB0drXwezAJ4qcm2OPnOkAWXthcmv3t503Xe4Tu3uhxrpPjCNXz
   1jjVyR4VV3+qbzdbcqZvJsA4sm6R0H7MsbeTedWwdQGOBdxbiMoA4wHH6
   QN5M3MGO3cAchtEkpzL8RJS0nvex3cAGwM3yjUiKYDlk8attIedRUceEo
   fXS4XhjKyLlNj3zY5aUVed1oSdVtZ7eIp+Rj11LwMyG6WLGuuie3PfhTe
   A==;
X-CSE-ConnectionGUID: aurSe1C6T0KZQ+28EohPWA==
X-CSE-MsgGUID: gVowgr6hQNmkcx0y2ntzYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6403474"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6403474"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:56:40 -0800
X-CSE-ConnectionGUID: Cs9w8HdKQWidGgEOF1K4Dw==
X-CSE-MsgGUID: Q/v99cN5SJ6kZKdAaVUJ2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16878944"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 02:56:39 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 5DA8B9B; Tue, 15 Dec 2026 11:56:37 +0100 (CET)
Date: Tue, 15 Dec 2026 11:56:37 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: andreas.noever@gmail.com, westeri@kernel.org, YehezkelShB@gmail.com,
	Sanath.S@amd.com, mario.limonciello@amd.com,
	linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 5/5] thunderbolt: Defer DP tunnel creation while DPRX
 is pending
Message-ID: <20261215105637.GC210128@black.igk.intel.com>
References: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
 <20261215103728.2585571-6-Basavaraj.Natikar@amd.com>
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
In-Reply-To: <20261215103728.2585571-6-Basavaraj.Natikar@amd.com>

Hi,

On Tue, Dec 15, 2026 at 04:07:28PM +0530, Basavaraj Natikar wrote:
> Since commit d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel
> activation asynchronously") we do not wait for the DPRX capabilities
> read to complete anymore before the next DisplayPort tunnel is created.
> However, until the read completes the tunnel consumes as much as it
> reserved initially, see tb_dp_consumed_bandwidth(), so a tunnel created
> in the meantime may fail or end up with a reduced rate even though
> there would be enough bandwidth once the first one has settled.
> 
> For example Apple Pro Display XDR has two DP OUT adapters. On a 36000
> Mb/s link the first tunnel reserves 25920 Mb/s (HBR3 x4) and consumes
> 17280 Mb/s (HBR2 x4) after the DPRX capabilities read. The second tunnel
> is created while the first one still waits so there is only 10080 Mb/s
> available and it is reduced to HBR x4. If the monitor ends up using
> that tunnel it cannot be driven in its native 6016x3384 resolution.
> Once the read has completed there is 18720 Mb/s available and the second
> tunnel gets HBR2 x4.
> 
> Fix this by deferring DisplayPort tunnel creation as long as the
> activation of a DisplayPort tunnel in the domain is in progress, that
> is it waits for DPRX. Once it completes tb_dp_tunnel_active() queues
> tunnel_dp_work to pair the remaining adapters. With Thunderbolt 1
> routers the callback can run while the domain is frozen, so the work is
> used instead of calling tb_tunnel_dp() directly: it does nothing in
> that state and is queued again from tb_complete(). If the DPRX
> negotiation fails or the tunnel is torn down the work is queued
> already.
> 
> If reading the consumed bandwidth of the tunnel fails we tear it down.
> However, at that point the tunnel is still referenced by the DPRX work
> so its HopIDs are reserved and pairing the adapters again would fail.
> Handle this the same way as failed DPRX negotiation by calling
> tb_dp_resource_unavailable() which removes the DP IN from the available
> resources and pairs the remaining ones from tunnel_dp_work.
> 
> This applies to tunnels using bandwidth allocation mode too because the
> graphics driver enables it only after it has read the DPRX
> capabilities.
> 
> As a side effect a tunnel waiting for DPRX now delays the following
> DisplayPort tunnels of the domain. In our testing this was between 80
> ms and 3 seconds depending on whether the graphics driver was already
> running. If the read never completes the delay is dprx_timeout (12
> seconds by default, no limit if set to -1).
> 
> Fixes: d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel activation asynchronously")
> Cc: stable@vger.kernel.org
> Suggested-by: Mario Limonciello <mario.limonciello@amd.com>
> Co-developed-by: Sanath S <Sanath.S@amd.com>
> Signed-off-by: Sanath S <Sanath.S@amd.com>
> Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com> 
> ---
>  drivers/thunderbolt/tb.c     | 33 ++++++++++++++++++++++++++++++++-
>  drivers/thunderbolt/tunnel.h | 15 +++++++++++++++
>  2 files changed, 47 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
> index 1452343854d9..7d61874154b2 100644
> --- a/drivers/thunderbolt/tb.c
> +++ b/drivers/thunderbolt/tb.c
> @@ -1931,6 +1931,7 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
>  	struct tb_port *in = tunnel->src_port;
>  	struct tb_port *out = tunnel->dst_port;
>  	struct tb *tb = tunnel->tb;
> +	struct tb_cm *tcm = tb_priv(tb);
>  
>  	/*
>  	 * If the DPRX read was canceled the tunnel is already being torn
> @@ -1953,7 +1954,9 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
>  		if (ret) {
>  			tb_tunnel_warn(tunnel,
>  				       "failed to read consumed bandwidth, tearing down\n");
> -			tb_deactivate_and_free_tunnel(tunnel);
> +			/* This also pairs the DP INs that were deferred */
> +			tb_dp_resource_unavailable(tb, in,
> +						   "failed to read consumed bandwidth");
>  		} else {
>  			tb_reclaim_usb3_bandwidth(tb, in, out);
>  			/*
> @@ -1973,6 +1976,12 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
>  			 * CL0s to work.
>  			 */
>  			tb_increase_tmu_accuracy(tunnel);
> +			/*
> +			 * This tunnel no longer reserves all bandwidth so
> +			 * pair the DP INs that were deferred. The work does
> +			 * nothing if the domain is frozen.
> +			 */
> +			queue_delayed_work(tb->wq, &tcm->tunnel_dp_work, 0);
>  		}
>  	} else {
>  		struct tb_port *in = tunnel->src_port;
> @@ -2087,6 +2096,23 @@ static void tb_tunnel_one_dp(struct tb *tb, struct tb_port *in,
>  	pm_runtime_put_autosuspend(&in->sw->dev);
>  }
>  
> +/*
> + * A DP tunnel keeps its initial bandwidth reservation until DPRX completes,
> + * so the next DP IN has to wait for it.
> + */
> +static bool tb_dp_activation_in_progress(struct tb *tb)

Can this be const?

> +{
> +	struct tb_cm *tcm = tb_priv(tb);
> +	struct tb_tunnel *tunnel;
> +
> +	list_for_each_entry(tunnel, &tcm->tunnel_list, list) {
> +		if (tb_tunnel_is_dp(tunnel) && tb_tunnel_is_activating(tunnel))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>  static void tb_tunnel_dp(struct tb *tb)
>  {
>  	struct tb_cm *tcm = tb_priv(tb);
> @@ -2114,6 +2140,11 @@ static void tb_tunnel_dp(struct tb *tb)
>  			continue;
>  		}
>  
> +		if (tb_dp_activation_in_progress(tb)) {
> +			tb_port_dbg(port, "DP tunnel activation in progress, deferring\n");
> +			return;
> +		}
> +
>  		in = port;
>  		tb_port_dbg(in, "DP IN available\n");
>  
> diff --git a/drivers/thunderbolt/tunnel.h b/drivers/thunderbolt/tunnel.h
> index 5dedf742b14d..0c483f2ce9d1 100644
> --- a/drivers/thunderbolt/tunnel.h
> +++ b/drivers/thunderbolt/tunnel.h
> @@ -151,6 +151,21 @@ static inline bool tb_tunnel_is_active(const struct tb_tunnel *tunnel)
>  	return tunnel->state == TB_TUNNEL_ACTIVE;
>  }
>  
> +/**
> + * tb_tunnel_is_activating() - Is tunnel activation in progress
> + * @tunnel: Tunnel to check
> + *
> + * Return: %true if tb_tunnel_activate() has been called for @tunnel but
> + * it is not fully activated yet.
> + *
> + * For DP tunnels this is the case until the DPRX capabilities read has
> + * completed.
> + */
> +static inline bool tb_tunnel_is_activating(const struct tb_tunnel *tunnel)

You can now make tunnel.c::tb_tunnel_is_activated() call this one.

> +{
> +	return tunnel->state == TB_TUNNEL_ACTIVATING;
> +}
> +
>  bool tb_tunnel_is_invalid(struct tb_tunnel *tunnel);
>  bool tb_tunnel_port_on_path(const struct tb_tunnel *tunnel,
>  			    const struct tb_port *port);
> -- 
> 2.34.1
