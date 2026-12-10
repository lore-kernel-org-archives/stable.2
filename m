Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917705;
	b=5YkUalP/HxJAiT9XwzuCKy5843nELXyYkqWugPoRU8stRyZWFnZQ0lNef5VIZJY4vVJT
	 hJYIY2uNNh/Ew2PFmemq6jSCELkrgHM5mveIRRnXv8sii8ovPM1zssWW98IpbJ/0bYudI
	 kczmuv+Rd4ckmzCDIWM4oYucRjmlUF3htBNbFoGGgttpHg7O+POCjxFi0A8khwkK9hWxx
	 MrWKWlxLBGecOjOal8nh7vjMu8UHFhpByNNDpExEIDkEacRgnS2OG8h2xiLhINBetq8DB
	 WIwfI4UVWCmLEIMP5ujCkigGAEmKByf1ly9LPJ22dfaRPQq4PWT/K7kvGnhPaZENaew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gwL+KTfhhFgw3Z6vTiqyNMZpXg+hHH2ckzGPHR0LvP0=;
	b=NQUPK8jf4qoOAN4ATbZPbpHerd7pe+er0H7tnszBMx7+eNJLoaFfUKosjrldSVKMCksP
	 LdosuNTu5Ibij3Met5C4i7X/VHtwQlal38dHGw6LKUKQ8RtPt3tOe4Bs787nddP7BFmV0
	 gixGDewYG1gIXZXwT7gtmCBTXSlqKJCXfDZgxP1cWuXUMmUf5hzBk7zWQItLorBew3lUN
	 7p1uJKjQivP8qGpJcALAWr/FS27ocgRcY9AV/2iCcppMhg6cv23FsXdBPL2WKjId2JNBm
	 usSfOW7oOex4bVyXJHS8GbDgJmZbNlOfKp0tCX/pelj/DQ4t8JkoUdiR5RRou/J70nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNX+Yrn7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02962606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNX+Yrn7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F9681F00936;
	Thu, 10 Dec 2026 15:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917704;
	bh=gwL+KTfhhFgw3Z6vTiqyNMZpXg+hHH2ckzGPHR0LvP0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eNX+Yrn7ZJOjnlkfMS4DgEj6c62l9P6ziGr0Rc11Jht4fusgJOj6ryMUf03vePIed
	 wgp+g7l4uQGBRwtbTxdYoJlPEl3z2noPLzVs6XwR2vM/flwQNjjrTJZ+BLv9kh4nnC
	 fHDN4JMxLeKPkG/Hj/0Rs4VlmUwMW4Ii1gzJtoAz4idKdXthbP0MwmbUUYxUZGy1Iz
	 gPOqgtxihEl6tBCLy1F4cEzmQqOhSRAU5Q8N1Vxc9NBZAPDp5BCWJhxJqmjJfPfgAC
	 ci+32u5860sLs4uIC8tQMn6nb85/jOp+Gbu/tg0WbN0eZSTaKxq55EllGjEVDlwaGM
	 XXO496V8TElcA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] ipv6: do not wait for a running gc in ip6_dst_gc()
Date: Thu, 10 Dec 2026 10:48:23 -0500
Message-ID: <20261210154802.3507855-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121022-goliath-had-47a2@gregkh>
References: <2026121022-goliath-had-47a2@gregkh>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 5584a17feee004afa77ffb0df938011d7239de87 ]

With more than net.ipv6.route.gc_thresh cached routes, CPUs that
allocate an IPv6 route while the route garbage collector runs can stall
for as many gc runs as there are CPUs waiting, with bottom halves
disabled.

While more than net.ipv6.route.gc_thresh cached routes exist,
dst_alloc() calls ip6_dst_gc(), which starts a gc run, fib6_run_gc(),
unless the last one ended less than gc_min_interval ago. A gc run holds
fib6_gc_lock with bottom halves disabled, and sets ip6_rt_last_gc, the
time at which the last gc run ended, only at its end. But ip6_dst_gc()
tests ip6_rt_last_gc before it takes the lock, so each CPU that passes
the test during a gc run spins for the lock and then starts a gc run of
its own.

Commit 2ac3ac8f86f2 ("ipv6: prevent fib6_run_gc() contention") in v3.11
fixed this contention, which it reported as soft lockups on a
high-traffic router with many processors, by having ip6_dst_gc() only
try the lock unless the number of entries exceeded max_size. Commit
14956643550f ("ipv6: slight optimization in ip6_dst_gc") in v3.16 made
ip6_dst_gc() wait for the lock again in all cases, on the premise that
the number of entries always exceeds max_size at that point. That does
not hold once gc_min_interval has passed since the last gc run.

The fix used here is to give ip6_dst_gc() a variant of fib6_run_gc(),
fib6_try_run_gc(), which returns at once if another CPU holds
fib6_gc_lock, and repeats the test of ip6_rt_last_gc under the lock.

Found and fixed with an LLM; reproduced on an unmodified kernel with an
LLM-generated reproducer in a 16-CPU KVM guest. Verified with the
reproducer and IPv6 route selftests (fib_tests.sh, fib_nexthops.sh).

Fixes: 14956643550f ("ipv6: slight optimization in ip6_dst_gc")
Cc: <stable@vger.kernel.org> # 6.18.x: 12eddc685744: ipv6: annotate data-races around sysctl.ip6_rt_gc_interval
Cc: <stable@vger.kernel.org> # 6.18.x
Signed-off-by: Chris Mason <mason@kernel.org>
[willemb: add lockdep_assert_held() and WRITE_ONCE() on ip6_rt_last_gc,
 expand commit message]
