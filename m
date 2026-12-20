Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776554;
	b=QPnqzI1BHEuFg/lsIYtrlkOlzqXp1MDsMHsZq0fkUGFqPT1wqeLpyeXxRLYWccodO5UM
	 3Swp4rujUCbmIC4zKJs5YWp0ouJ8mqIteF3j/Jz8Qt0O1y0ho0K2KB/GMxmQSh9Fl7jad
	 2Yip/yfMzYFRHzkaLkOevR0CfJshegTT1BVF4NFevK2jjk+IuN22SIegnctBYc4+jggQK
	 jN/SQUzk48rDhLQ0sEF+QaWvQqnrHSnneh3IeS0X7zgto+fJoTLX9HCNEDHhMoC7ly35T
	 rccOYYjEWhBmrG4xC9m1H5L4wmOLsx1rGwiWLgL5uo9As2YsN8UFvJXfEkFRyctFuvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776554;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=4kGuEsMSLgK+Bo60jG4AHcTFbTo6Jg9waWisERdjI8U=;
	b=Bml4bFJtIjhTQbHVidvetKYAp6eOX3cBNOpvKd/pgcDOq6s6d+8gALQIOnBCSxfu7dmz
	 53fzvELgre5FOb1rS08UAzJ4+XrWR49lU2wqG2O/rmnNzRReW1yyZCxhdd7/E+7ElZaTv
	 VRqJdlZMbDSuZOHpLF6qIDFVXjJD9yfPDkzhgY0bD0hwSrqSY20FgSwR6VyZSDUXMOjbM
	 GkECeKmBk7Rr0983/0I0d8SU8MZ7T2rswD3BkeTbyPfJ3+8TrHtGqRLal0LQF04g8RhIy
	 F1C7+DDJ0riamKEXM06zEALmemX2asNpraK3JWiZqC3QcClivOrAdtChObWi8yFDjqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=USX9b0GX;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A63606A33B;
	Sun, 20 Dec 2026 14:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A63606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=USX9b0GX
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7192a91a7;
	Sun, 20 Dec 2026 22:22:29 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Zhenyu Wang <zhenyuw.linux@gmail.com>,
	Zhi Wang <zhi.wang.linux@gmail.com>,
	Pei Zhang <pei.zhang@intel.com>,
	Colin Xu <colin.xu@intel.com>,
	intel-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] drm/i915/gvt: Hold gvt->sched_lock in intel_vgpu_queue_workload()
Date: Sun, 20 Dec 2026 23:22:29 +0900
Message-Id: <20261220142229.4193422-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa293d5274303a1kunm19214fa2b6913
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGhpIVk5KHkhOTEsfQhpIHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=USX9b0GXhfRLPcOYRxJBOedkG3qIyTpBYyuU0vVg2dxbru30YFJg9q6+2Gzp2KuB7qd8zF9i1NEoJB+lSdYOCst6LHusX1UQ0j0MZ2B8OQxbNPwBf3z1Rx0Utw1AXqPVH/pQ5R1hZNknvTSOcyhrCCX3RvQPc1Es4NOGwjJcFfs=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=4kGuEsMSLgK+Bo60jG4AHcTFbTo6Jg9waWisERdjI8U=;
	h=date:mime-version:subject:message-id:from;

All other operations on workload_q_head(vgpu, engine) (including
pick_next_workload(), complete_current_workload(), and
vgpu_has_pending_workload()) hold gvt->sched_lock. However,
intel_vgpu_queue_workload() inserts the workload with list_add_tail()
before intel_gvt_kick_schedule() acquires gvt->sched_lock, racing with
concurrent scheduler list traversal.

Acquire gvt->sched_lock in intel_vgpu_queue_workload() across both
list_add_tail() and intel_gvt_request_service(gvt,
INTEL_GVT_REQUEST_EVENT_SCHED), and remove the now-unused
intel_gvt_kick_schedule() wrapper so gvt->sched_lock is not dropped and
immediately re-acquired on every workload submission.

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime; no Intel GVT-g hardware was
available). An LLM assisted with this patch.

