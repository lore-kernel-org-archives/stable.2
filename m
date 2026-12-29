Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583257;
	b=HKI0ufjCrFwChIK7xqoCDkOF6UJ/zT7B8+KLxhFcqIP4VKQDLvNVw+03k8IlZ+JASL20
	 AuihES7wcZRIJ89WUsap9ZbNTsLgMD34Qd8gBpHfWnYLRgoM8ipZnh0Vjb787R6vHkUGG
	 zPtdffGzFpgqR/wGrhINEbs5oIPPVA7Dz36T/BJwfhuF1v4pzBE53HTX7w5fNjLTDZ764
	 l/qBTDavFYe2mXIiRLdbqc7uVgpogGJ6q2ujCwlQvWkIdVPfmftmmc9ACMQA5IZpTqwpc
	 dLOOYhiTCs0DMjSuTJ2EkUy3P/N1rVqqpMw1OEn6K2BV1c7VE4Zl6DsF9D2Q8VZvlyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OQnYmBbDmv7Kv6dz/geOjNt4x1aA4yBYxy9ipHyks/E=;
	b=ww6hsciyfM8IZRNOO8K6nlgYzUq+NP4zlldam2q5Ul1eqgfUWGHUGXKUfw6+Mb4PfeKX
	 e8LPJK7kYWff8IScE7LA3lz06LdHOTkLKkgMP0sUP2a9UTFS6S/D3rxzJrVQWw6Cfemr7
	 M8zh1XYPrWhi5hQLv09joEq8Lu7ybH4F8+wYXt6e+WO/HME5CuAeOjEVwCFsihqpLTIgo
	 yeqF9Iup9QCVhUxDLbzlNX/3pnKZWzvhUiNGOByEF2C8xq57ptb/hgU1UXKjZSIL/FseR
	 Bfdf1pz5bR5iteppCfeXC8AcsRwO2ycZ/z6pZWEAMboEPetrhTDYWNPOTBvJKmnkcbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Slkkw8KC;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE2C606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE2C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Slkkw8KC
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9247e3ea98cso58687486d6.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583255; x=1799188055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OQnYmBbDmv7Kv6dz/geOjNt4x1aA4yBYxy9ipHyks/E=;
        b=Slkkw8KChbC0yN3waQgGtN6nZfFbSnAwXROzrXpQuLOULVgEgnb9sYqB7Fzyc7y4E+
         RjY/8e0w4Rg6FwwfppQnZWMOSs+LeabTN8OACp5xMkZzt9sj81oZjndlgL189Qrk08uM
         LZyMxBoXtpnLY3AiRTo7eVv/kwJWtccmjIebEjpe0ThMSk16nFKy3qWtazA4pvWKgnF5
         kPJWLg2xpDjx861WKkPqR7uRLXvhXPg/HbQqirAzkbDQk6cK21n3vjxVtzFxN1neN63O
         B43dtUcI0RC71ltIzxXSP9pcIOR3XqIpRJ9ITaF3+wuIKiaX88NLv4riL5QWvUSpO9ld
         +Myw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583255; x=1799188055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQnYmBbDmv7Kv6dz/geOjNt4x1aA4yBYxy9ipHyks/E=;
        b=0F7Am4asvXVYmtXtKbYJkmgnSwGXr/VSn5dbPB5Zsn83c1fVbyaQ/a29KeClxprZKy
         HM3DI7GeEypwOvJOBICy6Of9TfA3/QngNwMtLtSkRLmY7UW0ZfxRw634qTRe59rzNz/e
         N5n9t7Qn/TsXuEX6dm8ZkYTOl4PQEjltiVghVqHEBpyArJwd67b9OZxQmzpgg15N4u5f
         LOkyn16M8SxWEj5eBlyomOo2vqGQnki6Z0/5y4f+EHlMn0igxnYwz1b3U8Hk1ML0NxpH
         0h0U8Ehn0xa+hbgR3TgsMy3Bj0If3TxscZn9VVg20LZ87xGt6kGy65/SQLa2X2XSx+63
         KIcw==
