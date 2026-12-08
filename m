Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796732586;
	b=rQjO7gQzuPt/9Jjr0XEFN6wErAdKSx8JUyLodgTkGyqz8k5OfvzZVM0OdcjTcw78jZq8
	 XKtVWU7hNSYGe9PVF82kQylkyxRbLjFcQafbY/weBLVW2S2qJ4L39uWTTQcM8alkC8Fdr
	 oRO6Zb3DpeTu1aX9/LgM1GzjJ3sOfi3aPOdfObSKdG41mrqioxE0vW6fwhAYzPaSPv778
	 5II3BOFt2yLSE7yvRaBXxAsuxVxbXb/KdBsP0yTJO4UIv0KBIOBil3cBCEAEK6qPewxIc
	 cwUG5h9REIvq5wETfWUgQpnO30tyZJOx434mT1lxGTF/YkZZ5UvSWo4cPLuYPy3gNkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kswhhvzVrA+HeBDQzLKa1OB7v5Ovs4X/ywWYk6Uai2A=;
	b=q6n1AuNxB4jCyAJrtj5u94e2jvOlMgKPuZX8oEBM3ckIi698qQIhGeQUFboxv+V3FkTW
	 vUa5chTuGrthKWAgFbGJ7J5uxOEq9Ht2FXqlnRgsfBPUWcLNNduJotDIxJol7r4WdOYCp
	 l0iBf2ABqLTOYCwPjAtBCn/UXAa8lp6J8SjWVCYp1xuOQtHb/O/Z2jx9Ujpn2uXKKhS95
	 som++2+gG8dDufkfExkiO26W5AMF+bkssakSzjpAQWITs3zCKjsWXpLlHonYV7IjQeXIM
	 QjPtqShHiz8N8TLAg+XuFLPAFEAqfm08UP5DFs4LGjLnlcVtHKz93GxIrinAwRiTWnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FtRxn0Ss;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE32606A33B
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 12:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE32606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FtRxn0Ss
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so1685537c88.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 04:23:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796732585; cv=none;
        d=google.com; s=arc-20260327;
        b=EGUAt7+xwY2FbFLjDkKs5Db4D1U0jqCfzscusSq31f7vtu6AlAC8017s4Lb1v1TR7o
         EAXi3JRc77fvm17TwkfJDnI+RLbgaPp0rrhXNaUKtipPLWFmyadUOfhYQ2yul/V+2kKN
         xLji/WiRo1FJpTZjJaS776gZscBMHkHd7OZ9egPI1/J43Q1c1IDKngZA/cr9O16FYyLi
         MQ/vemL2L5lwdOed6G0Ny/udJ566SnnST98idM9IxsAPxlwtwqubu7RnMHfazYRAjeUh
         XuDNWBf02FVRmo4Og0CBqexto+kYbwVOOEf18X/90dShq/yie5cS9U2jrdI3/Ln7ZCBm
         ofxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kswhhvzVrA+HeBDQzLKa1OB7v5Ovs4X/ywWYk6Uai2A=;
        fh=zxRcWdLEd0bGMJNVYZKzq4eA44HvYXeUAN7HA9cGBCo=;
        b=hj6p4NRHOATxAl0l/5P3xGDIjba2exzxeeHY0+oved3P95BUyoWB0ZIEuy6t7e76nX
         iIMxy1hY6nAWxWXagJZfRd4XqfzB4VqtqCpb9HGu96nu4wmyCtp9DYE93YN91mVDy2Cq
         sSL9bsf/ZuwBztScaQ5NHqhCS+ddA5gO7l7YQlhIpvZWGbCGx88Rtxt1DJZLoGJF3UCU
         HjfviENj42MSz0XDoUghYrmm8VJnR/72oJnuwUVNtEhDi8gpOorbsmPZbpTzPyjflb7n
         XlGnGeH7QtPeHLsSg6y+BXEzobTQBSdwLUnlsQwGsw3cHMwzGEJXMe4ZNIaH3xq9sHQV
         Mw5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796732585; x=1797337385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kswhhvzVrA+HeBDQzLKa1OB7v5Ovs4X/ywWYk6Uai2A=;
        b=FtRxn0SskT/FZVo9UJfrtB14cM5rBE8L2nsPP9yN0Od5brIkmg7U+fKyAbtoi+0B7o
         GxvacvDr5gvHyLimrp6CtOwDs3/qP/5WR9Isc9RKRuNJHV6LXVBhzh/K0Qm89jt5wth0
         WkoHMGfupSeYDwpsjsWHH8ztkluibezjkKv0PiWcZ7G9tg6Bc5jNmZjh9S8uyOsLJ4Sd
         ZCRrZUjoR59ASb02yhZG8SERFqIC9oP7lOHSVkM2L14e+Ix781GNSQ4ZxW7MYYv3yel0
         +ZGtgo9TF1eNcln18AXixT4VGSI45V54nyh0PxifBqngDBeLjcytkwFg3fK0o2M8cF4g
         e7bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732585; x=1797337385;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kswhhvzVrA+HeBDQzLKa1OB7v5Ovs4X/ywWYk6Uai2A=;
        b=INcL8NUVGvikdlZ4xPBf+Qd7m8WcmaJnTO5ZbEbeFsON2x273pT9geS6dsoBlgnQtq
         iTwUCdORXVxcmQLTevLbk3QuuGvdOlmbOeOm/YCi4oYjYTdJDZ+C9NrIx/WWmJU6th9X
         oubPSYOgUQOuiawEsolMbxRLRKlnXcgC4lflGdV05IrdlAnyYOzuh1o/Q7QIaQVl0hyJ
         wpg1t0fAHlD5guc8u9wfsYL13pAYFeh1oku4LCObakBJ87qlKqK9YP8P2ejMNNgxHwvR
         GhYP2+e5/NUxkCad3X+eglmNZt8mvh9rNTIW122agACfLxwvMazTaW2eDkX1BXVs0lSn
         C4Rg==
