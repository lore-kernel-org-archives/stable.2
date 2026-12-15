Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376110;
	b=KxdzM4SiP0r4keaXbhXhn/Llr/3oL9reyq0UlTLgQpEpO4w0SKXfRBrD4E9hUvUg8DYR
	 COxnzDSLkaOlLDHpThGP+/povrBLIccJAMMO7NVe8K1bpoAMHd/AF8hm0kzD7Qsh/6qKq
	 VwPee4OqufF+ewHzrQ42PoQN083aFmqQ0tkYKYs6hmfkYKPX/eIHY+BsNkcT7JC5J9JHY
	 EWXA21890Ke7Q+Cj1BpngTClz67QFMTRMRMYyA9L8ICB45rMN1KELs5YChvZc1usk2mgg
	 32EHokEu3/hL+8KKA2lVKCN42LJoc5Uc3clirZhbLjGNQU/l6pz1UD2TOVoOI8AoSzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cXy5siomUTP5DrkcUFSAxFF6x0DYlRDVxOYlG5ZT9D0=;
	b=3dZeCHX28NSaRKVIcprkyYUtP1kFT7nDkJkrJRA6kJn3ODbghZq4aSuQ7z8ELi6vOgRx
	 5Tp5c/qsx436lUsmAWGt7trc2XN7Eew2ePFxeBiW0TGoHDr2fImTTMAVmZO9ty7DVh9rU
	 g1nvt58RBE5d1MWHsiyPiMQuh/ISk9r7XqwaZTpTJd2A3O2gR9slRyr6pWKeygce7uReB
	 j6eQBdie6vvp2QHX69tSoGSoVAoGuYQH98QHQH0E3PuJ5ox75HPHN8apQg4frRUT8HeE0
	 7oETxtt0iZCPF3KTPkwkZJfj3k6HV+x840MFuL4tk8kZs28r1kgccvvHOjxvYLfkSYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQgW07JF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2950606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQgW07JF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 421751F01567;
	Tue, 15 Dec 2026 23:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376109;
	bh=cXy5siomUTP5DrkcUFSAxFF6x0DYlRDVxOYlG5ZT9D0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZQgW07JFPsxVByeKbaT/kjZQryGDDx2SdZdO6WfxYShaCHUJiGyb77Eis+8roDCSJ
	 50U//emxMbV1QzkCa9eRdMvOAriqc/f4Vr2v5ZUz4uSxqHgDCtX6exWW4aL+Qtjyu+
	 rPErdmopmOCnCQVywRPGe6R1iRa5vwM30nu3PeUH0pkS4ZmoqmkQ/9HIDBO/1JwGUr
	 WAomXZfrSzR81Ax3oiTEc/u6Q6zeNcqkfsUg6wb2COO5CzG2CBT4eJPzqIXTa/avdd
	 KY38aM6TRWMe+hQjG3aKrnVpT6y7KQN2qCEmfz2ua3FsDpt7whiaVEdxJZMCQw4b3d
	 UZxClT8TbF4WQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhu Lingshan <lingshan.zhu@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/4] amdkfd: Introduce kfd_create_process_sysfs as a separate function
Date: Tue, 15 Dec 2026 18:08:25 -0500
Message-ID: <20261215230715.4005127-3-sashal@kernel.org>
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
index 6b78f1abd623e..3ab18a8fb231b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1070,6 +1070,7 @@ int kfd_process_create_wq(void);
 void kfd_process_destroy_wq(void);
 void kfd_cleanup_processes(void);
 struct kfd_process *kfd_create_process(struct task_struct *thread);
+int kfd_create_process_sysfs(struct kfd_process *process);
 struct kfd_process *kfd_get_process(const struct task_struct *task);
 struct kfd_process *kfd_lookup_process_by_pasid(u32 pasid,
 						 struct kfd_process_device **pdd);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index c76ddd5ce081d..f5606522b8b62 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -825,6 +825,44 @@ static void kfd_process_device_destroy_ib_mem(struct kfd_process_device *pdd)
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
@@ -874,31 +912,9 @@ struct kfd_process *kfd_create_process(struct task_struct *thread)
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
 
 		kfd_debugfs_add_process(process);
 
-- 
2.53.0

