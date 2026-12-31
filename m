Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749069;
	b=RGgOvSXiond7F4cOx1YIGOOMLlz3JnddfONcUBz6/PNCH0BrHRO+xbNgcAVnoDvd1RgQ
	 C8ny+oMcth/UTOvFELUCE9dxcddYRhQ0yBbMzJtogkhNBRQzOx6EzqShsUSrhO2zNL20t
	 ba2CTjQUSRVFYUFjqpCz/T4T9RPHzBrvPjKlZ7pY1w4z/ZHXZ7ynYRYi7ZvZwPdORh+A8
	 9pUqvEvhuWRN2O9bJN76HcQWc9DCsTA94vtoO1hM8NbKctgSKJIr16EwzhzTACBD5lz6d
	 DvyFYzGwHxLKR2oJ8yRkQ/zBGoK0pjXBBWyJP5AFkeAiLFqL1R6DmWw6urb56zVR57g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4A7HXSIAV2qm1xVszD/6IfQabc2AJ7H4Wd/YnoV6kDQ=;
	b=gQav/tngbv1me/7yENKTBDSRquZrj0mct2FD9ttK6gvDip4sajR2nu4NBOt2wSRw7G8N
	 X5qDWA/5LEsYDHMLRBs+12oUifY/DRIsY763J1hKwjkb0cuXeibnO9ZIufOdFlxwNS5tH
	 CXHjbYX7p02eS5kZjUpcmh9B3dDZVEth/qUr/QSGD5WMQbjR1NlBgJIfeNUdwFc2auo/5
	 qXrTvdDTLNwkX/eLE8Q5iR5Q1pksAPOSSYr3owrqDYNjT429AwNwwLfJmE7SZTptg0QZr
	 KosrcGR/X2w8/tybd/ykqIcO+q/9OY21CmvsIRtGgGuHmV7AukN9kSNaCK1vUp41n2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mNAqtFXR;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394E4606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 394E4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mNAqtFXR
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9248492aa75so142019566d6.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798749068; x=1799353868; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4A7HXSIAV2qm1xVszD/6IfQabc2AJ7H4Wd/YnoV6kDQ=;
        b=mNAqtFXRLqD9iJMnwBOY57TkcJF1hC9uANrn8h5B1QLo+Xuze+3HWjt9Ok9SjnbdTa
         eH3FdE+CcFMNxBYXTj9T5RgZ02TiRD2qFPAIfS7z4x7zf02SmeNvbaEMpBxz/q1Hz1J8
         5w1mzLMekj2o9pZAWDvqFH/wZpJ2CCyv8AIJMV4CREzGw0g5a2zVF9KZCM3ByXLcvxa5
         qZmrHpyjwPvU2MqP/sX8gLb8gPtVzXBH9XiSKXfHoDCuxDQqTM0TYcPFNtviwQ4+z/0z
         fF76cGVxF5fOCXqFrMMlv8sX+51TinA13tNTsXVI32JuMz3PKvWe6+66DaWqdU8RHJn1
         5zHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749068; x=1799353868;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4A7HXSIAV2qm1xVszD/6IfQabc2AJ7H4Wd/YnoV6kDQ=;
        b=L1Fi7AvOg2uWEbo8fIsOCEu3Gkhur8Jz+RS+82kYoy4T6f3tAwnPzH6wcKN9IJPgxh
         PMum1PXG/dg2sGMzq8wClxTvHyfp2XuPxF2T1tuiE6s9O7j/67Mng0N3XhdotLtfgfPQ
         pZJpRzdCXcGKK8U60qciDqM2PYeC3zAiltFs5f6e2mMvJNsD3YZmxZEO7NuXZreI5iK7
         phwk83s/M4qo8suCqR5hi2JJA/rEC9pRxcU1jb6RXcNSlx+a26E3XluEohQq7bJceg/7
         fxS6vlEk2mLvGlgE/y5slMCnwYKBNXXtd+u5FenqOaQbabEW7hZTwE9hPjlXbpBpzU0V
         ldzA==
X-Forwarded-Encrypted: i=1; AL+hErGtEC0+tYJymBzP3A9/b3Dk2MMIncMnmo4MW9lRK3v6/j3b7xAIU1NEpmlZT/p45nwqmijtR88=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpTlw/SPuLsjAOq2mtTMaZm4kd5YMB9LdHQSOShwIDSgdztCjn
	KYt93MTLdtn0PPcc3kcalyg8waRVRQyMjX0nsB9JYPiC8ZbTUmh6BhOQb4o7S+SfdshoOKZy4rh
	LHsl90g+IiA==
