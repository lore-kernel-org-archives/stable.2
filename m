Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379867;
	b=vKItjYjoz4uTaKmhCPYPk/M7Dw9MuYMIWq9VLhGhu5L8AHPbl2irPQIxeu1dPw32Ja8x
	 mDdtZ1MpbzqZhhmkixypVD88//YEpEnLPYLcSmHUIOq7bmNW9IDIuO1VreaKKtwjCOlDi
	 TXpttS7qVNXjVolgkx1aoGqXo0Ohfc9HiGrUa3vZ4xmVz+a/NUhZq/m5DnJ4DJdf19513
	 qntZQtBQUT1IFNsJAPxzRNk+qSZbhIQbyByXEgesC6ImeklkEuXHn0BQCQzszPmf4IVfN
	 uQKj3zJ9HUoLMz03aYD9gR3jlOdjYGr0jc3sukOy/z1HtEZndM4WVIKH/HvVCXmBPqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4Yb+WqYhhh35cjGEQGnKTDKcHXSJU/swMHfu9KnX4tA=;
	b=UB73mpkDsc6q4tIy4scB23rgqNrGe2RF2KtGBPCdvjrGOzPqqZmeormfRdebc1I90S3n
	 R5XabvjHXS60g6bZlscVQeBcqWpr/4ZLmOEQsT9HgLGgdIWVAJh74+ERbMx+0+zXN9def
	 cIv4p3SPWDYtHgXSx7Ds/faJKazzVLwT1aFBpLQnNkoqt0RB8AZZ8Oev6vJsCT+7dXWpX
	 HE1BprUG27CDc3mRkiHh8vWLQT/Xi5DTioX5Y0STNzWJoEYtwC9PQ66JihvjYnOWM4vtr
	 dLguvo7JqFh5K02RolBpfcBYsyS6yFj7N7TljZgAPc4dP7kDjL85bfL2Gl0GTXMFARw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EckXl3z0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46F1606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EckXl3z0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B431C1F01562;
	Wed, 16 Dec 2026 00:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379867;
	bh=4Yb+WqYhhh35cjGEQGnKTDKcHXSJU/swMHfu9KnX4tA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EckXl3z0lXFk8Od7d/HHGRij7Wqj7lZ7JkHRefSmG3PYt38mZW3FMaDt1OL9Qi0X9
	 rZd4YnbcBrLe22pGOw1t5TZDPahgp1QSsCPYgO4NXNixubUaBy8oFih+pqGTFB7ESK
	 SDMbCaIf+V9CRZG+bKlLIrLQIrWIhSDOuuHwb+tiQ3BgEij6IuCucE4zorug2xIAg+
	 2bAd9WOfh4ONZxLvh5u9Cr/wCMGwPWVQ8UWleIfhY+kEVPOuTxfKSCB0OyqlvHMM7K
	 JWGops0L6u1LJzi3a2gw8e2jqnAiqNsg0NPpkfC4rjupnc4vKpNLT2q50BTOrL6xcB
	 1tPTWloL3jbkw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Philipp Stanner <phasta@kernel.org>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] drm/sched: Prevent overwrite of non-existing timestamp
Date: Tue, 15 Dec 2026 19:11:05 -0500
Message-ID: <20261216000958.657503-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121535-public-obedient-7ff3@gregkh>
References: <2026121535-public-obedient-7ff3@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Philipp Stanner <phasta@kernel.org>

[ Upstream commit a18ae57cfd01f72fbab3182d7c034956694bcd55 ]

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
Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Philipp Stanner <phasta@kernel.org>
Link: https://patch.msgid.link/20261201091712.716354-4-phasta@kernel.org
[ sashal: Adjusted context because the timestamp comment was still outside the if (next) block. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/scheduler/sched_main.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 9a80d01152672..4ddf22d09c82d 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -1094,12 +1094,23 @@ drm_sched_get_finished_job(struct drm_gpu_scheduler *sched)
 
 		/* cancel this job's TO timer */
 		cancel_delayed_work(&sched->work_tdr);
-		/* make the scheduled timestamp more accurate */
 		next = list_first_entry_or_null(&sched->pending_list,
 						typeof(*next), list);
 
 		if (next) {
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
2.53.0

