Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378017;
	b=KUp58uiIV2exv8oBWdiSj6EwTPkod3A5sd3PZ9U5HQWoax9d0PJWmqVRcDLdnaERs3RK
	 J0/ihhSa1e6HeVWEKiyrDBh/Zrr/mmJ3gWcyEQOyeNBnFlfTfFyea36nqKlZvh/MFSsrN
	 l1WtcX4QGoWLkbDkKCqEl2/TpnAz5GOF+DR4btcT5cuuZRrvDcLzo99Y917wDTmv7x3NE
	 bnI8sGN1QODAToE1ylwZvHVSZNAgGW9lWiIAUsgonIIBDQmI0r86HxbTZOKb4VMmesE6z
	 nGjmCI+WQVs8MIKjN5G7M05VWSzYSxNFTx44ODFKbH8Aaoav1CdZ4UTU4USq+m8SKLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378017;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iGJgg3liXZOwHW/dQ3MKl0MvU7m8m+g4x1tQZprN6qs=;
	b=gggZLx4Opr2+ORS9fantcj6FEVOuG8xYLqK7w0ZspplmZzt71JCefeRZr8yVZ8tshHJM
	 RYvvVXXxAzbS0Sx/sjoON7WXT72YF9TY7flRzgg/ouj6QaOZgX5dNBkbBfrF+/g/yPKXL
	 Wfl+SBhuwNAZnAQ2aI/g/+O+jrcfGK+UZ090Ad710dz1xjEDtQVehyKrW4AakYa+D2Hp9
	 /S/qto3o5b2BBE1HztWVeZ2hBFWAgUlnfpCsMGHSqBgJKwr/4S+MEONB2C6cnGXm7PM0L
	 DoEWzT6LRt6DJytGJSmChFZi6iM7Qgh4HtrjSkqiF1LcqB6/oWcp5gcxt3NwbZpsbqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+KEqpyR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618CE606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+KEqpyR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A33B01F01565;
	Tue, 15 Dec 2026 23:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378017;
	bh=iGJgg3liXZOwHW/dQ3MKl0MvU7m8m+g4x1tQZprN6qs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K+KEqpyRuOtm4NF5Eo5x7PXtl7A7krq8nYU8BqU2JV8e194VuYMOR6DToYgy/SpQv
	 dBsxsRuJz2Pf21CWo2VpwBVi0lH+ukFebJgxXTYgNRNcLq8viMgemBC4Gvl6mzkDaG
	 3miDpcCBsjJ8xq7NiUDJdWqGv8iVEy+HXsrmv1Cu0dwKOL68/+v2ZwVXFf7TUJZv3S
	 I9YbVGh5EZpdcyEHCw53oK5x/ygupkBUMxFHBvELNl9sCN8MkEgImoRwQY06M+urfB
	 CA5anQOybRnQAD5k+MoTllu7mypZURZeTvn0EWWKcfwyMpV9UBBZ/XkjaRt5NOIGBD
	 lJdQt7qNHhV/Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Hongyan Xu <getshell@seu.edu.cn>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] drm/amdkfd: fix use-after-free in create_process() error path
Date: Tue, 15 Dec 2026 18:40:14 -0500
Message-ID: <20261215233853.301789-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121545-nugget-distance-bc72@gregkh>
References: <2026121545-nugget-distance-bc72@gregkh>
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
[ sashal: adapted create_process() cleanup to the single notifier error path without an explicit pqm_uninit() call ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 29 ++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index db0689c23e6ad..8659534a092b2 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1447,6 +1447,11 @@ static struct kfd_process *create_process(const struct task_struct *thread)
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
@@ -1501,13 +1506,32 @@ static struct kfd_process *create_process(const struct task_struct *thread)
 	BUG_ON(mn != &process->mmu_notifier);
 
 	kfd_unref_process(process);
-	get_task_struct(process->lead_thread);
 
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
@@ -1519,6 +1543,7 @@ static struct kfd_process *create_process(const struct task_struct *thread)
 	kfd_event_free_process(process);
 err_event_init:
 	mutex_destroy(&process->mutex);
+	put_task_struct(process->lead_thread);
 	kfree(process);
 err_alloc_process:
 	return ERR_PTR(err);
-- 
2.53.0