X-Forwarded-Encrypted: i=1; AL+hErH7zMFbeQ1xYsj5uErwDp5S9yoG56bM+q1MFKwd9paB2lQHqINHCGx9e8XKz7ZjB1G/ZBZPB9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHugvgDvFipwXclcVrO4efZHdzAjaApBaQuGKdhOYbcnKloSeLu
	tNwQXleJUFAWgotCMS4sbrZGOSypvY+bvFyrUOFrxHtKbYjMrlwUgZw=
X-Gm-Gg: AZFdTZf2zUFXd/Z3y4oirqgpat1MiUI7ftw14C380NALa0kPLnyFlfHwDS0u48eIzRg
	8dV2Vx+wk6xyJO1f+LPXISgk+oJBzDVyQk7zMhpuIC/P6OFKGGT6xs6BZ8YcLeG1piLbSvrCc1D
	thGLyUdflLxfNKSeII6vhCW1wqylJD9rTXUyREKUmDc4qlRHhMXF0DVu2LbAmWy95IrY4nV1Uy+
	a5C4FofQTZuBy6Hnrel356HcvPlEqEXNjkVdZ4dnPgcekQ0Ftqd307uSAsDPyfwCx7vOjPHy592
	LpXu2sRPeoeCWiwqWStAPcCQD5Cr7O41CnNuD7Jxx+q8dWHtwglvuwqbxN0qnf35B8ML1AnT1BD
	wWKm6M03ZpYftAdlat2WNrRkZ2vDQN/TM8KmC5rWrgdBEFMwVJshRGk4VAXfCjJUuOt5rkUmYT7
	Uf3TUWqrTQLs/D+oRG793W8GQpX5UDCD0nEi846JwGUZOQMLP1EiKe9B6VoOO+BGgxEa3QgSmIH
	QnKbo75rb3wbSR8Rs4cTfb+NDe7As7edXeMuaAML9nlMLxqGJ0QP24UKAV4zPkJwjR302Nc3pt9
	8/k/tVTFhI72dgNiDA2Ro9gCMxPADrdxoTA1YuC+tQe/vH68hXwuWbPNbtbneA2Kup9PiPFjtIA
	w5wIApDylCZngyMwZs72ncVFBMWf6qLl583Pz5LMtAkdwfJ+YlbSkBCFvO7ITF15gIm34FBz76m
	WdhPAi0w==
X-Received: by 2002:a05:6214:860e:b0:924:9eb2:e72a with SMTP id 6a1803df08f44-9249fb033f2mr458414656d6.0.1798583255525;
        Tue, 29 Dec 2026 14:27:35 -0800 (PST)
