Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376111;
	b=wuRcqsXnwciPaW1qvw+WgzMul+r3WsVsX8yVYfAe/3GSZHdz055PX4+dWw5tb0230WKO
	 h9Vlz9lVelzIgypPXIjUngXSc/9/A6hGETdgwuHTg7FPjT3/QNaO7nZB5JVYNmzo1L3GX
	 J7+Ig6upeuaZ/z/n6MyzDWeJllReT1qRRsqIOhuN6tKTgXhV1tLzaUF6uFgkUiP4t8NtV
	 P7Fbdgj+OJ4O+Mu3KMTjFcdjpNzlSFnMIrml2CNjEMfK2EYHcWISbX8HI391+BFi0KjS4
	 /GtWVHH/sxI7iBsKs8qw+Rmhu5v+kt+0U/np0cAKO3aOGuwLB2mILI6Ak1+7CEa0H6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vgS+LLwLzaW781IxZ6Vf65w34P8D2tHwsIEdLrnb2tU=;
	b=Wym9YkUsSPk39rNHc1DggCcqGXZgyBgXia46o/b5uI5lAzgkzNiA3HKsEG6sdBIhX67m
	 tX36qkhx5UFnTQKZ94fgTvdDA9ZcuvCWpIxxDhFNn8v8f8sl6AroDRR2eANyxjOWLRPmL
	 8nNk7svlYGOqvSkzMMxPn7BxGRvxa1cBFvBCs628+6DXrsgcqVKvOMP/CFW02puhE1ziX
	 u5SKvtiQgapSJl/YL77D7D3ama3Q5GQQ1/H+AYGwDrXgZAgSJO9zE2LYcFh+dOqGu4por
	 CdQmpz9xcSbSqvu62rh18hQG2NoxGk4GvTHVAB0QT0VbBFPZ+RDskpwO6s1Mo6ElZsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vkq4RftR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C739606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vkq4RftR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6C41F00936;
	Tue, 15 Dec 2026 23:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376110;
	bh=vgS+LLwLzaW781IxZ6Vf65w34P8D2tHwsIEdLrnb2tU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vkq4RftRFSS7N/OthhoV6QsnlNeQX76lYwSiSfkoIcefHHZ2iz+rLgiYsYmSjjTYl
	 ZD31x4JF3sszB0zn+YeLfeqROkDPWvYWmBX7j1K0wqjqdy6jXcdBNTTZ+Ay09ln4em
	 LCupd2ko5tX648zuD83DmSGZzKa5IiGFQjt78xI+h6qf+SPF5llW1OMeAiAH2Z6ziF
	 hj6ZMf/Ex4MmviLpLx2Hkl97ZC4E0pmtKJKinF4OihRPuCRIsifbC+TKd3G5pL0r4Y
	 65o6mLn9Di9HYATzVgUWcH77qFF7SvD3xf0AcY3Y1cAWQcSF6YkEcc146GG8N91GRv
	 5H50WUvzm3Ecg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Hongyan Xu <getshell@seu.edu.cn>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 4/4] drm/amdkfd: fix use-after-free in create_process() error path
Date: Tue, 15 Dec 2026 18:08:26 -0500
Message-ID: <20261215230715.4005127-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215230715.4005127-1-sashal@kernel.org>
References: <2026121544-knelt-subdued-3d2b@gregkh>
 <20261215230715.4005127-1-sashal@kernel.org>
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
[ sashal: Skipped the ida_init() relocation because id_table is absent and left pqm_uninit() in the release worker. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 29 ++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index f5606522b8b62..bf65fd9f7088b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1544,6 +1544,11 @@ static struct kfd_process *create_process(const struct task_struct *thread, bool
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
 
@@ -1601,15 +1606,34 @@ static struct kfd_process *create_process(const struct task_struct *thread, bool
 	}
 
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
@@ -1619,6 +1643,7 @@ static struct kfd_process *create_process(const struct task_struct *thread, bool
 	kfd_event_free_process(process);
 err_event_init:
 	mutex_destroy(&process->mutex);
+	put_task_struct(process->lead_thread);
 	kfree(process);
 err_alloc_process:
 	return ERR_PTR(err);
-- 
2.53.0