X-Forwarded-Encrypted: i=1; AL+hErFsZ6H3UloxMa7t+Ps+BsL6Q0AUST/SRMoNZzfKqkR/hQHXKc/bxzeA/5SiUK03WoXJr6JIk3A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XSsRaLlf3vrzj/HbndbXUk5bLvnpnQXBTQdVHl2wAqUIPUG5a
	fC9jMDWGPDZofxanuDPAVnf3NClRRPtiv7mBdwc/G5eg1dgqD/QyiKB48x+Kcwtw5woz08ay74w
	6TeKlGv8qUXAmGAfH1Pa8CzHCUZKydXjL2LnGa3T9
X-Gm-Gg: AZFdTZd063O3GtmQ7YDB19ROHverPzFcgTxFMBpiqhVNpFRw9xdF8O6Q8zu3ZwR/WTI
	/diLHXszqNJQxcQEj8g3KnvrgzrlM4QTvHFC+JQWvZTaHp/RJL9zNP4+jufPKwskJcldYbyrkCX
	4htHkJtj65rRc+M5RUvDwNyMU1iiQhGwsC4bUnJdgnms0MZ2jn/mD7d36ed9JayIqmt2UrkPfG4
	Jrr3oZPVPUwxgL0U2hElSjRXDMpCwo36Hj4RHfEDyLF1ovV7+lxIaA8Q7dCzusY6oP3x+cY0nvo
	bpStjTcxNrIIdvwxhemE2HctihYJ+78HiXFnCIajRL47v+CJyDNFo5FDu+Q7WGmp3e/UVmljp/h
	lN5Y5/XdkQTzamr9m7L2rvEiBHmWQZgwehUDCFgNiP3/Ttj1nVZsiIOFQfcHCvX7iGcbmjfQPhx
	+E5RXTXQ94S0V/vw96HnpCG09CMbx+nZbtAzwYw7L3TruFXHiaDxPobiokapgLMlokLE+w4w==
X-Received: by 2002:a05:7022:b15c:10b0:1b3:a8a3:c6de with SMTP id
 a92af1059eb24-1b5f1a62d8cmr3556730c88.5.1796732584788; Tue, 08 Dec 2026
 04:23:04 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207160121.679151-1-idosch@nvidia.com>
In-Reply-To: <20261207160121.679151-1-idosch@nvidia.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 8 Dec 2026 04:22:53 -0800
X-Gm-Features: Aa3M54pEDZQGoPap3EB-a6Nv4PsnvxMl2rwkoPoyLC72h5P9lOIsjchuxV4NN-A
Message-ID: <CAAVpQUCqg_MA9k4PguWH1XGynfjwmYHVkz3M_7eWrebRNY5SXQ@mail.gmail.com>
Subject: Re: [PATCH net] ipv6: Do not insert a route whose nexthop device left
 the netns
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	pabeni@redhat.com, edumazet@kernel.org, willemb@google.com, 
	dsahern@kernel.org, horms@kernel.org, ozgunkultekin@gmail.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:03=E2=80=AFAM Ido Schimmel <idosch@nvidia.com> wro=
te:
>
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
> BUG: KASAN: slab-use-after-free in xfrm_lookup_with_ifid (net/xfrm/xfrm_p=
olicy.c:3189)
> Read of size 2 at addr ffff88811665af40 by task ip6rt_netns_uaf/155
>
> CPU: 0 UID: 1000 PID: 155 Comm: ip6rt_netns_uaf [...]
> Call Trace:
>  <TASK>
>  kasan_report (mm/kasan/report.c:595)
>  xfrm_lookup_with_ifid (net/xfrm/xfrm_policy.c:3189)
>  xfrm_lookup_route (net/xfrm/xfrm_policy.c:3355)
>  ip6_dst_lookup_flow (net/ipv6/ip6_output.c:1299)
>  udpv6_sendmsg (net/ipv6/udp.c:1705)
>  __sys_sendto (net/socket.c:2283)
>  [...]
>
> Allocated by task 155:
>  copy_net_ns (net/core/net_namespace.c:571)
>  create_new_namespaces (kernel/nsproxy.c:132)
>  unshare_nsproxy_namespaces (kernel/nsproxy.c:234)
>  ksys_unshare (kernel/fork.c:3321)
>  [...]
>
> Freed by task 59:
>  cleanup_net (net/core/net_namespace.c:722)
>  process_one_work (kernel/workqueue.c:3497)
>  worker_thread (kernel/workqueue.c:3580)
>  [...]
>
> The buggy address belongs to the object at ffff88811665a240
>  which belongs to the cache net_namespace of size 8320
>
> Fixes: 8e5f1bb81274 ("ipv6: Narrow down RCU critical section in inet6_rtm=
_newroute().")
> Fixes: eb1ac9ff6c4a ("ipv6: anycast: Don't hold RTNL for IPV6_JOIN_ANYCAS=
T.")
> Cc: stable@vger.kernel.org
> Reported-by: =C3=96zg=C3=BCn K=C3=BCltekin <ozgunkultekin@gmail.com>
> Signed-off-by: Ido Schimmel <idosch@nvidia.com>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>

Thanks !
