Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916586;
	b=ruiorsBjlKDfQeEUclxFAZKZzmjbv7eTJCYdye51AnLdZT79gHWLjMN6vlPiTNCrfWdJ
	 nvfL5C1sTMORiF/DnqKrlR01IXA+c8qvSuxgRW7qGZcDLP8SqRYKQmw88GREMN5aQugY1
	 pNSkraMpH9URzLqSeoG2awvxnuxrTKAQUtd1Rh9rVgP2T1LZyLpC/UFTwLGxVuM28nYNM
	 QKjilOfhLVAx+Hj+CDlEDa7Iv62V79N1Yw8PLihysMUZnge9N0ithLZOTOUJxcaYWvqfF
	 X1dAaPRlUjJ7UvKctaeXAXrvbsv1XbAVgsE7HwnB/Lr87Uo3I+LOeX1v7J3TGXXzMLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=G2+HDVc1YtXTs1/zt5ayW39e0mgPFxxxizoOqVEP8tc=;
	b=e4u8SweYe5/21UakMsD9AFG5P4Gn/cWf8ZHZ/YuvO/kLzWvY9HzsAKuY/XnNnDMEgdTT
	 G6GCyLZBnc0cY9aosnXY7Lhduadvl6A5n28gZX3Cw9zKf98z09f8IFXHfpRSeeQPvwNvw
	 5GJjoU7vwAq+PXhqEWEg6UJDJkbJ+1jt1ZQeyniZStCVTx7Q5vsKVVLMr7JMrTUEaQ5+r
	 RoNROO5CLX9EqLZZ/8VmEu2eXlthuru7WerVWcZiFNjlFlFiSSO5SJ2VUy6WSc9J+PsWH
	 3oXMFzP5Ht2DE9p4kS4OEO3sfpNp8paZmb9v7ueTeaGCJfZxg5bGk/eWgem06VkA+1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwcn1flQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE7D606A68E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwcn1flQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF00B1F0092B;
	Thu, 10 Dec 2026 15:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916586;
	bh=G2+HDVc1YtXTs1/zt5ayW39e0mgPFxxxizoOqVEP8tc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jwcn1flQCMg9HPsIZb1QSwt3fSIFjt/V8MsGk8MZe9b959mk8prrwsUWSEEtu9QUX
	 2ltEFhH8QZNJWcbVj5HHF236Wvs6bM2fuFqyFn7C1SsiZWspA/grqhabogILz4lKeD
	 dHfMBZbviSkM/dPOpsJC9qPFAuNEV2os5M0gWejz7NXD10/7zsAAM7zoFFa5q66lfk
	 2jCrNi0TIoC16Lv2BCqgQ0vG4oUG3yInzXhH2aMwmK744Ip/ZlZQQ4TLKIy5+bRvDT
	 P69eIsKaNkM+xVQfAgn49Bs+lFY3olDAVhJUb2bJYgTRrYRY6gQ2wgslAHhx0mCUbC
	 +KYOWjb9GMTZA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Simon Schuster <schuster.simon@siemens-energy.com>,
	David Hildenbrand <david@redhat.com>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] copy_process: pass clone_flags as u64 across calltree
Date: Thu, 10 Dec 2026 10:29:43 -0500
Message-ID: <20261210152930.2998517-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121000-unsuited-slogan-8bca@gregkh>
References: <2026121000-unsuited-slogan-8bca@gregkh>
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

From: Simon Schuster <schuster.simon@siemens-energy.com>

[ Upstream commit edd3cb05c00a040dc72bed20b14b5ba865188bce ]

