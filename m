Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632745;
	b=ZUwkFeMqDEIrgkz5c1u1O7QXHi+Q7hI7/uY2l1VjN/QR+ATJbn/BQuelg+gTrTYODh9e
	 V2fK2r479o/0yAC5QEejWFdVBCmBzeobjqUXPcOVfthy61bOwmNv4AUpXVFpmNygAnklz
	 mUeIYA4olO+VO4qqPLKNc7JG7o6055CgwXMLA35aHXJhxt+f7P7E/o1K9HtJxbeTmfRaD
	 Bdvj7p1jAxuxu7JVU2n+o9gtPGpo1TrpD10CZUvLXykmTrSxD8xkpscv/ojoTV7WxbjT5
	 bqD2LSstdN7KqwPixKnI/fxJiI8l+C2ModIZBNauT/JT9mHiQMdLGhlAStzrulCgagw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632745;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ztg4WEnvWnc1lu5c9eRuYU6SLIgOtkS2HkFOY/2hzTU=;
	b=fKW1Xiqpr5pCN+Swi/ZtjAS4PNmyVxbGesCo8jBLy+42piWhcw7NpHIRdvFdHl5fKsU0
	 /a1+gt/r7rl/G+RrnjNiEV1Kpp53LT+zFLw5BEdNXTPTH4dPVWxM9q2vAEP4/+Ned8u8H
	 G0qtx8OUNQ7DobKBF1OpgrlXkbjzwfT5a+Ard6x5sbaKddMDRvAlKEE0dlf7kYENrVO1p
	 YyPrbM4XcKTSWaVoIiXQBbH2Da9RIUFtMZBZjYDJcpNdFNlHSKRPB1NUUFaZxZMdoCJwe
	 O9r4ntPyXwnynq8YwoEk72U6LFQzSD2XT1Woj88v2yG+yQ9zSaMD5nC+YWVOi326PzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CGenjbWH;
	arc=none smtp.remote-ip=91.218.175.1
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A879C606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A879C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CGenjbWH
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SuSHVOnRWF0PSYyqo6hKuz+5E+umFheUj1okvJ1EGAw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796632742; v=1; x=1797237542;
 b=CGenjbWHT0HzAqdtSwfbZLSQzcuBLq4TumDXkqqlOifQS75S1NOifuagHpra0bkcEtChxy4g
 LOOcjbOgk2Od95Xh4xHXHEaaO9fdaGHygvf0GsEdsP3cuvdnUu4jhnSuJC08AtXfM4ZppzkRIPX
 Supn7xAH0BS8c7MjIorWYVmE=
X-Envelope-To: stable@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 6d5af4d0c2cc22d2;
	Mon, 07 Dec 2026 08:39:02 +0000
X-Mizu-Trace-ID: 6d5af4d0c2cc22d2
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 16:38:54 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Jiaming Zhang <r772577952@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Simon Horman <horms@kernel.org>,
	Cong Wang <cong.wang@bytedance.com>,
	Peilin Ye <peilin.ye@bytedance.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] netdevsim: bound port_count and num_queues in
 new_device_store()
Message-ID: <axZwnvdciEGCUv2k@fedora>
References: <20261206141144.713822-1-r772577952@gmail.com>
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
In-Reply-To: <20261206141144.713822-1-r772577952@gmail.com>

