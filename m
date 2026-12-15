Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350938;
	b=ENdXm/7McWFtygVENcMfbQtu0HMk7Ii32qNsAY2mOmAYjBlt0le78vmbPXPg9SXRn7IY
	 m5+8AmH6YkLSKt8/7VNjBQ6ycLmniuWTnwQXRLjfI4w5isSabAGQy26nOhYpedV76vw/5
	 Rozqbrpg+m7FD+m7ZNeh3S4JS6lexHJoLKFXg9KCPLr2LqNvvNrxYvQvMCPOV3gvx1rdw
	 /1SDmzS5m/AkSyGF4QwuqN4riO6h4lWWh2Hpy0hqJ8ZK8cJVZdyyPdu9/SUaZqfORr7v3
	 JAiIwFiSBOrDhDo7tnd4Dh2YdnOYlZ6IOWFniJ+x6WiJ8MAbEtb4adlmwfCSLrqp2dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:In-Reply-To:References;
	bh=CWx7WaUtljiSVl6nxeM3wUZcyrzsvVqd/wjGTghulSA=;
	b=WVlfXoyxNFVu5RT5eBzxVAj1hzd+yRyJ2EClMtSWS1En5B/IiQ6I4XOcZoX32yRgvfP4
	 zcBDlCL8zgONxFRHkY1KbDJnHDUghkUhcUfQ8z7QgLAfnuk3dZLjqIrWkyZSRQXsYA4O2
	 yU4QjR5qBVr75QT/KXyvsw+DAclGPnnvJubMcZiQopOXjXWkMIIeN099QRUe9/FjH5esj
	 fLmPT80vGWkuQzzzNncKJIEc0j7woa6y59AUXHEKTL+tJzqDNMBMU73HCvnnLBg6AowaA
	 CeV6kpy19EywxhOrwk/FM9Q6lhULGClDvo/X2s16udF81xx6Mjz2x0IlfsygEAMX9DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibLGOIOU;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AED9606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AED9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibLGOIOU
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so8145065ad.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350938; x=1797955738; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CWx7WaUtljiSVl6nxeM3wUZcyrzsvVqd/wjGTghulSA=;
        b=ibLGOIOU94zA6JLPMLfHXfC91kJTH3fAqnyARgMjxnHI8Y+PZj0yvpJ7HXWUKc3P99
         KuU5tdOHo3lm1Pilo6YiCGmr/nkWjLhzB4XVmZsw0xAuqTn/822rSTaPEY7T3O9NcEmm
         8obFIr/NRje35wrI/u+yIe42eZ0pJbMoLXOOG3VuWB8ZebfOR6s7v1pr18ZH+Qeuh33e
         c3PtbZPb4QlR6Yk89KVyiLE6Sv4OdUeUiq9GLc8afJ54Zi0jdOYaDqKN1gI/NOnqdSSy
         S2bDnObmNlUvBfbs2ct6WkXJnfmGJOimndeS2bQCTCz6SbySp+lrnM/4/M7TI35IsErc
         2ngQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350938; x=1797955738;
        h=references:in-reply-to:cc:to:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CWx7WaUtljiSVl6nxeM3wUZcyrzsvVqd/wjGTghulSA=;
        b=0XjaF8E627QPe9m1IbQ8iTWUInTx8AT51b9GJhSrQ81d79lQANZMAfsBAWM6dN09V2
         xiGeB1ssF0dLZS7L6dQPpBPX1XfJ3qi02sdF44/p9pw2IB66r38Q7yRIgC760ekDRDiN
         j9kBhK6fCKKm159y7qmZNANs8B6fuZNbxTH0vJjvIHOARmB+ponWUq2l9L/wfg6tV/eT
         dQZix/4lPC2/A75qTCgQenKipih/wb0EOpu6VoEbYAxtPSuC6D94fETt1cVB/FsjDVBC
         vsZt/uIZ31pdSUzxGXnon/TfSW2Eyhms8+pvMGwMXDWSBzfXccpcs6BIAIr6JKP5rXOj
         wPIg==
X-Gm-Message-State: AB4q+uGgDJZ+Pc80BBCbECVn7T4Oajdtkc+an6JvXgRuosrjkpN2Zuz1
	6pO9QxKZDzO7BHusS3gcrN3KCa90FvpIp86oQRmzmEwmk95rHGNdyCYQ3tiL62dsdn3GMlEk
