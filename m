Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116674;
	b=aenHfhK6chqSJdVMCoSmEQ9nXBfzMJGwT/wd2RALQr/giYa/Usckg3AZM053duvqXKxq
	 cbaYOTQwx8pyd1WguC3vU89ZKCE/N1wr4MEHz1Wcni6BGWAz1++MVvVylkJRFn+uXTBkM
	 zh67rU4JLl7rCc+CnPmyYc8twlB4qY0cvwdOqYKapZlV49nS8tMe9thOG0aLv6k94NeHz
	 9loPmLjhaDHQeFxX1yRZpNo+IY3eZgoIGuIx/jQUyKeivkHU1IX6ZK924iDq3onrzWmxj
	 yn3m/B4TQmmzrVjiHj2d4aLYD6SPJL0pflA0RYB330/Z5oFDqOvCiffDx347pqOV4Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9o2JgsckZYIuPWEYJ68yaNsVx1MTs7HxEV9cN3pPkCY=;
	b=MHjcrY5hW2Pex2Jaf3Wwen4ywYswUp4BbXXZmdXA8M5HEbj0oDGdIJIA+kY/DItA2ISI
	 iWw4i7xyLqW3ZPbuucBOw6SHFY0VGTcG6Qq8IyEdBpTadHE+bJSiL7jCV2u6yo0KDm6v7
	 QnJALkIIj1bwYJrYLFIJqgTu19n361Y8727GkY03LUb7YD4HdAkFuutimXoUs4SFNrUXh
	 KCmYY129/cuYqW+gMqAMOkRZao318PpXLqfjDW0zbjBZ3XWcwdoCKEgOduPU64IVX5qao
	 BIhzNiTat6HwVpYtUl/s8GvoNJiROGqT2B/0hCvx+ebXniDtiEdOdp5QFtRgEs5IviA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0Rvr4KL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9874E606A325;
	Tue,  1 Dec 2026 09:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0Rvr4KL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E812A1F00919;
	Tue,  1 Dec 2026 09:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116674;
	bh=9o2JgsckZYIuPWEYJ68yaNsVx1MTs7HxEV9cN3pPkCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y0Rvr4KLRX+2yPsovdT1e/TSKSl0ybMFzL9RiBNcrDIL/FPZCw/cytDAmzW3iwFxI
	 aKmOTVk3VmZFeUZM5St2dMdMG+7SH+vaCWZJo+Z8+Mr/80RcD/PIstvn/VwW/GaqsJ
	 oTA7HBEXp/VPsgDX7myvuag57L8Zg7Gkn5S7hRVbPLKyNUgoPpFHPzmaVkWJBvzgfK
	 OZPQ7K0XkpcrsEZ91WTS9JCvHo9hprExII1W0THNYOchVOYJoi1bgD4zjNBSHfnX9l
	 ziZF2Lg2oUzcQZBj4uBMDySFSTD3mHty3UWBQhchO0DYSBQgh1V06XUrRqK62XG1mA
	 QRrP05gqklyxw==
From: Philipp Stanner <phasta@kernel.org>
To: Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Matthew Brost <matthew.brost@intel.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
	Shahyan Soltani <shahyan.soltani@amd.com>,
	Ruslan Vagner <rusya92266@gmail.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Gustavo Padovan <gustavo.padovan@collabora.com>,
	Chris Wilson <chris@chris-wilson.co.uk>
Cc: linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	amd-gfx@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] drm/amdgpu: Fix timestamp misordering
Date: Tue,  1 Dec 2026 10:17:13 +0100
Message-ID: <20261201091712.716354-5-phasta@kernel.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201091712.716354-2-phasta@kernel.org>
References: <20261201091712.716354-2-phasta@kernel.org>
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

dma_fence timestamps could so far be written and read without any memory
ordering, a bug that presumably got overlooked because x86 is strongly
ordered.

The current misordering allows for the bit DMA_FENCE_FLAG_TIMESTAMP_BIT
to be read as true before the union containing the timestamp actually
gets the timestamp set. Thus, amdgpu could interpret the list-head
pointer in the union as a timestamp value by accident.

Fix amdgpu's manual timestamp evaluation with test_bit_acquire().

Cc: stable@vger.kernel.org
Fixes: af0b54167009 ("drm/amdgpu: Convert to common fdinfo format v5")
Signed-off-by: Philipp Stanner <phasta@kernel.org>
Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
index 2f0349233695..415f23aa08a0 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
@@ -177,11 +177,11 @@ static ktime_t amdgpu_ctx_fence_time(struct dma_fence *fence)
 
 	/* When the fence is not even scheduled it can't have spend time */
 	s_fence = to_drm_sched_fence(fence);
-	if (!test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->scheduled.flags))
+	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->scheduled.flags))
 		return ns_to_ktime(0);
 
 	/* When it is still running account how much already spend */
-	if (!test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->finished.flags))
+	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->finished.flags))
 		return ktime_sub(ktime_get(), s_fence->scheduled.timestamp);
 
 	return ktime_sub(s_fence->finished.timestamp,
-- 
2.56.0

