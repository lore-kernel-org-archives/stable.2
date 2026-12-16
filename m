Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385467;
	b=sEqyVas4GpKoCB1dPArefG0TBXzHVlq9q76e2KgFArOlZozGowQAHch3CKyAMbwPWkl8
	 GJGvJyqpWEA4x3Qd+Ielav7wOTvZFLK8apaqw6NjVWv90AhyU6r5x/VRiGiUEREeRGVaz
	 LWjy/ORTYEBqxfQIHC+QsVDzliyNuue4lDRaGxgGpYUfS7o0V/2mFtTL0wyMQxmau3Tsn
	 KkI03ay7oBV/wQEJd59Vf7MNhK53872kKOehk8LgUaPusnzsw0BCfb2DoRqeKGXfKYlah
	 FCMctAXPzvrBbOwHLAeOOXReyuAStQDoOSF9L+69+TvDz88oVulFrrx62PXkwH7Tzlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385467;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L5QI6gvtgEUdpxQ5/1qgYh54nMaooceoAsNqhsbtrGU=;
	b=jQsg0XA+gv1hPjxGBvffAMbWTCBt3dnnT2jZKXlff6Tfl+sxafpERU5Nn1zPy3rG5Wn+
	 Jy2ycxy3RnGexGcQcaWf3KymektDgaBb85XIXPmATMQc3TpSL4a8rgp3xXp1/GzNYB/Re
	 vWhl37JArP0KqJxp5kG43xqqjMr+Kym492PFQ3NYfYTTykp2L2VgACKOZI3FG7AWcco0j
	 ejSJCHs4Je2jBZwzx/a4wH5pZC9ZhRUetATVySJQ7+NcPFhnMa1RDV1flYRsz3aia+7yK
	 LPcNM6iI49iBkLi7oOpj+/5nFHS30OImQVa30rm9e84L+zRyDHuV/imcKZNgIMo/Qkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G28Yeh84;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14F0606A33C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G28Yeh84
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DACD31F00936;
	Wed, 16 Dec 2026 01:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385466;
	bh=L5QI6gvtgEUdpxQ5/1qgYh54nMaooceoAsNqhsbtrGU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G28Yeh84VVrVmdRHQFCCAEBGZsNUV47HOuVvNJlEjc5miuQRUXUUpX3SpVtvGWhT1
	 ANG2TwbLaVoMQgy8DYAqbtWJNQTdwab3Gc4Gem1XTW0i10YM0flVcB4xGOfgw1FExD
	 aFlh2UPIuFYnY2ckXZwZ8qF+6BIgjBJQsxTLrN28z1VGziy8sfzq1HymIX7YEwr4Vi
	 KAosNP9uY1t9yWnCqzrI0JTHPKF1XtH6F1FGTxHtuoEOm6jCi0GW9fun/hqucMbHKK
	 EF1h5jTO5fP4mxXCMmNJRegqO7g/hk1eHEHs2QH41OM163gebEIyy+0iUHQmISF3dv
	 LGfM53x9oH3aw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chen Ridong <chenridong@huawei.com>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] cgroup/freezer: Add cgroup CGRP_FROZEN flag update helper
Date: Tue, 15 Dec 2026 20:44:23 -0500
Message-ID: <20261216014406.1441627-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121502-giddily-fondly-d1ff@gregkh>
References: <2026121502-giddily-fondly-d1ff@gregkh>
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

