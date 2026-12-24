Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113350;
	b=PcartejRUzhyJtV2xPyFCdIrV46BSdDfERN02RvtRtTPCeuIPqgEE84OyKxvaCjSa8/U
	 ZehuVKe3BWiU2dcmuYIAmCGcdNohczwcR4rSl06VhB3GxE1JQq9Jn4m/mF5HisnFpJaLc
	 txD8UD0A6N9+SoHnqpjKWGH5B4L+Nn2tC20o21ZivhNklBk/AMNqGbbw/kRNunQbAo5NY
	 2tHv9ScmmceZWdHwBHGuuhQuDeLEPD5r1ZTwVjSICF3viKdF5W2BYAVBA3lIrTHVlgED/
	 QeyxyjwZ7IdM3gtm7OKj0Y9VqNuIxx9yN6djXIAYjzYdZszDq2GifHExy5I5nhgmI+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113350;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ViS0K4jkNhYCeZXZdFMbN1oLdmjTnnhzUtNCSbAD3P4=;
	b=2z3+95uyjONqj74i/jf2GszDvyeBtZrFvdLAaESwU1ATyk0pru/KT7/d6vJiTIL/eKA0
	 cuj66oCG8g7QeLblBMLuDibaT3JvhxHXe1CC3orDTKcvDqr9dzjLk3j2JtJWLYQdbfm82
	 ZQWqAZiD/wBW65pZQY1x389iGpZRpMvxwGOdTmHtEjaCvtzOcc5gUqjVbJRE3dd2XELzZ
	 z9vyUDuK9IhLpFuREwPnTW1pg/hS1zW3xNwY6DYr2FqskV6Qt0Al5hddc6d5zDqDUyXA1
	 PlzI4i24Z6HUi9UfhqrAtTIb2WlyxuzLSV3MnzXOPQxugHVx0XgE+07yAwcBMGgC8kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRH2XzFI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0BE606A31A;
	Thu, 24 Dec 2026 11:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRH2XzFI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 575D61F000D9;
	Thu, 24 Dec 2026 11:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798113349;
	bh=ViS0K4jkNhYCeZXZdFMbN1oLdmjTnnhzUtNCSbAD3P4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gRH2XzFIB0IlKXn/erMNOonn4USqYUmnLIuXb5fyTmaWGdd8qw3fJB8noPs873KeT
	 S35LuI6zkmea3jTxcNvaiRuPQQgC8y+jXz9vFhbtsh7Nm/pywp70mbsm7qVGQjmVJ5
	 gVT9UtoVn8VIwcZgg2MP7bT12aL9V0gNMLNwhG23zgupj9sUAWngil2pJcbggu+J5f
	 vjjQwPIwfGdphc3k9KfVDMHf4rrNAOmalEyFd+DnTRB0ozIXhA6GTOJ9KvKHY80eVG
	 DoA6zSAruxuZtUik9JUw/I9uYYKo7A8ef33IDBt8Px1ZGHrxZVsqExxn2k3BYojuyM
	 sEQlyTLvaboBQ==
Subject: Re: [PATCH net v3 1/4] vxlan: fix multicast join rollback and
 group-used checks
From: netdev-bot+sashiko@kernel.org
To: luowentao077@gmail.com
Cc: netdev@vger.kernel.org, jbenc@redhat.com, fmancera@suse.de,
 guwen@linux.alibaba.com, dust.li@linux.alibaba.com, hangbin.liu@linux.dev,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, kuniyu@google.com,
 idosch@nvidia.com, razor@blackwall.org, roopa@nvidia.com, aroulin@nvidia.com,
 petrm@nvidia.com, antonio@openvpn.net, ecree.xilinx@gmail.com,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:55:47 +0000
Message-ID: <179811334788.179043.2588362689499549910@kernel.org>
In-Reply-To: <b4ed5625-4af6-429b-93bd-c8e81348b156@gmail.com>
References: <b4ed5625-4af6-429b-93bd-c8e81348b156@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] vxlan_multicast_join() in drivers/net/vxlan/vxlan_multicast.c
  now leaves the default group whenever vxlan_multicast_join_vnigrp()…

--

vxlan: fix multicast join rollback and group-used checks

