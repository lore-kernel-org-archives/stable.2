Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350640;
	b=KwomlrHPLHQzx6Gpik+/uRFW+TiCHHVUrFrdQMt7gt0FX5YexRxX2pFz/pBaHXL8qTTd
	 NLq4eA7qH4T1O04u9tuwzvRgQ+lhLJ4GgCcysoAiZZ3NJKtKnA62XaL1UqiNUd0liAEYx
	 hUQ99uEx8eQlsPKvvs9gCEpTPggG16dSiQHDBAvn9e6EJ/QH2Qq+8oqor1RL/klo5ZDbo
	 6hWC2+X8K6HLvxtCnWxVLDosHz5lEJEwGajC2ROkQVCCTR9X4ZOiqj4L+SxUw0F2U/wVp
	 lF6PfqjXtgt9qJ4leY97OOHloY7jt3HI5mMnWMfcNowuj1O/GeM2tMQ8tar15e+CNLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350640;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mvRBM1CN7amknuB+ySBoom/ISVSXMZosK0dyZWDKAQw=;
	b=nIoFErHe2pywfAszaAqI3TL4MU/XIP4NxbxlmKSd56KGNOTW82KWFRdgQ1Ri7dxlqMk7
	 cCL9fGofN5nwVLvkj1id56HLg2Ncz0P78kYpCo/UT4W+EDD8uFMMMZjWGP1eumJUPG6t1
	 SjWgvOd4zhlcykJoarZ5QNbaNUwhbZ+msCV4cq2HS+J/g2QzGPO43Iqrwc02XkqAwHWYw
	 ry5ME7mPBheGK8r4bHx+hFv1VLF2DEGUELdFiob6JI1myzFH4/4LHfbxFD3FxurxwyyKU
	 zy+HwIjjZwb/Sr2tLi2pUM/9YKppqwoV/d+XFaSiTObicuaE1jTYRA46TkBa1Ac44fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="y3f/t+RS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC5B606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y3f/t+RS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A0D1F00936;
	Tue, 15 Dec 2026 16:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350640;
	bh=mvRBM1CN7amknuB+ySBoom/ISVSXMZosK0dyZWDKAQw=;
	h=Subject:To:Cc:From:Date;
	b=y3f/t+RSJ3l3mZR5syIuL0vTzYnX/1rryKhxvIzUbIm/wtI1L/Ayl9mFa4Jt7ph5Q
	 XOWMAqsNkuflbvgrt70JSLs6K2m2spWRn9AEgLcdihB4AjaUgPtkMTkoC1W77YGNxU
	 rb7Zui4GdUjr/X2IUPoKOzDqUJE+WzYtCkf63c2s=
Subject: FAILED: patch "[PATCH] memcg: free the private ID of a memcg that never comes online" failed to apply to 6.12-stable tree
To: shakeel.butt@linux.dev,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,mhocko@suse.com,mkoutny@suse.com,muchun.song@linux.dev,roman.gushchin@linux.dev,stable@vger.kernel.org,tj@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:51:59 +0100
Message-ID: <2026121559-obstacle-actress-eb39@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x bd33a71136e17fdc9e2c82f8dcfef632e4a5debf
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121559-obstacle-actress-eb39@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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
 

