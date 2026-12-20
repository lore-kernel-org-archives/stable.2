Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795323;
	b=T6yepMqWnsq/AxskNlIRlw66UCaIbCFsTIdM85N6YkyeUyVRWVMaZMXBczoc+H0K7NRr
	 6CV2CVPnp+iqgrkxXR+9lXHgiuWN1Zksar8O12nl+xK/JgsEwBTKHuRMAJ8t0SPB0gUdm
	 +NIQOTyaRBrzQQrh785APTNpTi8NvGOKlHzBA/Xkl87fj+af4w0L+uPXrI3K1SyzbFKEi
	 Up3wUFOUfmEUlCJHO7bedeZGieNHKPSrTbPIR1NletEtCNkXLy5/7nIQTb8ZHCJJr/Nhf
	 iq3cV4u0qwjmLtveOa6zg0EsE35FFJJ4Jx35w9Cd3jdaTRkX6A2pPqqTd/7Sln4Nmvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795323;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NOxItgESACar8aAXimAysodr6A1WHLUHx6oiLPltd9c=;
	b=24UytHdt+qPPYccbxvI8Mh8msetVB+Q0L5oET728IBsATaaQJMZ6pftZj6AkuXdOWJSP
	 p5jUBcui0Xx7GLhAhTfqkxb7+RWeGkQASAoszTBGgwEHDs0T8V4aotWn/ubi6Cf5f09nA
	 n+GadDsTqpjV/qUT5w0Le/8BrbfQjO43q0y9j+iGAL7FWYs50WwRbBpzVsTxJGClZRGoV
	 z39XhqKIZ42R1csX7BwgQsRnanzdwqXK9am6i764RsJKQ8wE3UixDsV97sGyR3+cxAHis
	 FRsZoMr2GGcPxIh0mfsOHW19VBxd5x/y/FpDXxSsdlkj8cyUwUZRpIjt5/HXWr2+lxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="UR47/3PJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C964C606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UR47/3PJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 217141F000D9;
	Sun, 20 Dec 2026 19:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797795323;
	bh=NOxItgESACar8aAXimAysodr6A1WHLUHx6oiLPltd9c=;
	h=Subject:To:Cc:From:Date;
	b=UR47/3PJCF5nvgwfnnTq8q92gqIGtOw5ipDi5VjAylGdyc3EoH2hxzQzcIPb4P8lF
	 HBwgsa5fFxxW3ot7nbQ9pYnCyF/bbQJhg+9Wa7ut7PwSPhTWtuFnmNTDcwrAZefUZd
	 COc/KdVTCeZai+QqeKxGVU66OOi6IoXpD1Wp8CRg=
Subject: FAILED: patch "[PATCH] drm/amdkfd: bound APU available memory by host available" failed to apply to 6.6-stable tree
To: Priya.Hosur@amd.com,alexander.deucher@amd.com,felix.kuehling@amd.com,strahinja.stamenkovic@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:21:36 +0100
Message-ID: <2026122036-esteemed-crept-756f@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 3f0f7c8ddb4b2a0c3ab50b0badb225f268848882
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122036-esteemed-crept-756f@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 3f0f7c8ddb4b2a0c3ab50b0badb225f268848882 Mon Sep 17 00:00:00 2001
From: Priya Hosur <Priya.Hosur@amd.com>
Date: Fri, 27 Nov 2026 13:12:11 +0530
Subject: [PATCH] drm/amdkfd: bound APU available memory by host available
 memory

On APUs where the VRAM carve-out is smaller than GTT (apu_prefer_gtt),
KFD serves VRAM allocations from GTT, which is ordinary system memory.
amdgpu_amdkfd_get_available_memory() then reports the minimum of the
static KFD system limit, the TTM limit and the XCP size, each reduced
only by KFD's own allocations. Memory used by the rest of the system is
never subtracted, so AMDKFD_IOC_AVAILABLE_MEMORY, and hipMemGetInfo() on
top of it, overstates what can be allocated.

On a Ryzen AI MAX+ 395 (gfx1151, 62 GiB RAM, ttm.pages_limit 80 GiB)
with 40 GiB held by another process, hipMemGetInfo() reports 59.67 GiB
free while MemAvailable is 20.39 GiB. Applications that size buffers
from it (e.g. a KV cache) overcommit and, without swap, trigger the OOM
killer instead of failing cleanly.

Bound the reported value by si_mem_available() when apu_prefer_gtt is
set, unless no_system_mem_limit is set, which explicitly allows KFD to
overcommit system memory. si_mem_available() includes reclaimable page
cache, so this does not under-report on an idle system.

Apply the bound in amdgpu_amdkfd_get_available_memory() rather than in
__get_available_memory(), which is also used by the allocation path for
is_app_apu. Allocation limits are unchanged; only the reported value is
affected.

Co-developed-by: Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>
Signed-off-by: Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Priya Hosur <Priya.Hosur@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 04b6dfda4dd6df2f6f55e5f28ea6d4412a318d0a)
Cc: stable@vger.kernel.org

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index 5e0e9daf7cdf..bea7185e90a2 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1736,6 +1736,16 @@ size_t amdgpu_amdkfd_get_available_memory(struct amdgpu_device *adev,
 					   adev->kfd.vram_used_aligned[xcp_id]);
 	spin_unlock(&kfd_mem_limit.mem_limit_lock);
 
+	/*
+	 * In GTT mode, KFD allocations are backed by ordinary system pages, so
+	 * memory used elsewhere on the host is not available to the GPU either.
+	 * KFD only tracks its own usage, so also bound the reported value by the
+	 * host's available memory. This affects reporting only, not the limits.
+	 */
+	if (adev->apu_prefer_gtt && !no_system_mem_limit)
+		available = min_t(size_t, available,
+				  (size_t)si_mem_available() << PAGE_SHIFT);
+
 	return available;
 }
 

