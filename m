Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385467;
	b=n1iMkYz5xtPsZe7txiMpgjDnnluJL9j2ojGSP+RqMfGrYgagwMDgqjt+WKWRYYIejuqf
	 PmB86Hu4yIz7oKTrry8WoC9gU6Zd54Pc/IDQP96xY2r3m7pHUhE/qUhEmVemigMNBIJgl
	 CC3MXyBDBnzOjlfdL/fcknHSnfcdiMx7d+B0dbyik6J8r2rp63ZwxB3ihdaJQ0J28iyMG
	 qLh3sL0xjzD6hxbA6bNQPaaAx5xlaqQqcsIVcr89Me24ZShzRvP7Jc+OZi2WwHlNO5DPy
	 Tt6O+9y1TIwdBdxkX7ln1cKLXeAVWfexRpjYau63KGqNfeTvkbx6QJp2ci0CFX0QeYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385467;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ROH0kr87pWi3AN3DJLv60fy/tIK5TbOMD37xgFcnqNM=;
	b=KYTsWJp1Pi/68frMdUJ4OHtKZTLoTDe994lJQdsDnHRT3HD/+NWNj86WAd3BI7bx4Nnz
	 VoIfkordGwm/LcgFzpAMTJf92lbrqU/8TC+UZFNqGe70DI/EA23L2L6T+kEczwaNlk+mu
	 VREKxefUrbCl6kEv+A299ovxHvzMFA63X8AzkJwNMR0vwYRSgivB0S9GQ23E7vJEs/1Y1
	 sCOXHNqdjMa4SqoRS1TKqeIpiO2cGCLKeap6OsQSG3RERew7NyscFxbBhUadw532mgyFA
	 dWFio4bxGbW7Hk/+qOWw7oNTD/IPBiZK0pRQCHXewOOMzeGx+ty76qduna/GKGao8BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGIm932C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A0D606A33C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGIm932C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBDF11F01566;
	Wed, 16 Dec 2026 01:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385467;
	bh=ROH0kr87pWi3AN3DJLv60fy/tIK5TbOMD37xgFcnqNM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LGIm932CGs6XrqwCE1uWftbISktGv0xR+FVYtvmNmN5ULC3mHAaFcIONqQT7h+RbX
	 EW+EY4UJ9kAQmrnNnsohQBzIiq/yog5ZA1jT88nFWIjzzm0n6yiGRLd0sWxM9ybs3M
	 eXchSuckrKU2+hOAhCRF464JPCFAxylIoRsj8PgsR585MH63gHcetGiUoGfcC/FrKT
	 0aF3ha+7Np0lviJ6e+XoL+UhF/QUkWwFOJRbZFinmIVSlOwz+cqr8dCqsgYekyVK+0
	 XElbh/OO/YppHN5C1/NUvxVStBeW93wlpKK7KEHTMH8egNyOZzSs8w+ITYvYZURS2Z
	 7BoKsNobUnTAA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] cgroup/freezer: check own tasks and descendants for the frozen state
Date: Tue, 15 Dec 2026 20:44:24 -0500
Message-ID: <20261216014406.1441627-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216014406.1441627-1-sashal@kernel.org>
References: <2026121502-giddily-fondly-d1ff@gregkh>
 <20261216014406.1441627-1-sashal@kernel.org>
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

From: Shakeel Butt <shakeel.butt@linux.dev>

[ Upstream commit 4e381a1ef59ed36fbfcbb2061bad057a3b496d92 ]

A cgroup with its own tasks and child cgroups can report frozen=1 while
part of its subtree still runs. cgroup2 allows this layout in threaded
cgroups, and in domain cgroups that don't enable a domain controller for
their children.

cgroup_update_frozen() only looks at the cgroup's own tasks, and
cgroup_propagate_frozen() only looks at its descendants. So a parent can
become frozen when only one of the two is frozen. The wrong state can also
stay after a thaw: cgroup_do_freeze() skips the update while a descendant
is unfrozen, and a stopped task is not woken to fix it.

Use one test everywhere: CGRP_FREEZE is set, all own tasks are frozen and
all descendants are frozen. Merge cgroup_propagate_frozen() into
cgroup_update_frozen() and always call it from cgroup_do_freeze().

Reproduced in a VM with a task stuck in D state, writing to an fsfreeze'd
filesystem. With the stuck task in the child or in the parent, the parent
reported frozen=1. With a stopped task moved into the parent, the parent
still reported frozen=1 after the thaw. With this patch it reports
frozen=0 in all three cases.

