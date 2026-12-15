Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331904;
	b=ik94bNR7dGVrNzejmHnhqZO5UUMw0za4LApdEl9M2o1XxmbOhnc6YNSlHNOGjxj/nwRi
	 GvfFm8mj3E/QDr942fvPYRMImC/C5GazAKJUlPzcXdLc69SWgd036TKHTh1Zs034XHPvG
	 bVPrnTS/S53JK22DmHBISixvUbqht7fRP779UsFHIwwH7MNpxcMZtfhvFCGaoMprGH5qQ
	 tUbAg+URDpn0J58KGEblph1XRyFjpuulN2t+l2BvC9UyNwA9iavo47A9NUzVjH7yE83KF
	 LFnzPb81/cRsRyO3QSFdXj4p5W7RJbfJ7lUo0UUX3jXjaTKgslFJdm9HlZxpFFfWYYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331904;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=q2BkK1EgJwdswKFbcDj7B3WFASjSg1fDH8alXn2yXmk=;
	b=cyDX5ejtXQoLoHyXEvx9DKrqXXShkvppFXCxdMH9BF0JBEs1D2MO7ccla3geneMxA9mg
	 bvseTzbW9Yx8yZ43PKOibRtKB0rd1Wg2/3qRE0Xxa9pQ2jp3t2A2avZrIH/uuAlOiG675
	 E/hPYYzi+nx9U6BS6qD4T/zih7wQvt0MJ+AbmyCUNt4SyKCtrfaZI1fLIBQSvSMnx4uwX
	 vKQy6rgetizCXQRwqS3jcTzbWa1pMPpiAd5ySlMbKAu+g3/UXxgxWODv7PDAAHmJdjkck
	 Q3klw5r4XubkQfa4bpz832n8DshYlsmpYAZr5d9Qae3D8zjJdaka4AxRJ5F2XJtrK1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k0z2pjI1;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C29D606A32C;
	Tue, 15 Dec 2026 10:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C29D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k0z2pjI1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797331904; x=1828867904;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=YUwLoxAOHdW8kfuwXMjJDah7jpGWmpmUuxmZLCXTdyM=;
  b=k0z2pjI1occpWfiO7lOwnPEY4e5R+roTvzIeu3vSp+vieRq6UCIOcbX5
   Mk7+GK05kKnsEwFfMogQFKWoefEJRo3FVRMydusZy27gQ+xb48kMVmMlt
   BZheBOVyQOT6z56BRs/WQ3BoVF3NFLTbv/h8Gm3r1pTDzapd5myBHyyOl
   UfvVKRv4s0QZ7YGp397gVWekpWgkwt9HiNJGM4QQSjUp5kMJmmaz6+lUI
   RMzN7/nAluVo0Yp5HA4dpVn3AbdaNu5BWx1PR8KEwyfTnbIIJKsXKcJdp
   F4L5GLz3HuPXxcMDmLBwc5wqYITQxGwDJYqnGiPWuP5UlUkXJR8IWKGf/
   A==;
X-CSE-ConnectionGUID: CBG28YsGT261H8kRZ5rLKw==
X-CSE-MsgGUID: F1NBdJsERMKyxR1GaAFVVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1142270"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="1142270"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:51:43 -0800
X-CSE-ConnectionGUID: +g/2yTjJRpiYiRF6Wt1d3Q==
X-CSE-MsgGUID: Ss/gUD9ISjCos3pAu8eK6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="18710459"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa011.fm.intel.com with ESMTP; 15 Dec 2026 02:51:41 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 9E31E9B; Tue, 15 Dec 2026 11:51:39 +0100 (CET)
Date: Tue, 15 Dec 2026 11:51:39 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: andreas.noever@gmail.com, westeri@kernel.org, YehezkelShB@gmail.com,
	Sanath.S@amd.com, mario.limonciello@amd.com,
	linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 3/5] thunderbolt: Do not complete DPRX work while the
 domain is frozen
