Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916918;
	b=ou7CL0pSEiZtAf0hapY4e7TD2E3yk1G0KOD3U7l+AyO6QuDG8K7VTUc12+aslZnEVWFc
	 YU/jtZHEda1nOJy0Ukcwf3JLw95wH3FeMZHlBaFd9S+tap0k+ZqInmeMJonhh364/sKOF
	 RdlXofWIrEky/Uelt2yLcuBHQ/BL2SaPWGUzvuOjJYmUJiv/V4hS7W0+l8q5Jw4+06F4a
	 hxiMqPhpuINYDD+kEC8QfnbwnbV8O8Z64MQDZ9bdg+GoUQ9qYPWP5zOGWdOKQpmWjziDi
	 QSeBh9YcYT1Ysq26Nby2sKKsMMq5LpjdhJXXa/i2c97JDMLN2amWytmij6y7+JyVu1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vKLMFVIsKIERPRLmwSgRuGiuFsYjzXfpvGanPV4sgqc=;
	b=m7iLpbR/8WjwNjEDaCs11gsqYd9kWm770ItbA3xmddZiDwJBgm6f5OVsFwlGZFFLr1VQ
	 pmmX6lETFInLdnjV2n2pNjb6yrRrJWaYFrjRNnYmsB7W3WHsjkgyUg3PRYy47PesbbWZy
	 mpEW7SPzm+HsAnV+cnyRBJ+kVxche7XcG5GtzP6keagLGgz7Py51q9z34g5PFsU1Bjpzb
	 k0mxa307Z1miLk4H6ndJrsHORarQtUnte6F2SrVlQ6nbn62p3m9a7pUUpX4ckBvJeOg7/
	 aQy+W4nC5btN2tW5UoADJ5ySYiFd7KorcBWAxb2P2UV4FFePRitbaUwwHzRd4smixYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OjlP/q1n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00E160A2605
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjlP/q1n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E968E1F0092B;
	Thu, 10 Dec 2026 15:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916918;
	bh=vKLMFVIsKIERPRLmwSgRuGiuFsYjzXfpvGanPV4sgqc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OjlP/q1n2a30aNC/ZgxhoIq2+H5AGi9cUcg3zt6oZwWIqAjGRoJndzhFohg+Z5Is+
	 zDylq7oT4CFpD5RUkQDTpjxus+9l27OjKCK0khMLf8v3mfOX0VhBAEGUQfaimpHqrt
	 gd3BArOl5R6n2hCkJcAV4TiwY9ATa3LTea1x8v5wAw0tM4KFGEK8W0hVVvdrWTo/Ra
	 OlryT4thXpXjJpKI6zeIK0e4qJeKy59RiLWXxUtY86Ie0nY/PBsLBKQzNwaQJXR0Kf
	 DGQ/u9oXDO5ZKuuyb+bfY2e9Zh5mDgOppmViBwrNtW1/gB9FWEtSLUFyv2/CQmMtCc
	 gLw8XiIBHylRA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jeff Barnes <jeffbarnes@linux.microsoft.com>,
	Beau Belgrave <beaub@linux.microsoft.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] tracing/user_events: Fail fork when event state duplication fails
Date: Thu, 10 Dec 2026 10:35:16 -0500
Message-ID: <20261210153458.3423569-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121001-ventricle-strike-26b9@gregkh>
References: <2026121001-ventricle-strike-26b9@gregkh>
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

From: Jeff Barnes <jeffbarnes@linux.microsoft.com>

[ Upstream commit dacbba76c2d0d057772d2c4ac5f253191aa9bf46 ]

Registered user events are retained across fork, but duplicating their
state for a child with a separate mm can fail. Both user_event_mm_dup() and
user_events_fork() currently return void, so allocation failure silently
creates a child without the inherited registration state.

The child can consequently retain a stale copy-on-write enable word and
miss later event enable and disable updates.

Return an error from user_event_mm_dup() and user_events_fork(), and
perform the duplication in copy_process() while failure can still be
unwound. Return -ENOMEM when the child user_event_mm or any of its enablers
cannot be duplicated.

Add a cleanup path so successfully acquired user-events state is removed if
a later fork operation fails. Preserve the existing CLONE_VM behavior and
its task reference accounting.

A deterministic allocation-failure test on upstream master previously
allowed fork() to succeed while the child missed an enablement update. With
this change, the same fork fails with ENOMEM. The complete user_events ABI
suite passes.

