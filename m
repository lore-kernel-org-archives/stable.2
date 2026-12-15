Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377193;
	b=WC1zxy8E9OJ4ppmfculhUmuxOXfB+gdjAcecRtFNAUWWqv1izXuKV/6h1HAWa7YWcmrs
	 rt0RcAMBrf8QcS+vRYu1e5Dtd71fETZX+tsl+XTdmQLlLTPT4JfW430V70pg3qheISCGq
	 GnLtdLyoQ8FmoEytTRbHPyZ6AR625k2YZM7dBlTI5/wJUORvqBbe2uxH5o8eLMj8N67uQ
	 eAHq0pk8Sy8suqBJYoL0eijFh/cLZlMvjwT2XkUqkAPgaSkTdMThWUop27/BphUH0tWx/
	 boVKbIdpZbhOP4QUL6Dx+0ta5D+zFl5AN2elHo2O5WWlzXzTvoo27/DJt8ocr8yt67A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QvYIlmIcVaSIeRMiOnT/ym5nIs3jBUpQwSMZ+F9X0wo=;
	b=zbF16hp44NRvWqTogopI0P5oRPEQXzuhaK++k+YzCbUNX4XZtMHbDy8guqorUm5y9xw5
	 rbHpOUn6AVjCvD8WVle08ehvXd+gppOnKtEIyrFVhwAtFCkUUq3vpagxUVf/YLiybS2y6
	 84x4BSVGQJuTFv0LV/G7VqbStOz8odvY1kB6kksIZwnd8gpu3VROsO3s4l8JJVGXEuIYX
	 afczI/Dqtd7Llw9QLgOsSQ26k424+uQMBjy+8yOataPWbds18H7itxZxzqe/B5qrGEvxH
	 aRORsbOZzhRAxdIkzF4LN/fIbYlecAxbLitbSqLZYatz3pSRml13Dsa6rhULmWSLPhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4potRjB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636B0606A33D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4potRjB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565F81F01564;
	Tue, 15 Dec 2026 23:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377192;
	bh=QvYIlmIcVaSIeRMiOnT/ym5nIs3jBUpQwSMZ+F9X0wo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H4potRjBSF5TqSm5UVA7r6yYeCEdS5ZX2BNbErk9AZ6NbjBF3zXiQ+7J8wI0Lz9bz
	 odsDqpC3LZfPY+ODGFrZiginMBlSgv+IbTObRaZmzZX9cAkFsngSeIUJsr43o5BovX
	 lNKna84cOtztkOuvkUMEaHVawWhcbNUHnTqxW8gnLeBaSxzzNlWpVL5ueKonxD26aM
	 OKDcDckrgt6S9wMP7HwKEWs/hpA5vY6GHr+hwIDz8JXCIuNzlNPmQglNgooMv0zy5y
	 KdRZW5dex98OMoFqGln5dv8y/tT5P+PLQkGC53wceo1yMfYQ77ALOaNAjFKyNVDdTu
	 tihAlVv8wjPEw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhu Lingshan <lingshan.zhu@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/4] amdkfd: mark the first kfd_process as the primary one
Date: Tue, 15 Dec 2026 18:26:28 -0500
Message-ID: <20261215232614.1043-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215232614.1043-1-sashal@kernel.org>
References: <2026121544-smile-thursday-efa2@gregkh>
 <20261215232614.1043-1-sashal@kernel.org>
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

From: Zhu Lingshan <lingshan.zhu@amd.com>

[ Upstream commit 3272cd887f2bc27825a6c053ca174dbb6eabc636 ]

The first kfd_process is created through open(),
this commit marks it as the primary kfd_process
by assigning a primary id for its context_id.

Only the primary process should register the mmu_notifier.

Signed-off-by: Zhu Lingshan <lingshan.zhu@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>

Initialize and destroy the primary context's ID allocator so that
creation failures can use the same release worker as normal teardown.
There are no secondary contexts to allocate IDs for here.

Give the MMU notifier its own process reference to balance the put in
free_notifier() if registration fails. The initial reference belongs
to the first open, and each subsequent open takes a reference at lookup.
This leaves both creation references available for the error path.

Skip queue teardown in the release worker if the creation error path
has already freed the queue bitmap.

Stable-dep-of: 389ce3e5088d ("drm/amdkfd: fix use-after-free in create_process() error path")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  6 ++++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 41 ++++++++++++++----------
 2 files changed, 30 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index e7c752aa936c9..20d6d4365a14f 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1025,9 +1025,15 @@ struct kfd_process {
 	struct semaphore runtime_enable_sema;
 	bool is_runtime_retry;
 	struct kfd_runtime_info runtime_info;
+
+	u16 context_id;
+	/* The primary context owns the context ID allocator. */
+	struct ida id_table;
 };
 
 #define KFD_PROCESS_TABLE_SIZE 8 /* bits: 256 entries */
