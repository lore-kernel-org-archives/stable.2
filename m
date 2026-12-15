Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346053;
	b=mBcBCFGnUBjKgW2MkL+RV3U6YqYMT0PD7I1Z5mIMkbokV8YLGIRSNkobpb18ipizCEfV
	 01ecfA+IuT/1b7MYyeb0mgOKPJ2ukUqi2txhCGZwFwLJITVoiHJi9ta7Wh34HBFwYEY0l
	 qbefSxTSSajzOhXOGB6JdZ2fGjC9IwluTh2Dq9ez9vmSSrKtx0MOJx7Pcc4dgTJYqLUo2
	 F6Ut1qwoMOfzLrYrKt1rjUc3DxDeKu+PlIULjG21UD5A/efUU0JqRMTpFMWvcc72mkyG+
	 ODNCLAu17yF8cBDO5lJurJTllztnB54VVnjjCFNSWxF/o0jPVgg+dkgRlihEHb06yrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346053;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NNI62wr2Ipa0/xejD29Go99wxx0Dj1cA0Q6uYkDh2Bk=;
	b=N2hg2SxfZl3+nGzH4vye/Vtw0YC3/cxt7iXLo2+VHaeqrbLYJasI0+14EHI0XlFOIz6l
	 4fprKV55v0dq6tBDM+gmbMhXOx+ojEqDk7VekGDUdY5j9dm4guLtqhyhCt6Rj2G4isRun
	 82l/PGj9P6af+AwNQCSk01lPrVfBpmE9gIaOsVYI3aWVTkvjN8z7AqTPmOzJFQs4ToEVq
	 K+9gntUgA+PhnSrq9Jd2oTUr1fL2WEv4NApUceygTWMNZ3Hh1DkiklaaeSDrn/onHljwu
	 86DGA90YfDfZitZ3uX8BjzvSn4KOp0xEXjctmDculScSudQyth/bsFmHkMwnmJgg3bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JsmpVOuM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A1D606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JsmpVOuM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 813391F00936;
	Tue, 15 Dec 2026 14:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797346053;
	bh=NNI62wr2Ipa0/xejD29Go99wxx0Dj1cA0Q6uYkDh2Bk=;
	h=Subject:To:Cc:From:Date;
	b=JsmpVOuM74mt/Fw2YH7jD1MmYgcEyOMZqBh4vMMDONZs6Rf2LRjIYW1fWbsJ6U7Yi
	 VB/nP4AJ9xb45Vvg7dG+1v/wfo1AmJz+zysj5lBL2rm4tueWzQd3GrzzLa0ut40o1b
	 YjtNL0CegQJz/cghwhyOqCOqrxNU4+2Fuuu+5110=
Subject: FAILED: patch "[PATCH] drm/amdgpu: preserve userqueue WPTR BO relative offset" failed to apply to 6.18-stable tree
To: kevin.wang@amd.com,alexander.deucher@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:43:33 +0100
Message-ID: <2026121533-puma-baggie-105f@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x e78ada799a1bb8b459054c0337e874cfcae80318
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121533-puma-baggie-105f@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e78ada799a1bb8b459054c0337e874cfcae80318 Mon Sep 17 00:00:00 2001
From: Kevin Wang <kevin.wang@amd.com>
Date: Wed, 2 Dec 2026 16:41:30 +0800
Subject: [PATCH] drm/amdgpu: preserve userqueue WPTR BO relative offset

The WPTR producer word may live at a non-zero offset inside its backing BO,
e.g. when the user shares the BO with RPTR or the queue buffers.
MES polled the start of the BO instead of the actual producer word,
so pending work incorrectly appeared idle.

Track the offset of the producer word in the queue and apply it
when computing the WPTR GPU address at mapping and restore time.

Fixes: 5fb2f7fc21a3 ("drm/amdgpu: map wptr BO into GART")
Signed-off-by: Kevin Wang <kevin.wang@amd.com>
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 1e3f8ba397302173d1642805b2da535fe0717856)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
index 9fc8e9e97595..ad9ecc76f8d6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1223,7 +1223,7 @@ amdgpu_userq_vm_validate_and_restore_queue(struct amdgpu_userq_mgr *uq_mgr)
 			goto unlock_all;
 		}
 
-		queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(bo);
+		queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(bo) + queue->wptr_offset;
 	}
 
 	ret = amdgpu_evf_mgr_rearm(&fpriv->evf_mgr, &exec);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
index 488dc21d7c81..e3c14e784f24 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -62,6 +62,8 @@ struct amdgpu_usermode_queue {
 	struct amdgpu_userq_obj	db_obj;
 	struct amdgpu_userq_obj fw_obj;
 	struct amdgpu_userq_obj wptr_obj;
+	/* Byte offset of the producer word in the retained WPTR BO. */
+	u64 wptr_offset;
 
 	/**
 	 * @fence_drv_lock: Protecting @fence_drv_xa.
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
index 1b76c10d1ac2..9e4bd88044f9 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
@@ -72,6 +72,8 @@ mes_userq_create_wptr_mapping(struct amdgpu_device *adev,
 		ret = -EINVAL;
 		goto fail_map;
 	}
+	queue->wptr_offset = wptr - (wptr_mapping->start << AMDGPU_GPU_PAGE_SHIFT);
+	queue->wptr_offset += wptr_mapping->offset;
 	/* Keep WPTR BO under eviction-fence control instead of pinning. */
 	ret = amdgpu_evf_mgr_attach_fence(&uq_mgr_to_fpriv(uq_mgr)->evf_mgr, wptr_obj->obj);
 	if (ret) {
@@ -85,7 +87,7 @@ mes_userq_create_wptr_mapping(struct amdgpu_device *adev,
 		goto fail_map;
 	}
 
-	queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(wptr_obj->obj);
+	queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(wptr_obj->obj) + queue->wptr_offset;
 
 	drm_exec_fini(&exec);
 	return 0;

