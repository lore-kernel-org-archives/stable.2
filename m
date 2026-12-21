Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797824391;
	b=omhQoNmRwFJy1TrfdfeYLJMUAVxcgrh/MHXQIPVPDOaIV1YGrUOsQVzl/oM5l7ngqGq3
	 ewMW0T4xDD6/+NKY0SrJC33TDrAHy2tADV208mm3BbhFYgSw3ox7YbS6L/QC8SFttQTTN
	 8M6i7nB7xuWLOR8f5Okw/ukjsp7a+cdzMMXQaIo3ho31KrNIvyQtYoi58exJvNjD3DM4M
	 1qONCaVy6LESH+3VqXUm8cm6D0Q4lsbg9QgoP2GR590vuU3pnaHL7fdZd50N775/kaQmv
	 dhdDtjiYV6PrKY8iWBYV0i7JAWVd+R1gZyfbKv2S0arGZEqO4BIYXvg/LgHsvomdMEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797824391;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ko3CuZEWWb74Xvb0EWOprMUdmbWveB8l0Rsr5Ndg4yY=;
	b=kbTpqT0oMuRjgsJMIRJY5ivbzRHqJDy3Crf7mVg55Bd6RdNDWiWkyGVe/05nREBgIzT4
	 Fd+4NTbVBF/nHEjzTM6ecNwav8caXSN37q5k88lWaJeuA4oGT5NdfvOI21R+kBiwqqlO9
	 IbAdOeaTYRD6ZB8mVAYfvnfNp/z2WiVt9PmuJRD/XwjQQbV+YdM5lHzNJ1U55S5mJlOg/
	 nEDQxfqXDZ00XA9EhdozSp22AyAPzmqnAQ4qm4iwXtETt8yyZgFlYEJsl5TJayRu2Gu1h
	 iKLfNL48EOuVLlsDq5ZBcQzepwxqwe/8mmb5tK+IYlduJyeMMy6xtyUNx+Ypppht5EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DVxfMDMS;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A66606A31A;
	Mon, 21 Dec 2026 03:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DVxfMDMS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797824391; x=1829360391;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Ko3CuZEWWb74Xvb0EWOprMUdmbWveB8l0Rsr5Ndg4yY=;
  b=DVxfMDMSFWP6f2iiGn6rfcSdz45JcICL41OQIGLmoSMsU0QB4a6eyJMM
   /2Bza0x60fER/qfQuc8juKYKTemLTPZDzxahumNyJg7furP1hH/BssjUd
   J8MirNgAtX2ZSqNABpSy/UiiQ05iUAXMKUBO1cAiEJL7700bqEPlfpkOa
   tKCNs7bIqOwETNUTGg97uOmFPcwj80hsUomAmhehV8bU2ZrNk4O35kYu1
   KslUscO79TaQn47Kc2XoGpzWYerERgr/ZbY4Z1aGYVpT+x/xVBLasC0wO
   xZZbTBqrlFpfk3mkshsYvmCyr6nOH1ftf/YfRots6AG47Kyg10sZOlZ4F
   w==;
X-CSE-ConnectionGUID: 8Ovj6LvFQsCiCTCEffomng==
X-CSE-MsgGUID: KWrVla+ETxeqyGH4vKbRbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6877824"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6877824"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:39:50 -0800
X-CSE-ConnectionGUID: CWeq5oPbRn6M8QUji2sZeA==
X-CSE-MsgGUID: /dAWJapoTSeE50vavlAVYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18861879"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:39:49 -0800
Received: from [10.107.18.217] (unknown [10.107.18.217])
	by linux.intel.com (Postfix) with ESMTP id D172120B8CEE;
	Sun, 20 Dec 2026 19:39:45 -0800 (PST)
Message-ID: <6ea887b2-82e0-4d70-9d22-e209e8693fc9@linux.intel.com>
Date: Mon, 21 Dec 2026 11:39:44 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 1/2] net: introduce helper to resolve hardware
 timestamps from skb
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, kuniyu@google.com,
 gerhard@engleder-embedded.com, richardcochran@gmail.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, vinicius.gomes@intel.com,
 yoong.siang.song@intel.com, hong.aun.looi@intel.com, khai.wen.tan@intel.com
References: <20261210072314.3450417-2-khai.wen.tan@linux.intel.com>
 <179723489538.3136.13792339446721464993@kernel.org>
