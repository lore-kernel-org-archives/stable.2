Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916587;
	b=DjKjKSTMoAk4wUQQGnc7pR0QD7dotxsAVYDDoZKsQeTF4aRH5s6osNFkjBI02ZxdiI0D
	 IA4EWOQAYzc4pVeOQBA5yackHOJ2TN4l/nqeXAiWdsO/qiGLi0r7qH83EH11K8mDTpn7N
	 yUYx42qoepIryT10PK7HhMV6OB5+Smna1NK5L0dskavW5ODqCJdb4Vg72aXNd4aulwhzo
	 fzlvrRWgPNkm+gwVFCyijH/xJ+xkprZYCz8VEGpHj6frf3iSe9pRQjfujiqhCOqjHk9ps
	 TWTbeJekgVKQRtzq9nqKxeLkrPDIICpM3ysrU5OyBIdQiAdp96NfcM4pLh5WRVw+3Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916587;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QAYyZujoXLsneZzQrkvA3rFvmGHmVDWemeHMq9/fHYI=;
	b=nvLecPTWImvD5sjF+Zq5GP0yJwcgI5mm6T9GynMHcpnUVUWpHzeKs0n6CUJix2K4mYcD
	 7VETcaG7kY6d1ir+JEmAIPCvOUyRT012z9f1yWTGpRJjuG6GPB5Je3EymvGCU7GteemuN
	 KkXWtp3cKegb2tXGA3DCPV90wN/9s73klNd089Jvhn2agsFys+Wn+OKKzilDB9N0k5bXR
	 5PyfRsC2ofDhaT6MlwwN0Wivq3Z0QXd/iP5nFS5EXtrg/ppYIsabvwz3yLFfLED2vsAQ4
	 l1J8FdPKdBtCAG2qmroCgAnrc8QUXsM/gABacxgaFtrBqAKrwwd/MVqzY0DcE63fcsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPT64QsH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B038A606A695
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPT64QsH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D88321F00A13;
	Thu, 10 Dec 2026 15:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916587;
	bh=QAYyZujoXLsneZzQrkvA3rFvmGHmVDWemeHMq9/fHYI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RPT64QsHlsug40Y2ne5Y3nJS6JuLGklnpcYSIFfj4widEJMcF7Ag5SkhXJkxbdCCG
	 ecCEWtwMJ0P2tDDqzt7v7PckLBAJYJ9OBqy9rTt1t3kIVHutB9VGTCZQZQEtfv6z63
	 vVKYz+PPXdIgMX2DcZ5dLeVki1+Vn32edw6BUXmfUck43gaAskOMlEqE6QVgFo9noH
	 AAsUtuGR9gBeU3RAxz4Civ5ilsRKNW+cHPEcC+peqGZK1zB0vYaSr+dw8XZ4JAiIeF
	 L07+elDD3fP4g9r6SeWcySZM2Xj05DPa089P4ogHn4wiMppPnyKvav0f052SGjV50C
	 pfmIqaGQt1FIQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jeff Barnes <jeffbarnes@linux.microsoft.com>,
	Beau Belgrave <beaub@linux.microsoft.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] tracing/user_events: Fail fork when event state duplication fails
Date: Thu, 10 Dec 2026 10:29:44 -0500
Message-ID: <20261210152930.2998517-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152930.2998517-1-sashal@kernel.org>
References: <2026121000-unsuited-slogan-8bca@gregkh>
 <20261210152930.2998517-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/user_events.h      | 16 +++++++---------
 kernel/fork.c                    |  8 ++++++--
 kernel/trace/trace_events_user.c |  8 +++++---
 3 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/include/linux/user_events.h b/include/linux/user_events.h
index 57d1ff0060901..75f1841267275 100644
--- a/include/linux/user_events.h
+++ b/include/linux/user_events.h
@@ -27,28 +27,26 @@ struct user_event_mm {
 	struct rcu_work		put_rwork;
 };
 
-extern void user_event_mm_dup(struct task_struct *t,
-			      struct user_event_mm *old_mm);
+int user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm);
 
 extern void user_event_mm_remove(struct task_struct *t);
 
-static inline void user_events_fork(struct task_struct *t,
-				    u64 clone_flags)
+static inline int user_events_fork(struct task_struct *t, u64 clone_flags)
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
@@ -67,9 +65,9 @@ static inline void user_events_exit(struct task_struct *t)
 	user_event_mm_remove(t);
 }
 #else
-static inline void user_events_fork(struct task_struct *t,
-				    u64 clone_flags)
+static inline int user_events_fork(struct task_struct *t, u64 clone_flags)
 {
+	return 0;
 }
 
 static inline void user_events_execve(struct task_struct *t)
diff --git a/kernel/fork.c b/kernel/fork.c
index dd2fa55bc1c5c..6b45a0931853a 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2417,9 +2417,12 @@ __latent_entropy struct task_struct *copy_process(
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
@@ -2653,7 +2656,6 @@ __latent_entropy struct task_struct *copy_process(
 
 	trace_task_newtask(p, clone_flags);
 	uprobe_copy_process(p, clone_flags);
-	user_events_fork(p, clone_flags);
 
 	copy_oom_score_adj(clone_flags, p);
 
@@ -2680,6 +2682,8 @@ __latent_entropy struct task_struct *copy_process(
 		exit_io_context(p);
 bad_fork_cleanup_namespaces:
 	exit_nsproxy_namespaces(p);
+bad_fork_cleanup_user_events:
+	user_events_exit(p);
 bad_fork_cleanup_mm:
 	if (p->mm) {
 		struct mm_struct *mm = p->mm;
diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index bd3f52950c0bc..d36d4c2eed149 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -868,7 +868,7 @@ void user_event_mm_remove(struct task_struct *t)
 	queue_rcu_work(system_wq, &mm->put_rwork);
 }
 
-void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
+int user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
 {
 	struct user_event_mm *mm = user_event_mm_alloc(t);
 	struct user_event_enabler *enabler;
@@ -877,7 +877,7 @@ void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
 	t->user_event_mm = NULL;
 
 	if (!mm)
-		return;
+		return -ENOMEM;
 
 	rcu_read_lock();
 
@@ -889,10 +889,12 @@ void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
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

