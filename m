Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385728;
	b=kiUumfgE8n862X7K7aSVSgzetZDvpABDhZId5I5r85JwrH83B2v1CDFV31/PD5tH3ELz
	 R06cR6XNjG7ThRBh2EiDIXuxhg+3CPSMPmwCqc7jGdKNZAFf1It6oo7STrqRs1GG4ZtsW
	 k1VLBsVJZSU6AGN/TEkvslWEq4jfHN5A60ePA6ZtJzLJbRa4+EbfzVxMCbXWLKjL63y0d
	 h+4esDLTeAIXWOHIoi8JkwsTAGVuEjc4ZC10zk/Ws3H4aFy0uGBGmL43JzDyzzom4Dvkr
	 f02hEWZO/X3D+fc5VY18OAXY6YIVbj5N5IcvWgldTKmIMKqQUEI1OvX5pJA3UU4toCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385728;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L5QI6gvtgEUdpxQ5/1qgYh54nMaooceoAsNqhsbtrGU=;
	b=ce6fVFz2DSn3J6lcb79wJ5/qCUMozdUmu93wZgleIGtKnpYSi5JjHM1uChoSg6JZxSSL
	 1SQ4f72P9M3jYOnHKXAWHorK4lUUqlBcin90oRWu7e9LGtGjV9xEZfOghV3dTbWHJtPzH
	 zzrJKiTyvBZKetLnbTVjHlgHxT/g3Ftx6zpYQxOMJMNi9hpOFmqwPdrIHESSVHCqctcxm
	 pRwVMyryUcvM+T88sSz6rljwIX5zJLYWR99BV0VA7tfJ6lxCXhA8mbnkGY28P2no6Kycv
	 01uFVDeKU/mnXLyJYBKEzbxaS/yoeDdHpwDdEdRc92RqJ5IwkbA67c7Ov0jdUi3LaqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AC6aUnsl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86BF606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AC6aUnsl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7CBC1F00936;
	Wed, 16 Dec 2026 01:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385728;
	bh=L5QI6gvtgEUdpxQ5/1qgYh54nMaooceoAsNqhsbtrGU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AC6aUnslP0ZCrA66oKFTBG23L9EeFbmmrJfOtv2wrPw1yr1nC0AQDMNwcfgsWWOqO
	 bS2zNK0siQF6DPAz6GJXzcAqSYK9fxqZQKnOvZwZqMkuNGWz9czY+cqw3wGH44Umu4
	 zEWZLjYdA/J74mBfDgBXRI58NqrWrcvjVyPC0baA3pLoYEYP6zt3EzRH7c+wcGGckm
	 aHOhKLGMJpZsxqyK3mJZxZvOqrrfunXK7HFfZFbUF1bNfjkhrC7u8+uALjcKKH3oAe
	 YojAdQ+h/B1BbtLRjHdtIJ/4DWVN1jsf78R02VkhhuIbfFYQpz0UmIKCccOxRIBump
	 tqUOmTJH5XKlQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chen Ridong <chenridong@huawei.com>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] cgroup/freezer: Add cgroup CGRP_FROZEN flag update helper
Date: Tue, 15 Dec 2026 20:48:45 -0500
Message-ID: <20261216014828.1460185-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121502-dipping-stylist-47d0@gregkh>
References: <2026121502-dipping-stylist-47d0@gregkh>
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

From: Chen Ridong <chenridong@huawei.com>

[ Upstream commit 16e83007cdc871fc2db80489962f6e4b781f1e3c ]

Add help to update cgroup CGRP_FROZEN flag. Both cgroup_propagate_frozen
and cgroup_update_frozen functions update CGRP_FROZEN flag, this makes
code concise.

Reviewed-by: Michal Koutný <mkoutny@suse.com>
Signed-off-by: Chen Ridong <chenridong@huawei.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Stable-dep-of: 4e381a1ef59e ("cgroup/freezer: check own tasks and descendants for the frozen state")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/cgroup/freezer.c | 67 ++++++++++++++++++++---------------------
 1 file changed, 32 insertions(+), 35 deletions(-)

diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index 22e193cd1e7c0..c09914eda052f 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -8,6 +8,28 @@
 
 #include <trace/events/cgroup.h>
 
+/*
+ * Update CGRP_FROZEN of cgroup.flag
+ * Return true if flags is updated; false if flags has no change
+ */
+static bool cgroup_update_frozen_flag(struct cgroup *cgrp, bool frozen)
+{
+	lockdep_assert_held(&css_set_lock);
+
+	/* Already there? */
+	if (test_bit(CGRP_FROZEN, &cgrp->flags) == frozen)
+		return false;
+
+	if (frozen)
+		set_bit(CGRP_FROZEN, &cgrp->flags);
+	else
+		clear_bit(CGRP_FROZEN, &cgrp->flags);
+
+	cgroup_file_notify(&cgrp->events_file);
+	TRACE_CGROUP_PATH(notify_frozen, cgrp, frozen);
+	return true;
+}
+
 /*
  * Propagate the cgroup frozen state upwards by the cgroup tree.
  */
@@ -24,24 +46,16 @@ static void cgroup_propagate_frozen(struct cgroup *cgrp, bool frozen)
 	while ((cgrp = cgroup_parent(cgrp))) {
 		if (frozen) {
 			cgrp->freezer.nr_frozen_descendants += desc;
-			if (!test_bit(CGRP_FROZEN, &cgrp->flags) &&
-			    test_bit(CGRP_FREEZE, &cgrp->flags) &&
-			    cgrp->freezer.nr_frozen_descendants ==
-			    cgrp->nr_descendants) {
-				set_bit(CGRP_FROZEN, &cgrp->flags);
-				cgroup_file_notify(&cgrp->events_file);
-				TRACE_CGROUP_PATH(notify_frozen, cgrp, 1);
-				desc++;
-			}
+			if (!test_bit(CGRP_FREEZE, &cgrp->flags) ||
+			    (cgrp->freezer.nr_frozen_descendants !=
+			    cgrp->nr_descendants))
+				continue;
 		} else {
 			cgrp->freezer.nr_frozen_descendants -= desc;
-			if (test_bit(CGRP_FROZEN, &cgrp->flags)) {
-				clear_bit(CGRP_FROZEN, &cgrp->flags);
-				cgroup_file_notify(&cgrp->events_file);
-				TRACE_CGROUP_PATH(notify_frozen, cgrp, 0);
-				desc++;
-			}
 		}
+
+		if (cgroup_update_frozen_flag(cgrp, frozen))
+			desc++;
 	}
 }
 
@@ -53,8 +67,6 @@ void cgroup_update_frozen(struct cgroup *cgrp)
 {
 	bool frozen;
 
-	lockdep_assert_held(&css_set_lock);
-
 	/*
 	 * If the cgroup has to be frozen (CGRP_FREEZE bit set),
 	 * and all tasks are frozen and/or stopped, let's consider
@@ -63,24 +75,9 @@ void cgroup_update_frozen(struct cgroup *cgrp)
 	frozen = test_bit(CGRP_FREEZE, &cgrp->flags) &&
 		cgrp->freezer.nr_frozen_tasks == __cgroup_task_count(cgrp);
 
-	if (frozen) {
-		/* Already there? */
-		if (test_bit(CGRP_FROZEN, &cgrp->flags))
-			return;
-
-		set_bit(CGRP_FROZEN, &cgrp->flags);
-	} else {
-		/* Already there? */
-		if (!test_bit(CGRP_FROZEN, &cgrp->flags))
-			return;
-
-		clear_bit(CGRP_FROZEN, &cgrp->flags);
-	}
-	cgroup_file_notify(&cgrp->events_file);
-	TRACE_CGROUP_PATH(notify_frozen, cgrp, frozen);
-
-	/* Update the state of ancestor cgroups. */
-	cgroup_propagate_frozen(cgrp, frozen);
+	/* If flags is updated, update the state of ancestor cgroups. */
+	if (cgroup_update_frozen_flag(cgrp, frozen))
+		cgroup_propagate_frozen(cgrp, frozen);
 }
 
 /*
-- 
2.53.0

