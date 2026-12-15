Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350646;
	b=udbdUKagLMLbxms1Cjc+McjaOJKFqr34XMquQSCx6l1cVieKHBM71VWIjShNjuGHOu4x
	 7QWE+kv9jtwMrFJTMEeNlgLBi0yCRMlp2NT10CwIT+PO8503+8bBx0NaBnBEs0O+071RH
	 AoamOH3sdT4rcHTtA8+tnTyuEqzXZv9Xyu8oISpxINnE6P/4zOyDElGyO+MdHbhQ4Kr/i
	 NcIYbb0SJAsdweeTHNYuTriEZDTX+GSJSB3sQ1vOzrcFqZ3LL94Oyj3UgcFdzLYMrdNi1
	 UApt7NIMnR8LUZpQi5T9qaGmF++gXNesT+CDBs3FkR/WKPIQuSjrSe9xxvquxry8Mow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350646;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wNQcUZC2bTqFm8QQQBZV7CU6Dc4PSqqew7OX5rvrYbY=;
	b=k/w8GSI2kyuurPkHlDAu1R+vysFFPSH79s/gk1RmzMgO/2WGLozCKbvuSc/VWtCnRcxx
	 mogXHWLCptJfm45E2Cx1DjnbdNIFuV8M0YHzlg6YRNuB+3UEqp7XA1Ufm0dcSyuSv5l2F
	 Hgxx2/JdmbK9haS6uQBqMhqwemkFDv/orjXFaOd7gdzFh52CCeQ3Ps3LrRcR3mCgY18UK
	 J/XVL+jWMhjgSFtP/izDwhFPq+AvrfVS2tTBvqR72BcoZDQEnrViYoUzG7/Y9TsFp2f8V
	 Wmn/T7jHb2H2CAlzmXXZ3ITd2s9OFINiA33dQ5P4J7PxT8mwSgGV3ZIHjsR+Qk1gFEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KhdG6r+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44008606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KhdG6r+q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58EA91F00936;
	Tue, 15 Dec 2026 16:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350645;
	bh=wNQcUZC2bTqFm8QQQBZV7CU6Dc4PSqqew7OX5rvrYbY=;
	h=Subject:To:Cc:From:Date;
	b=KhdG6r+q0QcVjqZIbRHP0/QLVX9iZd+8gtKBhIFc9aoktnaZTMijnJ/n+c4IdYSkI
	 0XMHa3XxSkaFjDB+i6bp3Db4gRc81igd4jgdiJPHbWonkj55JS7/fVGOkMd8eQy4+b
	 AIGUt16G/t3O29auna39O2v12Kqoo3tc/aWpVvL8=
Subject: FAILED: patch "[PATCH] memcg: free the private ID of a memcg that never comes online" failed to apply to 6.6-stable tree
To: shakeel.butt@linux.dev,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,mhocko@suse.com,mkoutny@suse.com,muchun.song@linux.dev,roman.gushchin@linux.dev,stable@vger.kernel.org,tj@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:52:00 +0100
Message-ID: <2026121500-defog-chef-63af@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x bd33a71136e17fdc9e2c82f8dcfef632e4a5debf
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121500-defog-chef-63af@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 

