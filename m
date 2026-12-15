Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346056;
	b=OFhgN9MQkjtvEPR7BFT+BVnQEEOepZIwkRQm1BePHGp3+fsXCejAPo8cJvUV49ms/1P7
	 eFcWlAFpP0/7yg3LNQ50jeJFwPI6fpQ4Ve7DmL7wgRfIFfNhC/wdBsXbTdWlTM8P+JF+4
	 y5fNmhE9QF2nCH0lKsR8v4vhI6GmSLDJm2fxXGELdQRTuI3LBxXMs7NVagWm0rKcfsyKb
	 WZH+8nOct9Z3+A1zZTkb6MCPtcaGOW88XfCELWovxvpaSX7au47YOmxD2kc1k2QIxj5+d
	 OZsZaro/lK38F8+VDeFzrbSlR4x0rn61s3J6OOjYYy3jhjPB4iMoBJ50wBbBzagAV5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346056;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qNj8VD/d9rtI1QPcJ9dWTYaS30lU8qH8PjFtD/4TOM0=;
	b=SF5K1ABYvt7ykrxjd0WQmEEA+4yQfvhZ4pgHSz+E0NzP2vd7sqm1wwOhVTkCEWhGnmki
	 mleuF0dVEEskUPCEaAJl8c6r2ol+56IfGNpaE+6J58kA4MnwC1AwXH/iH0oU2hgHHXwto
	 qZsofkyZid6jtOVyCwdmFuVoc+mGCSJuE1woZwJcuZpZjTv5FmRBVnsmnUebP7kGppe+Z
	 2AU8LnCv/nF1GndO5Tveb1NCEgKaPKtgnIw/8GzCM12nqsBn0d2+WH2vA5nsrvVvuHFJk
	 4OeRP/00QdjPQhInxm7Q6gDk2MNeMU2amVerAXuOZ4Bj+Kny+TNs9Erftm9Ibx+e5ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gi+J9o8T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BD5606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gi+J9o8T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 668F51F00936;
	Tue, 15 Dec 2026 14:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797346055;
	bh=qNj8VD/d9rtI1QPcJ9dWTYaS30lU8qH8PjFtD/4TOM0=;
	h=Subject:To:Cc:From:Date;
	b=Gi+J9o8TQ5aHLdOCwlpwLhy2m3KSIFetsPPUDISime+RMHDahdZ9FzqowRgePGWvu
	 7V/1wWOv4Wev/qVV3irfM1N9j9kSry9lDcsg2sDbNA6f5CNRvkHqfyUDIQ0CYvLtzr
	 2Lut+FcCPs5lT11zmLyFuVKVWz80FJSaCeDdJU58=
Subject: FAILED: patch "[PATCH] drm/amdkfd: fix use-after-free in create_process() error path" failed to apply to 6.12-stable tree
To: getshell@seu.edu.cn,alexander.deucher@amd.com,felix.kuehling@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:44:44 +0100
Message-ID: <2026121544-smile-thursday-efa2@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 389ce3e5088d5156921fba809f759dc778d834b4
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121544-smile-thursday-efa2@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 389ce3e5088d5156921fba809f759dc778d834b4 Mon Sep 17 00:00:00 2001
From: Hongyan Xu <getshell@seu.edu.cn>
Date: Sun, 8 Nov 2026 18:56:17 +0800
Subject: [PATCH] drm/amdkfd: fix use-after-free in create_process() error path

create_process() publishes the process in kfd_processes_table before its
last failing call (alloc_notifier() must find it there), and its error path
frees it with a bare kfree(), ignoring the refcount.  find_process() takes
its reference inside the sRCU critical section but callers use the process
after leaving it, so synchronize_srcu() misses them, and the error path
cannot unref once either: it holds two (kref_init() and the one keeping
free_notifier() from starting kfd_process_wq_release()).

Release the process as soon as it is visible: take the lead thread
reference right after lead_thread is assigned, run ida_init() before
mmu_notifier_get(), so the release work is safe on a half-built object.
The published error paths unlink with hash_del_rcu(), synchronize_srcu()
and drop both references, so the last one runs kfd_process_wq_release().
Both labels hold exactly two references, so nothing is freed early and no
path falls into the unwind the unpublished labels keep, now with
put_task_struct()).  Restore pqm_uninit() (kfd_process_queue_manager.c):
pqm_init()'s 128 byte queue slot bitmap leaked per failure.

