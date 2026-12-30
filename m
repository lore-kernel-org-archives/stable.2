Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624735;
	b=4o75LiVpXuOljIZzPCDhrfY3Xolg+TvzO/2aS811o5R5Gs+NAXNEl2qHM23TAr23oxLL
	 2XCnv9D0a3xfQ61D93bot5lx0/1fRBo31auVy96ERkiE+YwadYNRlvopShGaONZwFqvYW
	 kDZ1qZRlJNtJZFX4khIszv9uZiAQS7R2YpYkn7seGlRAyDE91aqZwE6kiwYFEt05IeTsN
	 0xGv/HRFkklyMtVVh/V1xEzwYZ2pmqGslIPaAr+QXk2YEtLanxTb9oqqNxHUjs9tP2GHE
	 S/oZMFbPYPx8jPXb4jD+S5HZBmGD4b4cAx8YwcANmHxxomGzyR2R3Du1kYSXnJ8kBVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624735;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=hcNXY02yen+nlOTok8XxDOSopRtFcSI8zue/2ndAKy0=;
	b=eESMlOOxFS8TTXTcCCNaMcFnwSswqjAK0LFZVCxV21yJrqwOKMvApdtm4Wxi7DwLkAkq
	 hvFl0Kyb6hX/OCdPoTx+xYs0WYBxXZc3AnZR6LmxlB2P1+F6TH13kVfAYnI1dx1VhvvFg
	 qCN+HZDs07AR0enLNV2W3EMlTZ4ExKc37W3GbNUpwQz8SibMYch3XY+aV0tlZcx5/08tS
	 pnY0ipmREc2e04zHuMFA7W2uoUF7cOuekHQIrvMc3b5ZRfW2AVPRqVjM/OOuOqr9L72bA
	 32XFyLSyxszb0Qm1NmNq0TTl8VV6NPQUFxTaaXJvIvjXL/SBQmosy5ws86386PLEsVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=aLEYhCqc;
	arc=none smtp.remote-ip=195.10.208.42
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353BE606A682;
	Wed, 30 Dec 2026 09:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 353BE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=aLEYhCqc
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jzls02JWhz5ycj;
	Wed, 30 Dec 2026 10:58:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1798624724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hcNXY02yen+nlOTok8XxDOSopRtFcSI8zue/2ndAKy0=;
	b=aLEYhCqc8lsi+bHeA4fkYE0Deir9gKVTbnLa6GMAvZDvOI76A36MZKfzRBUZXBlKop9NvO
	bzVdzq8xmztSpD12TBbFLT5iXuFls0+Q1tz4wXLCHYTbS6REVkibEYytPMFcK4qRpAdKEP
	fCYLkQO53b93Pl4GT10zCrwa0kLVvuwBSicO2/+Mt9yDUqqfWC9PSsq0TYnbKq2Z1gbiC9
	gkzG7oFL3OYKWODQTiaQnYu6YdsQRCmBerb23cI2M9q6vvhPLf9peVUzysCkS1e4CK4Dah
	Q4Ei8CAWdz3IYeHmsS3MsyGutX6fke6yFYeGId5dZCbXTfYlCXXWg9lc/8oeLA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Myeonghun Pak <mhun512@gmail.com>
Cc: netdev@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	weiwan@google.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net] ipv4: release fib_info cached routes after a grace period
Date: Wed, 30 Dec 2026 10:58:34 +0100
Message-ID: <20261230095834.250031-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229222731.36451-1-mhun512@gmail.com>
References: <20261229222731.36451-1-mhun512@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jzls02JWhz5ycj

