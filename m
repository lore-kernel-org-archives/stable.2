Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381262;
	b=nqpDx2X7WmQvBOXymet9B+D+TydP5M4eMOS1INZf2gHBcbwlTcogI0r+0JnnQzezG+Ez
	 p/vy6GnjWBSjwhivi4ohbMNzLixAzgs+FGSHYmA00mwMTMq9nTbFWeYPCl2S6rBT3g2Ar
	 jgaNfpOVvtX0SV+E2TU3dIAujZGUP2eyTDlhKA+M45iojHznqrJt+OKiGMIiuGwuuvM9D
	 erN8lW48G/qqNITSrobWo0O8ui4dNdFq9PphSldcV3WbE1UQhYCjEpAAMFLD0fDIVeV4V
	 Ayf831npjKjnJZVcY3XvDMb4Crw4nGfe9Al6o6tg12VFW2r1v/PpXMO8TbcQLWfVREA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381262;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bFkjYaxXjd81zLVIdSKNuBF+Iiko2LXgJEv4+EIdCFo=;
	b=I/T5it17IrSmiTWJzRjFhrQZYiSWq2MGt0Zonnkr/zvtF/NI+KoLD41wr9UHoq7cLezm
	 swCOSSCkTGt+tOerAGQtQwuN/mQLWVMgesVqMAmMRo31dmGXqeFerBeL8/C8XLIfuJnXV
	 tN3Jvhy7UVRNyIm64UmEVXDGgwuZ4NXiPqn5ofh41J9iL9Qb8EiPkJ8QfzQ4a9koF4Smz
	 T17DHgUwJjmRwfhgkzcxoEOoRy2B9dMbUTzDp0dCjO2MBc4oIQ6ysD4R9mCgBHoX7x9ct
	 ukJ1ARqsA9dHqaKDUKihpJHIY42W0lA0p9IS2FOBtlGLLylwLvCKpEAgW7Ccb719/mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6JZ9lDV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD30606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6JZ9lDV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2407E1F01565;
	Wed, 16 Dec 2026 00:34:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381262;
	bh=bFkjYaxXjd81zLVIdSKNuBF+Iiko2LXgJEv4+EIdCFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T6JZ9lDVFEp7QYYlaO6TeXa/R1MWDdIYTjatjZ7fgjqC/xgtoITnxUQITykB+U/U0
	 Gxy3DxqzMH5a45kgQg+dbSjVUgbtcCY8JFzoIaM/ftdKkMXDFSrw2PSrJvoHgqH/Sl
	 yfgGNqZrnWShUcd437njI1qk7LCeZEBFd+adHLJAt/aZtvwX4GD/ne1NK+sIqL8jU0
	 HazDOz5vk0403rqJ0VJlJBYw0azol6a9+8/KX6uyFI8tZiFknOMCnjRpHcvm3FZTr6
	 CrYYSVwCSPp6TSxT1r9k7NRJXBV15mIwwpukm7Taeeul2AiUkjkCqbuMnBGezcxEfc
	 jDy1/jvrBF5Lg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 6/7] drm/msm/a6xx: Correct OOB usage
Date: Tue, 15 Dec 2026 19:34:15 -0500
Message-ID: <20261216003405.882295-6-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216003405.882295-1-sashal@kernel.org>
References: <2026121526-rimmed-skeleton-5ea2@gregkh>
 <20261216003405.882295-1-sashal@kernel.org>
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

From: Akhil P Oommen <akhilpo@oss.qualcomm.com>

[ Upstream commit d34b6919798c1a8c93e1d7cca297d0e068146bd5 ]

During the GMU resume sequence, using another OOB other than OOB_GPU may
confuse the internal state of GMU firmware. To align more strictly with
the downstream sequence, move the sysprof related OOB setup after the
OOB_GPU is cleared.

Fixes: 62cd0fa6990b ("drm/msm/adreno: Disable IFPC when sysprof is active")
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/714659/
Message-ID: <20260327-a8xx-gpu-batch2-v2-4-2b53c38d2101@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>

With the profiling request moved to the shared A6xx and A7xx hardware
init path, GMU resume can return success after setting the initial
frequency. Keep the existing shutdown sequence for firmware and HFI
startup failures.

The updated register definitions also need 64-bit shifts and return
values for fields extending past bit 31. Use the current CP_SCRATCH
accessor in recovery, as in the submit and fault paths.

