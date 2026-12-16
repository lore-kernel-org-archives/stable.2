Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380527;
	b=mbQtGr6hUNu1VN31/0YvQkp9AzWqSjByKvuuhxvAd9fBVAyh9bJy0KUDDe5z/p2uPdqp
	 1NDGMdIbmzBmhe8NWvlslvBBAtcgTzA/xN/Yz87iq4J+sndDP7jhSQbERYyta7lSNMWVd
	 GzBQXwVUQAlJzmAwNy2giMkbc8K+Nul1M4v9yKsB3V7//AEUBgpSEObneQEe1/DivbB9A
	 pd40Igj1p5z9zPpq71Pj37ngcGpFkjLuQ/MwdBQHB3Aw3flNXRyAzi2WKd/PSiQdQnvj+
	 nn5UQy4GjiDg4zqZyCw4tdhdO780Eseqa+8cXuy+E0O/zpWurtFzxOt9Pvmqn/edszQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380527;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5Vb+Zm66iqejWtla0CUYUuueRC827hRhPOH9aTOXVT8=;
	b=SnCGKmB2YQ4bhl3NZW0dOWc+LyIeQTAib1amUJH0yxuq/rZB09AY17pfb1IObCup/iDf
	 5+0ikZ8aYzxRot4SVapNjkfI4l3djrY5IPeWvJaedIbM2Kalhf7/+rcktvf253XUYgsFI
	 suBDQkCXQqh/ZabGOCiRW6CDFwiZMZFn4dvCTNOqEs/IolT64hpoCvsJZr85Qd5iHrb+Z
	 gVKEIferdcfuqBs5+jQwq47YFeiQJ0Jeb7h5jo+dTYB1TeBKwzOE5susriWNxEwQpYEq1
	 0K89eVGLk6MRJlN4arN2ChtE8+KtUZyjlj/n57e1hLKqGdKiPy2tQF+j0e3mxQ5XRiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esYSrpnA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A457606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esYSrpnA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26A11F01562;
	Wed, 16 Dec 2026 00:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380527;
	bh=5Vb+Zm66iqejWtla0CUYUuueRC827hRhPOH9aTOXVT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=esYSrpnAUls4aiLAOkF3kvQHLD2KGo5v0jqVA+vSwJNoZT9JrJCEKkCxkqMPfRewz
	 NXLtz5dbkjWj1nVkQV/CZ/+bKGRdXRu0YKKIEOB9NrQqyRhcohi+n5GrtDKuBDuiVx
	 NSWz4c7oV0WZh6LwjhHqJvrKNKrhkirmdtnX7VoQs4Gb778gybDF/k0o9GL32T5kyE
	 IRpVUZ4T3+laXWTzLZYqCV57fx7L3pu7HqGj3UizLuqvt60Cgmm3zaph82DIUzelbp
	 Gq4DSitZuj3A5SVaEPSuN2UQo41pSzYgi0sF9XpcnyKchSj/XyBDfswmS+AGHCkL+y
	 jE6g+nSqjRE0g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] drm/xe: Reject vm_ops->access on BO mappings of an unplugged device
Date: Tue, 15 Dec 2026 19:22:05 -0500
Message-ID: <20261216002129.847106-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216002129.847106-1-sashal@kernel.org>
References: <2026121531-frenzy-stardust-b5ae@gregkh>
 <20261216002129.847106-1-sashal@kernel.org>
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

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

[ Upstream commit 62279a76302ad4a16b277037b09be12eb6a1f867 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_bo.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 5e687ce6e5ee3..11c1caf9e93cc 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2102,9 +2102,20 @@ static int xe_bo_vm_access(struct vm_area_struct *vma, unsigned long addr,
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
-- 
2.53.0