On Tue, 29 Dec 2026 17:27:31 -0500, Myeonghun Pak <mhun512@gmail.com> wrote:
> rt_fibinfo_free() and rt_fibinfo_free_cpus() release the routes cached
> in nhc_rth_input, nhc_pcpu_rth_output and fnhe_rth_input/output with
> dst_release_immediate(), which frees the rtable synchronously when the
> fib_info held its last reference.
>
> However, these routes are not private to the fib_info: sockets also
> cache them in sk->sk_rx_dst and sk->sk_dst_cache, where lockless readers
> such as tcp_v4_early_demux(), udp_v4_early_demux() and sk_dst_get() use
> them under rcu_read_lock() before, or without, taking a reference.
>
> The grace period that precedes free_fib_info_rcu() does not cover a
> reader that entered its critical section later and found the route
> through a socket. If the socket then drops its reference, this is not
> the last one and starts no grace period, and the fib_info frees the
> route under the reader:
>
>   CPU 0 (RCU callback)      CPU 1 (RX softirq)      CPU 2 (socket RX)
>   --------------------      ------------------      -----------------
>   free_fib_info_rcu()
>                             rcu_read_lock()
>                             tcp_v4_early_demux()
>                               dst = rcu_dereference(
>                                       sk->sk_rx_dst)
>                                                     tcp_v4_do_rcv()
>                                                       RCU_INIT_POINTER(
>                                                         sk->sk_rx_dst,
>                                                         NULL)
>                                                       dst_release(dst)
>                                                         // 2->1, no GP
>     rt_fibinfo_free()
>       dst_release_immediate()
>         // 1->0, immediate
>         // dst_destroy() ->
>         // kmem_cache_free()
>                               dst->ops->family // UAF
>                               dst_check(dst, 0) // UAF
>
> This mirrors the shared-route lifetime issue recently fixed for xfrm
> bundles in commit f74c11a5edc9 ("net: dst: release a bundle's route
> child after a grace period"), whereas IPv6 fib6_nh_release_dsts()
> already uses dst_release().
>
> Use dst_release() in both functions instead, so that the routes are
> freed only after a grace period of their own.

The reasoning and the interleaving make sense and the code LGTM.

> Found by fuzzing and confirmed by code inspection. The KASAN report
> below is from a separate reproducer, in which two CPUs send on one
> connected UDP socket while the route is replaced:
>
>   BUG: KASAN: slab-use-after-free in sk_dst_check+0x5f/0x230
>   Write of size 4 at addr ffff8880111d4c40 by task python3/203
>   Call Trace:
>    sk_dst_check+0x5f/0x230
>    udp_sendmsg+0xb44/0x1d90
>    __sys_sendto+0x363/0x410
>   Freed by task 0:
>    kmem_cache_free+0x21c/0x420
>    dst_destroy+0x204/0x330
>    rt_fibinfo_free_cpus.part.0+0xbc/0x150
>    fib_nh_common_release+0x96/0x250
>    free_fib_info_rcu+0x147/0x300
>    rcu_core+0x55f/0x1830

I checked whether ref-taking readers could fix the issue, but the KASAN
trace above already answers it. sk_dst_get, for example, already takes
one via rcu_dereference(sk->sk_dst_cache) followed by
rcuref_get(&dst->__rcuref), but freeing the dst between those two lines
turns rcuref_get itself into the 4-byte write UAF reported by KASAN.

> The same happens on receive in udp_v4_early_demux(). The TCP
> interleaving above is from code inspection and was not reproduced.
>
> The reproducer uses a loadable module to widen the race: a kprobe delays
> the reader for 40 ms right after it loaded the cached route, and a
> kthread on another CPU holds RCU read sections of 12 ms, which makes
> grace periods longer.
>
> Without the patch, sk_dst_check() reports the use-after-free in 21 of
> 250 rounds, and udp_v4_early_demux() crashes the kernel on the first
> report. With the patch, 250 rounds of each run without a report.
> fib_tests.sh and the pmtu_ipv4_exception test of pmtu.sh give the same
> results with and without the patch. One VRF check in fib_tests.sh fails
> on both kernels, and some of its cases could not run in the test setup,
> which has no VRF support, socat or mausezahn.
>
> The reproducer and this changelog were written with AI assistance.
>
> Fixes: b838d5e1c5b6 ("ipv4: mark DST_NOGC and remove the operation of dst_free()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Myeonghun Pak <mhun512@gmail.com>

As an additional note, fib_nh_common_release is also reached from
nexthop_free_rcu, through fib_nh_release and fib6_nh_release, so the fix
covers routes using nexthop objects as well.

Reviewed-by: Ralf Lici <ralf@mandelbit.com>

-- 
Ralf Lici
Mandelbit Srl