Content-Language: en-US
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
In-Reply-To: <179723489538.3136.13792339446721464993@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/2026 3:54 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 2 (1) · Medium: 0 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The fix is incomplete: TCP still exposes the netdev_data kernel
>    pointer as a hardware timestamp.
> - [High] skb_get_hwtstamp() (net/core/skbuff.c:5929-5934) zeroes the
>    result only when dev_get_by_napi_id() returns NULL.
> 
Both looks valid. Will update these in v3.
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the late-
>    timestamp resolution path that this patch exports as a general helper…
> 
> --
> 
> net: introduce helper to resolve hardware timestamps from skb
> 
> This moves hardware timestamp resolution, including late resolution via
> netdev_get_tstamp(), out of net/socket.c and into a new exported helper,
> skb_get_hwtstamp(). It also changes the lookup failure case. When late
> resolution is requested and the device lookup fails, the helper now
> returns 0 instead of the stored netdev_data pointer.
> 
>> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
>> index 8ac7ad1378a12..74cf3f771bb04 100644
>> --- a/net/core/skbuff.c
>> +++ b/net/core/skbuff.c
>> @@ -5916,6 +5916,35 @@ void skb_tstamp_tx(struct sk_buff *orig_skb,
>>   }
>>   EXPORT_SYMBOL_GPL(skb_tstamp_tx);
>>   
>> +ktime_t skb_get_hwtstamp(struct sk_buff *skb, u32 sk_tsflags, int *if_index)
>> +{
>> +	struct skb_shared_hwtstamps *shhwtstamps = skb_hwtstamps(skb);
>> +	bool cycles = sk_tsflags & SOF_TIMESTAMPING_BIND_PHC;
>> +	struct net_device *orig_dev;
>> +	ktime_t hwtstamp;
>> +
>> +	if (!(skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP_NETDEV))
>> +		return shhwtstamps->hwtstamp;
> 
> [Severity: High]
> Is this fix complete for TCP and MPTCP? The commit message says the stored
> value "may be driver data rather than a timestamp, so returning it could
> expose a kernel pointer". TCP receive timestamps, however, never pass
> through __sock_recv_timestamp() or this helper:
> 
> include/net/tcp.h:tcp_update_recv_tstamps() {
> 	tss->ts[0] = skb->tstamp;
> 	tss->ts[2] = skb_hwtstamps(skb)->hwtstamp;
> }
> 
> This reads the hwtstamp/netdev_data union without checking
> SKBTX_HW_TSTAMP_NETDEV. tcp_recv_timestamp() then passes tss->ts[2] to
> userspace via put_cmsg_scm_timestamping{,64}(). __mptcp_recvmsg_mskq() in
> net/mptcp/protocol.c calls the same tcp_update_recv_tstamps().
> 
> On igc, igc_construct_skb() sets both the flag and the pointer for every
> timestamped RX frame:
> 
> 	if (ctx->rx_ts) {
> 		skb_shinfo(skb)->tx_flags |= SKBTX_HW_TSTAMP_NETDEV;
> 		skb_hwtstamps(skb)->netdev_data = ctx->rx_ts;
> 	}
> 
> igc maps any RX filter other than NONE to HWTSTAMP_FILTER_ALL. tsnep does
> the same thing with rx_inline. On these NICs, every TCP segment therefore
> carries the pointer.
> 
> Would an unprivileged TCP or MPTCP socket using SO_TIMESTAMPING with
> RAW_HARDWARE then receive a direct-map address encoded as tv_sec/tv_nsec,
> and never a real timestamp? This needs RX_HARDWARE as well, or no
> OPT_RX_FILTER.
> 
> Later in the series, "af_packet: Fix wrong timestamps in tcpdump" converts
> the af_packet consumer, tpacket_get_timestamp(). The TCP path is still not
> converted by the end of the series.
> 
> Since this is tagged for stable, should tcp_update_recv_tstamps() also use
> skb_get_hwtstamp() or an equivalent check?
> 
>> +
>> +	rcu_read_lock();
>> +	orig_dev = dev_get_by_napi_id(skb_napi_id(skb));
>> +	if (orig_dev) {
>> +		if (if_index)
>> +			*if_index = orig_dev->ifindex;
>> +		hwtstamp = netdev_get_tstamp(orig_dev, shhwtstamps, cycles);
> 
> [Severity: High]
> Can this still return the netdev_data pointer when the lookup finds a
> device without ndo_get_tstamp? Only igc and tsnep implement it, and
> netdev_get_tstamp() otherwise falls back to the raw union:
> 
> include/linux/netdevice.h:netdev_get_tstamp() {
> 	...
> 	if (ops->ndo_get_tstamp)
> 		return ops->ndo_get_tstamp(dev, hwtstamps, cycles);
> 
> 	return hwtstamps->hwtstamp;
> }
> 
> Here is one way this can happen. An igc or tsnep RX skb, carrying the flag
> and the pointer, is bridged or routed to a veth. With CONFIG_XPS,
> netdev_core_pick_tx() overwrites the shared napi_id/sender_cpu field:
> 
> 	if (sender_cpu >= (u32)NR_CPUS)
> 		skb->sender_cpu = raw_smp_processor_id() + 1;
> 
> veth_forward_skb() and skb_scrub_packet() keep skb_shinfo()->tx_flags and
> the hwtstamps. If the receiving veth uses NAPI (GRO, XDP or threaded
> mode), the skb goes through veth_poll()->veth_xdp_rcv()->napi_gro_receive().
> Then __skb_mark_napi_id() replaces the now-invalid id with the veth NAPI
> id:
> 
> 	if (!napi_id_valid(skb->napi_id))
> 		skb->napi_id = gro->cached_napi_id;
> 
> Next, a UDP, raw or AF_PACKET socket in the container that uses
> SO_TIMESTAMPING with RAW_HARDWARE reaches
> __sock_recv_timestamp()->skb_get_hwtstamp(). dev_get_by_napi_id() returns
> the veth, and netdev_get_tstamp() returns the raw igc pointer. Because
> "if (hwtstamp)" is true, the pointer ends up in tss.ts[2].
> 
> After "af_packet: Fix wrong timestamps in tcpdump", tpacket_get_timestamp()
> also uses this helper, so tcpdump on the veth would see the pointer too.
> 
> Should the helper return 0 whenever SKBTX_HW_TSTAMP_NETDEV is set and the
> resolved device has no ndo_get_tstamp, rather than relying on the raw
> fallback in netdev_get_tstamp()?
> 
>> +	} else {
>> +		/* hwtstamps holds netdev_data, a kernel pointer; return
>> +		 * nothing to prevent leak when device lookup failed in
>> +		 * dev_get_by_napi_id().
>> +		 */
>> +		hwtstamp = 0;
>> +	}
>> +	rcu_read_unlock();
>> +
>> +	return hwtstamp;
>> +}
>> +EXPORT_SYMBOL_GPL(skb_get_hwtstamp);
> 
> [Severity: High]
> This is a pre-existing issue, not one introduced by this patch. Still, the
> late resolution path exported here dereferences a pointer whose lifetime
> the skb does not guarantee.
> 
> In igc_clean_rx_irq(), "ctx.rx_ts = pktbuf" points into the RX ring page.
> igc_construct_skb() stores that pointer in netdev_data. Some frames fit
> entirely in the copied header, for example PTP event messages and TCP
> ACKs. For those, no frag is attached:
> 
> drivers/net/ethernet/intel/igc/igc_main.c:igc_construct_skb() {
> 	...
> 	size -= headlen;
> 	if (size) {
> 		skb_add_rx_frag(skb, 0, rx_buffer->page,
> 				(va + headlen) - page_address(rx_buffer->page),
> 				size, truesize);
> 		igc_rx_buffer_flip(rx_buffer, truesize);
> 	} else {
> 		rx_buffer->pagecnt_bias++;
> 	}
> 	...
> }
> 
> In that case the skb holds no reference to the page, and the page half
> goes back into the ring without a flip. A later refill DMAs another
> frame's inline timestamp over it, and an ifdown or reconfiguration frees
> the page.
> 
> At recvmsg() or error-queue read time, the path is
> skb_get_hwtstamp()->netdev_get_tstamp()->igc_get_tstamp(), which does:
> 
> 	tstamp = hwtstamps->netdev_data;
> 
> 	if (cycles)
> 		timestamp = igc_ptp_rx_pktstamp(adapter, tstamp->timer1);
> 	else
> 		timestamp = igc_ptp_rx_pktstamp(adapter, tstamp->timer0);
> 
> Could this return another packet's timestamp? Could it read a freed page
> that may have been reallocated, and pass the converted result to
> userspace? With DEBUG_PAGEALLOC, the read might also fault.
> 
> This patch exports the dereferencing path, and "af_packet: Fix wrong
> timestamps in tcpdump" adds another caller. More consumers now depend on
> this lifetime assumption.
> 
> tsnep does not seem to be affected, because its rx_inline lives in the
> skb's own build_skb head.
> 
> [ ... ]
> 

