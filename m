Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406031;
	b=wQfKwmSOKDRhxcu9C+dDjBsT55AT0Yozq/nwM9ROClDIL1EBGbG289lrKzcEmfi4+CFQ
	 zpfyrK1EmpA0g8/eGYmcatHTSoX0DVY0wJSV5hTEjnajfqzsm6cBu1PeacnXkijOXxlti
	 uSlcPeuowzBWt9dx4Qj60YEfSPNJSZppe9XOt7j1EGB8VCKU19GnlIn4s3dPt+0lM7eI8
	 Os55tZRel025RA7CRjdVHjNBL4p+urqxJdGvBaHyfw2nsfvAggkXGOQ8U85fonU8TRzAZ
	 ibcCCUR4SISxWcVJG2hof9k5AqDb4s9mqLs2R81F+ArT05xsfQ1MCAhELHYATEuVChw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6PSF4tJuzmn0rh1shUo7H0o0GSYQHDPJknqHbZkKkSA=;
	b=FWJYeEoj7rSHzr/wFG/YY/ZGNDCp94CY34wfXGPS8remN7G5pnCczERyuck7/iDCo7nE
	 7uH0zdhQNlR+yu2L51azyl7aMp5qmpMAqh2dsziUuJc5SqGhvfxJKgfBQVPmPVBjjXltk
	 VirG726ghkNaZPbcYNHqi8GonfiR/3v/gMLEDypZQQ5CPL3vdrea3obE1xYS6vfqiy69D
	 Fn9gvzWsZvPJs3GpvRmy84ukRxUiH33RwpbSTTkMaUm8O53ruVZA5wHGLJfmm87XNYeC+
	 OgQEdj+7P6o8oJeK/Rx63RUxXocDAg8VNDc0fT5mQHtHoWOMdVSBlzj4s+fX6D9Mvdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=lymBnVwB;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2580606A68B
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 17:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2580606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=lymBnVwB
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so682524b3a.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 09:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796406030; x=1797010830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6PSF4tJuzmn0rh1shUo7H0o0GSYQHDPJknqHbZkKkSA=;
        b=lymBnVwBVEw39wHlCIlmGjhvRF4etZReE9ixOwzvbSa6ZgwlTR064J9DuR0OYUYcjc
         LXJPH7p9dtnmXUsMGe/enzGCncq7zMtRJl4rK8I0sIGNFHtPWPdIrYWAPvK1IaRw9fco
         qTi2BEKc6lLB0RZRTe237P9PQeMgN6+9IgIl4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406030; x=1797010830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6PSF4tJuzmn0rh1shUo7H0o0GSYQHDPJknqHbZkKkSA=;
        b=Y/DbsM/mS01oPSiumk8SrUo0U0TZ6uSalvsqSwJQGYDnc71BJaP1JNeG31fcA5oWHp
         Qx1JMKub3qgQF/VOJ9vWYvGedweANNJgjrKv4iOvOtSFeGz9G+swQ7V63VdlVh8Kv96I
         UAIeUCsl8zw38JhQSPV6Ydkc9bcGofZ1/q1gl9K2x+rJoBIbSmW5E1XnJ7ZO7j2rhj7t
         sO6q9tOzQjGUq+BPJM7+NQoVx1xWDEnFWv4kGQf23RTrx1003mribk3RB+PuOa9/moPF
         xQg4966tS9k1k1QTWb1mZMDwYvRFjtglFtEeWEd3TjqSg3Euu+UvPLkQ+1lYxtVyNXX1
         es8g==
X-Forwarded-Encrypted: i=1; AL+hErH4ElIf5cCh/C/ldoYNK3/BMobCXf6DE9YTopzkPewIWpjxgUqQImDKbH/rpT1lWf8xD/pZFsA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8B8L+2Y3UeDDFk69qmVgnjtU1MtOqDD4OIAuk5gz+pcnfszsa7
	gwkaHDQWvmTQG0VMpnf852fHVQPu5ROvKJvgzi1Se1HDq2s/Ip2U1Xizz+71ihSKcGU=