Stable-dep-of: 0989920b0904 ("drm/msm/a6xx: Fix stale boot up BW vote")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c       | 24 ++++++++-------------
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c       |  8 ++++++-
 drivers/gpu/drm/msm/registers/gen_header.py |  6 ++++--
 3 files changed, 20 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 80d9dc772201f..7a902ccdebc0a 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1150,11 +1150,11 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6xx_gpu)
 
 	ret = a6xx_gmu_fw_start(gmu, status);
 	if (ret)
-		goto out;
+		goto disable_irq;
 
 	ret = a6xx_hfi_start(gmu, status);
 	if (ret)
-		goto out;
+		goto disable_irq;
 
 	/*
 	 * Turn on the GMU firmware fault interrupt after we know the boot
@@ -1167,19 +1167,13 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6xx_gpu)
 	/* Set the GPU to the current freq */
 	a6xx_gmu_set_initial_freq(gpu, gmu);
 
-	if (refcount_read(&gpu->sysprof_active) > 1) {
-		ret = a6xx_gmu_set_oob(gmu, GMU_OOB_PERFCOUNTER_SET);
-		if (!ret)
-			set_bit(GMU_STATUS_OOB_PERF_SET, &gmu->status);
-	}
-out:
-	/* On failure, shut down the GMU to leave it in a good state */
-	if (ret) {
-		disable_irq(gmu->gmu_irq);
-		a6xx_rpmh_stop(gmu);
-		pm_runtime_put(gmu->gxpd);
-		pm_runtime_put(gmu->dev);
-	}
+	return 0;
+
+disable_irq:
+	disable_irq(gmu->gmu_irq);
+	a6xx_rpmh_stop(gmu);
+	pm_runtime_put(gmu->gxpd);
+	pm_runtime_put(gmu->dev);
 
 	return ret;
 }
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 353b5b3904a3f..04985dc3948a5 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1535,6 +1535,12 @@ static int hw_init(struct msm_gpu *gpu)
 		a6xx_gmu_clear_oob(&a6xx_gpu->gmu, GMU_OOB_BOOT_SLUMBER);
 	}
 
+	if (!ret && (refcount_read(&gpu->sysprof_active) > 1)) {
+		ret = a6xx_gmu_set_oob(gmu, GMU_OOB_PERFCOUNTER_SET);
+		if (!ret)
+			set_bit(GMU_STATUS_OOB_PERF_SET, &gmu->status);
+	}
+
 	return ret;
 }
 
@@ -1573,7 +1579,7 @@ static void a6xx_recover(struct msm_gpu *gpu)
 
 		for (i = 0; i < 8; i++)
 			DRM_DEV_INFO(&gpu->pdev->dev, "CP_SCRATCH_REG%d: %u\n", i,
-				gpu_read(gpu, REG_A6XX_CP_SCRATCH_REG(i)));
+				gpu_read(gpu, REG_A6XX_CP_SCRATCH(i)));
 
 		if (hang_debug)
 			a6xx_dump(gpu);
diff --git a/drivers/gpu/drm/msm/registers/gen_header.py b/drivers/gpu/drm/msm/registers/gen_header.py
index 1d603dadfabd8..f60f9c1fef9de 100644
--- a/drivers/gpu/drm/msm/registers/gen_header.py
+++ b/drivers/gpu/drm/msm/registers/gen_header.py
@@ -286,11 +286,13 @@ class Bitset(object):
 				tab_to("#define %s__MASK" % name, "0x%08x" % mask(f.low, f.high))
 				tab_to("#define %s__SHIFT" % name, "%d" % f.low)
 				type, val = f.ctype("val")
+				ret_type = "uint64_t" if f.high >= 32 else "uint32_t"
+				cast = "(uint64_t)" if f.high >= 32 else ""
 
-				print("static inline uint32_t %s(%s val)\n{" % (name, type))
+				print("static inline %s %s(%s val)\n{" % (ret_type, name, type))
 				if f.shr > 0:
 					print("\tassert(!(val & 0x%x));" % mask(0, f.shr - 1))
-				print("\treturn ((%s) << %s__SHIFT) & %s__MASK;\n}" % (val, name, name))
+				print("\treturn (%s(%s) << %s__SHIFT) & %s__MASK;\n}" % (cast, val, name, name))
 		print()
 
 class Array(object):
-- 
2.53.0