Message-ID: <20261215105139.GB210128@black.igk.intel.com>
References: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
 <20261215103728.2585571-4-Basavaraj.Natikar@amd.com>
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
In-Reply-To: <20261215103728.2585571-4-Basavaraj.Natikar@amd.com>

Hi,

On Tue, Dec 15, 2026 at 04:07:26PM +0530, Basavaraj Natikar wrote:
> When the domain is frozen for hibernation tb_domain_freeze_noirq() stops
> the control channel until tb_domain_thaw_noirq() starts it again. The
> hardware is still accessible but tb_port_read() and tb_port_write()
> return -ESHUTDOWN during that time. The DPRX work of a DisplayPort
> tunnel is not canceled so it can run in this window.
> 
> Commit 2794d3a2040e ("thunderbolt: Reset topology after
> suspend-to-disk") put DPRX polling on hold while the control channel is
> stopped. However, this only covers the routers we poll, that is USB4 and
> Titan Ridge. For the rest the work marks the tunnel active and calls
> tb_dp_tunnel_active() right away. With Thunderbolt 2 and Thunderbolt 3
> routers before Titan Ridge reading the consumed bandwidth then fails
> and we tear down a tunnel that works fine.
> 
> Fix this by calling tb_dp_dprx_poll() for all DisplayPort tunnels. For
> the routers that are not USB4 or Titan Ridge it reads the DP IN adapter
> with tb_dp_read_cap() instead of waiting for DPRX. This returns
> -ESHUTDOWN while the control channel is stopped so these tunnels are
> put on hold the same way. If the read fails for any other reason
> nothing changes, the tunnel is marked active and tb_dp_tunnel_active()
> deals with the failure as before. With Thunderbolt 1 routers the tunnel
> is already established and there is nothing to read so they are left as
> is.
> 
> tb_dp_read_cap() is moved up for this, no changes to it.
> 
> Fixes: d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel activation asynchronously")
> Cc: stable@vger.kernel.org
> Co-developed-by: Sanath S <Sanath.S@amd.com>
> Signed-off-by: Sanath S <Sanath.S@amd.com>
> Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com> 
> ---
>  drivers/thunderbolt/tunnel.c | 101 ++++++++++++++++++++---------------
>  1 file changed, 58 insertions(+), 43 deletions(-)
> 
> diff --git a/drivers/thunderbolt/tunnel.c b/drivers/thunderbolt/tunnel.c
> index 787ff53be5f4..8f60c349cea7 100644
> --- a/drivers/thunderbolt/tunnel.c
> +++ b/drivers/thunderbolt/tunnel.c
> @@ -979,6 +979,38 @@ static void tb_dp_post_deactivate(struct tb_tunnel *tunnel)
>  	}
>  }
>  
> +/* Read cap from tunnel DP IN */
> +static int tb_dp_read_cap(struct tb_tunnel *tunnel, unsigned int cap, u32 *rate,
> +			  u32 *lanes)
> +{
> +	struct tb_port *in = tunnel->src_port;
> +	u32 val;
> +	int ret;
> +
> +	switch (cap) {
> +	case DP_LOCAL_CAP:
> +	case DP_REMOTE_CAP:
> +	case DP_COMMON_CAP:
> +		break;
> +
> +	default:
> +		tb_tunnel_WARN(tunnel, "invalid capability index %#x\n", cap);
> +		return -EINVAL;
> +	}
> +
> +	/*
> +	 * Read from the copied remote cap so that we take into account
> +	 * if capabilities were reduced during exchange.
> +	 */
> +	ret = tb_port_read(in, &val, TB_CFG_PORT, in->cap_adap + cap, 1);
> +	if (ret)
> +		return ret;
> +
> +	*rate = tb_dp_cap_get_rate(val);
> +	*lanes = tb_dp_cap_get_lanes(val);

You can make these optional but if not..

> +	return 0;
> +}
> +
>  static ktime_t dprx_timeout_to_ktime(int timeout_msec)
>  {
>  	return timeout_msec >= 0 ?
> @@ -1015,9 +1047,26 @@ static int tb_dp_wait_dprx(struct tb_tunnel *tunnel, int timeout_msec)
>  
>  static int tb_dp_dprx_poll(struct tb_tunnel *tunnel)
>  {
> +	const struct tb_switch *sw = tunnel->src_port->sw;
> +	u32 rate, lanes;

.. these can be declared inside the block below:

>  	int ret;
>  
> -	ret = tb_dp_wait_dprx(tunnel, TB_DPRX_WAIT_TIMEOUT);
> +	if (tb_dp_is_usb4(sw)) {
> +		ret = tb_dp_wait_dprx(tunnel, TB_DPRX_WAIT_TIMEOUT);
> +	} else if (sw->generation >= 2) {

u32 rate, lanes;

> +		/*
> +		 * No DPRX done to wait for but this tells us if the
> +		 * control channel is stopped. Any other failure is left
> +		 * to tb_dp_tunnel_active() as before.
> +		 */
> +		ret = tb_dp_read_cap(tunnel, DP_REMOTE_CAP, &rate, &lanes);
> +		if (ret != -ESHUTDOWN)
> +			return 0;

But should this return just ret here, or convert it to -EINPROGRESS?

> +	} else {
> +		/* Thunderbolt 1, the tunnel is already established */
> +		return 0;
> +	}
> +
>  	switch (ret) {
>  	case 0:
>  		return 0;
> @@ -1044,16 +1093,14 @@ static void tb_dp_dprx_work(struct work_struct *work)
>  	 */
>  	mutex_lock(&tb->lock);
>  	if (!tunnel->dprx_canceled) {
> -		int ret = 0;
> -
> -		if (tb_dp_is_usb4(tunnel->src_port->sw)) {
> -			ret = tb_dp_dprx_poll(tunnel);
> -			if (ret == -EINPROGRESS) {
> -				queue_delayed_work(tb->wq, &tunnel->dprx_work,
> -					msecs_to_jiffies(TB_DPRX_POLL_DELAY));
> -				mutex_unlock(&tb->lock);
> -				return;
> -			}
> +		int ret;
> +
> +		ret = tb_dp_dprx_poll(tunnel);
> +		if (ret == -EINPROGRESS) {

Because otherwise we don't re-queue the work?

I already sent my pull request for v7.5-rc1 so you have now time to make
full test round and get this sorted before sending next version.

> +			queue_delayed_work(tb->wq, &tunnel->dprx_work,
> +					   msecs_to_jiffies(TB_DPRX_POLL_DELAY));
> +			mutex_unlock(&tb->lock);
> +			return;
>  		}
>  		if (!ret)
>  			tb_tunnel_set_active(tunnel, true);
> @@ -1287,38 +1334,6 @@ static int tb_dp_alloc_bandwidth(struct tb_tunnel *tunnel, int *alloc_up,
>  	return 0;
>  }
>  
> -/* Read cap from tunnel DP IN */
> -static int tb_dp_read_cap(struct tb_tunnel *tunnel, unsigned int cap, u32 *rate,
> -			  u32 *lanes)
> -{
> -	struct tb_port *in = tunnel->src_port;
> -	u32 val;
> -	int ret;
> -
> -	switch (cap) {
> -	case DP_LOCAL_CAP:
> -	case DP_REMOTE_CAP:
> -	case DP_COMMON_CAP:
> -		break;
> -
> -	default:
> -		tb_tunnel_WARN(tunnel, "invalid capability index %#x\n", cap);
> -		return -EINVAL;
> -	}
> -
> -	/*
> -	 * Read from the copied remote cap so that we take into account
> -	 * if capabilities were reduced during exchange.
> -	 */
> -	ret = tb_port_read(in, &val, TB_CFG_PORT, in->cap_adap + cap, 1);
> -	if (ret)
> -		return ret;
> -
> -	*rate = tb_dp_cap_get_rate(val);
> -	*lanes = tb_dp_cap_get_lanes(val);
> -	return 0;
> -}
> -
>  static int tb_dp_maximum_bandwidth(struct tb_tunnel *tunnel, int *max_up,
>  				   int *max_down)
>  {
> -- 
> 2.34.1