X-Gm-Gg: AZFdTZeBaSa4XFuEunY5YRDj8AcCPcL5DkJSgODJHtqCnqjq7JlyHLkCZJYFjPrArVG
	hutAjYtM+KymJNDQoNkhK6ctGXha79SWt/iye/QDTm0oBKA1mEcvcfuOZWo8y5AU8SZJG2hdqlG
	oz2NWopu1NvkfhKtX69pcsECMY7CL+gZmED9VbDL5GS6hZI+1oNLsAc3uVLm/fzNCSscHWXJP7a
	nujzihh1LrsDIus7WspAdsIRt8uHIc1L/PndVD9nA+RPSGvc/zINr+HcG3vPVJQmymt/G20pdsd
	sQ8GJ8sh7QQdrvdK1AIb8I3+wQYDEM29IcIB+X5KOr6tjYorveXvb2D47qM5yULOpqDgNsueypd
	kKCK9otDUSUv72jufd/Wt7+1QDjTXVg/He0Y03eIkDTIw3EeA63kRRkMI+HgZoVeyc8qpAO0M6w
	oaSQd+igrFNskmbzyT8AsicNAYbwPPO5RZQkmAztw9kMeF3SZCpp1Y9mR7cI+ObsxEMSZs+oGqs
	3cd1WjlSGlr/lt6ou/hVaZ4yfU4CAvKPeQM7VzcbgNMC/tRaeTcKLViCdzzGWAVqOGIn3katZqd
	lpY1CWksbE75D+sXnQusVDlFq40sMskyW8ZYFvE+Vp5kaXi/Jq/naf5pQRihV2UNfNd6dr0AU0A
	6/jdKJ04Pd05+
X-Received: by 2002:a05:6a00:2d0b:b0:893:1336:4816 with SMTP id d2e1a72fcca58-8de2ebaf3d3mr2884908b3a.57.1796406030068;
        Fri, 04 Dec 2026 09:40:30 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm2074545b3a.19.2026.12.04.09.40.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:40:29 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] accel/rocket: Fix iommu_map_sgtable() return handling in create_bo
Date: Sat,  5 Dec 2026 02:40:07 +0900
Message-ID: <20261204174009.274509-2-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204174009.274509-1-sidong.yang@furiosa.ai>
References: <20261204174009.274509-1-sidong.yang@furiosa.ai>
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

iommu_map_sgtable() returns ssize_t, not int. Storing its return value
in int ret truncates any mapping of 2 GiB or larger (reachable via the
__u32 args->size) to a negative value. The error path then removes the
drm_mm node without calling iommu_unmap(), leaking the IOMMU mapping and
causing subsequent allocations at the same IOVA to fail.

In addition, if iommu_map_sgtable() ever returns a short mapping, the
error path fails to unmap the already mapped range, and the drm_mm node
was sized from the unaligned args->size rather than gem_obj->size.

Store the return value of iommu_map_sgtable() in ssize_t, size the
drm_mm node from gem_obj->size, propagate negative errors directly, and
unmap partial mappings before returning -ENOMEM.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Cc: stable@vger.kernel.org
Signed-off-by: Sidong Yang <sidong.yang@furiosa.ai>
---
 drivers/accel/rocket/rocket_gem.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df3e0f1..c50b685bf6df 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -66,6 +66,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
 	struct sg_table *sgt;
+	ssize_t mapped;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -77,7 +78,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
 	vm = rocket_vm_get(rocket_priv);
 	rkt_obj->vm = vm;
-	rkt_obj->size = args->size;
+	rkt_obj->size = gem_obj->size;
 	rkt_obj->offset = 0;
 
 	sgt = drm_gem_shmem_get_pages_sgt(shmem_obj);
@@ -94,19 +95,27 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
-	ret = iommu_map_sgtable(vm->domain,
-				rkt_obj->mm.start,
-				shmem_obj->sgt,
-				IOMMU_READ | IOMMU_WRITE);
-	if (ret < 0 || ret < args->size) {
-		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
-			ret, args->size);
+	mapped = iommu_map_sgtable(vm->domain,
+				   rkt_obj->mm.start,
+				   shmem_obj->sgt,
+				   IOMMU_READ | IOMMU_WRITE);
+	if (mapped < 0) {
+		drm_err(dev, "failed to map buffer: err=%zd request_size=%zu\n",
+			mapped, gem_obj->size);
+		ret = mapped;
+		goto err_remove_node;
+	}
+	if ((size_t)mapped < gem_obj->size) {
+		drm_err(dev, "failed to map buffer: size=%zd request_size=%zu\n",
+			mapped, gem_obj->size);
+		if (mapped)
+			iommu_unmap(vm->domain, rkt_obj->mm.start, mapped);
 		ret = -ENOMEM;
 		goto err_remove_node;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
-	rkt_obj->size = ret;
+	rkt_obj->size = mapped;
 	args->offset = drm_vma_node_offset_addr(&gem_obj->vma_node);
 	args->dma_address = rkt_obj->mm.start;
 
-- 
2.53.0

