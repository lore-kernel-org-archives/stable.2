Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350954;
	b=DRiGbTX0ONC6DiJo6Utv9vl22I1dyD1GtPk1M/wz/StHkb+YNeOUTSgg3mbgTKTVwVE/
	 Fb8BVz4wb60vw+rUC5Z9uAZblhgmqDTglA/LReOi8Kqr7fxnpDNuWES6DGBkKnm/t/jMa
	 cowmpWTJ1uFLZnttQnCPKhC7xPRlWiWXNKCHqRFrPp1kQPryXYx50n/0Q8vvnQ21oXyVA
	 ClWyS2iJ601/etB+TcKh7PaHB/sFA4vfzAh08i68R+zXM1xBR0A7chuYTN3ooJqmay96j
	 SIKy0gHUPlO30fiE8Wp2ELcMm+O68CsRtxA1cjy7s/DThon3YBvcX6KzXzM5VkOGJAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:In-Reply-To:References;
	bh=6DAZyqRivVmaqM2MaEwgcyZZOGkwzodahrNlqrD4De0=;
	b=VLfdT3RdIw8KE+6bTV/WIdUK9CygpDDlJzuWeWXlcNKoWuzTOH28dz4c/1OZqC3GjA9X
	 oDADVwMym2Plmr+ks4cY6lgmqKpCj2YlxJ0jYyGz1C4afsBItK7NL5heuomCS5WpeRB1h
	 kL1NcRyYOgOCdv6HubiUEkeqzt2nDfB54NRVe2IYLKQPn2/GggPKSdUy1TBdAR2jU0R7l
	 AwOr+yLLuHfJtwgA/BLqDkP5BwfnnHbnisPetOh2ctHcvs27EGkeUKuEFEEoN0GUXhcGt
	 pnZy4cstMEZ6DYWGkgGznQMR7ErqHQ7H96vchh5uN/G/WlUISK91x8JGCNGEsvQHlqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDFa6Sz2;
	arc=none smtp.remote-ip=209.85.214.193
