Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375068;
	b=ESjIVKheQ1MPzv9vuVlj14cUu5yTY2o/fPn8esqhlN1n/u2iVCQYoIuhzoeb0UPPjTxb
	 4tg4ikUQtZa/Gux9lZnFqTxBe8f1x5Qoa3tO7OywuOQoUGEC2aoWHC0c/YoNeDjSAtFsK
	 QDNH68fVkg6dRsHXvir7F9RWLNToC6mQKuF8FpgCK82FQ4Fo3nIukzm7R62G9k6cgnkz2
	 BRxDU4zzNFrvj5kNhuYHGhqJYwDSDr42r5zByBjp8gS6eVG+MC3UAi8xXEG8BSi2K0Zia
	 sqeVoQ59dPxq/6QFIJuCueDJL92NVU7uPczHDvbPFDrx0AP/ZFDSAxgraCLkculD17g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fk4FUZ1JoeX4DZg4hobqpLGj+SqIyYrKgOCdtcg2B/Q=;
	b=JhBt5J4cgl1nSi/7i7NGcZgaHKOLZ6GlDYGNBGZEPPpEiBNudC4tmXnkfI78fXkyhu31
	 DW41rMNlJjOuFrtZAEJcim9694G+lazd97wY+Tji0aGgpQFxIuVQI6jS+VfYN0PXC+XEF
	 O3Dv31mr2EdBhRRldCyklkZGbPidIPcLY97dONM9O+Kmfn3Eygh+hhwJFk7k25Aq+0Hbt
	 ZEGLl/y5nxMsmqHFbiJNNsy7tDJ4A4KJhtr0YJnSn7w6YOEp461kYcFqBOe+eMFPOUBri
	 5/XonI0lMz8ZBz+Be3yVQke672M9TsiXvi1G0BFlz+rov7OiwAOEbu7ax/LPBcLdZrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuJxrlar;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44158606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuJxrlar
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CCD61F01564;
	Tue, 15 Dec 2026 22:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375067;
	bh=Fk4FUZ1JoeX4DZg4hobqpLGj+SqIyYrKgOCdtcg2B/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nuJxrlar4w9CXeLh/iTRBW8hVDn0kCGuM9JPsnWo65wS55OmPijtb1qaeV2Ni78/E
	 xy343d8nqW6VEC4D494zqdgP/Kw3Ansx+S11n9gGoZQMuUikEsYAomOFv6VSmig1R/
	 McnDjv/Q+F+yv9CzJ8b1yYh3JRTF65ZQyXuyBipk4rG6+HLrz26AGp0htjrLHkpOMq
	 oiN584r2uCBNVsOJpP+oU1C802UaKFn3uA0FfGs/Huh+BQt7RLEOSCwnW7LlMbjG58
	 jVdDE7u5f7bJvMBhw0lAleCl8m7FSL+ZWFXbIVM7i7xWIyZN+o4n+6dh8mTsWwqcPR
	 fwKOz0xGzAScA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Xiaolei Wang <wangxiaolei01@kaihong.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] drm/v3d: Fix double free of query arrays on parse failure
Date: Tue, 15 Dec 2026 17:51:06 -0500
Message-ID: <20261215225038.3728658-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121553-educator-crescent-f109@gregkh>
References: <2026121553-educator-crescent-f109@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Xiaolei Wang <wangxiaolei01@kaihong.com>

[ Upstream commit 1c986bc5918cbbb438eb57211c9d0b3de2878cd0 ]

On a parse error the timestamp and performance parsers free the query
array, and the job release path then frees it again: query_info->count
had not been set yet, so no syncobj was put twice, but the stale array
was handed to kvfree() a second time.

Make the job the only owner: the parsers just fill the array and record
how far they got. count is set before the parse loop, the arrays are
zero allocated, and the free helpers stop at the first entry that was
never set up, which keeps put-count equal to find-count. That also
removes the inline kvfree() of kperfmon_ids and the count arguments of
the free helpers.

Tested on Raspberry Pi 5 (v3d).