Fixes: 3248b6d3cbcd ("drm/amdkfd: Use mmu_notifier_get")
Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
[Felix: dropped changes in kfd_debugfs.c, fixed by a previous patch]
Signed-off-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit b5528ff019b07caa7bd1f938a35391528b26dfdb)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index ee1381174b97..46f70ed1d551 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1692,6 +1692,11 @@ struct kfd_process *create_process(const struct task_struct *thread, bool primar
 	mutex_init(&process->mutex);
 	process->mm = thread->mm;
 	process->lead_thread = thread->group_leader;
+	/*
+	 * Take the reference on the lead thread before the process can be
+	 * released through kfd_process_wq_release(), which drops it again.
+	 */
+	get_task_struct(process->lead_thread);
 	process->n_pdds = 0;
 	process->queues_paused = false;
 
@@ -1741,13 +1746,17 @@ struct kfd_process *create_process(const struct task_struct *thread, bool primar
 	 */
 	if (primary) {
 		process->context_id = KFD_CONTEXT_ID_PRIMARY;
+		/*
+		 * Must be initialized before the process can be given to
+		 * kfd_process_wq_release(), which destroys it.
+		 */
+		ida_init(&process->id_table);
 		mn = mmu_notifier_get(&kfd_process_mmu_notifier_ops, process->mm);
 		if (IS_ERR(mn)) {
 			err = PTR_ERR(mn);
 			goto err_register_notifier;
 		}
 		BUG_ON(mn != &process->mmu_notifier);
-		ida_init(&process->id_table);
 	}
 
 	err = kfd_process_alloc_id(process);
@@ -1757,7 +1766,6 @@ struct kfd_process *create_process(const struct task_struct *thread, bool primar
 	}
 
 	kfd_unref_process(process);
-	get_task_struct(process->lead_thread);
 
 	INIT_WORK(&process->debug_event_workarea, debug_event_write_work_handler);
 
@@ -1766,8 +1774,39 @@ struct kfd_process *create_process(const struct task_struct *thread, bool primar
 err_alloc_id:
 	kfd_process_free_id(process);
 err_register_notifier:
+	/*
+	 * The process is already in kfd_processes_table, so find_process()
+	 * may have handed it out with a reference taken on it.  Unlink it
+	 * and wait for the readers that are still walking the table before
+	 * dropping the references held here: afterwards no new reference
+	 * can be taken and the ones already taken keep the process alive.
+	 * The memory is then freed by kfd_process_wq_release() when the
+	 * last reference is dropped.
+	 */
 	hash_del_rcu(&process->kfd_processes);
-	svm_range_list_fini(process);
+	synchronize_srcu(&kfd_processes_srcu);
+
+	/*
+	 * kfd_process_wq_release() frees the memory, but it does not
+	 * destroy the queue manager: on the normal path that is done by
+	 * kfd_process_notifier_release_internal(), which neither of these
+	 * two error paths can reach, because no mmu notifier was
+	 * registered for the process.  The process is unlinked and no
+	 * reader can reach the pqm any more, so destroy it here, before
+	 * the references are dropped.
+	 */
+	pqm_uninit(&process->pqm);
+
+	/*
+	 * Drop the reference that keeps a failing free_notifier() from
+	 * starting kfd_process_wq_release() and the one taken by
+	 * kref_init().
+	 */
+	kfd_unref_process(process);
+	kfd_unref_process(process);
+
+	return ERR_PTR(err);
+
 err_init_svm_range_list:
 	kfd_process_free_outstanding_kfd_bos(process);
 	kfd_process_destroy_pdds(process);
@@ -1777,6 +1816,7 @@ struct kfd_process *create_process(const struct task_struct *thread, bool primar
 	kfd_event_free_process(process);
 err_event_init:
 	mutex_destroy(&process->mutex);
+	put_task_struct(process->lead_thread);
 	kfree(process);
 err_alloc_process:
 	return ERR_PTR(err);

