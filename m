Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211568;
	b=VxhXOpcVt4VKyCXsAOJBvrMjIW5LfP1uB3NjIcbQLYrt1GU363WsXHgV2seXHyfxm6Lb
	 bgBTYvO98IN8FAOOdoPhJzJ9D0+jAYA/EAx2MAn2wvSFo4csvoUiKp+zJKTG6MDhbIms1
	 ETqIawzTuTzQ6dL5sRlkKz6Jy1Q7VivlW8KN+PSbWyK/w+bsFFJhTitNtwVucVV6O0ccr
	 1oWsqcnKgPLt/1TQLCrW08sFuPlz4BfDHr+F/Yg8eptzeSNv2xZ4l14zLWAWSBq8uPcEA
	 1co9/+N9OZyVUL3ruteRv+gem4p2XNI0/XqyyXGAUDTWXvKfvhcTjKxyrlYuySo/dgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211568;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4Bp2X+iMx14w/hLgjr/c/rw5zngSuCJAO4RmassP5tQ=;
	b=pPKW1BYLUTReHA5S7K+JybLvyfFAmLqi2V2V+CKet72dNaoCEapE4+ST59P9fPzOCCBd
	 u96vKbxlYQxSOc+8cMf14baFVZdyYOTxzhgoOdsWILflUcPFwMDs/IUCiiwdfoR0lPibx
	 J49/IjTiMYTtQlkgm0W5d38xRUl1Evk/+UEsXcDGArpKY6GtCdYlRebEgU7/lpNl0wTC3
	 bamu0Ml06rmGtIu2ackvECtRMWbQtzfPIKt+slV5qji9nJsOPQhsZEB8S1S0TINhg3sSL
	 3YP0SFeSjRsQ4pt2PWLoJRpQzMLe3h95ivfe1Dd3hk+hK9eMOUjFhJzcs2C466Pb8nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gHesBccq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34A0606A32C
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gHesBccq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B40A1F00896;
	Wed,  2 Dec 2026 11:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796211567;
	bh=4Bp2X+iMx14w/hLgjr/c/rw5zngSuCJAO4RmassP5tQ=;
	h=Subject:To:Cc:From:Date;
	b=gHesBccq/RpvRrkvrqEEZri8Z67pybbww3q1pms25wwtdPCpb/JypApjosZCL9D1P
	 +8jFjBXEQaIhjT8IMlYRXydBd+7gHXBNLGYdiPOcyKcqLw7RQqQkKDfi9hkTPdr5x3
	 bEZVAQZfEC4/gdn4v8p4IQC4LJssnUrHAg1fEHyE=
Subject: FAILED: patch "[PATCH] drm/amdgpu: wait for tlb flush before freeing BO" failed to apply to 6.18-stable tree
To: benjamin.cheng@amd.com,alexander.deucher@amd.com,christian.koenig@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 12:39:24 +0100
Message-ID: <2026120224-unquote-vagabond-3714@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 11f1080ba1bd3df2b2539dab878b3e2a0a89681f
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120224-unquote-vagabond-3714@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 11f1080ba1bd3df2b2539dab878b3e2a0a89681f Mon Sep 17 00:00:00 2001
From: Benjamin Cheng <benjamin.cheng@amd.com>
Date: Tue, 13 Oct 2026 14:39:44 -0400
Subject: [PATCH] drm/amdgpu: wait for tlb flush before freeing BO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On gem object close, we previously only attached the fence of its own
clear_freed() call to the BO's resv. If an unmap of this BO happened
prior to the close call, clear_freed() would be invoked, leaving
vm->freed empty, and no meaningful fence to be attached to the resv.
Because of that the memory may be freed before the TLB flush is
complete, and give a running userq potential access to a stale
address translation.

Fix this by attaching the last_tlb_inv fence to the BO's resv.

Fixes: a1d201e16940 ("drm/amdgpu: enable GFX-V11 userqueue support")
Signed-off-by: Benjamin Cheng <benjamin.cheng@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ab88e18030a1f2c340f64172287af19d1a48d3cc)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
index b190b6c9adf2..f1b06ce28ef6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -340,7 +340,7 @@ static void amdgpu_gem_object_close(struct drm_gem_object *obj,
 
 	drm_exec_init(&exec, DRM_EXEC_IGNORE_DUPLICATES, 0);
 	drm_exec_until_all_locked(&exec) {
-		r = drm_exec_prepare_obj(&exec, &bo->tbo.base, 1);
+		r = drm_exec_prepare_obj(&exec, &bo->tbo.base, 2); /* clear_freed + last_tlb_inv */
 		drm_exec_retry_on_contention(&exec);
 		if (unlikely(r))
 			goto out_unlock;
@@ -371,11 +371,14 @@ static void amdgpu_gem_object_close(struct drm_gem_object *obj,
 		dev_err(adev->dev, "failed to clear page "
 			"tables on GEM object close (%ld)\n", r);
 	if (r || !fence)
-		goto out_unlock;
+		goto out_tlb;
 
 	amdgpu_bo_fence(bo, fence, true);
 	dma_fence_put(fence);
 
+out_tlb:
+	amdgpu_bo_fence(bo, vm->last_tlb_inv, true);
+
 out_unlock:
 	if (r && !drm_dev_is_unplugged(adev_to_drm(adev)))
 		dev_err(adev->dev, "leaking bo va (%ld)\n", r);

