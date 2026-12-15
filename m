Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376109;
	b=ePKf8InldBhNRo8M5+MXjsQFdJHQlT8jc8KK+RUGCYKh1/91ZzdNlXCeSxzE/ZnqDRjj
	 pTG9ubsYMX0oIYGMDhvI/ymqVjfpIJP3pRBH3qdftWyI8hrgyKUqrEepJxAqLKYYbRmYR
	 fXYkqDgxOZtF8nGaq34cJ5TNRzG8JE5y0ZBUaL9SvkvZ0NqvdRcQg4ezdLMDAyv2KjvXc
	 hye/cVZPvcw9REGE2PLRiH8Yj7vQuB48RgObNuysHCOfucysb3roHEVQIMgmpWbDs6GQ1
	 UDWOFF9QNh+8fGAoRI4Le+wa7vdB7CEs1uH0wLVDv9aLD6Q3Rj0aBoswJuufoe5DmYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376109;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bIbpKjrXIaRjMagmIgBucof23+WjF4/5FbgdC/JS6Bs=;
	b=b944KlcL+78IpfSFwlgJWBxwSnZsYmXtFwLq3wt1+socAOln2jIrGCVdzbk7l5rmErUA
	 Qad+IlHCguy+vkiBCQK2C5f2I27OHZjD/vOmqkiC0AQdGRgqDPcdPWKGJP1mLtZUsgRZ1
	 9IIrlqeWZ8bb2Drq12Uer9KkxaWAGz1NCi0f7sH5gFUkwArEi8MEdeiqYHh8l4jI0vXo6
	 Lfi9iYGTg5EPbhQ0fgTpeLiWX3QkbAmVBoNaXH09tiFAF27KauHdvPuXXtTvS48c0wq2f
	 DKcFxzU4SuhNLNXzKVviTqToAO8XMqV4Fd7q5qYuyxPpC8VpN3UcBKDrgDJ7Yzust+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bt9J6l3Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695EF606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bt9J6l3Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6068C1F01566;
	Tue, 15 Dec 2026 23:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376109;
	bh=bIbpKjrXIaRjMagmIgBucof23+WjF4/5FbgdC/JS6Bs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bt9J6l3QRleRKsvx3NlaQj9uygpDR3PRw5qDQmOUD6Rdh9c5nvTaft/IP/xfUN9Ff
	 qAmVOHRoSU4Ln6JijQwWDW9HDyqGbmUfX/+Me96L6xPCvOPJ8viKIOHDNh5FH0TMKv
	 xIOlsOeedLXYTIL9mG0lyoWlHHboPJDK3yvybKSj1FSVK+e7Hx9p3ZYWAgSa6Ynkaz
	 BBoozBPswMoj+QTkX7pYfBo6SQ6Rr8bh7AoPgoripurF4Xf4siwCK0TZ6qsPxFIIUA
	 vRmuLCcW8b5NSIaZrY/Dhh9VX/VFCFjizpP8FYauIqyUDaO2gGpqYZGuK+smQGcUOP
	 OqVlkwBcwJJ7Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhu Lingshan <lingshan.zhu@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/4] amdkfd: mark the first kfd_process as the primary one
Date: Tue, 15 Dec 2026 18:08:24 -0500
Message-ID: <20261215230715.4005127-2-sashal@kernel.org>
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

[ Upstream commit 3272cd887f2bc27825a6c053ca174dbb6eabc636 ]

The first kfd_process is created through open(),
this commit marks it as the primary kfd_process
by assigning a primary id for its context_id.

Only the primary process should register the mmu_notifier.

Signed-off-by: Zhu Lingshan <lingshan.zhu@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Stable-dep-of: 389ce3e5088d ("drm/amdkfd: fix use-after-free in create_process() error path")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  5 +++++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 20 ++++++++++++--------
 2 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 18f57d6625a90..6b78f1abd623e 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1031,9 +1031,14 @@ struct kfd_process {
 
 	/* if gpu page fault sent to KFD */
 	bool gpu_page_fault;
+
+	/*kfd context id */
+	u16 context_id;
 };
 
 #define KFD_PROCESS_TABLE_SIZE 8 /* bits: 256 entries */
+#define KFD_CONTEXT_ID_PRIMARY	0xFFFF
+
 extern DECLARE_HASHTABLE(kfd_processes_table, KFD_PROCESS_TABLE_SIZE);
 extern struct srcu_struct kfd_processes_srcu;
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index a52030ed2003e..c76ddd5ce081d 100644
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
@@ -867,7 +867,7 @@ struct kfd_process *kfd_create_process(struct task_struct *thread)
 	if (process) {
 		pr_debug("Process already found\n");
 	} else {
-		process = create_process(thread);
+		process = create_process(thread, true);
 		if (IS_ERR(process))
 			goto out;
 
@@ -1514,7 +1514,7 @@ void kfd_process_set_trap_debug_flag(struct qcm_process_device *qpd,
  * On return the kfd_process is fully operational and will be freed when the
  * mm is released
  */
-static struct kfd_process *create_process(const struct task_struct *thread)
+static struct kfd_process *create_process(const struct task_struct *thread, bool primary)
 {
 	struct kfd_process *process;
 	struct mmu_notifier *mn;
@@ -1530,6 +1530,7 @@ static struct kfd_process *create_process(const struct task_struct *thread)
 	process->lead_thread = thread->group_leader;
 	process->n_pdds = 0;
 	process->queues_paused = false;
+
 	INIT_DELAYED_WORK(&process->eviction_work, evict_process_worker);
 	INIT_DELAYED_WORK(&process->restore_work, restore_process_worker);
 	process->last_restore_timestamp = get_jiffies_64();
@@ -1573,12 +1574,15 @@ static struct kfd_process *create_process(const struct task_struct *thread)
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
 	}
-	BUG_ON(mn != &process->mmu_notifier);
 
 	kfd_unref_process(process);
 	get_task_struct(process->lead_thread);
-- 
2.53.0