With the introduction of clone3 in commit 7f192e3cd316 ("fork: add
clone3") the effective bit width of clone_flags on all architectures was
increased from 32-bit to 64-bit, with a new type of u64 for the flags.
However, for most consumers of clone_flags the interface was not
changed from the previous type of unsigned long.

While this works fine as long as none of the new 64-bit flag bits
(CLONE_CLEAR_SIGHAND and CLONE_INTO_CGROUP) are evaluated, this is still
undesirable in terms of the principle of least surprise.

Thus, this commit fixes all relevant interfaces of callees to
sys_clone3/copy_process (excluding the architecture-specific
copy_thread) to consistently pass clone_flags as u64, so that
no truncation to 32-bit integers occurs on 32-bit architectures.

Signed-off-by: Simon Schuster <schuster.simon@siemens-energy.com>
Link: https://lore.kernel.org/20250901-nios2-implement-clone3-v2-2-53fcf5577d57@siemens-energy.com
Acked-by: David Hildenbrand <david@redhat.com>
Reviewed-by: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Reviewed-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Christian Brauner <brauner@kernel.org>

Pass the full clone flags to user_events_fork() in both configurations.
This preserves the upper bits on 32-bit architectures and prepares the
user-events fork hook to report allocation failures.

Use the upstream name exit_nsproxy_namespaces() for the existing cleanup
helper. The fork error path uses this call as the insertion point for
releasing the child's user-events state.

Stable-dep-of: dacbba76c2d0 ("tracing/user_events: Fail fork when event state duplication fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/nsproxy.h     | 2 +-
 include/linux/user_events.h | 4 ++--
 kernel/cgroup/cgroup.c      | 6 +++---
 kernel/exit.c               | 2 +-
 kernel/fork.c               | 2 +-
 kernel/nsproxy.c            | 2 +-
 6 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/include/linux/nsproxy.h b/include/linux/nsproxy.h
index dab6a1734a226..5ef0381c606a4 100644
--- a/include/linux/nsproxy.h
+++ b/include/linux/nsproxy.h
@@ -104,7 +104,7 @@ static inline struct cred *nsset_cred(struct nsset *set)
  */
 
 int copy_namespaces(unsigned long flags, struct task_struct *tsk);
-void exit_task_namespaces(struct task_struct *tsk);
+void exit_nsproxy_namespaces(struct task_struct *tsk);
 void switch_task_namespaces(struct task_struct *tsk, struct nsproxy *new);
 int exec_task_namespaces(void);
 void free_nsproxy(struct nsproxy *ns);
diff --git a/include/linux/user_events.h b/include/linux/user_events.h
index 8afa8c3a09730..57d1ff0060901 100644
--- a/include/linux/user_events.h
+++ b/include/linux/user_events.h
@@ -33,7 +33,7 @@ extern void user_event_mm_dup(struct task_struct *t,
 extern void user_event_mm_remove(struct task_struct *t);
 
 static inline void user_events_fork(struct task_struct *t,
-				    unsigned long clone_flags)
+				    u64 clone_flags)
 {
 	struct user_event_mm *old_mm;
 
@@ -68,7 +68,7 @@ static inline void user_events_exit(struct task_struct *t)
 }
 #else
 static inline void user_events_fork(struct task_struct *t,
-				    unsigned long clone_flags)
+				    u64 clone_flags)
 {
 }
 
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index b2b11057a3d70..48d1e5b11aa62 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -1473,9 +1473,9 @@ static struct cgroup *current_cgns_cgroup_dfl(void)
 	} else {
 		/*
 		 * NOTE: This function may be called from bpf_cgroup_from_id()
-		 * on a task which has already passed exit_task_namespaces() and
-		 * nsproxy == NULL. Fall back to cgrp_dfl_root which will make all
-		 * cgroups visible for lookups.
+		 * on a task which has already passed exit_nsproxy_namespaces()
+		 * and nsproxy == NULL. Fall back to cgrp_dfl_root which will
+		 * make all cgroups visible for lookups.
 		 */
 		return &cgrp_dfl_root.cgrp;
 	}
diff --git a/kernel/exit.c b/kernel/exit.c
index 5b1b1c52e72c5..9aa838f629c73 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -950,7 +950,7 @@ void __noreturn do_exit(long code)
 	exit_fs(tsk);
 	if (group_dead)
 		disassociate_ctty(1);
-	exit_task_namespaces(tsk);
+	exit_nsproxy_namespaces(tsk);
 	exit_task_work(tsk);
 	exit_thread(tsk);
 
diff --git a/kernel/fork.c b/kernel/fork.c
index 1cc75f9a9824d..dd2fa55bc1c5c 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2679,7 +2679,7 @@ __latent_entropy struct task_struct *copy_process(
 	if (p->io_context)
 		exit_io_context(p);
 bad_fork_cleanup_namespaces:
-	exit_task_namespaces(p);
+	exit_nsproxy_namespaces(p);
 bad_fork_cleanup_mm:
 	if (p->mm) {
 		struct mm_struct *mm = p->mm;
diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 635dcf806ea79..0c1ca65b9cf31 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -251,7 +251,7 @@ void switch_task_namespaces(struct task_struct *p, struct nsproxy *new)
 		put_nsproxy(ns);
 }
 
-void exit_task_namespaces(struct task_struct *p)
+void exit_nsproxy_namespaces(struct task_struct *p)
 {
 	switch_task_namespaces(p, NULL);
 }
-- 
2.53.0

