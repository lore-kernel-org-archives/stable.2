Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344805;
	b=YOjNEnGBfBdRqpSgfqmmZ/TuZFwcirlFT7y32p7h+oK0HYScwGpJ8ERwqy1gAoqjJGsj
	 /BZVliMp17lANkZlgfMY19TpDw4V3xhSMhJVdPI4vepPJO3XtUIAhQEhf2OhtCfHUL2f1
	 OcrcDa7od1Rz1g6hUW+AKsCX/DpzSp70gWRFe2DbYtFVsuvmn+wE1BBXns9H9fjUDcC4l
	 MrTbPKseQ2MS7JuVx9j8jGuol4RQgsoEFHZmNpKvHewZ3pSEP4dwSRkMPHD0ftFmFlqH0
	 bYLbp+StfJlEO+OnXNcU4YES8skvQJAgcQBdHcGH4sfWbs0Qegp8KSRo95+gRLosq3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4AKqbZamgMZTLdgqMhu64rqYmxLy7uJJYai4jrRqcpw=;
	b=x085k85D3AYHxiSK71mQNrB20p6xHcyYx1o/vXti9G4PMKeil/AY3QE/1xCVaLBZCqOi
	 zyE0KVyW5uslYr2aYl9Fb1MpNZdS3FqyiA0D2DHMmt6K47yGHAGknvmeA5eVjGgo8/IUO
	 gpx5BYOsnJpNGlRPBwFZXozEkPpcGX6y1o/H15IQKdH0fijjOO/4XYNRulQE6/L51jS/Y
	 9IaLd+08W+l+uF6TLL7RTIesSvloBMH6XYRcQQJv0UBycE20IgLlzf0+s4ayxVuDa0JH9
	 m7brmu9iN37H2z8Mj4KMbxsPrUklu2OfGFfMSubszlcrqSPoxRWGuqdwpcb9J44E4kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBsa56WM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2358E606A680
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBsa56WM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C8571F000CE;
	Fri,  4 Dec 2026 00:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796344805;
	bh=4AKqbZamgMZTLdgqMhu64rqYmxLy7uJJYai4jrRqcpw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EBsa56WMT60w7gcuewPJCakDuJupK3zvEP1HUGvKeQw4l0MuL3/O94VySmmTiLPK1
	 6tJXUhqUysaqopGfUqAjdpVhZGeY1catvGPFuWBMwG7HVL14XxiSjNtNbCdAA14SAz
	 MvoBfytM+gtHMpNFxD6M018b+9CrNU74oUQM6GvTdowvkwJCgIfor8Q7lOVVM9XCga
	 0LwCJeeD1vR8QHPEAU+tquxsbkQcx6zhXokwIBuWW9zBMcGc8PZjRY/7YVg/F6PWcc
	 +mcQstRLtMZEKmNRb0Ni/QGp/z+PbFLQegI4NQgkaFgmexIqGeAE/FNFjiVsnNZqtS
	 ZoqfX2PQu/K8w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lucas De Marchi <lucas.demarchi@intel.com>,
	Sai Teja Pottumuttu <sai.teja.pottumuttu@intel.com>,
	Matt Roper <matthew.d.roper@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 3/4] drm/xe/query: Move timestamp reg to hwe_read_timestamp()
Date: Thu,  3 Dec 2026 19:39:59 -0500
Message-ID: <20261204003940.1506323-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204003940.1506323-1-sashal@kernel.org>
References: <2026120218-riverside-pedigree-b26f@gregkh>
 <20261204003940.1506323-1-sashal@kernel.org>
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

From: Lucas De Marchi <lucas.demarchi@intel.com>

[ Upstream commit 5c84985b07acc0fefd2d619c0bb03eed18f769b5 ]

__read_timestamps() is actually reading the timestamp from a certain
hwe. Use it as parameter, move register declarations to be inside that
function and rename it.

Reviewed-by: Sai Teja Pottumuttu <sai.teja.pottumuttu@intel.com>
Reviewed-by: Matt Roper <matthew.d.roper@intel.com>
Link: https://patchwork.freedesktop.org/patch/msgid/20241011035618.1057602-2-lucas.demarchi@intel.com
Signed-off-by: Lucas De Marchi <lucas.demarchi@intel.com>
Stable-dep-of: 65ef9dec511c ("drm/xe/query: Use ordered clock reads for engine cycles cpu_delta")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_query.c | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_query.c b/drivers/gpu/drm/xe/xe_query.c
index 838e79e749884..f2b50d37f5ba1 100644
--- a/drivers/gpu/drm/xe/xe_query.c
+++ b/drivers/gpu/drm/xe/xe_query.c
@@ -85,16 +85,13 @@ static __ktime_func_t __clock_id_to_func(clockid_t clk_id)
 }
 
 static void
-__read_timestamps(struct xe_gt *gt,
-		  struct xe_reg lower_reg,
-		  struct xe_reg upper_reg,
-		  u64 *engine_ts,
-		  u64 *cpu_ts,
-		  u64 *cpu_delta,
-		  __ktime_func_t cpu_clock)
+hwe_read_timestamp(struct xe_hw_engine *hwe, u64 *engine_ts, u64 *cpu_ts,
+		   u64 *cpu_delta, __ktime_func_t cpu_clock)
 {
-	struct xe_mmio *mmio = &gt->mmio;
+	struct xe_mmio *mmio = &hwe->gt->mmio;
 	u32 upper, lower, old_upper, loop = 0;
+	struct xe_reg upper_reg = RING_TIMESTAMP_UDW(hwe->mmio_base),
+		      lower_reg = RING_TIMESTAMP(hwe->mmio_base);
 
 	upper = xe_mmio_read32(mmio, upper_reg);
 	do {
@@ -155,13 +152,8 @@ query_engine_cycles(struct xe_device *xe,
 	if (xe_force_wake_get(gt_to_fw(gt), XE_FORCEWAKE_ALL))
 		return -EIO;
 
-	__read_timestamps(gt,
-			  RING_TIMESTAMP(hwe->mmio_base),
-			  RING_TIMESTAMP_UDW(hwe->mmio_base),
-			  &resp.engine_cycles,
-			  &resp.cpu_timestamp,
-			  &resp.cpu_delta,
-			  cpu_clock);
+	hwe_read_timestamp(hwe, &resp.engine_cycles, &resp.cpu_timestamp,
+			   &resp.cpu_delta, cpu_clock);
 
 	xe_force_wake_put(gt_to_fw(gt), XE_FORCEWAKE_ALL);
 
-- 
2.53.0

