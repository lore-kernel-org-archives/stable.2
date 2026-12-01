Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116668;
	b=AnlpZ57U6cZdXX4FBqTi9NmQJ+Yp+ivOrFqHbEmPj4hRFeC/r5jrPMkTbLbJBOqnByIl
	 SaMKYLv2hALmaW0GB1FZQik79ifrYFUj7ZXUPs1CKf7Katg1eU80RnMtGNkuWHV+9o8LV
	 M8cozPPlLIHJOB25CIdNR+RO/w3aWYH3E1FXAXpA68G+JIDcx5irUzXC+Fh3+Ydp8/cvV
	 yaFCvfJ4CRSx4nsZ9PGFFMIweVBXgNcvgeqXNqot8/mqtRZI6G7YenFaC2U7dDfepf62h
	 VYOEcFboQZjaXk6yGIJBtw//8hHmsOvAUdlifeDKMRMXS+49Ugm7MfdPZ4gE4zi6jxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hx61BzasXnL/H+12UUyj83jFtJ0OcvJYIhpc+jg3DFk=;
	b=q3LN2zBcH+XakNBuiunBJ1+Fc2AcDARcYD/BSafOqQRmJuH3IVt0U3PXcW/YIaGsqMUG
	 Qk9kICawa9bEieabUNMfcGCCrYt8EC2SgFIfVCIWiFAXf9DrPNdwOQT55E9CZltWV3V/c
	 0xT+zDQIbzd4XS4LGAcwogN9B/9L9Atii+sO4utZymhhEk6y4r49TNAbPzXfi4E1p6Eas
	 HnXvdLUq+kiXhI4Ep7yscVgNhumnwPRxhxrHp5c4N8+mqCzMqcjcZ0RSNZwffscymnSCO
	 fciQPy0KRAdSf0XhlTI8o4RX7CwoRlzO7RDBFfXZ50M6/izBA5Ia5nrLUAcg56j1k+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXeGfmCj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84671606A69E;
	Tue,  1 Dec 2026 09:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXeGfmCj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92C0C1F00924;
	Tue,  1 Dec 2026 09:17:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116668;
	bh=hx61BzasXnL/H+12UUyj83jFtJ0OcvJYIhpc+jg3DFk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HXeGfmCj2Xlu+kMbS5gsguG6UuxvtLUu5v9qtwm2VAbJpULB8+BzU/NF/KUmqAN0f
	 2YxxW2sWUfnTcSmKQnd1n2tqtYWH+2wlsnblN7FIk5+VGowbnCTJs4rA/LRRuw1eKi
	 qkSx1tZP6eK+5MXDSAImmA8OkhhYAmI7KdGTMDbeDFG/cjvJ9XL/SHhDO5LALoyrYm
	 1n9cmDE8W8IiPYZ0acDbcgH7ogpVAN5j28aOJK0eG4brQD1FZcJGAGFriAMAeuX2Ng
	 Xex/5UcoZpKDYyiQYkAKodv8KFerjMpxGJX17WM+E0aYrBQAkI4mV/E/pj+QDjgjQI
	 4lTGcLlHsgtjw==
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
Subject: [PATCH v2 2/3] drm/sched: Prevent overwrite of non-existing timestamp
Date: Tue,  1 Dec 2026 10:17:12 +0100
Message-ID: <20261201091712.716354-4-phasta@kernel.org>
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
ordered. On more weakly ordered architectures, however, bugs could arise
at any moment since this is UB.

The current misordering allows for the bit DMA_FENCE_FLAG_TIMESTAMP_BIT
to be read as true before the union containing the timestamp actually
has the timestamp set.

drm_sched currently (sort of illegally) overwrites a fence's timestamp.
To do that somewhat safely, you have to wait for the timestamp to be
present, otherwise you overwrite another member of the union whose
memory the timestamp shares.

Ensure correct ordering in the scheduler's timestamp evaluation through
test_bit_acquire().

Cc: stable@vger.kernel.org
Fixes: f7fe64ad0f22 ("drm/sched: Split free_job into own work item")
Signed-off-by: Philipp Stanner <phasta@kernel.org>
Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 drivers/gpu/drm/scheduler/sched_main.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 99252674e266..1a40a3549d7a 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -928,8 +928,19 @@ drm_sched_get_finished_job(struct drm_gpu_scheduler *sched)
 		next = list_first_entry_or_null(&sched->pending_list,
 						typeof(*next), list);
 		if (next) {
-			/* make the scheduled timestamp more accurate */
-			if (test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT,
+			/* Make the scheduled timestamp more accurate.
+			 *
+			 * TODO:
+			 * Stop overwriting a fence's timestamp.
+			 *
+			 * test_bit_acquire() ensures ordering so that only
+			 * timestamps that are actually present already get
+			 * overwritten (timestamp is a union).
+			 *
+			 * The counter-part of the barrier is located in
+			 * dma_fence_signal_timestamp_locked().
+			 */
+			if (test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT,
 				     &next->s_fence->scheduled.flags))
 				next->s_fence->scheduled.timestamp =
 					dma_fence_timestamp(&job->s_fence->finished);
-- 
2.56.0

