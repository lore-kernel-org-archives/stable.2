Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896599;
	b=Ff6+S0QXX++PQ5dwvldVNlfKMQUARiI3aC/6WLn/iwAxXHdoZ9CXbLLyYoAzAnsbBrMQ
	 G4ukpv26w1eYWSkJIklXDLH1rVMz3AsY9OFKkvDRmzyuvKpfwKe5gfONqSjwxeyA4+H95
	 j6z4tHynCCPukzUyejgbmQrtrrbkw+OXQJvPWd2W3fOpnEbG9WqeAIC0nH5ZQFP3NWMrY
	 NPjenkE1WlTCwYF+14uuIoyxDKetqbKGkMFRJKT/nBMmgsQg2LIHv6QjIJj4xS6Mi96Ok
	 p7JfGC6/mAW31pI12NhwmClJxQ4ksxFpEwQOQRkS6iCZ+hGFHtl9ElMEWv7R5evKrEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896599;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SWZZO8ftJ/3qpzfOZ+smvPWfR8HOLAEwgSEHi5AbHlM=;
	b=GRSoo/wj7aNHT5wNvqbrRKreUoteQBeN3XIX1nFAOng1CtNTNK1zEtvXeX0Cw5El/Abz
	 I84KjXVsE/pmfJeYBltt+E+OT4poKNBhb34GldKeZ5tFjJa9FdDVY6C8j/1WXQ0Afr+fX
	 D7tJ3yld8BO9XGnLQXNzL19RGtt2dWwrI3CHsRMt3+6uSEURRicX/C7Q85iPZizxngo18
	 QkehYS7DXGIqWdz7TpBrugN187Mjv1fUwCl8LoVe+PSoCublcZeBe/4Ljupbte0wJCKyM
	 q5SXr8n1HYrlowmWx+eRoW5eCNq1GFhUP55OKqzmnwI8Hf6TKVnCl5bVL8s6/r8QgqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IU5KGw5d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68455606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IU5KGw5d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A79171F0092B;
	Thu, 10 Dec 2026 09:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896599;
	bh=SWZZO8ftJ/3qpzfOZ+smvPWfR8HOLAEwgSEHi5AbHlM=;
	h=Subject:To:Cc:From:Date;
	b=IU5KGw5dSI7ur/KANAL5ITgk8tEALjWt9MArgWes/OwxlTDc8VSz7jpwd6hIv3YOk
	 MKHHsvzGwJN6jaXLSmzHg8vb2LGgAlWTBzp3aNPKov0ssbI2POJDztRdSTQZQ8GnsQ
	 FhkTGFGc07d//keBAbjE0mJc+tTTv2aHCBNeNoPA=
Subject: FAILED: patch "[PATCH] ipv6: do not wait for a running gc in ip6_dst_gc()" failed to apply to 6.1-stable tree
To: mason@kernel.org,dsahern@kernel.org,idosch@nvidia.com,stable@vger.kernel.org,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:56:24 +0100
Message-ID: <2026121024-unworn-reputably-27e2@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 5584a17feee004afa77ffb0df938011d7239de87
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121024-unworn-reputably-27e2@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5584a17feee004afa77ffb0df938011d7239de87 Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Mon, 30 Nov 2026 20:55:51 -0500
Subject: [PATCH] ipv6: do not wait for a running gc in ip6_dst_gc()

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

diff --git a/include/net/ip6_fib.h b/include/net/ip6_fib.h
index 232289b439c3..8d5240981284 100644
--- a/include/net/ip6_fib.h
+++ b/include/net/ip6_fib.h
@@ -539,6 +539,7 @@ void inet6_rt_del_notify(struct fib6_info *rt, struct nl_info *info,
 void fib6_age_exceptions(struct fib6_info *rt, struct fib6_gc_args *gc_args,
 			 unsigned long now);
 void fib6_run_gc(unsigned long expires, struct net *net, bool force);
+bool fib6_try_run_gc(struct net *net, int min_interval);
 void fib6_gc_cleanup(void);
 
 int fib6_init(void);
diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
index 0d0748e31f57..c2ed54d39f9d 100644
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -2449,34 +2449,62 @@ static void fib6_gc_all(struct net *net, struct fib6_gc_args *gc_args)
 	rcu_read_unlock();
 }
 
-void fib6_run_gc(unsigned long expires, struct net *net, bool force)
+static void __fib6_run_gc(unsigned long expires, struct net *net)
 {
 	struct fib6_gc_args gc_args;
 	int ip6_rt_gc_interval;
 	unsigned long now;
 
-	if (force) {
-		spin_lock_bh(&net->ipv6.fib6_gc_lock);
-	} else if (!spin_trylock_bh(&net->ipv6.fib6_gc_lock)) {
-		mod_timer(&net->ipv6.ip6_fib_timer, jiffies + HZ);
-		return;
-	}
+	lockdep_assert_held(&net->ipv6.fib6_gc_lock);
+
 	ip6_rt_gc_interval = READ_ONCE(net->ipv6.sysctl.ip6_rt_gc_interval);
 	gc_args.timeout = expires ? (int)expires : ip6_rt_gc_interval;
 	gc_args.more = 0;
 
 	fib6_gc_all(net, &gc_args);
 	now = jiffies;
-	net->ipv6.ip6_rt_last_gc = now;
+	WRITE_ONCE(net->ipv6.ip6_rt_last_gc, now);
 
 	if (gc_args.more)
 		mod_timer(&net->ipv6.ip6_fib_timer,
 			  round_jiffies(now + ip6_rt_gc_interval));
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
index 789a1f499473..824f73ef4525 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -3381,7 +3381,9 @@ static void ip6_dst_gc(struct dst_ops *ops)
 	if (time_after(rt_last_gc + rt_min_interval, jiffies))
 		goto out;
 
-	fib6_run_gc(atomic_inc_return(&net->ipv6.ip6_rt_gc_expire), net, true);
+	if (!fib6_try_run_gc(net, rt_min_interval))
+		goto out;
+
 	entries = dst_entries_get_slow(ops);
 	if (entries < ops->gc_thresh)
 		atomic_set(&net->ipv6.ip6_rt_gc_expire, rt_gc_timeout >> 1);

