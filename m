Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377595;
	b=VjfE+PTJYNrG7ZuBt4J5mAMVW6IOscmtX5vnMnGufUj+eI9yWcnnC2Q3hVyybAuiYH3B
	 rYRN1aNQn9gYCI51oS565n7zGiWv9YJCDGwkWQscVmtUeviLLxhfDw9F0+EfaWeO/Eug0
	 a23x9zChDRHE3zgo1DxYxa0Srr7k0p/6jKbNHDTIM6ytZFEDAWiAl9sIjSD/Dt+aDw2Vp
	 qPyasorjZK51z4c+JCbXuAjEEk/iSMFe8q1RcYvybVyepiH63F4db/THHI3uKUB7+v3Zj
	 4l92t1gL8ubXM6qyQWHDmvbSvkR1voyd0lYRnamSW2JYe3JYobVK6mwVQNua3dZdf8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oM3mbGcqSRsgPXSrB4OI3oRuEiDgwr2DwIVn9wRRIoY=;
	b=xZvXTsntzv3EXxXhN3dOAmWfcAZFMq9wXaZly8IgLPto4g4ZEpxuXz4/ToYD3UybEwbB
	 SNZEDdW5y9vzIseaf0dEuRSwibNAOVDd64oosYMUjZHn+d/o/KllRJ3lJtXzNkjRGB6uM
	 9GBpwd3/W1pn/gHa43SMoUnkjNZ/0m8TeEL3PlWPDzcWgmTgeVOGlXtjFU5bOhogHYKca
	 d00U++7+XhpQ8sPcG4ZEtEfh9t6Ty1x3sGn4ToF43Rlv6WENamxHHN5BN1XOH02fK+Qj/
	 rcFXW4rqz4jMNgiUTKl+MR/zfp19hZATzUnEgvLwcOQHvWDu2/88oYWKaDsxi6igjTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht+cIjPC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C085C606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht+cIjPC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 063B21F00936;
	Tue, 15 Dec 2026 23:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377595;
	bh=oM3mbGcqSRsgPXSrB4OI3oRuEiDgwr2DwIVn9wRRIoY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ht+cIjPCypm0HV+YjZsKvXWx+7SXwHmeewPpz2S9jvBOP6HVRLaMAThVqQRi6BrDD
	 1DXWP+yXL4t3BTToA/2HiFlt6jMWuBZSTRACjLQTEafxbgUfAKQOhN70wmMfD991/b
	 Stg71BKIY2Sn8irUBielCLJ30ZsY69Su11WdZsUCrXESXIOltfPLriNzcvXhhjo4g7
	 RHylwT7dDiio842/MLsW0nNNumxLrwvm/daStwmMpBpDnBWxukMwmOVNzLxqv61i+3
	 cKaKMbj3lDEw2AUOs1GKL/bZzFQzJ5vmWuiBGTKDqSC+xt3kTeWODGVxHzN1EhMZcz
	 gBNe2ESK8nNXw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Hongyan Xu <getshell@seu.edu.cn>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] drm/amdkfd: fix use-after-free in create_process() error path
Date: Tue, 15 Dec 2026 18:33:13 -0500
Message-ID: <20261215233047.229535-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121545-cupid-resend-5870@gregkh>
References: <2026121545-cupid-resend-5870@gregkh>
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

From: Hongyan Xu <getshell@seu.edu.cn>

[ Upstream commit 389ce3e5088d5156921fba809f759dc778d834b4 ]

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
[ sashal: Adapted create_process() cleanup to the single notifier failure path, omitting the ida_init() move and pqm_uninit() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 29 ++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index b860598d86f22..caaf66d5fbb12 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1491,6 +1491,11 @@ static struct kfd_process *create_process(const struct task_struct *thread)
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
 	INIT_DELAYED_WORK(&process->eviction_work, evict_process_worker);
@@ -1550,15 +1555,34 @@ static struct kfd_process *create_process(const struct task_struct *thread)
 	BUG_ON(mn != &process->mmu_notifier);
 
 	kfd_unref_process(process);
-	get_task_struct(process->lead_thread);
 
 	INIT_WORK(&process->debug_event_workarea, debug_event_write_work_handler);
 
 	return process;
 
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
@@ -1570,6 +1594,7 @@ static struct kfd_process *create_process(const struct task_struct *thread)
 	kfd_event_free_process(process);
 err_event_init:
 	mutex_destroy(&process->mutex);
+	put_task_struct(process->lead_thread);
 	kfree(process);
 err_alloc_process:
 	return ERR_PTR(err);
-- 
2.53.0

