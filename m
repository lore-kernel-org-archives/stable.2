Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718351;
	b=W4PscpXetcij8GGdcZfIftBiUd/nEXVSyDnsm4eCH6chEF0PzyQifyZCvGuzOVCgn0xc
	 vehZ+k2JA9F1vunC71ffWhKna77TAEehEpqfVwfGo6CvH0xMyTmQdFqvf7kcNC21IC7Vg
	 GjGck+Tl1gndUoFhIbp+nxr19QErgEsubZsPCqO+lkXU6pMd5q36PYR765bzwDRQPJdVs
	 L/EG2om1s1QKkxF3Kf0BNEfBWdnBPXB3RFljYSJTEfBriN6Yha2HzM30PRXGYa7INDpOF
	 t6CvW7XijD9vOpEWUxJ/TZxsGcpnWVxTtUAJNpdJr9YLZMidDnSnUMPp30r7ZKzI1fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718351;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NVi35ZHAsETJ0czmbg1ZJnI2i5CC+lU7IbQ10eqEzFQ=;
	b=mZCWgCSW1GP2/tjOPVP0jiPOQq/fftV4zHGcNjM0ePu7HRqjhHbaS+h7vvPj2MbWiR9n
	 NbDqK/p3YU9pIiAu+X257EVDnxi9MIO9qNKKBRbEW3iE/pZmLN1Hw2lmo29tStoZLGtgH
	 0SfcVYuIhBmhNFFd6jtceWI3fQ0NnqpR9V7gz7siuFmr3UezJEEnSBXRwJo2m0LqqG3kU
	 22ylKBnlHr4Z0/eZqAQYCFYWdwOCtix90doA2qOFStjmgiJY7TR4J3n+0bR4LEiFNfbRU
	 I4+c8Fy6GEdYvAbC2yjN99eJZ8j6LHjWGt0ZwdhvFTkve3hNo13UDAtT6uwvQIj6uLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xUlvUTlb;
	arc=none smtp.remote-ip=91.218.175.219
Received: from mta0.migadu.com (out-219.mta0.migadu.com [91.218.175.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5814B606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5814B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xUlvUTlb
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nHt9ylNX3K9G8HY7oVm1p3/nMKcffjSA0Nmaql42ik0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796718348; v=1; x=1797323148;
 b=xUlvUTlb8nqtr7M6/vP9/zqXeH5f/TGZcCJmH7siIt8kOioqoNSiOatEMTPWRuxTVgBpK7O4
 2O++iSyoqOEltdF6l6knOxEp2TByWcERn8LEvOC8Z7GZAo42LlB19RTF3wk4G+4cafgc/kz4+fJ
 hA+BspI8O87I2yhbjo5UDNuk=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 677dce5d31941983;
	Tue, 08 Dec 2026 08:25:43 +0000
X-Mizu-Trace-ID: 677dce5d31941983
X-Migadu-Flow: FLOW_OUT
Message-ID: <5372e198-abae-436f-bef5-913074600c83@linux.dev>
Date: Tue, 8 Dec 2026 17:25:28 +0900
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
Subject: Re: [PATCH net] ipmr: Fix use-after-free when resolving queued
 packets
To: Ido Schimmel <idosch@nvidia.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, dsahern@kernel.org,
 horms@kernel.org, kafai@fb.com, weiwan@google.com, ozgunkultekin@gmail.com,
 stable@vger.kernel.org, netdev@vger.kernel.org
References: <20261208070600.821420-1-idosch@nvidia.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261208070600.821420-1-idosch@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026/12/8 at 16:06 Ido Schimmel wrote:
> UDP early demux attaches the socket's cached dst to the skb without
> taking a reference. Such a dst is only valid in the current RCU
> read-side critical section.
> 
> When a multicast packet does not match an MFC entry, ip_mr_input()
> queues it (or a clone of it) on the unresolved queue of the (S, G) until
> user space installs a matching entry or the unresolved entry expires. If
> the socket is closed in the meantime, the dst is freed and when the
> entry is later resolved the queued packets are forwarded with a dangling
> dst, resulting in a use-after-free [1].
> 
> Unlike in ip6mr, the dst cannot simply be dropped before queueing the
> packet as ip_mr_forward() uses it to identify looped back packets.
> 
> Fix by taking a reference on the dst before queueing the packet and drop
> the packet if this fails. Do it before taking the unresolved queue lock
> since it is a global lock and we want to avoid doing unnecessary work
> while holding it. This also avoids creating an unresolved entry and
> notifying user space about a packet that is going to be dropped.
> 
> [1]
> BUG: KASAN: slab-use-after-free in skb_dst_force.isra.0 (include/linux/rcuref.h:87 include/net/dst.h:311 include/net/dst.h:327)
> Write of size 4 at addr ffff88800b852080 by task d5-ipmr-noref/328
> 
> Call Trace:
> <TASK>
> [...]
> skb_dst_force.isra.0 (include/linux/rcuref.h:87 include/net/dst.h:311 include/net/dst.h:327)
> __sock_queue_rcv_skb (net/core/sock.c:512)
> sock_queue_rcv_skb_reason (net/core/sock.c:535 net/core/sock.c:526)
> ipmr_cache_report (include/net/sock.h:2553 net/ipv4/ipmr.c:1154)
> ipmr_prepare_xmit (net/ipv4/ipmr.c:1949)
> ipmr_queue_fwd_xmit.isra.0 (net/ipv4/ipmr.c:2016)
> ip_mr_forward (net/ipv4/ipmr.c:2182)
> ipmr_cache_resolve (net/ipv4/ipmr.c:1063)
> ipmr_mfc_add (net/ipv4/ipmr.c:1341)
> ip_mroute_setsockopt (net/ipv4/ipmr.c:1550)
> [...]
> 
> Freed by task 0:
> [...]
> kmem_cache_free (include/linux/kasan.h:239 mm/slub.c:2780 mm/slub.c:6637 mm/slub.c:6764)
> dst_destroy (net/core/dst.c:122)
> rcu_do_batch (kernel/rcu/tree.c:2650)
> rcu_core (kernel/rcu/tree.c:2919)
> handle_softirqs (kernel/softirq.c:669)
> [...]
> 
> Fixes: d24406c85d12 ("udp: call dst_hold_safe() in udp_sk_rx_set_dst()")
> Cc: stable@vger.kernel.org
> Reported-by: Özgün Kültekin <ozgunkultekin@gmail.com>
> Signed-off-by: Ido Schimmel <idosch@nvidia.com>
> ---
Looks good to me.

Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Thanks!
Xuanqiang
