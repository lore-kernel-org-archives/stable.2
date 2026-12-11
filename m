Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970529;
	b=2Fl69wWIu+F5BKZTFDA03lQZgZpFC/Z5jFM9ZRWVEzd04XlXV7L2V/d87jCp1CfpmMz4
	 bDwJhZNDlRMxQLLNDtwreOgztMP5iHIK31E04Z6jRX0nSM4qthwZkrJEAq8LPY+BCG5il
	 C/KZHW9nF0rFr4R2PIB6KAw6Nf7JHlQzdS2+C+wvh5I8uPhCICm67ew3C1pQ7bAJmTsFp
	 Wj1qNTyTWTeFr4BTvo5G/lnXn7ljRWyuS/l3MB3Pr3g1ppqCYcr1oYoY0Sa/oVTDUW0Do
	 k6pgYEiE1yUQ7gC1Mx8qVK8c3mOP1n+v2I8R7/V8MdOTkt1Rx6SmdgxcyAq4CHQ+SRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970529;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=0N2iGVB9XQTSohzlu+TsjTuNVeTH+GEhNEdE7oFn/Ms=;
	b=lTXcnqsk0Wxf+auJKMfMN1tga8iiYBak/WdGs4Fqd8xzTf549Sur4wykt4ni/D1MAIRw
	 1O7MvvEiVQweXKIvT3k439IDDNra44XwD87EaoE5AVAcvpVOorvT7f1RJAJBz0MneejFE
	 G37OkOGycy0odpbjKb+pU7Uo58pkKVFWzE8/PEO2DvNgq2cpgG2cGV7o5iIoDJhJhoiZQ
	 QlBbE1OZZkLJjVU36KpbcKjxkTuEzIafzGw0i7cibF7j0OkDfO3kNBF8llM7tXdJ55BWj
	 DSvnEJ7T1G3wMokk0UTOu7ggDqVlLnf3aWNagaVMDxcyXv9OOGGjSQWI6wNomfnVpSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b="Pn3E/vSu";
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F39F606A682;
	Fri, 11 Dec 2026 06:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F39F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=Pn3E/vSu
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id A2DED20748;
	Fri, 11 Dec 2026 07:28:43 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id Zc4PA7ZlwhP3; Fri, 11 Dec 2026 07:28:40 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id BEBD52067A;
	Fri, 11 Dec 2026 07:28:40 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com BEBD52067A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796970520;
	bh=0N2iGVB9XQTSohzlu+TsjTuNVeTH+GEhNEdE7oFn/Ms=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=Pn3E/vSuCQfsbUDREN2GfBTEYYh0RjxbZF68HE35QSEL9ymvBTPe9tQsI1Mk5L2bX
	 SGSXOvNaNpY0f2prj6uDbWZlDjhK92El1HWnE9H5zafNEubXAZEgu98lW/9Z8LpdcS
	 Xh2KtlG2nAZjGy7STH36Td+XdUG0nRl/Bw3fzE3JTxIMpLnr/9mM41kmECuQdETBb8
	 nbPeBK6X8K34xIAsr4pwZ+Yll2y2ni6TgOX4fAx/nathpAIjJarzlHNHE4a+CGBkLx
	 6mGXDhGhpzhuyENk96nlMvEnq/6AKdN9OOkH7w6kAWe9FYS0v7a0V7H+merSbyeMX/
	 ugWJjX2ViJ+Ng==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 07:28:39 +0100
Received: (nullmailer pid 467819 invoked by uid 1000);
	Fri, 11 Dec 2026 06:28:39 -0000
Date: Fri, 11 Dec 2026 07:28:39 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Xiang Mei <xmei5@asu.edu>
CC: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>,
	<netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <co+b1976ad70cba359d@bugs.sh>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH ipsec] xfrm: delete the offloaded state on the
 xfrm_state_construct() error path
Message-ID: <axuYF67KIkFgqMYM@gauss4>
References: <20261130221605.663236-1-xmei5@asu.edu>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261130221605.663236-1-xmei5@asu.edu>
X-ClientProxiedBy: EXCH-03.secunet.de (10.32.0.183) To EXCH-01.secunet.de
 (10.32.0.171)

On Mon, Nov 30, 2026 at 03:16:05PM -0700, Xiang Mei wrote:
> xfrm_state_construct() runs the mode's ->user_init() after
> xfrm_dev_state_add() has handed the driver a raw pointer to the state
> (netdevsim's ipsec->sa[i].xs, mlx5e's sadb entry). When ->user_init()
> fails, the error: label just drops the last reference and the gc worker
> frees the state via xfrm_dev_state_free(), which never calls
> xdo_dev_state_delete. The driver keeps a dangling pointer and the
> hardware SA is never retired. iptfs_user_init() returns -EINVAL for a
> non-zero XFRMA_IPTFS_PKT_SIZE no larger than header_len, so a single
> XFRM_MSG_NEWSA with XFRMA_OFFLOAD_DEV and XFRMA_IPTFS_PKT_SIZE=1 is
> enough; netdevsim's ipsec debugfs file then reads the freed state:
> 
>   BUG: KASAN: slab-use-after-free in nsim_dbg_netdev_ops_read (drivers/net/netdevsim/ipsec.c:42)
>   Read of size 2 at addr ffff888010e31b42 by task exploit/146
>   Call Trace:
>    nsim_dbg_netdev_ops_read (drivers/net/netdevsim/ipsec.c:42)
>    full_proxy_read (fs/debugfs/file.c:379)
>    vfs_read (fs/read_write.c:552)
>    ksys_read (fs/read_write.c:696)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> 
>   Allocated by task 146:
>    ...
>    xfrm_state_alloc (net/xfrm/xfrm_state.c:738)
>    xfrm_add_sa (net/xfrm/xfrm_user.c:933 net/xfrm/xfrm_user.c:1072)
>    xfrm_user_rcv_msg (net/xfrm/xfrm_user.c:3934)
>    netlink_rcv_skb (net/netlink/af_netlink.c:2585)
>    ...
> 
>   Freed by task 48:
>    ...
>    kmem_cache_free (mm/slub.c:6764)
>    xfrm_state_gc_task (net/xfrm/xfrm_state.c:621 net/xfrm/xfrm_state.c:638)
>    process_one_work (kernel/workqueue.c:3495)
>    ...
> 
> Call xfrm_dev_state_delete() before dropping the reference, as the
> xfrm_add_sa() failure path already does. It is a no-op when no offload
> was installed, since xfrm_dev_state_add() clears xso->dev on failure.
> 
> Cc: stable@vger.kernel.org
> Fixes: 7ac64f4598b4 ("xfrm: add mode_cbs module functionality")
> Reported-by: co+b1976ad70cba359d@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>

Applied, thanks a lot!