X-Gm-Gg: AZFdTZelvCyO8UGURRi7180HxdhHnevKQEJ3bmFxne99d3+zMJ3Ut9txZWOcqGHitX1
	bTW6S49sQVfhhFFjVi44JlKXN+rLk5vyqh02zT/d/VSGUVni8Fh9qoB93JtGF0B9Vj4FqdGbCVj
	UUzHg43QAcwRDUCAnELiWDIyE2MAENr15U0J4lGowSUfNvxPf4Mj3I8IFQE/Kio/JQZeE0o0eD8
	aSKYVJHQiFrCNI1w8y74MIXwRjhLeovFWPDMPsxPVEAT9r1y5eOPdg+W8i5MwXiWU3vegHRtreH
	zKvHe3uGBWPvpzOZM8HAZ9HqtF8Fjl6nF3nZwQ0PV+/ETSk8cCHn4zqEw8bQRpg731+ViCZbQrc
	ssLRWDjfES8sbbJ4CF3jl9dRbc5GZg6wDDFow4V9YYszXE0J46Pj6BS7BHqfBf56W5V4lBr8tJA
	F6TLtN4LZpRI2ummjfA6RY7ZLx1+sm6JGqMoNhALaG0Q188psjU6Ymyow9LJMy1gYFNrvzgjpU9
	Psy71Nu7AXkgu65aW3ieQJEJ1qOU5K2xTNThLtsv/F9shsGJUQ1fN0hj/xDlM6P+HyM5/4/+0HY
	df50KaF+ri6B3GmEOhP+KBDEYby/Sw1FAWo790qJpxJoiH1A+AKZjpjduwHGSmRoLgdW7G26tOm
	Jg0rjFpJOxa2hOgqhngVBDEpCz084uKVqluRQAZSaFhJMBMyuElOU+uxK0nFwsS8PHs0W6kzZj3
	DpRqZFZyPK
X-Received: by 2002:a17:903:4b2b:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f4a91f5997mr91228135ad.7.1797350937368;
        Tue, 15 Dec 2026 08:08:57 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc3c5sm23464005ad.75.2026.12.15.08.08.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:08:57 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Wed, 16 Dec 2026 03:06:27 +1100
Subject: [PATCH 6.18.y] drm/amdkfd: preserve the byte address when removing
 retry faults
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-drm-amdkfd-retry-6-18-v1-1-66360cdf7fe2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y3M0Q7CIAwF0F9Z+mynkIUQf8X4UKBzaIambMZl2
 b8L08d7e3tWyCyRM5ybFYTfMcdnKkEdGvADpRtjDCWDPmmjtDIYZEQaw6MPKDzJggaVReYudF5
 b54mh/L6E+/jZ3QuYVtl2geuvz7O7s58qWpeOMqMTSn6oVeGPf36/VB227QvyWrRrqAAAAA==
X-Change-ID: 20261216-drm-amdkfd-retry-6-18-ee4d4c28bcae
To: stable@vger.kernel.org
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 Sashiko <sashiko-bot@kernel.org>, Felix Kuehling <felix.kuehling@amd.com>
X-Mailer: b4 0.16.0
In-Reply-To: <2026121559-unlovable-mummified-a6e9@gregkh>
References: <2026121559-unlovable-mummified-a6e9@gregkh>

commit f37d2c36832eb335b96c29cf41a1b5ac3e86de0a upstream.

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
[ Aveline: Adjust the call to svm_range_restore_pages() for
  the older VM locking code. ]
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c   | 7 ++++---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.h   | 4 ++--
 3 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index d113e63a7b3a..0f59b98610a4 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -2975,7 +2975,7 @@ bool amdgpu_vm_handle_fault(struct amdgpu_device *adev, u32 pasid,
 		return false;
 
 	if (is_compute_context && !svm_range_restore_pages(adev, pasid, vmid,
-	    node_id, addr >> PAGE_SHIFT, ts, write_fault)) {
+	    node_id, addr, ts, write_fault)) {
 		amdgpu_bo_unref(&root);
 		return true;
 	}
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index 975a2d54ec62..a52502b3cb79 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -3033,8 +3033,9 @@ svm_fault_allowed(struct vm_area_struct *vma, bool write_fault)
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
@@ -3149,7 +3150,7 @@ svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 	mutex_lock(&prange->migrate_mutex);
 
 	if (svm_range_skip_recover(prange)) {
-		amdgpu_gmc_filter_faults_remove(node->adev, addr, pasid);
+		amdgpu_gmc_filter_faults_remove(node->adev, fault_addr, pasid);
 		r = 0;
 		goto out_unlock_range;
 	}
@@ -3253,7 +3254,7 @@ svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 
 	if (r == -EAGAIN) {
 		pr_debug("recover vm fault later\n");
-		amdgpu_gmc_filter_faults_remove(node->adev, addr, pasid);
+		amdgpu_gmc_filter_faults_remove(node->adev, fault_addr, pasid);
 		r = 0;
 	}
 	return r;
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
index 01c7a4877904..61edb75358b9 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
@@ -174,7 +174,7 @@ int svm_range_vram_node_new(struct kfd_node *node, struct svm_range *prange,
 			    bool clear);
 void svm_range_vram_node_free(struct svm_range *prange);
 int svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
-			    uint32_t vmid, uint32_t node_id, uint64_t addr, uint64_t ts,
+			    uint32_t vmid, uint32_t node_id, uint64_t fault_addr, uint64_t ts,
 			    bool write_fault);
 int svm_range_schedule_evict_svm_bo(struct amdgpu_amdkfd_fence *fence);
 void svm_range_add_list_work(struct svm_range_list *svms,
@@ -225,7 +225,7 @@ static inline void svm_range_list_fini(struct kfd_process *p)
 static inline int svm_range_restore_pages(struct amdgpu_device *adev,
 					  unsigned int pasid,
 					  uint32_t client_id, uint32_t node_id,
-					  uint64_t addr, uint64_t ts, bool write_fault)
+					  uint64_t fault_addr, uint64_t ts, bool write_fault)
 {
 	return -EFAULT;
 }

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.56.1

