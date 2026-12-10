Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926982;
	b=wXhr6H6SIJqbYTky0z8Uv6zf4MQk3FNYi2SnaLxOtBWXk3lw9cCkrL17vWf97LXKGMkx
	 UOyh/nH8XDXpP8w3wXyS+u3/Uq0JRKHTZA1XRt4MnN7d7q48XS7fBNyZo6fqD7B/aRZlR
	 W9uHaGH46U4MekrxKcXOWmiqGi2jNtaC2P2Q1a3YCfQiB+onTz4nlOVOarZGWPf+TW2et
	 BaphR1UcntdyvANqiMXEzXE6oVCx2BymBj7l/1CJiVffFZALz7NWYUuv4hTxTncLYLJNd
	 3RhRUN9LD+Qpo7OPBBrG7yV4Muxyu7uMSLVZP/qg/XChi/drbjWdJe25Dj7iQEUEAEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GCUAxcoujQut+XPvBqnX8qNcj4yTFVFSb4Cltj/gn+U=;
	b=MVhNcUwIWeFDIqoJWddahtJVviKjEtRLbnkYnoLvw+83Deu2pC7XXFL6663z+6C82rCl
	 SPDrecj5tmmDlAGj/AyGN5oel6l3/LAwbQ/2jLAqrCZ5TLoesauTGMvpoVx6Vd0kw9jY5
	 pO0mroiC+jTD2NfhbArL7u3IXbo3XfXGTkE5MWEA1OalocoIvndSCg/obSE7C7fhbGhqz
	 pbE8wiRIEGw0c+02Bkh2ep6h/CHcchVs45Tevcuks9XNlu9KeRtoy3yw4xNuLetbCGM+s
	 gx+JKPzHbIEzTM9vCy/5whwPiHEbL+Rs9Lf0PlqZ1FYYDUnxESnRk6ncrVJhECYSZ2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUEitF2+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE2A606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUEitF2+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B3DE1F00936;
	Thu, 10 Dec 2026 18:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926982;
	bh=GCUAxcoujQut+XPvBqnX8qNcj4yTFVFSb4Cltj/gn+U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EUEitF2+EDwgoEiUssMMvzpfpC9B5eCrCTcdCq66CocO6eYLDZNq6AQqdecIdyb0s
	 +BEN+sVJMqnTErbmd0WCDPodFtL4PIogHCu/bfgm8fmQMRK9rQkoKiO6QUaX4fnFOf
	 Wy1QuZdVajGUY3FVi0jnd2UJdg0ydB0/kOV+NIKni2z0Gv3/lJU1FoGYlOBBcPMP6V
	 hExcbcIS2PjMIV2z2gd1a9jiufPeVwe4FeGZlW+1vSQQc41Izy6kZg1jzb6toxYrVx
	 25y9ZZKyCkEqSK05j9s5vaUCeYY1mbwwY/shs6Lt9x6osGF3pBK9s+qcvCTq12jrT0
	 JJ1/XR6I/KuMA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wangyang Guo <wangyang.guo@intel.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/6] workqueue: Reduce expensive locks for unbound workqueue
Date: Thu, 10 Dec 2026 13:22:55 -0500
Message-ID: <20261210181250.3919120-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121020-starved-umbilical-8cac@gregkh>
References: <2026121020-starved-umbilical-8cac@gregkh>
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

From: Wangyang Guo <wangyang.guo@intel.com>

[ Upstream commit 85f0d8e39affb7b88401b1e0542230a7af985b96 ]

For unbound workqueue, pwqs usually map to just a few pools. Most of
the time, pwqs will be linked sequentially to wq->pwqs list by cpu
index.  Usually, consecutive CPUs have the same workqueue attribute
(e.g. belong to the same NUMA node). This makes pwqs with the same
pool cluster together in the pwq list.

Only do lock/unlock if the pool has changed in flush_workqueue_prep_pwqs().
This reduces the number of expensive lock operations.

The performance data shows this change boosts FIO by 65x in some cases
when multiple concurrent threads write to xfs mount points with fsync.

FIO Benchmark Details
- FIO version: v3.35
- FIO Options: ioengine=libaio,iodepth=64,norandommap=1,rw=write,
  size=128M,bs=4k,fsync=1
- FIO Job Configs: 64 jobs in total writing to 4 mount points (ramdisks
  formatted as xfs file system).
- Kernel Codebase: v6.12-rc5
- Test Platform: Xeon 8380 (2 sockets)

Reviewed-by: Tim Chen <tim.c.chen@linux.intel.com>
Signed-off-by: Wangyang Guo <wangyang.guo@intel.com>
Reviewed-by: Lai Jiangshan <jiangshanlai@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Stable-dep-of: 94ff2d27fafa ("workqueue: Fix drain_workqueue() missing work items chained across pwqs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/workqueue.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 348d7433ce744..a8a609de6b1e7 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -3906,16 +3906,28 @@ static bool flush_workqueue_prep_pwqs(struct workqueue_struct *wq,
 {
 	bool wait = false;
 	struct pool_workqueue *pwq;
+	struct worker_pool *current_pool = NULL;
 
 	if (flush_color >= 0) {
 		WARN_ON_ONCE(atomic_read(&wq->nr_pwqs_to_flush));
 		atomic_set(&wq->nr_pwqs_to_flush, 1);
 	}
 
+	/*
+	 * For unbound workqueue, pwqs will map to only a few pools.
+	 * Most of the time, pwqs within the same pool will be linked
+	 * sequentially to wq->pwqs by cpu index. So in the majority
+	 * of pwq iters, the pool is the same, only doing lock/unlock
+	 * if the pool has changed. This can largely reduce expensive
+	 * lock operations.
+	 */
 	for_each_pwq(pwq, wq) {
-		struct worker_pool *pool = pwq->pool;
-
-		raw_spin_lock_irq(&pool->lock);
+		if (current_pool != pwq->pool) {
+			if (likely(current_pool))
+				raw_spin_unlock_irq(&current_pool->lock);
+			current_pool = pwq->pool;
+			raw_spin_lock_irq(&current_pool->lock);
+		}
 
 		if (flush_color >= 0) {
 			WARN_ON_ONCE(pwq->flush_color != -1);
@@ -3932,9 +3944,11 @@ static bool flush_workqueue_prep_pwqs(struct workqueue_struct *wq,
 			pwq->work_color = work_color;
 		}
 
-		raw_spin_unlock_irq(&pool->lock);
 	}
 
+	if (current_pool)
+		raw_spin_unlock_irq(&current_pool->lock);
+
 	if (flush_color >= 0 && atomic_dec_and_test(&wq->nr_pwqs_to_flush))
 		complete(&wq->first_flusher->done);
 
-- 
2.53.0