This patch fixes four bugs in the per-VNI multicast join and rollback
handling in vxlan_multicast.c. The rollback in
vxlan_multicast_join_vnigrp() is now guarded by vgood and
vxlan_group_used(), and vxlan_group_used() now uses the family of the
group being checked. vxlan_multicast_join() also leaves cfg->remote_ip
when vxlan_multicast_join_vnigrp() fails and no other device is using it.

> diff --git a/drivers/net/vxlan/vxlan_multicast.c b/drivers/net/vxlan/vxlan_multicast.c
> index a5ef6f66f00d4..fc43f14afd97b 100644
> --- a/drivers/net/vxlan/vxlan_multicast.c
> +++ b/drivers/net/vxlan/vxlan_multicast.c

[ ... ]

> @@ -263,10 +270,15 @@ int vxlan_multicast_join(struct vxlan_dev *vxlan)
>  			return ret;
>  	}
>  
> -	if (cfg->flags & VXLAN_F_VNIFILTER)
> -		return vxlan_multicast_join_vnigrp(vxlan, cfg);
> +	if (cfg->flags & VXLAN_F_VNIFILTER) {
> +		ret = vxlan_multicast_join_vnigrp(vxlan, cfg);
> +		if (ret && vxlan_addr_multicast(&cfg->remote_ip) &&
> +		    !vxlan_group_used(vn, vxlan, 0, NULL, 0))
> +			vxlan_igmp_leave(vxlan, &cfg->remote_ip,
> +					 cfg->remote_ifindex);
> +	}

[Severity: Medium]
This new leave runs for both callers of vxlan_multicast_join(), so it
also runs from vxlan_changelink(). In that path, can it leave a running
device with no membership for its default group?

In vxlan_changelink(), new_cfg has already been applied and the device
is still up when the join runs:

drivers/net/vxlan/vxlan_core.c:vxlan_changelink() {
    ...
	vxlan_config_apply(dev, new_cfg, lowerdev, vxlan->net, true,
			   lowerdev_changed);

	if (change_igmp &&
	    (vxlan_addr_multicast(&new_cfg->remote_ip) ||
	     (new_cfg->flags & VXLAN_F_VNIFILTER))) {
		int join_err = vxlan_multicast_join(vxlan);

		if (join_err)
			err = join_err;
	}

	return err;
}

Suppose the default group joins and a later per-VNI join fails. That
can happen with -ENOBUFS once the socket reaches
net.ipv4.igmp_max_memberships, or with -ENODEV. The new branch then
leaves the default group, and changelink returns the error. The device
stays up with cfg->remote_ip still set to that group, so BUM traffic
for the default group would stop arriving.

Retrying the same changelink wouldn't rejoin either. change_igmp only
depends on a change to remote_ip or remote_ifindex:

	change_igmp = vxlan->dev->flags & IFF_UP &&
		      (rem_ip_changed ||
		       cfg->remote_ifindex != conf.remote_ifindex);

As far as I can tell, only bouncing the device or changing the group
again brings the membership back.

Before this patch, the membership stayed with a running device whose
cfg still pointed at the group. It was released later by
vxlan_stop()->vxlan_multicast_leave() or by the next changelink's
vxlan_multicast_leave(). Both treat -EADDRNOTAVAIL as success.

Given that, is this part of the commit message accurate?

    On a shared socket (or in vxlan_changelink()), the socket remains open
    and the membership leaks.

The only path that leaks seems to be the vxlan_open() failure path on a
shared socket. There, vxlan_sock_release() runs and no running device
tracks the group any more:

drivers/net/vxlan/vxlan_core.c:vxlan_open() {
    ...
	ret = vxlan_multicast_join(vxlan);
	if (ret) {
		vxlan_sock_release(vxlan);
		return ret;
	}
    ...
}

Should the default-group leave be limited to the vxlan_open() failure
path? Otherwise, the changelink failure handling and the commit message
need to agree. The message also doesn't say that a failed changelink now
drops the default group membership.

>  
> -	return 0;
> +	return ret;
>  }
>  
>  int vxlan_multicast_leave(struct vxlan_dev *vxlan)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/7818c9ae-07d8-4156-b2d1-98e220c3b11c%40gmail.com
