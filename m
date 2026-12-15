Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320474;
	b=ze/TnxeLdgpXeajxqug5o74wnaCsOIPcSIFM96EIsV2H+u4RXkezuIn8VEqXiVdbloDa
	 8I3lWzaDyXRUqwF544TVQ0YEBFaXxOYck5yCgLT2BOsWEHDIoAm8MwvELdHe9i9LcfuGl
	 wLVl+FDSK2xvkQuwcrJeH1NMYfB+snPckteC7fXvsunDUPt3nkCe11JVxdHNV5+nbNAaT
	 EVZuqaOomVTUarKT6mwYj3N6/v1dxd630xopCz+c/LWIlqP0NYx+OTUPI+6KrXoIeN0zk
	 RGXyRc+q4INDxp/34RSVpZhCZL+aTsgGTLtSjoWec1VC0gN6QUneQ3SRZ762oKA9u7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320474;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TPPmNEvPedoaTHjzkQEbF3kJozKTNSeGVJhHoAwTF80=;
	b=ZnlL07Vqub+yhXwfcnilsmZDjTSvzqvEzhCkxkhp1NE9+iOuMET2hyrzprBjjfX/mVfs
	 fKUtFO7AyfJ5py8431MqTAO6RZ/r3pxIdvLsu6GfHFCgdAwSqzJ42KuXJWY+XkTXYGfF2
	 K7EZPBi1th0bJqm0h/CWXM6Wv+mjbIS2v3O5XBjO34Vr6DTeaOIcxAANVJdfXQng3b12Q
	 tmczNH7kfZA1YGARYmodqHdFBXjbBhnWCMt36sEdZbAFS+R+f18rRXaoi7O1Z2sBZHlwf
	 VPFWvwiw/KS8TR5FrqGhvsduHC9ghsJzDrO6X160J8WVBTYwmNBo1EJQ2ZUPFICCEdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JQt0t276;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8912606A31D;
	Tue, 15 Dec 2026 07:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8912606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JQt0t276
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797320474; x=1828856474;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TPPmNEvPedoaTHjzkQEbF3kJozKTNSeGVJhHoAwTF80=;
  b=JQt0t276abXHiKL/dQIudMx6yv+vnMV8/OCJrjPaBOPBLKY86A3ZDZRG
   sLLHEeb5UKzaTLbt3nhdibVtvOM8mvV0O5N/eA5h5JMKBQEF5dioRe5zo
   T+8tHrk44CUCkMhOBAu5gX4RHXlHvPUvDusaPAQxNQ9slLbckqGjF25Op
   yTWSOmDt4gvWKLUlahe5w2R/y3TBJR3RlKaRDkxiOFPP+9QpWGnEsephc
   9zSPa8SIg8gDLbagqrZkntO1LI15Hab+c573Jd92Y+Ta4IMfo601Z47Ec
   Wh8bLIdhrm7ywhFgj722vlgbPmfAnyAACFNMtdNQPLtLK/lF9oLf0tTDs
   g==;
X-CSE-ConnectionGUID: NnFpNxwZT223Jxzkvngdrw==
X-CSE-MsgGUID: euY3XUDgTEKX31gF0tnf2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6283885"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6283885"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 23:41:14 -0800
X-CSE-ConnectionGUID: kNvb+/vUQDSnyuW7JxSfvQ==
X-CSE-MsgGUID: O+lDkM6uRLWNt+1ReVoORA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16702801"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa005.jf.intel.com with ESMTP; 14 Dec 2026 23:41:11 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 3975899; Tue, 15 Dec 2026 08:41:10 +0100 (CET)
Date: Tue, 15 Dec 2026 08:41:10 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: andreas.noever@gmail.com, westeri@kernel.org, YehezkelShB@gmail.com,
	Sanath.S@amd.com, mario.limonciello@amd.com,
	linux-usb@vger.kernel.org, stable@vger.kernel.org,
	Mario Limonciello <superm1@kernel.org>
Subject: Re: [PATCH v2 4/4] thunderbolt: Defer DP tunnel creation while DPRX
 is pending
Message-ID: <20261215074110.GZ210128@black.igk.intel.com>
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
 <20261214104633.2490836-5-Basavaraj.Natikar@amd.com>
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
In-Reply-To: <20261214104633.2490836-5-Basavaraj.Natikar@amd.com>

