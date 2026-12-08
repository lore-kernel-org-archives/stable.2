Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712886;
	b=RgroLdIY63KAVIMa1deXwmBPAzd2X/OhULwAqJApH0qrNI4n2lj8NxA3S6EujFt/QLqX
	 0SgLtb/2Iy80SHBWs3FdlkJInY1IbTC9pcgqVjhB9UQGtfiOXJQwSKyq6v9k2gtKKb8pk
	 8bP6aN4dDJeH0qKprrs61H5AyAXc++iHZK0Ob7YocFlBD+h2DNtc4cIpXQiz0Cern8pPT
	 enGgDzmYqoKB/YWcsozXzAPqbrYc88QgO++OqQWwv8zFaL2fF1J0xFxgotC7GfSGL7A+I
	 zId0S0b3szaAT8MPX1muDgEqJeJjhguaJhp7Mzl2XzYUq29OtxTS7RnywXZ9HhgyvSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712886;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yruro+zY0c/IMDK9kDbgPXzR/Hxzya844M5nIQcKSQY=;
	b=zoX1zTAjFWbeYeAbPsZ1bZSSdvaNrdMj3nHv1AKQvn34JmXNjz1fYCOwHpmS7riRzXos
	 LjpGXQxI/5dgthAeXjAV2x1roI2qE/Von2IejzvD5nFN5QISfpwKQSsYc6KvJNt0b8euo
	 eHA77r0K0Uu77Y/++0nOIQ3N1rsjvM75m/m8ar3qJPPKb9guxkTD7wI9bq5ld1J4J5LHv
	 COpBj8ZsWfh84aLpkGzW0MpEJ7k8BxSddQov+qNTC3Ya0TuxGs3iTYhqgFKpw79rMHRFV
	 AslM8CW3bK7MAPac2HW6af3Yzs8+kJupezeLsQHSC/A9cqAuhOSRWMmcvcIxg1b6sjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qk0OHtUe;
	arc=none smtp.remote-ip=91.218.175.219
Received: from mta0.migadu.com (out-219.mta0.migadu.com [91.218.175.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03AD606A339
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 06:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F03AD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qk0OHtUe
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=g3SETeGFoUso7NYZqc7McQEp9Q9LZsnMYLhpZusTxOA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796712882; v=1; x=1797317682;
 b=Qk0OHtUeFgrX37gJNkO+NzKSWHYa5CKME0mAZpTjVTHORZBOj59gDmCjtlPdVzlJHYpVf9m+
 6TNHMvwrZb/kGI/9ma4vwKx7dFVqX/7ETstKtmiAdUqRd2Wr3OctewX51Yqv+fPVqrShNcjXzM6
 Z4e5huVnrZxfLw/b26c6XGy4=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e8836c28ce626adc;
	Tue, 08 Dec 2026 06:54:42 +0000
X-Mizu-Trace-ID: e8836c28ce626adc
X-Migadu-Flow: FLOW_OUT
Message-ID: <5aa87420-8231-4ce2-9e99-1919bbd55cfc@linux.dev>
Date: Tue, 8 Dec 2026 15:54:30 +0900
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
Subject: Re: [PATCH net] ipv6: Do not insert a route whose nexthop device left
 the netns
To: Ido Schimmel <idosch@nvidia.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, dsahern@kernel.org,
 horms@kernel.org, kuniyu@google.com, ozgunkultekin@gmail.com,
 stable@vger.kernel.org, netdev@vger.kernel.org
References: <20261207160121.679151-1-idosch@nvidia.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <20261207160121.679151-1-idosch@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026/12/8 at 1:01 Ido Schimmel wrote:
> Since commit 8e5f1bb81274 ("ipv6: Narrow down RCU critical section in
> inet6_rtm_newroute()."), nothing prevents the nexthop device of a route
> from being moved to another netns between the time the device is looked
> up and the time the route is inserted into the FIB. If the route is
> inserted after __dev_change_net_namespace() flushed the routes using the
> device from the old netns, the route is left in the old netns pointing
> to a device in another netns.
> 
> Such a route is never flushed, so the device reference is leaked and
> the route's cached dsts can be used after the device's netns is freed.
> An unprivileged user can trigger a use-after-free of the freed netns
> from its own network namespace [1].
> 
> Fix by checking under the table lock that the nexthop device is still
> listed in the netns before inserting the route. The device is unlisted
> before the routes are flushed and both the flush and the insertion take
> the table lock, so either the insertion sees the device as unlisted or
> the flush sees the route. Checking dev_net(dev) is not enough as it is
> only updated after the routes are flushed.
> 
> Do the check in fib6_add() so that it covers all the RTNL-less callers:
> RTM_NEWROUTE (single path and multipath), SIOCADDRT and anycast joins.
> fib6_add() is called with BH disabled, so dev_get_by_index_rcu() can be
> used without rcu_read_lock().
> 
> [1]
> BUG: KASAN: slab-use-after-free in xfrm_lookup_with_ifid (net/xfrm/xfrm_policy.c:3189)
> Read of size 2 at addr ffff88811665af40 by task ip6rt_netns_uaf/155
> 
> CPU: 0 UID: 1000 PID: 155 Comm: ip6rt_netns_uaf [...]
> Call Trace:
>   <TASK>
>   kasan_report (mm/kasan/report.c:595)
>   xfrm_lookup_with_ifid (net/xfrm/xfrm_policy.c:3189)
>   xfrm_lookup_route (net/xfrm/xfrm_policy.c:3355)
>   ip6_dst_lookup_flow (net/ipv6/ip6_output.c:1299)
>   udpv6_sendmsg (net/ipv6/udp.c:1705)
>   __sys_sendto (net/socket.c:2283)
>   [...]
> 
> Allocated by task 155:
>   copy_net_ns (net/core/net_namespace.c:571)
>   create_new_namespaces (kernel/nsproxy.c:132)
>   unshare_nsproxy_namespaces (kernel/nsproxy.c:234)
>   ksys_unshare (kernel/fork.c:3321)
>   [...]
> 
> Freed by task 59:
>   cleanup_net (net/core/net_namespace.c:722)
>   process_one_work (kernel/workqueue.c:3497)
>   worker_thread (kernel/workqueue.c:3580)
>   [...]
> 
> The buggy address belongs to the object at ffff88811665a240
>   which belongs to the cache net_namespace of size 8320
> 
> Fixes: 8e5f1bb81274 ("ipv6: Narrow down RCU critical section in inet6_rtm_newroute().")
> Fixes: eb1ac9ff6c4a ("ipv6: anycast: Don't hold RTNL for IPV6_JOIN_ANYCAST.")
> Cc: stable@vger.kernel.org
> Reported-by: Özgün Kültekin <ozgunkultekin@gmail.com>
> Signed-off-by: Ido Schimmel <idosch@nvidia.com>
> ---
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

Thanks,
Xuanqiang
