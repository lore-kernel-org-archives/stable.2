Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346073;
	b=25SziD1uSvKM/JvbTmLeleKZ/5e/ueNJhBHojTNqH+MkiyQVNcsoF+nOHTocR27aviKZ
	 c7+tIHCSDZp6N5kpnbOl+5B7fxM/A+A397IWwcT+3yXiJllKyrfDEP3tbLilaEsZtplwm
	 LM6yXeAWO2WdVincnuNNDdaQYQAKZIbam4mjRZsXitXBUIHbfRKKdViaZcfr97IikRZEj
	 bpVkeS/jXEdBHeJrqvBa7OiAZv03Lz6MDK14n0jbT59zdQ08VasrDLa7gxQIQQvF0vWIC
	 6WX137uGDMo8EXo0jcnTNcGNrAbZlJhaKlk9mpmweRPiodl0DvK3fPkB2U7bbRzSSWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346073;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6ZLy5lNC5n8pPehWC0u1/C3QgAPokS2yrDrlTZkkgK0=;
	b=lUnTBeIxmXv7XPHqhnUq1m1P32k6lF+923dXR0uUQKRohr2RZsqJMSV4PAHFfHpu4W/W
	 2wtkJ6l9YUxTi1Awn8N1Nl0luumPpjRkL8O6QB8sMD+wwhWrWNBUVKYDzK38ehQgll6rU
	 P+o4WsKSDVd/D5yVp6FinpUzHKhso9P7/HDy+9yzHL1R29xQnRYDh5kchgvt9xckuZhaU
	 nNt8MIxA29KVTjGdRj+wIDU7kxuYEn1GImg/z6/w/+vWmN4iExVNhPLHPeGVr2bipUTux
	 RrxE78jHlp868F8iAOr+f1TdmAAeeBEhOGFrIqx3sfIuR+kdkZJ3Me4x2JRPDfJY+Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="p+jMG4/N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B703B606A324
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p+jMG4/N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E62E41F00936;
	Tue, 15 Dec 2026 14:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797346073;
	bh=6ZLy5lNC5n8pPehWC0u1/C3QgAPokS2yrDrlTZkkgK0=;
	h=Subject:To:Cc:From:Date;
	b=p+jMG4/N7umIoqHhYraOlsxvol3slvMB66F6wvhYl5/bJyjrDwy017iGgd6Jru3xs
	 QKhMus/CQDQUpVU5XvsEee2+etBaCjPsGaQ65Ca5KVizqeOW5+bGawIDft3qsCS0aW
	 Y7zo1t9mRt1igULM87k6bWOv1ylqyYOLN+YJROkA=
Subject: FAILED: patch "[PATCH] drm/amdkfd: preserve the byte address when removing retry" failed to apply to 6.1-stable tree
To: jm5905938@gmail.com,alexander.deucher@amd.com,felix.kuehling@amd.com,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:45:00 +0100
Message-ID: <2026121500-astrology-panama-bd5c@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x f37d2c36832eb335b96c29cf41a1b5ac3e86de0a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121500-astrology-panama-bd5c@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From f37d2c36832eb335b96c29cf41a1b5ac3e86de0a Mon Sep 17 00:00:00 2001
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 8 Nov 2026 20:15:39 +1100
Subject: [PATCH] drm/amdkfd: preserve the byte address when removing retry
 faults

svm_range_restore_pages() receives a CPU page number, but passes it
unchanged to amdgpu_gmc_filter_faults_remove() when recovery is deferred
or returns -EAGAIN. The software fault filter uses a byte address and
PASID as its key, so this can leave the fault filtered until the entry
ages out.

Pass the original byte address to svm_range_restore_pages() and derive
the CPU page number locally for range operations. Use the original
address for both filter removals. This also preserves the GPU subpage
offset when CPU pages are larger than the 4 KiB GPU page size.

Fixes: b3dc91f97317 ("drm/amdkfd: enable subsequent retry fault")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-203586@kernel.org
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 1686421350c18d4943a72e795846d114ea78bf05)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 298623e14b4d..9ca861df1f6f 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -3097,7 +3097,7 @@ bool amdgpu_vm_handle_fault(struct amdgpu_device *adev, u32 pasid,
 		drm_exec_fini(&exec);
 
 		if (!svm_range_restore_pages(adev, pasid, vmid,
-					     node_id, addr >> PAGE_SHIFT, ts, write_fault))
+					     node_id, addr, ts, write_fault))
 			return true;
 
 		/* Re-acquire the VM lock, could be that the VM was freed in between. */
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index 2835c1d73d63..7bbe4247f4de 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -3125,8 +3125,9 @@ svm_fault_allowed(struct vm_area_struct *vma, bool write_fault)
 int
 svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 			uint32_t vmid, uint32_t node_id,
-			uint64_t addr, uint64_t ts, bool write_fault)
+			uint64_t fault_addr, uint64_t ts, bool write_fault)
 {
+	uint64_t addr = fault_addr >> PAGE_SHIFT;
 	unsigned long start, last, size;
 	struct mm_struct *mm = NULL;
 	struct svm_range_list *svms;
@@ -3244,7 +3245,7 @@ svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 	mutex_lock(&prange->migrate_mutex);
 
 	if (svm_range_skip_recover(prange)) {
-		amdgpu_gmc_filter_faults_remove(node->adev, addr, pasid);
+		amdgpu_gmc_filter_faults_remove(node->adev, fault_addr, pasid);
 		r = 0;
 		goto out_unlock_range;
 	}
@@ -3348,7 +3349,7 @@ svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 
 	if (r == -EAGAIN) {
 		pr_debug("recover vm fault later\n");
-		amdgpu_gmc_filter_faults_remove(node->adev, addr, pasid);
+		amdgpu_gmc_filter_faults_remove(node->adev, fault_addr, pasid);
 		r = 0;
 	}
 	return r;
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
index c7d7adae4476..38744e716f74 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
@@ -178,7 +178,7 @@ int svm_range_vram_node_new(struct kfd_node *node, struct svm_range *prange,
 			    bool clear);
 void svm_range_vram_node_free(struct svm_range *prange);
 int svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
-			    uint32_t vmid, uint32_t node_id, uint64_t addr, uint64_t ts,
+			    uint32_t vmid, uint32_t node_id, uint64_t fault_addr, uint64_t ts,
 			    bool write_fault);
 int svm_range_evict_svm_bo(struct amdgpu_bo *bo);
 
@@ -230,7 +230,7 @@ static inline void svm_range_list_fini(struct kfd_process *p)
 static inline int svm_range_restore_pages(struct amdgpu_device *adev,
 					  unsigned int pasid,
 					  uint32_t client_id, uint32_t node_id,
-					  uint64_t addr, uint64_t ts, bool write_fault)
+					  uint64_t fault_addr, uint64_t ts, bool write_fault)
 {
 	return -EFAULT;
 }

