Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377194;
	b=ekUnUNx4JVHS6cduVtTv0leCSibj04oE6jc+d5oZnUX39ZeF6XlhFr590ZKZXr2lqMrl
	 psiPG0Yzf53Mw6b9FDXbEm7SilUu/s9ODYLnuPbK+1opcbH0zPqPSoZKW9waGKf8yOXcw
	 2DJX0GR1IE9hMCDgGdR9EqFClNOXLYfqG2sVc6w0TSAen9GVK+ycR7dpQFNfPcyzFnyzf
	 /wHGRWii795lJ5DkjNSaSsI3j6KVExsIopjZiomFEMxbqVXwBzqFx8vOyIlk3qZqPf2Iy
	 1VbT2R3YFiS+1SP0FO2ZO5lGj5/npk+9V8R7erndiu3ys1fmDfgAM0HpsNZrPCnWaJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377194;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KLHBPNEkxF4TQymQEqlhSEhsbNwyVvszNM1LOsou7q4=;
	b=D+lkskSiYtBeeJvImNONS05/NnMkWkzvmynNKBoxZDrCep1Ld3KleYU1O0cKzc7IUsd+
	 DT7s2R9SDnvhCErADfCh1sDEhdIV8WbP+t1aM79/z5ch7ak4lppAcRzoG5McTeTbDYxa5
	 Mm9VHjLMMHSYAhNnicK9mX12EFQD8Pfw+hjE17URm2lZFLJ7G663nbDEF1XODkl2MOQN5
	 cvxBEV8eTTfj9x9MbxC2hepGvmurcoMGmQlka/nng0f8SdrKoEP3nGMrWq2bE+4VfQsKu
	 DCvSt+wTRaYm2tV7rkBS05boZTQwHGYcIdAyZ7RW66OnRlCZypWfZqvwBsylEB07Vrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/AHQN5T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9020606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/AHQN5T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 383CF1F0156B;
	Tue, 15 Dec 2026 23:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377193;
	bh=KLHBPNEkxF4TQymQEqlhSEhsbNwyVvszNM1LOsou7q4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F/AHQN5TKnaq8Z0J3XZgzZCbEgBKdRNo6Ffi8Dg0/3kYBWJJ5jksjxzkb0dZqIBL2
	 nF9TT/zguFL21jm0XEX/ZtofjjGUGSJwX/tZH8SgZh4We8rCA2pKToQ+hTzjzlW1Ia
	 E3B6+/ypFTh2HpJ+ktUOamea6WYs2qf2GTd6I4DWzP363UBiZO4oO2Z7jtcXnxpAS5
	 Lseampd6wMCa87aKxKw6ECGMgQYr+rMJkZaOG8nIaA+/M8IoE+dKpLmdcF1+nOE4E8
	 rMCuI64aTkjCHpXhfG6QxLw1tS4+8ppFlVhIjHiqGeOzGhtsPdYGH3JgtHgR5f0Cfy
	 ASAMEC/aLZ9OA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhu Lingshan <lingshan.zhu@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 3/4] amdkfd: Introduce kfd_create_process_sysfs as a separate function
Date: Tue, 15 Dec 2026 18:26:29 -0500
Message-ID: <20261215232614.1043-3-sashal@kernel.org>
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

[ Upstream commit 4cd255b9694647b784f085ae144b727b6ffdfbfc ]

KFD creates sysfs entries for a kfd_process in
function kfd_create_process when creating it.

This commit extracts the code creating sysfs
entries to a separate function because it
would be invoked in other code path like
creating secondary kfd contexts (kfd_process).

Signed-off-by: Zhu Lingshan <lingshan.zhu@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Stable-dep-of: 389ce3e5088d ("drm/amdkfd: fix use-after-free in create_process() error path")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  1 +
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 66 +++++++++++++++---------
 2 files changed, 42 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 20d6d4365a14f..37d2bd940bbdc 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1065,6 +1065,7 @@ int kfd_process_create_wq(void);
 void kfd_process_destroy_wq(void);
 void kfd_cleanup_processes(void);
 struct kfd_process *kfd_create_process(struct task_struct *thread);
+int kfd_create_process_sysfs(struct kfd_process *process);
 struct kfd_process *kfd_get_process(const struct task_struct *task);
 struct kfd_process *kfd_lookup_process_by_pasid(u32 pasid);
 struct kfd_process *kfd_lookup_process_by_mm(const struct mm_struct *mm);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 3f3c1b4d9c08c..0628c8115806f 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -828,6 +828,44 @@ static void kfd_process_device_destroy_ib_mem(struct kfd_process_device *pdd)
 	kfd_process_free_gpuvm(qpd->ib_mem, pdd, &qpd->ib_kaddr);
 }
 
+int kfd_create_process_sysfs(struct kfd_process *process)
+{
+	int ret;
+
+	if (process->kobj) {
+		pr_warn("kobject already exsists for the kfd_process\n");
+		return -EINVAL;
+	}
+
+	process->kobj = kfd_alloc_struct(process->kobj);
+	if (!process->kobj) {
+		pr_warn("Creating procfs kobject failed");
+		return -ENOMEM;
+	}
+	ret = kobject_init_and_add(process->kobj, &procfs_type,
+				   procfs.kobj, "%d",
+				   (int)process->lead_thread->pid);
+	if (ret) {
+		pr_warn("Creating procfs pid directory failed");
+		kobject_put(process->kobj);
+		return ret;
+	}
+
+	kfd_sysfs_create_file(process->kobj, &process->attr_pasid,
+			      "pasid");
+
+	process->kobj_queues = kobject_create_and_add("queues",
+						process->kobj);
+	if (!process->kobj_queues)
+		pr_warn("Creating KFD proc/queues folder failed");
+
+	kfd_procfs_add_sysfs_stats(process);
+	kfd_procfs_add_sysfs_files(process);
+	kfd_procfs_add_sysfs_counters(process);
+
+	return 0;
+}
+
 struct kfd_process *kfd_create_process(struct task_struct *thread)
 {
 	struct kfd_process *process;
@@ -875,31 +913,9 @@ struct kfd_process *kfd_create_process(struct task_struct *thread)
 		if (!procfs.kobj)
 			goto out;
 
-		process->kobj = kfd_alloc_struct(process->kobj);
-		if (!process->kobj) {
-			pr_warn("Creating procfs kobject failed");
-			goto out;
-		}
-		ret = kobject_init_and_add(process->kobj, &procfs_type,
-					   procfs.kobj, "%d",
-					   (int)process->lead_thread->pid);
-		if (ret) {
-			pr_warn("Creating procfs pid directory failed");
-			kobject_put(process->kobj);
-			goto out;
-		}
-
-		kfd_sysfs_create_file(process->kobj, &process->attr_pasid,
-				      "pasid");
-
-		process->kobj_queues = kobject_create_and_add("queues",
-							process->kobj);
-		if (!process->kobj_queues)
-			pr_warn("Creating KFD proc/queues folder failed");
-
-		kfd_procfs_add_sysfs_stats(process);
-		kfd_procfs_add_sysfs_files(process);
-		kfd_procfs_add_sysfs_counters(process);
+		ret = kfd_create_process_sysfs(process);
+		if (ret)
+			pr_warn("Failed to create sysfs entry for the kfd_process");
 
 		init_waitqueue_head(&process->wait_irq_drain);
 	}
-- 
2.53.0