Reviewed-by: David Ahern <dsahern@kernel.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261201015652.38202-1-willemb@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Replaced separate reads of ip6_rt_gc_interval in fib6_run_gc() with the single READ_ONCE() snapshot already used upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/ip6_fib.h |  1 +
 net/ipv6/ip6_fib.c    | 52 +++++++++++++++++++++++++++++++++----------
 net/ipv6/route.c      |  4 +++-
 3 files changed, 44 insertions(+), 13 deletions(-)

diff --git a/include/net/ip6_fib.h b/include/net/ip6_fib.h
index 9f8b6814a96a0..b3b77f46770c4 100644
--- a/include/net/ip6_fib.h
+++ b/include/net/ip6_fib.h
@@ -510,6 +510,7 @@ void inet6_rt_notify(int event, struct fib6_info *rt, struct nl_info *info,
 void fib6_age_exceptions(struct fib6_info *rt, struct fib6_gc_args *gc_args,
 			 unsigned long now);
 void fib6_run_gc(unsigned long expires, struct net *net, bool force);
+bool fib6_try_run_gc(struct net *net, int min_interval);
 void fib6_gc_cleanup(void);
 
 int fib6_init(void);
diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index 094de7212b42f..e25b884be24da 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -2444,34 +2444,62 @@ static void fib6_gc_all(struct net *net, struct fib6_gc_args *gc_args)
 	rcu_read_unlock();
 }
 
-void fib6_run_gc(unsigned long expires, struct net *net, bool force)
+static void __fib6_run_gc(unsigned long expires, struct net *net)
 {
 	struct fib6_gc_args gc_args;
+	int ip6_rt_gc_interval;
 	unsigned long now;
 
-	if (force) {
-		spin_lock_bh(&net->ipv6.fib6_gc_lock);
-	} else if (!spin_trylock_bh(&net->ipv6.fib6_gc_lock)) {
-		mod_timer(&net->ipv6.ip6_fib_timer, jiffies + HZ);
-		return;
-	}
-	gc_args.timeout = expires ? (int)expires :
-			  net->ipv6.sysctl.ip6_rt_gc_interval;
+	lockdep_assert_held(&net->ipv6.fib6_gc_lock);
+
+	ip6_rt_gc_interval = READ_ONCE(net->ipv6.sysctl.ip6_rt_gc_interval);
+	gc_args.timeout = expires ? (int)expires : ip6_rt_gc_interval;
 	gc_args.more = 0;
 
 	fib6_gc_all(net, &gc_args);
 	now = jiffies;
-	net->ipv6.ip6_rt_last_gc = now;
+	WRITE_ONCE(net->ipv6.ip6_rt_last_gc, now);
 
 	if (gc_args.more)
 		mod_timer(&net->ipv6.ip6_fib_timer,
-			  round_jiffies(now
-					+ net->ipv6.sysctl.ip6_rt_gc_interval));
+			  round_jiffies(now + ip6_rt_gc_interval));
 	else
 		timer_delete(&net->ipv6.ip6_fib_timer);
+}
+
+void fib6_run_gc(unsigned long expires, struct net *net, bool force)
+{
+	if (force) {
+		spin_lock_bh(&net->ipv6.fib6_gc_lock);
+	} else if (!spin_trylock_bh(&net->ipv6.fib6_gc_lock)) {
+		mod_timer(&net->ipv6.ip6_fib_timer, jiffies + HZ);
+		return;
+	}
+
+	__fib6_run_gc(expires, net);
 	spin_unlock_bh(&net->ipv6.fib6_gc_lock);
 }
 
+/* For ip6_dst_gc(): neither wait for a run on another CPU, nor make a run
+ * before min_interval has passed since the last one. Only a run raises
+ * ip6_rt_gc_expire. Returns true after a run.
+ */
+bool fib6_try_run_gc(struct net *net, int min_interval)
+{
+	bool run;
+
+	if (!spin_trylock_bh(&net->ipv6.fib6_gc_lock))
+		return false;
+
+	run = !time_after(net->ipv6.ip6_rt_last_gc + min_interval, jiffies);
+	if (run)
+		__fib6_run_gc(atomic_inc_return(&net->ipv6.ip6_rt_gc_expire),
+			      net);
+	spin_unlock_bh(&net->ipv6.fib6_gc_lock);
+
+	return run;
+}
+
 static void fib6_gc_timer_cb(struct timer_list *t)
 {
 	struct net *arg = timer_container_of(arg, t, ipv6.ip6_fib_timer);
diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 89aca902f9760..c3ddfc8569127 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -3370,7 +3370,9 @@ static void ip6_dst_gc(struct dst_ops *ops)
 	if (time_after(rt_last_gc + rt_min_interval, jiffies))
 		goto out;
 
-	fib6_run_gc(atomic_inc_return(&net->ipv6.ip6_rt_gc_expire), net, true);
+	if (!fib6_try_run_gc(net, rt_min_interval))
+		goto out;
+
 	entries = dst_entries_get_slow(ops);
 	if (entries < ops->gc_thresh)
 		atomic_set(&net->ipv6.ip6_rt_gc_expire, rt_gc_timeout >> 1);
-- 
2.53.0