Received: from localhost.localdomain ([104.39.216.13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265e81103asm140017876d6.22.2026.12.29.14.27.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 14:27:35 -0800 (PST)
From: Myeonghun Pak <mhun512@gmail.com>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	weiwan@google.com,
	ralf@mandelbit.com,
	Myeonghun Pak <mhun512@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] ipv4: release fib_info cached routes after a grace period
Date: Tue, 29 Dec 2026 17:27:31 -0500
Message-ID: <20261229222731.36451-1-mhun512@gmail.com>
X-Mailer: git-send-email 2.47.1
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

rt_fibinfo_free() and rt_fibinfo_free_cpus() release the routes cached
in nhc_rth_input, nhc_pcpu_rth_output and fnhe_rth_input/output with
dst_release_immediate(), which frees the rtable synchronously when the
fib_info held its last reference.

However, these routes are not private to the fib_info: sockets also
cache them in sk->sk_rx_dst and sk->sk_dst_cache, where lockless readers
such as tcp_v4_early_demux(), udp_v4_early_demux() and sk_dst_get() use
them under rcu_read_lock() before, or without, taking a reference.

The grace period that precedes free_fib_info_rcu() does not cover a
reader that entered its critical section later and found the route
through a socket. If the socket then drops its reference, this is not
the last one and starts no grace period, and the fib_info frees the
route under the reader:

  CPU 0 (RCU callback)      CPU 1 (RX softirq)      CPU 2 (socket RX)
  --------------------      ------------------      -----------------
  free_fib_info_rcu()
                            rcu_read_lock()
                            tcp_v4_early_demux()
                              dst = rcu_dereference(
                                      sk->sk_rx_dst)
                                                    tcp_v4_do_rcv()
                                                      RCU_INIT_POINTER(
                                                        sk->sk_rx_dst,
                                                        NULL)
                                                      dst_release(dst)
                                                        // 2->1, no GP
    rt_fibinfo_free()
      dst_release_immediate()
        // 1->0, immediate
        // dst_destroy() ->
        // kmem_cache_free()
                              dst->ops->family // UAF
                              dst_check(dst, 0) // UAF

This mirrors the shared-route lifetime issue recently fixed for xfrm
bundles in commit f74c11a5edc9 ("net: dst: release a bundle's route
child after a grace period"), whereas IPv6 fib6_nh_release_dsts()
already uses dst_release().

Use dst_release() in both functions instead, so that the routes are
freed only after a grace period of their own.

Found by fuzzing and confirmed by code inspection. The KASAN report
below is from a separate reproducer, in which two CPUs send on one
connected UDP socket while the route is replaced:

  BUG: KASAN: slab-use-after-free in sk_dst_check+0x5f/0x230
  Write of size 4 at addr ffff8880111d4c40 by task python3/203
  Call Trace:
   sk_dst_check+0x5f/0x230
   udp_sendmsg+0xb44/0x1d90
   __sys_sendto+0x363/0x410
  Freed by task 0:
   kmem_cache_free+0x21c/0x420
   dst_destroy+0x204/0x330
   rt_fibinfo_free_cpus.part.0+0xbc/0x150
   fib_nh_common_release+0x96/0x250
   free_fib_info_rcu+0x147/0x300
   rcu_core+0x55f/0x1830

The same happens on receive in udp_v4_early_demux(). The TCP
interleaving above is from code inspection and was not reproduced.

The reproducer uses a loadable module to widen the race: a kprobe delays
the reader for 40 ms right after it loaded the cached route, and a
kthread on another CPU holds RCU read sections of 12 ms, which makes
grace periods longer.

Without the patch, sk_dst_check() reports the use-after-free in 21 of
250 rounds, and udp_v4_early_demux() crashes the kernel on the first
report. With the patch, 250 rounds of each run without a report.
fib_tests.sh and the pmtu_ipv4_exception test of pmtu.sh give the same
results with and without the patch. One VRF check in fib_tests.sh fails
on both kernels, and some of its cases could not run in the test setup,
which has no VRF support, socat or mausezahn.

The reproducer and this changelog were written with AI assistance.

Fixes: b838d5e1c5b6 ("ipv4: mark DST_NOGC and remove the operation of dst_free()")
Cc: stable@vger.kernel.org
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
---
 net/ipv4/fib_semantics.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/net/ipv4/fib_semantics.c b/net/ipv4/fib_semantics.c
index db030bc26..aa3bf7e0c 100644
--- a/net/ipv4/fib_semantics.c
+++ b/net/ipv4/fib_semantics.c
@@ -143,13 +143,12 @@ static void rt_fibinfo_free(struct rtable __rcu **rtp)
 	if (!rt)
 		return;
 
-	/* Not even needed : RCU_INIT_POINTER(*rtp, NULL);
-	 * because we waited an RCU grace period before calling
-	 * free_fib_info_rcu()
+	/* Another owner such as sk->sk_rx_dst or sk->sk_dst_cache may have
+	 * dropped its reference without scheduling an RCU grace period while
+	 * we still held ours, so release @rt->dst after a grace period.
 	 */
-
 	dst_dev_put(&rt->dst);
-	dst_release_immediate(&rt->dst);
+	dst_release(&rt->dst);
 }
 
 static void free_nh_exceptions(struct fib_nh_common *nhc)
@@ -193,7 +192,7 @@ static void rt_fibinfo_free_cpus(struct rtable __rcu * __percpu *rtp)
 		rt = rcu_dereference_protected(*per_cpu_ptr(rtp, cpu), 1);
 		if (rt) {
 			dst_dev_put(&rt->dst);
-			dst_release_immediate(&rt->dst);
+			dst_release(&rt->dst);
 		}
 	}
 	free_percpu(rtp);

base-commit: bb992088f7848d6e5602fb810829e50aae95ceb6
-- 
2.47.1
