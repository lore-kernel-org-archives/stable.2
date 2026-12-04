Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344081;
	b=dmEfH02xcEOTS7rXlYs496Krj+KMIFkmF4jKBYE3GwOoVBJBodje0ggg/lTnP4w99PtZ
	 AG4RWHubYQOcfhpb9H1BG8nqxPFdtjVQubAZI6xpbN27eK/+Y1Jb5AqjwmfeKKXMSvuXD
	 FR0voyQ6ac/XelEJh12RG26ToNeqKc3psD6ya2vZT/upF2V4IEZ8d/AS43lse43JnbeT5
	 b41sk0jvSS+SLNOzrQuMW0EvFn5UB4a5HAEkxAHRrnVbi/mY1z+Bbt6YsW6BvJlKk1Zpv
	 NuWhLQe/B+DdEXcPPMy59/A/YiN7fxFTenEuGx3eR0XboRtRfgiArjCUQx6GodIFmHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344081;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KZoV6D2Z0oELgfAcfd7asJQoxT+oDYdM6A5j7lwvOEc=;
	b=01dlEjGM6Jhvc7GAgeK5MLnGdJQQS6Q+4XhXey+HIjD/l01AkJuFqA8zp5c6gXY4f3QZ
	 XX5x4hxyPhb5xl61533ZBDDgAy6JYB7q8OvJAG2wuqTCU4T3wOr272E7AoscErw0cSlFz
	 4j4NEVyKkHVr7wgealR0IHq8aRQVBMRGvHpAJlPd9lqW9gVkJIG1No0lPtkYtQguLNNuu
	 ehu+ixFnYiU/JYVCKgnZFKjCtJWeACxjSWLer2MD5ET1CteiecXLa5PbWRacn6pn5wqlF
	 MV/CiKq3pcHycXKTYSiGupY1/sQ2s+QkZsNMmNYOZCip2TNubYRUlRZ5Kn82TM+KFUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtmKjLYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DAF606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtmKjLYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01D71F000C2;
	Fri,  4 Dec 2026 00:28:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796344081;
	bh=KZoV6D2Z0oELgfAcfd7asJQoxT+oDYdM6A5j7lwvOEc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RtmKjLYki69LsSvZhuEZDCJSj9QguLGYyDutqIsPhdqjTgPwFSJ3e+jhw/AnNdLG0
	 Vj6Qlo+sdOA6G/pC0U8BcAym2AXjSu4xFt0RPEHMAa3kHBmqdm6OTymApnCtTYEq4P
	 NabJiSmjR8FNAsUhz6wbjcmEq2W+cXNs5vLeUzy2SmZeLCIayTErXTnH6xIODmdxYf
	 h9qs/DSXxSW4SeP/ssqSmJ2p2WQB8dKnS74OUdtC1E8mVhmyRMyXOGnnJ9CbsnRBTJ
	 D6GdvRd+K+GCjOl184SuqLxQx6jj0Hz0Z/8kwv6Ric1BSfmapoLx0l2CZQxmzEa8b1
	 1m7AOyYuHqfaQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] drm/i915/psr: Clear CFF state on flip flush
Date: Thu,  3 Dec 2026 19:27:59 -0500
Message-ID: <20261204002744.1451964-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120246-vastness-cider-e4e5@gregkh>
References: <2026120246-vastness-cider-e4e5@gregkh>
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

From: Jouni Högander <jouni.hogander@intel.com>

[ Upstream commit 9bf9ced37e60a6c947a481385cd9ed919f14cf36 ]

An ORIGIN_FLIP flush can clear the last busy frontbuffer bits without
running _psr_flush_handle(), leaving the CFF state flag set.

Clear CFF state when no frontbuffer bits remain busy, and queue PSR
work only when inactive and not paused.

Fixes: 805f04d42a6b ("drm/i915/display/psr: Use continuos full frame to handle frontbuffer invalidations")
Cc: <stable@vger.kernel.org> # v5.19+
Signed-off-by: Jouni Högander <jouni.hogander@intel.com>
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Link: https://patch.msgid.link/20261102100051.272137-4-jouni.hogander@intel.com
(cherry picked from commit 233e3453eb705c0434f6f8467f211f0250c5832b)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
[ sashal: Adapted the flush path to this tree's older layout by adding a rearm: label and moving the queue_work there, with flip and cursor branches jumping to it only when the flush touches this encoder's pipe. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 34 +++++++++++++-----------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index ebade0f4e70ba..d3a5ab547b463 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -3502,12 +3502,6 @@ static void _psr_flush_handle(struct intel_dp *intel_dp)
 
 	if (DISPLAY_VER(display) < 20 && intel_dp->psr.psr2_sel_fetch_enabled) {
 		/* Selective fetch prior LNL */
-		if (intel_dp->psr.psr2_sel_fetch_cff_enabled) {
-			/* can we turn CFF off? */
-			if (intel_dp->psr.busy_frontbuffer_bits == 0)
-				intel_dp->psr.psr2_sel_fetch_cff_enabled = false;
-		}
-
 		/*
 		 * Still keep cff bit enabled as we don't have proper SU
 		 * configuration in case update is sent for any reason after
@@ -3531,9 +3525,6 @@ static void _psr_flush_handle(struct intel_dp *intel_dp)
 		/* Selective update LNL onwards */
 		intel_psr_exit(intel_dp);
 	}
-
-	if (!intel_dp->psr.active && !intel_dp->psr.busy_frontbuffer_bits)
-		queue_work(display->wq.unordered, &intel_dp->psr.work);
 }
 
 /**
@@ -3568,18 +3559,15 @@ void intel_psr_flush(struct intel_display *display,
 			INTEL_FRONTBUFFER_ALL_MASK(intel_dp->psr.pipe);
 		intel_dp->psr.busy_frontbuffer_bits &= ~pipe_frontbuffer_bits;
 
-		/*
-		 * If the PSR is paused by an explicit intel_psr_paused() call,
-		 * we have to ensure that the PSR is not activated until
-		 * intel_psr_resume() is called.
-		 */
 		if (intel_dp->psr.pause_counter)
-			goto unlock;
+			goto rearm;
 
 		if (origin == ORIGIN_FLIP ||
 		    (origin == ORIGIN_CURSOR_UPDATE &&
 		     !intel_dp->psr.psr2_sel_fetch_enabled)) {
 			tgl_dc3co_flush_locked(intel_dp, frontbuffer_bits, origin);
+			if (pipe_frontbuffer_bits)
+				goto rearm;
 			goto unlock;
 		}
 
@@ -3588,6 +3576,22 @@ void intel_psr_flush(struct intel_display *display,
 
 		/* By definition flush = invalidate + flush */
 		_psr_flush_handle(intel_dp);
+
+rearm:
+		if (!intel_dp->psr.busy_frontbuffer_bits) {
+			if (intel_dp->psr.psr2_sel_fetch_cff_enabled)
+				intel_dp->psr.psr2_sel_fetch_cff_enabled = false;
+
+			/*
+			 * If the PSR is paused by an explicit
+			 * intel_psr_paused() call, we have to ensure that the
+			 * PSR is not activated until intel_psr_resume() is
+			 * called.
+			 */
+			if (!intel_dp->psr.active && !intel_dp->psr.pause_counter)
+				queue_work(display->wq.unordered, &intel_dp->psr.work);
+		}
+
 unlock:
 		mutex_unlock(&intel_dp->psr.lock);
 	}
-- 
2.53.0