Hi Jiaming,
On Sun, Dec 06, 2026 at 10:11:44PM +0800, Jiaming Zhang wrote:
> Writing "id port_count num_queues" to /sys/bus/netdevsim/new_device
> creates a simulated device and registers one network device per port.
> new_device_store() checks only id before passing the parsed counts into
> device creation:
> 
> 	if (id > INT_MAX) {
> 		pr_err("Value of \"id\" is too big.\n");
> 		return -EINVAL;
> 	}
> 
> Since commit d4861fc6be58 ("netdevsim: Add multi-queue support"),
> num_queues goes straight to alloc_netdev_mq(), which accepts up to
> 65535 queues in netif_alloc_netdev_queues().  Unlike rtnl_create_link(),
> which caps TX and RX queues to 1..4096, netdevsim leaves both
> port_count and num_queues unbounded.
> 
> With an oversized num_queues, both register_netdevice() during probe
> and ETHTOOL_SCHANNELS updates in nsim_set_channels() hold rtnl_lock()
> while creating or tearing down tens of thousands of rx-* and tx-* sysfs
> queue kobjects.  An unbounded port_count likewise loops in
> nsim_dev_port_add_all() under bus and devlink locks.
> 
> Chained channel toggles or large registrations hold rtnl_mutex long
> enough to stall concurrent network namespace cleanup (ops_undo_list() ->
> ops_exit_rtnl_list()) and netlink queries past the default hung-task
> timeout.  Triggering this requires root write access to sysfs on a
> kernel with netdevsim enabled.
> 
> Define NSIM_BUS_DEV_MAX_PORTS (256) and NSIM_BUS_DEV_MAX_QUEUES (4096,
> matching rtnl_create_link()) and reject out-of-range values in
> new_device_store().  Allow port_count == 0 so existing devlink trap
> selftests continue to work, while requiring num_queues >= 1 because
> ports can be added later through new_port_store().
> 
> Fixes: d4861fc6be58 ("netdevsim: Add multi-queue support")
> Closes: https://lore.kernel.org/lkml/CANypQFb9VpwKA2ipZ32fddoehVvn5fBKqMYGOwXPjNQ7j3N_RA@mail.gmail.com/
> Cc: stable@vger.kernel.org
> Assisted-by: Antigravity:Gemini
> Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
> ---
>  drivers/net/netdevsim/bus.c       | 8 ++++++++
>  drivers/net/netdevsim/netdevsim.h | 2 ++
>  2 files changed, 10 insertions(+)
> 
> diff --git a/drivers/net/netdevsim/bus.c b/drivers/net/netdevsim/bus.c
> index b792ee10b1c1..39bcca0cd2b9 100644
> --- a/drivers/net/netdevsim/bus.c
> +++ b/drivers/net/netdevsim/bus.c
> @@ -175,6 +175,14 @@ new_device_store(const struct bus_type *bus, const char *buf, size_t count)
>  			pr_err("Value of \"id\" is too big.\n");
>  			return -EINVAL;
>  		}
> +		if (port_count > NSIM_BUS_DEV_MAX_PORTS) {
> +			pr_err("Value of \"port_count\" is too big.\n");
> +			return -EINVAL;
> +		}
> +		if (num_queues < 1 || num_queues > NSIM_BUS_DEV_MAX_QUEUES) {
> +			pr_err("Value of \"num_queues\" is out of range.\n");
> +			return -EINVAL;
> +		}
>  		break;
>  	default:
>  		pr_err("Format for adding new device is \"id port_count num_queues\" (uint uint uint).\n");
> diff --git a/drivers/net/netdevsim/netdevsim.h b/drivers/net/netdevsim/netdevsim.h
> index fd5599cd3bb9..550681106290 100644
> --- a/drivers/net/netdevsim/netdevsim.h
> +++ b/drivers/net/netdevsim/netdevsim.h
> @@ -474,6 +474,8 @@ int nsim_setup_tc(struct net_device *dev, enum tc_setup_type type,
>  		  void *type_data);
>  
>  #define NSIM_BUS_DEV_MAX_VFS 4
> +#define NSIM_BUS_DEV_MAX_PORTS 256
> +#define NSIM_BUS_DEV_MAX_QUEUES 4096
>  struct nsim_bus_dev {
>  	struct device dev;
>  	struct list_head list;
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> -- 
> 2.43.0
> 

Adding a guard looks reasonable to me. But I'm not sure if the max port or
queue is enough. Personally, I would prefer doubling them. Let's wait for
others opinion.

Thanks
Hangbin