Cc: stable@vger.kernel.org # v6.8+
Fixes: 9ba0ff3e083f ("drm/v3d: Create a CPU job extension for the timestamp query job")
Fixes: bae7cb5d6800 ("drm/v3d: Create a CPU job extension for the reset performance query job")
Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
Link: https://patch.msgid.link/20261124113723.3055530-1-wangxiaolei01@kaihong.com
Reviewed-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Maíra Canal <mcanal@igalia.com>
[ sashal: Redirected CPU job extension parse failures to v3d_cpu_job_free() because parsing precedes scheduler job initialization. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/v3d/v3d_drv.h    |   6 +-
 drivers/gpu/drm/v3d/v3d_sched.c  |  40 ++++---
 drivers/gpu/drm/v3d/v3d_submit.c | 172 +++++++++++--------------------
 3 files changed, 86 insertions(+), 132 deletions(-)

diff --git a/drivers/gpu/drm/v3d/v3d_drv.h b/drivers/gpu/drm/v3d/v3d_drv.h
index 9063d39557383..68b7ceb8fee3d 100644
--- a/drivers/gpu/drm/v3d/v3d_drv.h
+++ b/drivers/gpu/drm/v3d/v3d_drv.h
@@ -612,10 +612,8 @@ void v3d_mmu_insert_ptes(struct v3d_bo *bo);
 void v3d_mmu_remove_ptes(struct v3d_bo *bo);
 
 /* v3d_sched.c */
-void v3d_timestamp_query_info_free(struct v3d_timestamp_query_info *query_info,
-				   unsigned int count);
-void v3d_performance_query_info_free(struct v3d_performance_query_info *query_info,
-				     unsigned int count);
+void v3d_timestamp_query_info_free(struct v3d_timestamp_query_info *query_info);
+void v3d_performance_query_info_free(struct v3d_performance_query_info *query_info);
 void v3d_job_update_stats(struct v3d_job *job, enum v3d_queue q);
 int v3d_sched_init(struct v3d_dev *v3d);
 void v3d_sched_fini(struct v3d_dev *v3d);
diff --git a/drivers/gpu/drm/v3d/v3d_sched.c b/drivers/gpu/drm/v3d/v3d_sched.c
index 5cdfc107a012d..b7e9ea9b86128 100644
--- a/drivers/gpu/drm/v3d/v3d_sched.c
+++ b/drivers/gpu/drm/v3d/v3d_sched.c
@@ -74,33 +74,41 @@ v3d_sched_job_free(struct drm_sched_job *sched_job)
 }
 
 void