Fixes: 76f969e8948d ("cgroup: cgroup v2 freezer")
Cc: stable@vger.kernel.org # v5.2+
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/cgroup/freezer.c | 63 ++++++++++++++++-------------------------
 1 file changed, 24 insertions(+), 39 deletions(-)

diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index c09914eda052f..75a0b0ab418fa 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -31,53 +31,39 @@ static bool cgroup_update_frozen_flag(struct cgroup *cgrp, bool frozen)
 }
 
 /*
- * Propagate the cgroup frozen state upwards by the cgroup tree.
+ * A cgroup is frozen when it has to be frozen (CGRP_FREEZE bit set), all of
+ * its own tasks are frozen and/or stopped, and all of its descendants are
+ * frozen.  A non-leaf cgroup can have tasks of its own: threaded cgroups always
+ * can, and domain cgroups can while no domain controller is enabled in their
+ * subtree_control.
  */
-static void cgroup_propagate_frozen(struct cgroup *cgrp, bool frozen)
+static bool cgroup_frozen_state(struct cgroup *cgrp)
 {
-	int desc = 1;
-
-	/*
-	 * If the new state is frozen, some freezing ancestor cgroups may change
-	 * their state too, depending on if all their descendants are frozen.
-	 *
-	 * Otherwise, all ancestor cgroups are forced into the non-frozen state.
-	 */
-	while ((cgrp = cgroup_parent(cgrp))) {
-		if (frozen) {
-			cgrp->freezer.nr_frozen_descendants += desc;
-			if (!test_bit(CGRP_FREEZE, &cgrp->flags) ||
-			    (cgrp->freezer.nr_frozen_descendants !=
-			    cgrp->nr_descendants))
-				continue;
-		} else {
-			cgrp->freezer.nr_frozen_descendants -= desc;
-		}
-
-		if (cgroup_update_frozen_flag(cgrp, frozen))
-			desc++;
-	}
+	/* __cgroup_task_count() walks the css_sets, test it last */
+	return test_bit(CGRP_FREEZE, &cgrp->flags) &&
+	       cgrp->freezer.nr_frozen_descendants == cgrp->nr_descendants &&
+	       cgrp->freezer.nr_frozen_tasks == __cgroup_task_count(cgrp);
 }
 
 /*
- * Revisit the cgroup frozen state.
- * Checks if the cgroup is really frozen and perform all state transitions.
+ * Revisit the frozen state of @cgrp and propagate a change to the ancestors.
+ * delta counts the cgroups below the one being looked at whose frozen state
+ * changed in this update, negative if they were unfrozen.
  */
 void cgroup_update_frozen(struct cgroup *cgrp)
 {
-	bool frozen;
+	int delta = 0;
 
-	/*
-	 * If the cgroup has to be frozen (CGRP_FREEZE bit set),
-	 * and all tasks are frozen and/or stopped, let's consider
-	 * the cgroup frozen. Otherwise it's not frozen.
-	 */
-	frozen = test_bit(CGRP_FREEZE, &cgrp->flags) &&
-		cgrp->freezer.nr_frozen_tasks == __cgroup_task_count(cgrp);
+	lockdep_assert_held(&css_set_lock);
 
-	/* If flags is updated, update the state of ancestor cgroups. */
-	if (cgroup_update_frozen_flag(cgrp, frozen))
-		cgroup_propagate_frozen(cgrp, frozen);
+	do {
+		bool frozen;
+
+		cgrp->freezer.nr_frozen_descendants += delta;
+		frozen = cgroup_frozen_state(cgrp);
+		if (cgroup_update_frozen_flag(cgrp, frozen))
+			delta += frozen ? 1 : -1;
+	} while (delta && (cgrp = cgroup_parent(cgrp)));
 }
 
 /*
@@ -214,8 +200,7 @@ static void cgroup_do_freeze(struct cgroup *cgrp, bool freeze)
 	 * and cgroups which descendants are already in the desired state.
 	 */
 	spin_lock_irq(&css_set_lock);
-	if (cgrp->nr_descendants == cgrp->freezer.nr_frozen_descendants)
-		cgroup_update_frozen(cgrp);
+	cgroup_update_frozen(cgrp);
 	spin_unlock_irq(&css_set_lock);
 }
 
-- 
2.53.0

