Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859607;
	b=4c9PAHIzeGDipq6RzLtdCXnH6hYC1UZLFV1dE4urZFE7Jg6zmI+2bqp3ThCA9ihC0xAf
	 PtB0bjWFOLxKs2PELuRpE998MyjiARklFZbIxuYEhSOEWfbHPNpmL8hMkx0/KBRBHVMeV
	 1Tf4RWRJJFmyaRg8zhSE8+CXLNL6YOsD/Z2W7DRiCBzETLH9dtmg85Kvp47hsLWpcxkj2
	 ONviV6Jmbt2b63tRWMgnOiYxud1AaqL1e+onfGp8abw32XOObh+0K3++I3Jz8STeYgYpF
	 qRYcLfpxdXO39AMF3Ntt8jB12JqaeDenDoTzSfGc0ZoxdnVT0+XbNtUEyiFI6AVFvEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859607;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V4NkLzUGG6Dky4lJJf8p2b0aIxWrsf6CwDOnKmbejMI=;
	b=cybYy/9a8DNCajVJ2VIET72nmwVcDHaQGoJynbUf+YM27/H+nfPOc+2AiGdXzstlBsAS
	 phDUjoBdEEX4sn49f4QnB/fgDmt4TrE5mEQbX9GWDmezgLM6FYgDICAoh0hGMhT4yoIVZ
	 e0iQoN9kaps1ihcakCRikPauMd+MFZkwj3L901Mdw1gIIWoPl+BEwkjQUiYbN7Hu9KEIw
	 X/nRQq8tWf4+5yTAITbEsoDQWFUx90ZkCv/WdqFXETZbzVM286cbk7/8JAqamQ742v2yn
	 mNeYS7RRWnMLmqDUAHdYzrZPo9eDB83XjyZ6BfLaxFo/BM8u6Zpzs0AjcmTqoqccZhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7R8EdY2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A96A606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7R8EdY2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43EC51F000D9;
	Mon, 21 Dec 2026 13:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859606;
	bh=V4NkLzUGG6Dky4lJJf8p2b0aIxWrsf6CwDOnKmbejMI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a7R8EdY2Sy85VKcsu77pfa9N0QX9z4vaNrf8oNdAABQM9DpytJts7ay83BBPGAxVm
	 nmBXctTbYDycm9Bv1R7pvlJRYh1UUpIq7kpvYcCy0Fm2JtsRVxOcthfsYnTq9ljrRZ
	 LeyBm5GSGxfc8I5Cr/7eB2inrDu8UuyFlZbtK/eJsWmGegE1Q5IOQuCPnGZbypDYp/
	 cQID82NtUsPD9B7ux9ElRzyuPAHNwzV0fllbQMn2mP4v7d+TyU69YFoSdLCuMRrO1r
	 NcQdbWEypF74lBTY862XwQzlacGo9MmcyO6ib814O3X8Tr7B2ads2kLqLEM31st0I8
	 RnZcIrC1dGcHA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Priya Hosur <Priya.Hosur@amd.com>,
	Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] drm/amdkfd: bound APU available memory by host available memory
Date: Mon, 21 Dec 2026 08:26:45 -0500
Message-ID: <20261221132149.1860727-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122036-esteemed-crept-756f@gregkh>
References: <2026122036-esteemed-crept-756f@gregkh>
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

From: Priya Hosur <Priya.Hosur@amd.com>

[ Upstream commit 3f0f7c8ddb4b2a0c3ab50b0badb225f268848882 ]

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
[ sashal: replaced adev->apu_prefer_gtt with an AMD_IS_APU flag check ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index ab04dce3c7ea9..85dff8ef92032 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1644,6 +1644,16 @@ size_t amdgpu_amdkfd_get_available_memory(struct amdgpu_device *adev,
 	if (available < 0)
 		available = 0;
 
+	/*
+	 * In GTT mode, KFD allocations are backed by ordinary system pages, so
+	 * memory used elsewhere on the host is not available to the GPU either.
+	 * KFD only tracks its own usage, so also bound the reported value by the
+	 * host's available memory. This affects reporting only, not the limits.
+	 */
+	if ((adev->flags & AMD_IS_APU) && !no_system_mem_limit)
+		available = min_t(size_t, available,
+				  (size_t)si_mem_available() << PAGE_SHIFT);
+
 	return available;
 }
 
-- 
2.53.0

