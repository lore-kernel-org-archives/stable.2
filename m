Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859091;
	b=h5hvcD/GG8ODYafv2YFtZFTosKnZ/gVjrxr9XWzGTDUhzmYDoHoO/ekwP45QEGmgJMnL
	 7Z63hTrAz7aNliIxVhc+nTUs/7p3VNds7/+93GIiwCXeOsWwCxlipQjCS65b6nH8vwNRb
	 G5Jl2Ih6nclV07WtWzw7WGcJpzZCHVjfIO3fzcGfRk5iAEGn48cE9Xc9kdD34NsBAnMDX
	 T8H/03m3ha/88LfwZMymOvb/eMBCg2ki7+H6RJ/CaUVRILGMv6egKJaQecak3SVJ8xpUi
	 0cBErzWsU5vQteypko/Njo6YeKF2fNIUzi047wnncxODjUzMwW6w5yrnBoG0qvlwLdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eejYvEszLGu3JZUujOYQxH8YCxCKL98krYSX5HQJxQw=;
	b=yN9C315EPSw8xXKi/fx0y5rwP9RSFQM8d8aLawfUviLEfXO35olk/g6mqiilRHFEXqC5
	 ysQC8DDw5c+dtQVQJxcxRqvESrMUCxd0dHeKUVD2BTHEFm9dzdQ0bgN1lGn4VfNp03iQU
	 jwlVc9/n4ugVKHQNnJnBIIsTXLPHOo2K6FMnQduh5+5q+GRGFWlWtJR+Onf3oHJ2AinYQ
	 cmdtDJ2kiZwW6FSsVW/8mFHMPHyjElnMH3TPCWytpwlEry7NKE+zBaZEG5i/kEOEBPLrq
	 eqyFChS62Nln2/xx+iwOR75Tb0umB6/49VfLeODpeEP8litZXbhSWXs0HRCBcD8ctzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NoESw3OA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883B3606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NoESw3OA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87BD11F000D9;
	Mon, 21 Dec 2026 13:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859091;
	bh=eejYvEszLGu3JZUujOYQxH8YCxCKL98krYSX5HQJxQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NoESw3OAIEsoqbVWKJGpA96VpuTGldMW5o2kpFk2nOTtCCg1a4yaYlUz9j5f7SCH5
	 emtFsVNysyRgnL+W8V3CgZD55ADXZp73FXRWYb0txfzFi5KCfxFsKMPNYXXiB9UdPk
	 mRvJd1Bs+GsizsIuOI+WjA6f3X/1wrOYjFwNR2Z4+doMfSarBNIGJUxPRI5430aJrZ
	 eOQbNgWLxJ7CS/GrsAU0qJ6PI6JbgheS5LvbCKBYTWuAvykZzXd/dXnABHA7h5II+h
	 M3l2S8RlEpb8hBxEQ88wmszRlVMI8SZsAsjgQK4Q4GEUAKrA7XdMfxnHru0EhLhbcP
	 vvGV3NK8hOhLA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Priya Hosur <Priya.Hosur@amd.com>,
	Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] drm/amdkfd: bound APU available memory by host available memory
Date: Mon, 21 Dec 2026 08:18:09 -0500
Message-ID: <20261221130646.2646441-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122035-itinerary-tutu-0298@gregkh>
References: <2026122035-itinerary-tutu-0298@gregkh>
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
[ sashal: replaced adev->apu_prefer_gtt with (adev->flags & AMD_IS_APU) ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index 318d731bf9ecd..d588f584f1fba 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1716,6 +1716,16 @@ size_t amdgpu_amdkfd_get_available_memory(struct amdgpu_device *adev,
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