X-Received: from qval3-n2.prod.google.com ([2002:a05:6214:8383:20b0:926:5001:293f])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:4012:b0:924:8848:5f23
 with SMTP id 6a1803df08f44-9249fe620d8mr547510076d6.32.1798749067791; Thu, 31
 Dec 2026 12:31:07 -0800 (PST)
Date: Thu, 31 Dec 2026 15:31:07 -0500
In-Reply-To: <20261231133024.745436-1-18983559317@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261231133024.745436-1-18983559317@163.com>
Message-ID: <willemb.ff8d88e7d6eb@google.com>
Subject: Re: [PATCH net v1] gtp: Take RCU read lock in gtp_genl_send_echo_req()
From: Willem de Bruijn <willemb@google.com>
To: Binbin Deng <18983559317@163.com>, osmocom-net-gprs@lists.osmocom.org, 
	netdev@vger.kernel.org
Cc: pablo@netfilter.org, laforge@gnumonks.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	Binbin Deng <18983559317@163.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Binbin Deng wrote:
> gtp_genl_send_echo_req() resolves GTPA_LINK through gtp_find_dev(), which
> calls dev_get_by_index_rcu() and returns the struct gtp_dev embedded in
> the matching net_device without taking a reference.  dev_get_by_index_rcu()
> requires the caller to hold the RCU read lock (see its comment in
> net/core/dev.c).  The other users of gtp_find_dev() comply:
> gtp_genl_new_pdp() calls it under rtnl_lock(), and the del/get paths call
> it inside the rcu_read_lock() section they already hold for
> gtp_find_pdp().  gtp_genl_send_echo_req() calls it with neither, and then
> keeps using gtp->sk_created, gtp->dev->flags, gtp->sk0/gtp->sk1u and
> dev_net(gtp->dev), allocates an skb on gtp->dev with
> netdev_alloc_skb_ip_align() and transmits it on gtp->sk0/gtp->sk1u.
> 
> If the device is deleted concurrently (RTM_DELLINK for the gtp interface,
> or the exit of the network namespace), rollback_registered_many() unlists
> the net_device and calls synchronize_net(), then runs ndo_uninit()
> (gtp_dev_uninit(), which releases gtp->sk0/gtp->sk1u through
> gtp_encap_disable()); netdev_run_todo() later runs priv_destructor()
> (gtp_destructor(), which frees the two pdp hash tables) and free_netdev().
> The synchronize_net() calls only wait for readers that are inside an RCU
> read-side critical section, so the echo request path can read gtp->dev
> or use a socket after it has been released, or hand
> netdev_alloc_skb_ip_align() a device whose private data is about to be
> freed.
> 
> Fix by entering an RCU read-side critical section before the lookup and
> holding it until the skb has been transmitted.  Nothing in that section
> sleeps: netdev_alloc_skb_ip_align() uses GFP_ATOMIC, and the same
> ip4_route_output_gtp() followed by udp_tunnel_xmit_skb() sequence is
> already run under rcu_read_lock_bh() by gtp_xmit_ipv4()/gtp_xmit_ipv6(),
> so the xmit path has always been an RCU reader; this change puts the
> echo request path on the same footing.
> 
> Requires CAP_NET_ADMIN in the user namespace that owns the network
> namespace (GTP_CMD_ECHOREQ is GENL_ADMIN_PERM): GTP_CMD_ECHOREQ racing
> with the deletion of the GTP device.
> 
> Fixes: d33bd757d362 ("gtp: Implement GTP echo request")
> Cc: stable@vger.kernel.org
> Signed-off-by: Binbin Deng <18983559317@163.com>
> ---
>  drivers/net/gtp.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/net/gtp.c b/drivers/net/gtp.c
> index 69fe571..373ba2d 100644
> --- a/drivers/net/gtp.c
> +++ b/drivers/net/gtp.c
> @@ -13,6 +13,7 @@
>  
>  #include <linux/module.h>
>  #include <linux/mutex.h>
> +#include <linux/cleanup.h>
>  #include <linux/skbuff.h>
>  #include <linux/udp.h>
>  #include <linux/rculist.h>
> @@ -2366,6 +2367,8 @@ static int gtp_genl_send_echo_req(struct sk_buff *skb, struct genl_info *info)
>  	dst_ip = nla_get_be32(info->attrs[GTPA_PEER_ADDRESS]);
>  	src_ip = nla_get_be32(info->attrs[GTPA_MS_ADDRESS]);
>  
> +	guard(rcu)();
> +
>  	gtp = gtp_find_dev(sock_net(skb->sk), info->attrs);
>  	if (!gtp)
>  		return -ENODEV;
> 

This patch does not apply cleanly to net.

Because it was run against too old a kernel.

The issue has already been fixed since 7.4-rc1 in commit a204e9c001df
("gtp: hold RCU in gtp_genl_send_echo_req()").

