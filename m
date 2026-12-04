Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344806;
	b=EC/nTyJyLla4JWn8Ht2ZhRnYtd5k3t8uzhZoLTR+Eds9HFKJ7GhtVfSczGHBQvgwtz4y
	 7wVX+st/wxs7zVFgF3fmGbKWts/HuLSZRyqVR8OsOWvyD66RIVE8NXaKyks6gmMc/cbSw
	 0WchiBLxreyiysg3UBAAOnkmHlBMvezODNQAyRQbUx0lhh/xNZFkrG3sdMbph6cg+R+Dq
	 3XPkCpObh7POPeEDzvjUodAPN3bman9AxKBwdo9V5dDYE0Eh24c37+G+02Kv9yzbT6I4Y
	 Njh/SY+71nYs0OV0LBDHfTlSbABi7wTgl6GozdIOxofNajtJ6qbKO4KV57kmjc/eRCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344806;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8UXD1vt51e9S5UCbz+xPo9hmshKlV6UaxiyxLxT0D50=;
	b=qQY0IlQ4gSIplNxRU4/2yjDu/h8l3pYw+m/M8+YdbbBcDft2Gl+6E3QxWReKvGIDINi8
	 lxLAHSgJer7SPgo5WOyKaF/9GMOJI1yvSFLR6AYbqzIhQ5JEZxOyuXLlV3yG95KIAfj7b
	 y1ENYq8Tw0X115CmwgQwZb9oYJsO+8mtsfatqLRJVPiv9OGc5K0kWah0TYOH+gRbNnRSH
	 coOsVSFydLUHmLLUPz8tnaouGyXSk5KPdBjGf/18YDBksergcDK31dD65PSMVEIsQIkQT
	 Rq5Ke7NTq+qAE/71EbveMa433DeZ4ZwsR+epKt61XBorWIuxINN6BeUAISDXqFno0Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaOA+dHP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61191606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SaOA+dHP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DAC51F000CE;
	Fri,  4 Dec 2026 00:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796344806;
	bh=8UXD1vt51e9S5UCbz+xPo9hmshKlV6UaxiyxLxT0D50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SaOA+dHPV/mIoRZ6C1ZwrERn3MYsF1PP3KEOEOgD0c2ouvSIMuV/72+PE5RBhyV5T
	 P7u3sIEiXba+T4KWNDB0X+sZGTLs1/bvseG6JS/3vUCQmmaspRQFXj50IrnrF/AGxf
	 k76zaKqC2n6b4A9YcnaXGF2yMJ1dlZfOZw4/7+x0kHeugr85jbwvxJBODMTOsNBc4E
	 eBQNVafUPCJ2FPeVZ227I4y8bxx2b7gPC9WlNcP4OaihSOGD5K4h29crsEO2S+Yljl
	 0PlO7aCHCpE/aNfwZ7RxmV7cRlkQqmiQThdEJ2sMqvghz4rb/6jh0CDURvepTaMHA2
	 hPfdDUF0zy7yA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sanjay Yadav <sanjay.kumar.yadav@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Aleksander Czerwionka <aleksander.czerwionka@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 4/4] drm/xe/query: Use ordered clock reads for engine cycles cpu_delta
Date: Thu,  3 Dec 2026 19:40:00 -0500
Message-ID: <20261204003940.1506323-4-sashal@kernel.org>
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

From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>

[ Upstream commit 65ef9dec511c018bcbe5993e9749c52c26e573e2 ]

cpu_delta is meant to bound the time taken to read the engine timestamp
register, but it is measured with local_clock(), which on x86 is a plain
RDTSC that is not ordered against loads. Either end of the window can
thus be sampled while an earlier MMIO read is still in flight.

A reproducer looping on DRM_XE_DEVICE_QUERY_ENGINE_CYCLES on BMG reports
cpu_delta as low as 18 ns, while the MMIO read alone takes > 1.5 us.

Use ktime_get_raw_ns() at both ends instead. Its clocksource read is
ordered (rdtsc_ordered() on x86).
With this, the reproducer reports min/median cpu_delta of 1567/1745 ns
and no short values.

Fixes: 7793d00d1bf5 ("drm/xe: Correlate engine and cpu timestamps with better accuracy")
Cc: <stable@vger.kernel.org> # v6.8+
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Suggested-by: Aleksander Czerwionka <aleksander.czerwionka@intel.com>
Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
Reviewed-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Link: https://patch.msgid.link/20261111090401.975803-2-sanjay.kumar.yadav@intel.com
(cherry picked from commit 146dec4ce1f0794fefe5ad1d549655745358b515)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_query.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_query.c b/drivers/gpu/drm/xe/xe_query.c
index f2b50d37f5ba1..f48abef2bb792 100644
--- a/drivers/gpu/drm/xe/xe_query.c
+++ b/drivers/gpu/drm/xe/xe_query.c
@@ -6,7 +6,6 @@
 #include "xe_query.h"
 
 #include <linux/nospec.h>
-#include <linux/sched/clock.h>
 
 #include <drm/ttm/ttm_placement.h>
 #include <generated/xe_wa_oob.h>
@@ -92,13 +91,14 @@ hwe_read_timestamp(struct xe_hw_engine *hwe, u64 *engine_ts, u64 *cpu_ts,
 	u32 upper, lower, old_upper, loop = 0;
 	struct xe_reg upper_reg = RING_TIMESTAMP_UDW(hwe->mmio_base),
 		      lower_reg = RING_TIMESTAMP(hwe->mmio_base);
+	u64 delta_start;
 
 	upper = xe_mmio_read32(mmio, upper_reg);
 	do {
-		*cpu_delta = local_clock();
+		delta_start = ktime_get_raw_ns();
 		*cpu_ts = cpu_clock();
 		lower = xe_mmio_read32(mmio, lower_reg);
-		*cpu_delta = local_clock() - *cpu_delta;
+		*cpu_delta = ktime_get_raw_ns() - delta_start;
 		old_upper = upper;
 		upper = xe_mmio_read32(mmio, upper_reg);
 	} while (upper != old_upper && loop++ < 2);
-- 
2.53.0

