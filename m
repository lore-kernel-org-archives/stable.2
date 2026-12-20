Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774168;
	b=xNN/YvqIkFRfboZQ5dqtEZI1PQKre657kvz/nvWApw4PmNPbrB7rRIg5DrAlITlNlIB3
	 wk6exrvb0cH+RYeiyw5fPEYa1Y783UU/fDs47Ci7enrS7SDja7yH9ZIfb2s/V53twZ3O7
	 rB7b+oIga8URHsoXlx2B/0uvlMMDVWF3JNt13lcRolTve7lkJXUc1Ny0To2VrUNo92VJI
	 YoDY5osDeMXuFIQqA2zyHGCEDodMqOc2hBIE3yVBbNeY/g7v7RPkCY2ccSzBafMSFhzIN
	 Gt8ngN0ZuWUo6c5M/xuypmYUU/JHa9jIcJcI4a4tl9EwVPhgrZlvAxVj31Z4H/yVWtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774168;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=41w6e23pHv3gAVb89CZ8jxxH6O/I0jo/yaZmIVopyp0=;
	b=qp3/dbnPPLDwNlhsvGmmNIYMBUVLN7y3PnU45wYkUYqh65HabANDR7kMXFhhTNKt3wCB
	 muJvoWBA52Wokr6835Lgmb8vW0xxnFCh2fJrT0C+83bObnwHeGeZ0BD9a7rKqf9JLBOqi
	 0L5HZmbQEMUMYOSufnoWex5oeaFK1iAuXfF9Pqrszm9jgnhZyl56TSTKpqeWTxvOFZpNT
	 5betaGB326SNii4V+7d4hGy6Ujk8ctK9e6hZXgP8RJnRB3em3Fo95a198J9/iOaVTcBQf
	 PC2svzG6/S9JWhH1A8AlE/xVelokf1F3UV5wmtTkBKxZeMRziITNr15/JGPggXx4IIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=VTKRmgdE;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B381606A339;
	Sun, 20 Dec 2026 13:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B381606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=VTKRmgdE
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71925e312;
	Sun, 20 Dec 2026 21:42:43 +0800 (GMT+08:00)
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
Subject: [PATCH] drm/i915/gvt: Hold gvt->sched_lock in intel_vgpu_queue_workload()
Date: Sun, 20 Dec 2026 22:42:43 +0900
Message-Id: <20261220134243.4173531-1-runyu.xiao@seu.edu.cn>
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
X-HM-Tid: 0aa293b0beaf03a1kunm57c5baa4b4dad
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSUtPVk1OSBoeTRpDHh1OS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=VTKRmgdE7cyoY/mEOKBhdcxKIW7DmCgef5SAKHRUDMmGMceFNohc6cB0Lrh+DsOftcPR5ix//iRM/Bp0eLPB09vR/9DNLZpeK6ETu8+vbNoNi2K/esVKI1fK2HP6w7vyaNSb7/VFHSgzQOY2sAizRpeHFruuBNgdq9zWuH2Mq44=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=41w6e23pHv3gAVb89CZ8jxxH6O/I0jo/yaZmIVopyp0=;
	h=date:mime-version:subject:message-id:from;

pick_next_workload() and the scheduler policy inspect
workload_q_head(vgpu, engine) under gvt->sched_lock (without
vgpu->vgpu_lock), and complete_current_workload() removes workloads from
the queue under both vgpu->vgpu_lock and gvt->sched_lock. However,
intel_vgpu_queue_workload() appends to workload_q_head() without holding
gvt->sched_lock, racing against concurrent scheduler list traversals.

Acquire gvt->sched_lock around list_add_tail() in
intel_vgpu_queue_workload(). This follows the existing vgpu->vgpu_lock
-> gvt->sched_lock ordering used in complete_current_workload().

This issue was found by a static analysis tool and validated by manual
code inspection (not reproduced at runtime; no Intel GVT-g hardware was
available). An LLM assisted with this patch.

Compile-tested only (x86_64 allyesconfig/allmodconfig W=1 build of
drivers/gpu/drm/i915/gvt/scheduler.o with GCC 15.2.0, zero warnings).

Fixes: 9a512e23f173 ("drm/i915/gvt: Use sched_lock to protect gvt scheduler logic.")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/gpu/drm/i915/gvt/scheduler.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/gvt/scheduler.c b/drivers/gpu/drm/i915/gvt/scheduler.c
index 15fdd514ca836..7c3c1816160e0 100644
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
+	mutex_unlock(&gvt->sched_lock);
+	intel_gvt_kick_schedule(gvt);
+	wake_up(&gvt->scheduler.waitq[workload->engine->id]);
 }
-- 
2.34.1