Hi,

On Mon, Dec 14, 2026 at 04:16:33PM +0530, Basavaraj Natikar wrote:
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
> Fix this by deferring DisplayPort tunnel creation as long as there is a
> tunnel in the domain waiting for DPRX, and trying again from
> tb_dp_tunnel_active() once it completes. If the DPRX negotiation fails
> or the tunnel is torn down we already call tb_tunnel_dp().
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
> Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
> Co-developed-by: Sanath S <Sanath.S@amd.com>
> Signed-off-by: Sanath S <Sanath.S@amd.com>
> Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com> 
> ---
>  drivers/thunderbolt/tb.c | 36 +++++++++++++++++++++++++++++++++++-
>  1 file changed, 35 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/thunderbolt/tb.c b/drivers/thunderbolt/tb.c
> index 4807886af36b..e9531953fa1e 100644
> --- a/drivers/thunderbolt/tb.c
> +++ b/drivers/thunderbolt/tb.c
> @@ -98,6 +98,7 @@ static void tb_dp_resource_unavailable(struct tb *tb, struct tb_port *port,
>  static void tb_queue_dp_bandwidth_request(struct tb *tb, u64 route, u8 port,
>  					  int retry, unsigned long delay);
>  static void tb_dp_tunnel_active(struct tb_tunnel *tunnel);
> +static void tb_tunnel_dp(struct tb *tb);
>  
>  static void tb_queue_hotplug(struct tb *tb, u64 route, u8 port, bool unplug)
>  {
> @@ -1958,7 +1959,12 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
>  		if (ret) {
>  			tb_tunnel_warn(tunnel,
>  				       "failed to read consumed bandwidth, tearing down\n");
> -			tb_deactivate_and_free_tunnel(tunnel);
> +			/*
> +			 * This also retries the deferred DP INs once the
> +			 * tunnel has released its HopIDs.
> +			 */
> +			tb_dp_resource_unavailable(tb, in,
> +						   "failed to read consumed bandwidth");
>  		} else {
>  			tb_reclaim_usb3_bandwidth(tb, in, out);
>  			/*
> @@ -1978,6 +1984,11 @@ static void tb_dp_tunnel_active(struct tb_tunnel *tunnel)
>  			 * CL0s to work.
>  			 */
>  			tb_increase_tmu_accuracy(tunnel);
> +			/*
> +			 * This tunnel no longer reserves all bandwidth,
> +			 * retry deferred DP INs.
> +			 */
> +			tb_tunnel_dp(tb);
>  		}
>  	} else {
>  		struct tb_port *in = tunnel->src_port;
> @@ -2092,6 +2103,24 @@ static void tb_tunnel_one_dp(struct tb *tb, struct tb_port *in,
>  	pm_runtime_put_autosuspend(&in->sw->dev);
>  }
>  
> +/*
> + * A DP tunnel keeps its initial bandwidth reservation until DPRX completes,
> + * so the next DP IN has to wait for it.
> + */
> +static bool tb_has_dp_reserving_tunnel(struct tb *tb)

I would call this tb_dp_activation_in_progress()

> +{
> +	struct tb_cm *tcm = tb_priv(tb);
> +	struct tb_tunnel *tunnel;
> +
> +	list_for_each_entry(tunnel, &tcm->tunnel_list, list) {
> +		if (tb_tunnel_is_dp(tunnel) && tunnel->dprx_started &&
> +		    !tb_tunnel_is_active(tunnel))

And this check can be:

	if (tb_tunnel_is_dp(tunnel) && tb_tunnel_is_activating(tunnel))
		return true;

> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>  static void tb_tunnel_dp(struct tb *tb)
>  {
>  	struct tb_cm *tcm = tb_priv(tb);
> @@ -2119,6 +2148,11 @@ static void tb_tunnel_dp(struct tb *tb)
>  			continue;
>  		}
>  
> +		if (tb_has_dp_reserving_tunnel(tb)) {
> +			tb_port_dbg(port, "DP tunnel negotiation in progress, deferring\n");

Here,

"DP tunnel activation in progress, dereferring\n"

or something like that.

> +			return;
> +		}
> +
>  		in = port;
>  		tb_port_dbg(in, "DP IN available\n");
>  
> -- 
> 2.34.1