-v3d_timestamp_query_info_free(struct v3d_timestamp_query_info *query_info,
-			      unsigned int count)
+v3d_timestamp_query_info_free(struct v3d_timestamp_query_info *query_info)
 {
-	if (query_info->queries) {
-		unsigned int i;
+	unsigned int i;
 
-		for (i = 0; i < count; i++)
-			drm_syncobj_put(query_info->queries[i].syncobj);
+	if (!query_info->queries)
+		return;
+
+	for (i = 0; i < query_info->count; i++) {
+		if (!query_info->queries[i].syncobj)
+			break;
 
-		kvfree(query_info->queries);
+		drm_syncobj_put(query_info->queries[i].syncobj);
 	}
+
+	kvfree(query_info->queries);
 }
 
 void
-v3d_performance_query_info_free(struct v3d_performance_query_info *query_info,
-				unsigned int count)
+v3d_performance_query_info_free(struct v3d_performance_query_info *query_info)
 {
-	if (query_info->queries) {
-		unsigned int i;
+	unsigned int i;
 
-		for (i = 0; i < count; i++) {
-			drm_syncobj_put(query_info->queries[i].syncobj);
-			kvfree(query_info->queries[i].kperfmon_ids);
-		}
+	if (!query_info->queries)
+		return;
+
+	for (i = 0; i < query_info->count; i++) {
+		kvfree(query_info->queries[i].kperfmon_ids);
 
-		kvfree(query_info->queries);
+		if (!query_info->queries[i].syncobj)
+			break;
+
+		drm_syncobj_put(query_info->queries[i].syncobj);
 	}
+
+	kvfree(query_info->queries);
 }
 
 static void
diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_submit.c
index 1274e6010bea2..fb1601fa03ac0 100644
--- a/drivers/gpu/drm/v3d/v3d_submit.c
+++ b/drivers/gpu/drm/v3d/v3d_submit.c
@@ -125,11 +125,9 @@ v3d_cpu_job_free(struct kref *ref)
 	struct v3d_cpu_job *job = container_of(ref, struct v3d_cpu_job,
 					       base.refcount);
 
-	v3d_timestamp_query_info_free(&job->timestamp_query,
-				      job->timestamp_query.count);
+	v3d_timestamp_query_info_free(&job->timestamp_query);
 
-	v3d_performance_query_info_free(&job->performance_query,
-					job->performance_query.count);
+	v3d_performance_query_info_free(&job->performance_query);
 
 	if (job->indirect_csd.indirect)
 		drm_gem_object_put(job->indirect_csd.indirect);
@@ -480,7 +478,6 @@ v3d_get_cpu_timestamp_query_params(struct drm_file *file_priv,
 	struct drm_v3d_timestamp_query timestamp;
 	struct v3d_timestamp_query_info *query_info = &job->timestamp_query;
 	unsigned int i;
-	int err;
 
 	if (!job) {
 		DRM_DEBUG("CPU job extension was attached to a GPU job.\n");
@@ -500,44 +497,34 @@ v3d_get_cpu_timestamp_query_params(struct drm_file *file_priv,
 
 	job->job_type = V3D_CPU_JOB_TYPE_TIMESTAMP_QUERY;
 
-	query_info->queries = kvmalloc_array(timestamp.count,
-					     sizeof(struct v3d_timestamp_query),
-					     GFP_KERNEL);
+	query_info->queries = kvzalloc_objs(struct v3d_timestamp_query,
+					    timestamp.count);
 	if (!query_info->queries)
 		return -ENOMEM;
 
+	query_info->count = timestamp.count;
+
 	offsets = u64_to_user_ptr(timestamp.offsets);
 	syncs = u64_to_user_ptr(timestamp.syncs);
 
-	for (i = 0; i < timestamp.count; i++) {
+	for (i = 0; i < query_info->count; i++) {
 		u32 offset, sync;
 
-		if (get_user(offset, offsets++)) {
-			err = -EFAULT;
-			goto error;
-		}
+		if (get_user(offset, offsets++))
+			return -EFAULT;
 
 		query_info->queries[i].offset = offset;
 
-		if (get_user(sync, syncs++)) {
-			err = -EFAULT;
-			goto error;
-		}
+		if (get_user(sync, syncs++))
+			return -EFAULT;
 
 		query_info->queries[i].syncobj = drm_syncobj_find(file_priv,
 								  sync);
-		if (!query_info->queries[i].syncobj) {
-			err = -ENOENT;
-			goto error;
-		}
+		if (!query_info->queries[i].syncobj)
+			return -ENOENT;
 	}
-	query_info->count = timestamp.count;
 
 	return 0;
-
-error:
-	v3d_timestamp_query_info_free(&job->timestamp_query, i);
-	return err;
 }
 
 static int
@@ -549,7 +536,6 @@ v3d_get_cpu_reset_timestamp_params(struct drm_file *file_priv,
 	struct drm_v3d_reset_timestamp_query reset;
 	struct v3d_timestamp_query_info *query_info = &job->timestamp_query;
 	unsigned int i;
-	int err;
 
 	if (!job) {
 		DRM_DEBUG("CPU job extension was attached to a GPU job.\n");
@@ -566,38 +552,30 @@ v3d_get_cpu_reset_timestamp_params(struct drm_file *file_priv,
 
 	job->job_type = V3D_CPU_JOB_TYPE_RESET_TIMESTAMP_QUERY;
 
-	query_info->queries = kvmalloc_array(reset.count,
-					     sizeof(struct v3d_timestamp_query),
-					     GFP_KERNEL);
+	query_info->queries = kvzalloc_objs(struct v3d_timestamp_query,
+					    reset.count);
 	if (!query_info->queries)
 		return -ENOMEM;
 
+	query_info->count = reset.count;
+
 	syncs = u64_to_user_ptr(reset.syncs);
 
-	for (i = 0; i < reset.count; i++) {
+	for (i = 0; i < query_info->count; i++) {
 		u32 sync;
 
 		query_info->queries[i].offset = reset.offset + 8 * i;
 
-		if (get_user(sync, syncs++)) {
-			err = -EFAULT;
-			goto error;
-		}
+		if (get_user(sync, syncs++))
+			return -EFAULT;
 
 		query_info->queries[i].syncobj = drm_syncobj_find(file_priv,
 								  sync);
-		if (!query_info->queries[i].syncobj) {
-			err = -ENOENT;
-			goto error;
-		}
+		if (!query_info->queries[i].syncobj)
+			return -ENOENT;
 	}
-	query_info->count = reset.count;
 
 	return 0;
-
-error:
-	v3d_timestamp_query_info_free(&job->timestamp_query, i);
-	return err;
 }
 
 /* Get data for the copy timestamp query results job submission. */
@@ -610,7 +588,6 @@ v3d_get_cpu_copy_query_results_params(struct drm_file *file_priv,
 	struct drm_v3d_copy_timestamp_query copy;
 	struct v3d_timestamp_query_info *query_info = &job->timestamp_query;
 	unsigned int i;
-	int err;
 
 	if (!job) {
 		DRM_DEBUG("CPU job extension was attached to a GPU job.\n");
@@ -630,38 +607,32 @@ v3d_get_cpu_copy_query_results_params(struct drm_file *file_priv,
 
 	job->job_type = V3D_CPU_JOB_TYPE_COPY_TIMESTAMP_QUERY;
 
-	query_info->queries = kvmalloc_array(copy.count,
-					     sizeof(struct v3d_timestamp_query),
-					     GFP_KERNEL);
+	query_info->queries = kvzalloc_objs(struct v3d_timestamp_query,
+					    copy.count);
 	if (!query_info->queries)
 		return -ENOMEM;
 
+	query_info->count = copy.count;
+
 	offsets = u64_to_user_ptr(copy.offsets);
 	syncs = u64_to_user_ptr(copy.syncs);
 
-	for (i = 0; i < copy.count; i++) {
+	for (i = 0; i < query_info->count; i++) {
 		u32 offset, sync;
 
-		if (get_user(offset, offsets++)) {
-			err = -EFAULT;
-			goto error;
-		}
+		if (get_user(offset, offsets++))
+			return -EFAULT;
 
 		query_info->queries[i].offset = offset;
 
-		if (get_user(sync, syncs++)) {
-			err = -EFAULT;
-			goto error;
-		}
+		if (get_user(sync, syncs++))
+			return -EFAULT;
 
 		query_info->queries[i].syncobj = drm_syncobj_find(file_priv,
 								  sync);
-		if (!query_info->queries[i].syncobj) {
-			err = -ENOENT;
-			goto error;
-		}
+		if (!query_info->queries[i].syncobj)
+			return -ENOENT;
 	}
-	query_info->count = copy.count;
 
 	job->copy.do_64bit = copy.do_64bit;
 	job->copy.do_partial = copy.do_partial;
@@ -670,73 +641,51 @@ v3d_get_cpu_copy_query_results_params(struct drm_file *file_priv,
 	job->copy.stride = copy.stride;
 
 	return 0;
-
-error:
-	v3d_timestamp_query_info_free(&job->timestamp_query, i);
-	return err;
 }
 
 static int
 v3d_copy_query_info(struct v3d_performance_query_info *query_info,
-		    unsigned int count,
 		    unsigned int nperfmons,
 		    u32 __user *syncs,
 		    u64 __user *kperfmon_ids,
 		    struct drm_file *file_priv)
 {
 	unsigned int i, j;
-	int err;
 
-	for (i = 0; i < count; i++) {
+	for (i = 0; i < query_info->count; i++) {
 		struct v3d_performance_query *query = &query_info->queries[i];
 		u32 __user *ids_pointer;
 		u32 sync, id;
 		u64 ids;
 
-		if (get_user(sync, syncs++)) {
-			err = -EFAULT;
-			goto error;
-		}
+		if (get_user(sync, syncs++))
+			return -EFAULT;
 
-		if (get_user(ids, kperfmon_ids++)) {
-			err = -EFAULT;
-			goto error;
-		}
+		if (get_user(ids, kperfmon_ids++))
+			return -EFAULT;
 
 		query->kperfmon_ids =
 			kvmalloc_array(nperfmons,
 				       sizeof(struct v3d_performance_query *),
 				       GFP_KERNEL);
-		if (!query->kperfmon_ids) {
-			err = -ENOMEM;
-			goto error;
-		}
+		if (!query->kperfmon_ids)
+			return -ENOMEM;
 
 		ids_pointer = u64_to_user_ptr(ids);
 
 		for (j = 0; j < nperfmons; j++) {
-			if (get_user(id, ids_pointer++)) {
-				kvfree(query->kperfmon_ids);
-				err = -EFAULT;
-				goto error;
-			}
+			if (get_user(id, ids_pointer++))
+				return -EFAULT;
 
 			query->kperfmon_ids[j] = id;
 		}
 
 		query->syncobj = drm_syncobj_find(file_priv, sync);
-		if (!query->syncobj) {
-			kvfree(query->kperfmon_ids);
-			err = -ENOENT;
-			goto error;
-		}
+		if (!query->syncobj)
+			return -ENOENT;
 	}
 
 	return 0;
-
-error:
-	v3d_performance_query_info_free(query_info, i);
-	return err;
 }
 
 static int
@@ -764,14 +713,13 @@ v3d_get_cpu_reset_performance_params(struct drm_file *file_priv,
 	job->job_type = V3D_CPU_JOB_TYPE_RESET_PERFORMANCE_QUERY;
 
 	query_info->queries =
-		kvmalloc_array(reset.count,
-			       sizeof(struct v3d_performance_query),
-			       GFP_KERNEL);
+		kvzalloc_objs(struct v3d_performance_query, reset.count);
 	if (!query_info->queries)
 		return -ENOMEM;
 
+	query_info->count = reset.count;
+
 	err = v3d_copy_query_info(query_info,
-				  reset.count,
 				  reset.nperfmons,
 				  u64_to_user_ptr(reset.syncs),
 				  u64_to_user_ptr(reset.kperfmon_ids),
@@ -779,7 +727,6 @@ v3d_get_cpu_reset_performance_params(struct drm_file *file_priv,
 	if (err)
 		return err;
 
-	query_info->count = reset.count;
 	query_info->nperfmons = reset.nperfmons;
 
 	return 0;
@@ -813,14 +760,13 @@ v3d_get_cpu_copy_performance_query_params(struct drm_file *file_priv,
 	job->job_type = V3D_CPU_JOB_TYPE_COPY_PERFORMANCE_QUERY;
 
 	query_info->queries =
-		kvmalloc_array(copy.count,
-			       sizeof(struct v3d_performance_query),
-			       GFP_KERNEL);
+		kvzalloc_objs(struct v3d_performance_query, copy.count);
 	if (!query_info->queries)
 		return -ENOMEM;
 
+	query_info->count = copy.count;
+
 	err = v3d_copy_query_info(query_info,
-				  copy.count,
 				  copy.nperfmons,
 				  u64_to_user_ptr(copy.syncs),
 				  u64_to_user_ptr(copy.kperfmon_ids),
@@ -828,7 +774,6 @@ v3d_get_cpu_copy_performance_query_params(struct drm_file *file_priv,
 	if (err)
 		return err;
 
-	query_info->count = copy.count;
 	query_info->nperfmons = copy.nperfmons;
 	query_info->ncounters = copy.ncounters;
 
@@ -1321,7 +1266,7 @@ v3d_submit_cpu_ioctl(struct drm_device *dev, void *data,
 		ret = v3d_get_extensions(file_priv, args->extensions, &se, cpu_job);
 		if (ret) {
 			DRM_DEBUG("Failed to get extensions.\n");
-			goto fail;
+			goto fail_free;
 		}
 	}
 
@@ -1329,23 +1274,21 @@ v3d_submit_cpu_ioctl(struct drm_device *dev, void *data,
 	if (!cpu_job->job_type) {
 		DRM_DEBUG("CPU job must have a CPU job user extension.\n");
 		ret = -EINVAL;
-		goto fail;
+		goto fail_free;
 	}
 
 	if (args->bo_handle_count != cpu_job_bo_handle_count[cpu_job->job_type]) {
 		DRM_DEBUG("This CPU job was not submitted with the proper number of BOs.\n");
 		ret = -EINVAL;
-		goto fail;
+		goto fail_free;
 	}
 
 	trace_v3d_submit_cpu_ioctl(&v3d->drm, cpu_job->job_type);
 
 	ret = v3d_job_init(v3d, file_priv, &cpu_job->base,
 			   v3d_cpu_job_free, 0, &se, V3D_CPU);
-	if (ret) {
-		v3d_job_deallocate((void *)&cpu_job);
-		goto fail;
-	}
+	if (ret)
+		goto fail_free;
 
 	clean_job = cpu_job->indirect_csd.clean_job;
 	csd_job = cpu_job->indirect_csd.job;
@@ -1423,6 +1366,11 @@ v3d_submit_cpu_ioctl(struct drm_device *dev, void *data,
 	v3d_job_cleanup((void *)cpu_job);
 	v3d_job_cleanup((void *)csd_job);
 	v3d_job_cleanup(clean_job);
+	goto fail_deps;
+
+fail_free:
+	v3d_cpu_job_free(&cpu_job->base.refcount);
+fail_deps:
 	v3d_put_multisync_post_deps(&se);
 
 	return ret;
-- 
2.53.0

