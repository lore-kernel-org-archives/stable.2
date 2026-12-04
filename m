Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344804;
	b=Cq83F+lBqk+e1MSjcx3a7u87ZhGcnY9lio46WKm55LXIT57UuWRa3IqFLi+C96C7C/Td
	 Z4hiVH83ATsIUiE22h5MvaZM/80uG+J8EsP6C8R9f44jdnrOKK+JWMKq8tBAGa6calq80
	 brjOlDDb0so4ClcapiukX7C2/c5jh/0RF6sngtuedrgkjwrRmdGute13foXwWSjMgHs/o
	 L+/mYZqHQIBUKv3bQ6tLbkH0IG5i2W+l6z1xO60O7Is/QkX2UAZnQB35yQOq4/i3Nyvpt
	 06FjjehebeRtgUCtuC4j4x8+ZhzXao5RAmj9YO40SAp9Xln4W2AiMgbTTbfiZusAseA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ktmDQIXXGoOmb9hKyv8wxBM7VRa57fsqASbQWxHhdj0=;
	b=YK2fDXZOYZGDs0vq03InAIGMtKsrk4ykQIHELl22udra7wke0fRkMMTMmrPqYgiTRl1D
	 JU33xcixYV8YO6CUsmaOSA9NvrMYBgyLpypwmQpZxei6R/JQTFDaNvKm/oOcHnm0eIHZR
	 20i8mz1shVcr1T7+qdgYwbGFip63CE7aqHeyzSYq9WUtAJco+XWpiTU2yorP6XWuNZo5P
	 oMIMdUwGzYaF9zU0QNB1WkqPYbCOgLLX6zpN2aI47XY8kUfBhvtYw6uSyLWceH+WC0iZ2
	 b2CIsp6YvaGsKWko3eJ5AzKshiAWPhyOCwSTRGPTYpQAPQG7Mp2AAii8/Cb42rZ7sew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUOAXPER;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4D5606A338
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUOAXPER
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 672EA1F00934;
	Fri,  4 Dec 2026 00:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796344804;
	bh=ktmDQIXXGoOmb9hKyv8wxBM7VRa57fsqASbQWxHhdj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EUOAXPERhIY70JUIc2eQKiDiH/r6ffioxj0xXY6ukess/yc0aUfXcD7cIMuVBOkru
	 ajbdpx9RbG2pQ4ZaETwg3YM7v5IpDPKGDY9ucSICVuT/WmSJLqNDLZw5w8LrQkrWlx
	 i4PoHmA7IRWaOrIijzI3J6sywABOOClz6k1sbACziI04YY0MASHFTc7960xcVK5L8Z
	 Dv6I0sX/C8ioBLikbmpbhi+zyxntr7iKThF+TRblQvHEGY4KNeBxII3S1ugRRsalRy
	 DGdsg8Q36A2ImvbXyZAoKRaeeMSQWZx6rRwlJNSYkf0AkPbcDpb0uVDQbs7LbDv82z
	 ZaXso6PKKPf+g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Matt Roper <matthew.d.roper@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/4] drm/xe/query: Convert register access to use xe_mmio
Date: Thu,  3 Dec 2026 19:39:58 -0500
Message-ID: <20261204003940.1506323-2-sashal@kernel.org>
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

From: Matt Roper <matthew.d.roper@intel.com>

[ Upstream commit b6f2f7be3a22b8cd05d10b0d79a8244c5077e480 ]

Stop using GT pointers for register access.

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
Link: https://patchwork.freedesktop.org/patch/msgid/20240910234719.3335472-69-matthew.d.roper@intel.com
Stable-dep-of: 65ef9dec511c ("drm/xe/query: Use ordered clock reads for engine cycles cpu_delta")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_query.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_query.c b/drivers/gpu/drm/xe/xe_query.c
index 46e37957fb493..838e79e749884 100644
--- a/drivers/gpu/drm/xe/xe_query.c
+++ b/drivers/gpu/drm/xe/xe_query.c
@@ -93,16 +93,17 @@ __read_timestamps(struct xe_gt *gt,
 		  u64 *cpu_delta,
 		  __ktime_func_t cpu_clock)
 {
+	struct xe_mmio *mmio = &gt->mmio;
 	u32 upper, lower, old_upper, loop = 0;
 
-	upper = xe_mmio_read32(gt, upper_reg);
+	upper = xe_mmio_read32(mmio, upper_reg);
 	do {
 		*cpu_delta = local_clock();
 		*cpu_ts = cpu_clock();
-		lower = xe_mmio_read32(gt, lower_reg);
+		lower = xe_mmio_read32(mmio, lower_reg);
 		*cpu_delta = local_clock() - *cpu_delta;
 		old_upper = upper;
-		upper = xe_mmio_read32(gt, upper_reg);
+		upper = xe_mmio_read32(mmio, upper_reg);
 	} while (upper != old_upper && loop++ < 2);
 
 	*engine_ts = (u64)upper << 32 | lower;
-- 
2.53.0