Cc: stable@vger.kernel.org
Fixes: 7235759084a4 ("tracing/user_events: Use remote writes for event enablement")
Link: https://patch.msgid.link/20261002222639.1964370-1-jeffbarnes@linux.microsoft.com
Signed-off-by: Jeff Barnes <jeffbarnes@linux.microsoft.com>
Reviewed-by: Beau Belgrave <beaub@linux.microsoft.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
[ sashal: Adapted the fork changes to the existing unsigned long clone_flags parameter and exit_task_namespaces() cleanup call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/user_events.h      | 18 +++++++++---------
 kernel/fork.c                    |  8 ++++++--
 kernel/trace/trace_events_user.c |  8 +++++---
 3 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/include/linux/user_events.h b/include/linux/user_events.h
index 8afa8c3a09730..c42dd26f31411 100644
--- a/include/linux/user_events.h
+++ b/include/linux/user_events.h
@@ -27,28 +27,27 @@ struct user_event_mm {
 	struct rcu_work		put_rwork;
 };
 
-extern void user_event_mm_dup(struct task_struct *t,
-			      struct user_event_mm *old_mm);
+int user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm);
 
 extern void user_event_mm_remove(struct task_struct *t);
 
-static inline void user_events_fork(struct task_struct *t,
-				    unsigned long clone_flags)
+static inline int user_events_fork(struct task_struct *t,
+				   unsigned long clone_flags)
 {
 	struct user_event_mm *old_mm;
 
 	if (!t || !current->user_event_mm)
-		return;
+		return 0;
 
 	old_mm = current->user_event_mm;
 
 	if (clone_flags & CLONE_VM) {
 		t->user_event_mm = old_mm;
 		refcount_inc(&old_mm->tasks);
-		return;
+		return 0;
 	}
 
-	user_event_mm_dup(t, old_mm);
+	return user_event_mm_dup(t, old_mm);
 }
 
 static inline void user_events_execve(struct task_struct *t)
@@ -67,9 +66,10 @@ static inline void user_events_exit(struct task_struct *t)
 	user_event_mm_remove(t);
 }
 #else
-static inline void user_events_fork(struct task_struct *t,
-				    unsigned long clone_flags)
+static inline int user_events_fork(struct task_struct *t,
+				   unsigned long clone_flags)
 {
+	return 0;
 }
 
 static inline void user_events_execve(struct task_struct *t)
diff --git a/kernel/fork.c b/kernel/fork.c
index e8ae51d7831e7..fabca6380efec 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2514,9 +2514,12 @@ __latent_entropy struct task_struct *copy_process(
 	retval = copy_mm(clone_flags, p);
 	if (retval)
 		goto bad_fork_cleanup_signal;
-	retval = copy_namespaces(clone_flags, p);
+	retval = user_events_fork(p, clone_flags);
 	if (retval)
 		goto bad_fork_cleanup_mm;
+	retval = copy_namespaces(clone_flags, p);
+	if (retval)
+		goto bad_fork_cleanup_user_events;
 	retval = copy_io(clone_flags, p);
 	if (retval)
 		goto bad_fork_cleanup_namespaces;
@@ -2748,7 +2751,6 @@ __latent_entropy struct task_struct *copy_process(
 
 	trace_task_newtask(p, clone_flags);
 	uprobe_copy_process(p, clone_flags);
-	user_events_fork(p, clone_flags);
 
 	copy_oom_score_adj(clone_flags, p);
 
@@ -2774,6 +2776,8 @@ __latent_entropy struct task_struct *copy_process(
 		exit_io_context(p);
 bad_fork_cleanup_namespaces:
 	exit_task_namespaces(p);
+bad_fork_cleanup_user_events:
+	user_events_exit(p);
 bad_fork_cleanup_mm:
 	if (p->mm) {
 		struct mm_struct *mm = p->mm;
diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index 0251e1a26a975..2db9140077cf8 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -850,7 +850,7 @@ void user_event_mm_remove(struct task_struct *t)
 	queue_rcu_work(system_wq, &mm->put_rwork);
 }
 
-void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
+int user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
 {
 	struct user_event_mm *mm = user_event_mm_alloc(t);
 	struct user_event_enabler *enabler;
@@ -859,7 +859,7 @@ void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
 	t->user_event_mm = NULL;
 
 	if (!mm)
-		return;
+		return -ENOMEM;
 
 	rcu_read_lock();
 
@@ -871,10 +871,12 @@ void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
 	rcu_read_unlock();
 
 	user_event_mm_attach(mm, t);
-	return;
+	return 0;
 error:
 	rcu_read_unlock();
 	user_event_mm_destroy(mm);
+
+	return -ENOMEM;
 }
 
 static bool current_user_event_enabler_exists(unsigned long uaddr,
-- 
2.53.0