Compile-tested only (x86_64 allmodconfig W=1 build of
drivers/gpu/drm/i915/gvt/scheduler.o and sched_policy.o with GCC
15.2.0, zero warnings).

Fixes: 9a512e23f173 ("drm/i915/gvt: Use sched_lock to protect gvt scheduler logic.")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
Changes in v2:
- Call intel_gvt_request_service(gvt, INTEL_GVT_REQUEST_EVENT_SCHED)
  directly under the same gvt->sched_lock critical section and remove
  the now-unused intel_gvt_kick_schedule() helper to avoid dropping and
  immediately re-acquiring gvt->sched_lock.
- Link to v1: https://lore.kernel.org/all/20261220134243.4173531-1-runyu.xiao@seu.edu.cn/

 drivers/gpu/drm/i915/gvt/sched_policy.c | 7 -------
 drivers/gpu/drm/i915/gvt/sched_policy.h | 2 --
 drivers/gpu/drm/i915/gvt/scheduler.c    | 8 ++++++--
 3 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/i915/gvt/sched_policy.c b/drivers/gpu/drm/i915/gvt/sched_policy.c
index b353fedc0ba0d..63c0d86fde929 100644
--- a/drivers/gpu/drm/i915/gvt/sched_policy.c
+++ b/drivers/gpu/drm/i915/gvt/sched_policy.c
@@ -433,13 +433,6 @@ void intel_vgpu_start_schedule(struct intel_vgpu *vgpu)
 	mutex_unlock(&vgpu->gvt->sched_lock);
 }
 
-void intel_gvt_kick_schedule(struct intel_gvt *gvt)
-{
-	mutex_lock(&gvt->sched_lock);
-	intel_gvt_request_service(gvt, INTEL_GVT_REQUEST_EVENT_SCHED);
-	mutex_unlock(&gvt->sched_lock);
-}
-
 void intel_vgpu_stop_schedule(struct intel_vgpu *vgpu)
 {
 	struct intel_gvt_workload_scheduler *scheduler =
diff --git a/drivers/gpu/drm/i915/gvt/sched_policy.h b/drivers/gpu/drm/i915/gvt/sched_policy.h
index 3dacdad5f5292..8675320e23acb 100644
--- a/drivers/gpu/drm/i915/gvt/sched_policy.h
+++ b/drivers/gpu/drm/i915/gvt/sched_policy.h
@@ -60,6 +60,4 @@ void intel_vgpu_start_schedule(struct intel_vgpu *vgpu);
 
 void intel_vgpu_stop_schedule(struct intel_vgpu *vgpu);
 
-void intel_gvt_kick_schedule(struct intel_gvt *gvt);
-
 #endif
diff --git a/drivers/gpu/drm/i915/gvt/scheduler.c b/drivers/gpu/drm/i915/gvt/scheduler.c
index 15fdd514ca836..4f0496271cc92 100644
--- a/drivers/gpu/drm/i915/gvt/scheduler.c
+++ b/drivers/gpu/drm/i915/gvt/scheduler.c
@@ -1788,8 +1788,12 @@ intel_vgpu_create_workload(struct intel_vgpu *vgpu,
  */
 void intel_vgpu_queue_workload(struct intel_vgpu_workload *workload)
 {
+	struct intel_gvt *gvt = workload->vgpu->gvt;
+
+	mutex_lock(&gvt->sched_lock);
 	list_add_tail(&workload->list,
 		      workload_q_head(workload->vgpu, workload->engine));
-	intel_gvt_kick_schedule(workload->vgpu->gvt);
-	wake_up(&workload->vgpu->gvt->scheduler.waitq[workload->engine->id]);
+	intel_gvt_request_service(gvt, INTEL_GVT_REQUEST_EVENT_SCHED);
+	mutex_unlock(&gvt->sched_lock);
+	wake_up(&gvt->scheduler.waitq[workload->engine->id]);
 }
-- 
2.34.1

