Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350517;
	b=TfixHgsAqaC87bO3/k30duzEZ0tR6UMMWYsWWOVmmlg5R1seuksDPCEZwB28xXwEp8Q5
	 rK8FhNNIR3rghSyc+6ceVTceLey57cQs98fER4XK2oLYW9RH6medAGfUgr+c4HvbBr+s/
	 4oe+b38kj+s51jWvCjZb4r5gq/mGzB9ApDDnKdIHxvMsIWm4OOP4oqUwLah9zHvVZ69nX
	 Zn91sveFd0L0uyczmCmhW1Qn5SoKdVPjKa6ZTXcGgJZtGkOYpEXDH2AZvkNYGMcXNXINQ
	 GK4Q/PAWCXP0wxSLRz0wmyhGlyl3ua6+pBvyug9jssNKb+p1GGzW22zWgJz0PVOobvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350517;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PtlK9ToJZyfUAvFIEA2BAeMJioSFxVGnxeYyCWOoG9o=;
	b=XflrlGT8Zpz0NqnHU7raxwiVqTOlJ+SSA19Ja7r+/uZpqaX6eynHo+8DpV7aNX9T4SgO
	 0N+/w87ap0NI5GZ9J1IiIBJBe0GsXiJDqQ1/XVtB9httkf+qGPoXjC8JOnhirRfYrCY2d
	 CLS3c6n7BE/78FCu/LaAlIgOQPCHaNrglaQ8Ry6olsR7N0KeknDQL/waW8PUSZD1o/YUh
	 RigXriR+9xvCH8cvp1si61DJqgtwobLw83Y+HUMV6kEDJA30fmyTRFmDWyQ0u7wVbKk0y
	 zMZ9UdFG3F3kLmFq09yPCd6i02aS4KAfLuOuNYrW3VGBn4Y0FmZNrbT+16QpsnALk8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sz7DZLJN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D95606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Sz7DZLJN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20EB41F01566;
	Tue, 15 Dec 2026 16:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350517;
	bh=PtlK9ToJZyfUAvFIEA2BAeMJioSFxVGnxeYyCWOoG9o=;
	h=Subject:To:Cc:From:Date;
	b=Sz7DZLJNABIY3H5wX+8W2A1CrfMH21IG02xI3oY0WXvWaEGhoEZCHfgYMJfd8tKdn
	 2Dtqp7igHULIW8AXOVDVxm7VbBqGN2PgYANuvZfPpW/L/sK97OENP/81kFQgbuD8vx
	 /BZiQJpo2o9hUEXVxzlIpKhirkDGwqzqKLHAw+hg=
Subject: FAILED: patch "[PATCH] cgroup/freezer: check own tasks and descendants for the" failed to apply to 6.6-stable tree
To: shakeel.butt@linux.dev,tj@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:48:02 +0100
Message-ID: <2026121502-dipping-stylist-47d0@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 4e381a1ef59ed36fbfcbb2061bad057a3b496d92
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121502-dipping-stylist-47d0@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 4e381a1ef59ed36fbfcbb2061bad057a3b496d92 Mon Sep 17 00:00:00 2001
From: Shakeel Butt <shakeel.butt@linux.dev>
Date: Fri, 4 Dec 2026 10:40:33 -0800
Subject: [PATCH] cgroup/freezer: check own tasks and descendants for the
 frozen state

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

diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index 35112d62318a..6ecb42084ecc 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -28,53 +28,39 @@ static bool cgroup_update_frozen_flag(struct cgroup *cgrp, bool frozen)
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
@@ -210,8 +196,7 @@ static void cgroup_do_freeze(struct cgroup *cgrp, bool freeze, u64 ts_nsec)
 	 * and cgroups which descendants are already in the desired state.
 	 */
 	spin_lock_irq(&css_set_lock);
-	if (cgrp->nr_descendants == cgrp->freezer.nr_frozen_descendants)
-		cgroup_update_frozen(cgrp);
+	cgroup_update_frozen(cgrp);
 	spin_unlock_irq(&css_set_lock);
 }
 

