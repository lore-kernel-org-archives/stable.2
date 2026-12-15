Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347106;
	b=jqE9SywYd8BHy41NgZtZ0Hq2GscJ68105C2unU3UDZXphQ6CTBehCoyFFPe1iklg4M3x
	 flof/7irg8+41a2sFHL6NR9b0kQQ7pj3/ozKb5PWXhMo2Md6Ze+rABdaA2rsZFUgi6J9y
	 X0FE/wn0M5+RrM+1mY+7AvuHn+so2lWti//456GJ/2VqpBxc4tqv1vk/Y6el/USmNGzR1
	 5Q9FndThWXSD1pGZXsx7fZAOacgxmTdguMpzzYpwmZ5CV+mJ+uNyBSOfDB37O/0tNjevS
	 Ff+nb/OyOv+MyKQjuT26JM6DvAikPmaQchim70Ta7zZqogbu+F7t66qQYJuB93Ighhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347106;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QCCLaXBpw1YajOtMkmuMXqRDylweLVkIKGXl/1cQjP8=;
	b=T83a6egXV1gtLcuWAO6gP14S8iL1LnFZHkhMCdhcHFEEmKUspzOMNasTm9PFk5Zls5HI
	 9587Ls1Oq/YLWIxD2ra5g0ens3s75qayI4Y32jwCqnVm5Ys3S+kgptVH8SXZd2Vtb6Qs3
	 pWDh642K/bm7fKZeSlyxY2kzn70EzcrRh0qgFIozH0fPfTBmWd8+NbfJILHci7Yoauh5B
	 GSKczlG+K7vBEbquzxsLfWLTFSSH1RhnhCw/dbhb1cgUGeSyz7hxFM159qoYNmt/Mu8Dz
	 vFNylTHp+Y93xg2W2Rzu+S/NuCJJIzgXo7W9lioK+lAV2n3qaY10lEqFEPUkQ/7/y7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kgr9VW+s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEE8606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kgr9VW+s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 510E11F01565;
	Tue, 15 Dec 2026 15:05:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797347105;
	bh=QCCLaXBpw1YajOtMkmuMXqRDylweLVkIKGXl/1cQjP8=;
	h=Subject:To:Cc:From:Date;
	b=Kgr9VW+sFPurvLjUmWfFxVzUMXbLe0ZXOSt+3OhgCaQ6Wz7s6qEmrOtrw1x43Htv3
	 GNOUHTZlLIjT2YSUdeB+6F2RUaAehX3/cifzz9TEdUJLWOCFKO6t9b+HXCi6r2StkK
	 qMLzfmvbWNm0KiJd8oOxq5faUZOo48X1EBhKKj20=
Subject: FAILED: patch "[PATCH] drm/xe: Reject vm_ops->access on BO mappings of an unplugged" failed to apply to 6.18-stable tree
To: umesh.nerlige.ramappa@intel.com,matthew.brost@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:59:31 +0100
Message-ID: <2026121531-frenzy-stardust-b5ae@gregkh>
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
git cherry-pick -x 62279a76302ad4a16b277037b09be12eb6a1f867
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121531-frenzy-stardust-b5ae@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 62279a76302ad4a16b277037b09be12eb6a1f867 Mon Sep 17 00:00:00 2001
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Date: Tue, 24 Nov 2026 12:11:54 -0800
Subject: [PATCH] drm/xe: Reject vm_ops->access on BO mappings of an unplugged
 device

A userspace mapping of a BO can outlive the device, e.g. across unbind
or a PCI slot reset. After drm_dev_unplug() the fault handler only
installs a dummy page, but ptrace, /proc/<pid>/mem and
process_vm_readv() can't use get_user_pages() on these VM_PFNMAP vmas
and fall back to vm_ops->access(), i.e. xe_bo_vm_access().

xe_bo_vm_access() doesn't check whether the device is still there. For
a BO in VRAM, xe_ttm_access_memory() then either goes through the VRAM
iomap, which is unmapped on remove, or submits a migrate job after the
GT has been torn down. This applies to GEM mmaps and to the OA buffer
mmap of an OA stream that outlives the device.

Enter a drm_dev_enter() section in xe_bo_vm_access() and fail with
-ENODEV once the device is unplugged, like xe_bo_cpu_fault() does.

Fixes: f85dc3c5abdd ("drm/xe: Add xe_bo_vm_access")
Cc: stable@vger.kernel.org
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261124201150.405479-12-umesh.nerlige.ramappa@intel.com
(cherry picked from commit d9723dafc5897ccfbc8a91aafded34c06d151792)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 12e523c61c1f..36ea86709290 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2301,9 +2301,20 @@ static int xe_bo_vm_access(struct vm_area_struct *vma, unsigned long addr,
 	struct ttm_buffer_object *ttm_bo = vma->vm_private_data;
 	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
 	struct xe_device *xe = xe_bo_device(bo);
+	int idx, ret;
 
-	guard(xe_pm_runtime)(xe);
-	return ttm_bo_vm_access(vma, addr, buf, len, write);
+	/*
+	 * A mapping can outlive the device. Once it's unplugged, VRAM is unmapped and the
+	 * migrate engines are gone, so refuse access, like the fault handler does.
+	 */
+	if (!drm_dev_enter(&xe->drm, &idx))
+		return -ENODEV;
+
+	scoped_guard(xe_pm_runtime, xe)
+		ret = ttm_bo_vm_access(vma, addr, buf, len, write);
+
+	drm_dev_exit(idx);
+	return ret;
 }
 
 /**