+#define KFD_CONTEXT_ID_PRIMARY	0xFFFF
+
 extern DECLARE_HASHTABLE(kfd_processes_table, KFD_PROCESS_TABLE_SIZE);
 extern struct srcu_struct kfd_processes_srcu;
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 2d90fb9f2c30d..3f3c1b4d9c08c 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -68,7 +68,7 @@ static struct workqueue_struct *kfd_restore_wq;
 static struct kfd_process *find_process(const struct task_struct *thread,
 					bool ref);
 static void kfd_process_ref_release(struct kref *ref);
-static struct kfd_process *create_process(const struct task_struct *thread);
+static struct kfd_process *create_process(const struct task_struct *thread, bool primary);
 
 static void evict_process_worker(struct work_struct *work);
 static void restore_process_worker(struct work_struct *work);
@@ -864,11 +864,11 @@ struct kfd_process *kfd_create_process(struct task_struct *thread)
 	}
 
 	/* A prior open of /dev/kfd could have already created the process. */
-	process = find_process(thread, false);
+	process = find_process(thread, true);
 	if (process) {
 		pr_debug("Process already found\n");
 	} else {
-		process = create_process(thread);
+		process = create_process(thread, true);
 		if (IS_ERR(process))
 			goto out;
 
@@ -904,8 +904,6 @@ struct kfd_process *kfd_create_process(struct task_struct *thread)
 		init_waitqueue_head(&process->wait_irq_drain);
 	}
 out:
-	if (!IS_ERR(process))
-		kref_get(&process->ref);
 	mutex_unlock(&kfd_processes_mutex);
 	mmput(thread->mm);
 
@@ -1167,8 +1165,11 @@ static void kfd_process_wq_release(struct work_struct *work)
 					     release_work);
 	struct dma_fence *ef;
 
-	kfd_process_dequeue_from_all_devices(p);
-	pqm_uninit(&p->pqm);
+	/* A failed process creation may have already torn down the PQM. */
+	if (p->pqm.queue_slot_bitmap) {
+		kfd_process_dequeue_from_all_devices(p);
+		pqm_uninit(&p->pqm);
+	}
 
 	/*
 	 * If GPU in reset, user queues may still running, wait for reset complete.
@@ -1184,6 +1185,9 @@ static void kfd_process_wq_release(struct work_struct *work)
 	if (ef)
 		dma_fence_signal(ef);
 
+	if (p->context_id == KFD_CONTEXT_ID_PRIMARY)
+		ida_destroy(&p->id_table);
+
 	kfd_process_remove_sysfs(p);
 
 	kfd_process_kunmap_signal_bo(p);
@@ -1213,10 +1217,8 @@ static void kfd_process_ref_release(struct kref *ref)
 
 static struct mmu_notifier *kfd_process_alloc_notifier(struct mm_struct *mm)
 {
-	int idx = srcu_read_lock(&kfd_processes_srcu);
-	struct kfd_process *p = find_process_by_mm(mm);
-
-	srcu_read_unlock(&kfd_processes_srcu, idx);
+	/* kfd_process_free_notifier() drops this reference. */
+	struct kfd_process *p = kfd_lookup_process_by_mm(mm);
 
 	return p ? &p->mmu_notifier : ERR_PTR(-ESRCH);
 }
@@ -1519,7 +1521,7 @@ void kfd_process_set_trap_debug_flag(struct qcm_process_device *qpd,
  * On return the kfd_process is fully operational and will be freed when the
  * mm is released
  */
-static struct kfd_process *create_process(const struct task_struct *thread)
+static struct kfd_process *create_process(const struct task_struct *thread, bool primary)
 {
 	struct kfd_process *process;
 	struct mmu_notifier *mn;
@@ -1535,6 +1537,7 @@ static struct kfd_process *create_process(const struct task_struct *thread)
 	process->lead_thread = thread->group_leader;
 	process->n_pdds = 0;
 	process->queues_paused = false;
+
 	INIT_DELAYED_WORK(&process->eviction_work, evict_process_worker);
 	INIT_DELAYED_WORK(&process->restore_work, restore_process_worker);
 	process->last_restore_timestamp = get_jiffies_64();
@@ -1584,12 +1587,16 @@ static struct kfd_process *create_process(const struct task_struct *thread)
 	 * After this point, mmu_notifier_put will trigger the cleanup by
 	 * dropping the last process reference in the free_notifier.
 	 */
-	mn = mmu_notifier_get(&kfd_process_mmu_notifier_ops, process->mm);
-	if (IS_ERR(mn)) {
-		err = PTR_ERR(mn);
-		goto err_register_notifier;
+	if (primary) {
+		process->context_id = KFD_CONTEXT_ID_PRIMARY;
+		mn = mmu_notifier_get(&kfd_process_mmu_notifier_ops, process->mm);
+		if (IS_ERR(mn)) {
+			err = PTR_ERR(mn);
+			goto err_register_notifier;
+		}
+		BUG_ON(mn != &process->mmu_notifier);
+		ida_init(&process->id_table);
 	}
-	BUG_ON(mn != &process->mmu_notifier);
 
 	kfd_unref_process(process);
 	get_task_struct(process->lead_thread);
-- 
2.53.0

