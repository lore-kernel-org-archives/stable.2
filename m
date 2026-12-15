Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354309;
	b=z9dHD/IDGB1yC9/lvMjhzeRVNW/EeKarwP7AKhvqpMctJKc81n1eslSb5kdxFQGqDIhj
	 Iv0qE4f16UtdSq02BtLSFwVDwQpvwz39YqFu3lgh5tC9Wb7f8jpZfMZDU6U++n/+1k1FE
	 vyovPmnvQufsDWswWrEFKyUa5slomPcMqedZAQu/a0XgU9BnjZOcVzE3SqGTeaAPN4g9w
	 dJfnzTaXdHDhr2tu71lhXWz3WPgV4ry1DZg8eeV/3ANP5PKVv2VQEq8xuOnvO2xc7hyZi
	 yPUEyd2k0340HUI3qG36oEk3F2zMcfBJrAJWPigoENFYN1SZMSQ9rNOq2I/4xXa+HCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354309;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fadkpdwM5HxpL4yvPuJu+0G6ZJAhk1SOoZVBkFENkl0=;
	b=uqxVdx7IF0dJxZkmuVZr+R0qdGQXg3IChC4SlWzyKwAXBvZ4Li7PGG3fkwK5aH6kuX8P
	 QgI7DdB00KW8bzjnh8Winl55cXlerm4RODuFSBbhwEKV23rGWAx7gVVb/Vna5XtS8XScl
	 6auU6Q+FK0s+r50jA39xaEl3BnX52Bi3QwD8KFAw8GkmPP5HinZqtAIWm7GyDjqsPNSiK
	 +UkaY1vnieSVSBnMI1nuYkYYLt+bROmkID8eENsrOjBIfKZA+XH2sU5cn0xTL3/8WTRzB
	 8YEWtDKPOlhCPzpFjBHGrg/5FNnAV8vWDSdiETGuHQb3EmfB1wFRu44rcBSABvSGXHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rMNaC4ev;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9A2606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rMNaC4ev
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60301F00936;
	Tue, 15 Dec 2026 17:05:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797354309;
	bh=fadkpdwM5HxpL4yvPuJu+0G6ZJAhk1SOoZVBkFENkl0=;
	h=Subject:To:Cc:From:Date;
	b=rMNaC4evAow6x4xX6P8/m70twr7Y2FtcaDFLAy63dUQo2OZ8r3RTlgfQkVgLpuadl
	 LyS69XLNKMRhXgqmdR210SltWL5mSdQiDyxPtXGDWaqQ8YO+DR8GmYPig5WeSfmqkT
	 Ei0NIhH9/YYu95INwQXtWcxnSdbL8ah84OWwbJlg=
Subject: FAILED: patch "[PATCH] memcg: free the private ID of a memcg that never comes online" failed to apply to 6.18-stable tree
To: shakeel.butt@linux.dev,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,mhocko@suse.com,mkoutny@suse.com,muchun.song@linux.dev,roman.gushchin@linux.dev,stable@vger.kernel.org,tj@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:03:14 +0100
Message-ID: <2026121514-coil-paragraph-2d75@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x bd33a71136e17fdc9e2c82f8dcfef632e4a5debf
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121514-coil-paragraph-2d75@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From bd33a71136e17fdc9e2c82f8dcfef632e4a5debf Mon Sep 17 00:00:00 2001
From: Shakeel Butt <shakeel.butt@linux.dev>
Date: Mon, 23 Nov 2026 16:04:39 -0800
Subject: [PATCH] memcg: free the private ID of a memcg that never comes online
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mem_cgroup_alloc() reserves the private ID of a memcg when its css is
allocated.  The ID is erased when the last reference to it is put, and
that reference is first taken in mem_cgroup_css_online().  The failure
paths of mem_cgroup_alloc() and mem_cgroup_css_online() erase the ID
themselves.

But css_create() can also fail after css_alloc() and before online_css():
in percpu_ref_init(), cgroup_idr_alloc() or css_rstat_init().  The memcg
is then freed through mem_cgroup_css_free() without ever coming online,
and nothing erases its ID.  The reserved entry stays in
mem_cgroup_private_ids for good, and each such failure takes one of the
65,535 IDs away.  With failslab failing radix tree node allocations during
mkdir, 1,500 mkdirs leaked 6 IDs this way.

Erase the ID in mem_cgroup_css_free() if the memcg never came online,
which is when (memcg->css.flags & CSS_RELEASED) will be false: it is only
set when an fully onlined memcg is released.

private_id_objcg was introduced in 7.4, so to backport the fix to
previous stable kernels, we will still need to use CSS_RELEASED or
something else there.

Link: https://patch.msgid.link/20261124000439.967403-1-shakeel.butt@linux.dev
Fixes: 73f576c04b94 ("mm: memcontrol: fix cgroup creation failure after many small jobs")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Acked-by: Michal Hocko <mhocko@suse.com>
Cc: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Koutný <mkoutny@suse.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: <stable@vger.kernel.org>

 include/linux/cgroup.h |    5 +++++
 mm/memcontrol.c        |    7 +++++++
 2 files changed, 12 insertions(+)

diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 2afb4cb2bb4f..123c713dcc91 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -449,6 +449,11 @@ static inline bool css_is_online(struct cgroup_subsys_state *css)
 	return css->flags & CSS_ONLINE;
 }
 
+static inline bool css_is_released(struct cgroup_subsys_state *css)
+{
+	return css->flags & CSS_RELEASED;
+}
+
 static inline bool css_is_self(struct cgroup_subsys_state *css)
 {
 	if (css == &css->cgroup->self) {
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index afbb638e7e1c..ec5acc3f8303 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -4525,6 +4525,13 @@ static void mem_cgroup_css_free(struct cgroup_subsys_state *css)
 	irq_work_sync(&memcg->high_irq_work);
 	cancel_work_sync(&memcg->high_work);
 	free_shrinker_info(memcg);
+
+	/*
+	 * The css_create() error path bypasses normal CSS release, leaving
+	 * CSS_RELEASED clear. Drop any private ID that is still reserved.
+	 */
+	if (!css_is_released(css))
+		mem_cgroup_private_id_remove(memcg);
 	mem_cgroup_free(memcg);
 }
 