Received: from mail-pl1-f193.google.com (mail-pl1-f193.google.com [209.85.214.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 923A9606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 923A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDFa6Sz2
Received: by mail-pl1-f193.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso6872165ad.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350953; x=1797955753; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6DAZyqRivVmaqM2MaEwgcyZZOGkwzodahrNlqrD4De0=;
        b=SDFa6Sz2JOI8L7eS2adNu7EyPWfXHGJ9qvS2uu3wUHJxRfQCv6mc0gGjTEaUk+tvXh
         03AceDoXFx163PLb58P8lDgb78iwDGlumHh+r1kuZov54+I4moYyqnFFuTpu7pq/PuoH
         s15JyRfa5+PBxGrCr3tI7sLpGNlFUBGT/wShwmIhkioHRFSa0Kr9Etzaac0rRvE4eLGZ
         7hbbuZWgopTBt/M8gOE2WqHQZ45g2E+pzMX9p7xv3u0M5tMyN9N/WOfwtQkSUnYu6rze
         BjnqEBgxoee4pjmuRwFXSDTPwfIwX9Pu2HFg2yVXzSmhrqdSUmqV8CEbdihfIF5fPiZB
         ROTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350953; x=1797955753;
        h=references:in-reply-to:cc:to:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6DAZyqRivVmaqM2MaEwgcyZZOGkwzodahrNlqrD4De0=;
        b=ZFfU9qolBGJys8JosvCGnweX8EoLqaSLEvfMnGHUnyl9MPkzpa1JrSDt6yva2yF3DA
         CcAYu50LlFaZkh6Sy+bjuijDvoWHb5xCCdfhVFRgeFNDmkXeRs/YbUu2kl46gpxftXCF
         iY/byc30cnD7WpkQmEpIjWWX4bkbGHiUqGM5GAsRWt3KRiyL3ryIJGLCWTqKx6sO9AD9
         THvRzWq7GVllM4o0xFtd2IpkUUHQG8OI+8Soy6q4Slc570tmXrFGFXkhnth5tToHXtwC
         oINDtre70Sl8+V7wmEl8rIqyyC2DoX2H5zkZOZbY64pIY2r5CFEdSpxUylReKWdq2E8d
         enLw==
X-Gm-Message-State: AB4q+uGbLBwg6bUWwZxcbSYn8B8a5+xSwsO8yuZXXXN7Ei2nF10sfBaC
	eFAlXGFP2TpN3keZYU1AIy5/2XXlOSmbBPnUB8kEf8jYmT817JNd8dIrPB5AK8h5ZhZIVbqY
X-Gm-Gg: AZFdTZddrlMhB77J9C7S7tH1L5KPoHQX8s/nFGlqWmOMuUtIdL2BqHdC/d+M47MZvcR
	bxRVOvfypCSJMJAgWSj5/WbxVIGcGbF0ycgqUkRC6yQNO/kpCjwhqLp+/jgLlefZtcO0WiPZ+pt
	57sfzs/3zW59/2OMWGIISC84PMS+jVsFbbMFoJskQxrCbgnsYPetsvWTPuxG6phvqj1E+Ebgh6u
	JcpO6rrUprH9OsKAYsd+IPwEq/x1r8t6jFZyJ+vxbKOvzRFgvX89jjgnrmaZh5HVqUwgmRQHAxK
	jHRcjF/TRPQo5lnwkPSQs52KVu2LvFywlAAVgYRyKotfeufRfJ7+1/ADkc7WC14u5CXJ4mbJ+AX
	YxMnkDqr3VFHGWKxyBrQFrzaA6AIvqNzW12gAF1QroZxtDzVJfyKY3r8bbc5Ojq8TjIzDjnOmU4
	QlqvazQGOVjTVYdGm5n4x6lYKf9zT4LKKnMguKcNoZSgP1ZvVPHYTLtWWeQv43uzwFe21FhlKeJ
	paRYolWAJLEWb4mDllr80IFO5OrfqUGAJu2GOL4/RdkG3NsAyhz3HpwyEPdykwdaUmCE/EyVjBD
	dm385O0A4jHyfkiRbv9mv55ZkZ2Vj2k25IfHWP+m37sP4z1QK4RLaI7RlEJWjYuN3Uekv56wgKb
	7+f28qnhqyHoKqEEhMMkLJElyznR86Z8g8ZbOtkqjiZs/ggo81PDGqfG28dMqvrE=
X-Received: by 2002:a17:902:e88a:b0:2dd:86a3:232d with SMTP id d9443c01a7336-2f504013ab2mr22105615ad.8.1797350952811;
        Tue, 15 Dec 2026 08:09:12 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfc3c5sm23464005ad.75.2026.12.15.08.09.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:09:12 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Wed, 16 Dec 2026 03:06:28 +1100
Subject: [PATCH 6.12.y] drm/amdkfd: preserve the byte address when removing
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
Message-Id: <20261216-drm-amdkfd-retry-6-12-v1-1-4fff6a3604a7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y3MTQ6CQAwF4KuQri0yVWviVYyL+SkyGtB00EgId
 3cGXb7X12+GJBolwamaQeUdU3wMOZhNBb6zw1UwhpyBGmJDhjFoj7YP9zagyqgTMhrCI1lpDuz
 2bseQf58qbfys7hm4NlRPcPn16eVu4seClqWzSdCpHXxXqsxv//x6KTosyxdcYnGiqAAAAA==
X-Change-ID: 20261216-drm-amdkfd-retry-6-12-72ae056b4b36
To: stable@vger.kernel.org
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 Felix Kuehling <felix.kuehling@amd.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
In-Reply-To: <2026121559-buckle-dining-0ed9@gregkh>
References: <2026121559-buckle-dining-0ed9@gregkh>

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
index 1067a3fd42be..b278961c314b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -2801,7 +2801,7 @@ bool amdgpu_vm_handle_fault(struct amdgpu_device *adev, u32 pasid,
 		return false;
 
 	if (is_compute_context && !svm_range_restore_pages(adev, pasid, vmid,
-	    node_id, addr >> PAGE_SHIFT, ts, write_fault)) {
+	    node_id, addr, ts, write_fault)) {
 		amdgpu_bo_unref(&root);
 		return true;
 	}
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index 0eed2f171ac6..5717a55755cf 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -3032,8 +3032,9 @@ svm_fault_allowed(struct vm_area_struct *vma, bool write_fault)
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
@@ -3148,7 +3149,7 @@ svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 	mutex_lock(&prange->migrate_mutex);
 
 	if (svm_range_skip_recover(prange)) {
-		amdgpu_gmc_filter_faults_remove(node->adev, addr, pasid);
+		amdgpu_gmc_filter_faults_remove(node->adev, fault_addr, pasid);
 		r = 0;
 		goto out_unlock_range;
 	}
@@ -3251,7 +3252,7 @@ svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 
 	if (r == -EAGAIN) {
 		pr_debug("recover vm fault later\n");
-		amdgpu_gmc_filter_faults_remove(node->adev, addr, pasid);
+		amdgpu_gmc_filter_faults_remove(node->adev, fault_addr, pasid);
 		r = 0;
 	}
 	return r;
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
index bddd24f04669..0ea3434326ff 100644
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

base-commit: d55bde4653692400e0cbb40c5400b295da34bf82
-- 
2.56.1

