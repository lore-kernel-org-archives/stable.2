Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249523;
	b=rH6Q5z72L4hio9pP7Z++4hzorVnZfhFUXsQNSZQhdg25ozvBoCBdsOJhVFYFBJQdfTbl
	 Mc+Xg2EAVu+yFUg29hPNdA+lrmRDQwp7aafor2Rpb1iPspD83omqfAzx2KwcRzVIj9K5v
	 GrHgU+o3yRI9ZmJzkvQyq5ReGSaspV2kemDpryN7ZXRORic/LtrOZ2DMchP3oesa4jN8Z
	 7Q6QJbLgHt5dRGlrLDq3PfKq6BxxjAPYow1QUozdJVsdgjeIWv1zOCzfDSTxrY3Y4PVUZ
	 yqKwB4Mv8GsNXQXGPJ/NnwB7oc0s6f1T1zIOGSGWjHyQ93WyMqjpUpxEIltDdwbY2NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249523;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IFfmBeI37+uDLzmkaz8r4f4dzsyRyMUC6DcDLaA2gFs=;
	b=tVcXERnDHHvkOb2kCdaVRpZsQbfwyNcczs3wF9Au23lm6XhaPjyMCllkhOLPJg7Y1Iff
	 4b6aS/pZjkcm6L+j3rzW46H2ktzGcg8xSgkP1PxWEE2x6Kn37EmjIjOq4t63m0KTIJkUK
	 2nGn8lyg12hI/iB9rqWUBKrJAN4Bx5gn+om0Id+jdY/hnkkHcMDpF63k7YE9FfpVaj6o5
	 lMu2DVum8j3moSgNV+Imnt99ZMo4n7Juj9bg+quQ8os+v2PRHjn6l0jTQbDhV06oN0eMQ
	 bf3JsZwmQycEe6BufKwaD+5uSqX9JYsFONMoilxPuG0/+uOburpxAgjxr64pRqY6dog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cwooper.dev;
	spf=pass smtp.mailfrom=cwooper.dev;
	dkim=pass header.d=cwooper.dev header.i=@cwooper.dev header.a=rsa-sha256 header.s=key1 header.b=Pvj6YRsu;
	arc=none smtp.remote-ip=95.215.58.223
Received: from mta1.migadu.com (out-223.mta1.migadu.com [95.215.58.223])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F75B606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 22:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F75B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cwooper.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cwooper.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cwooper.dev header.i=@cwooper.dev header.a=rsa-sha256 header.s=key1 header.b=Pvj6YRsu
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6Me6skmWBgRckYYmvO1XIVUwRtSYDb0jko4DGo/V22w=;
 c=simple/simple; d=cwooper.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796249519; v=1; x=1796854319;
 b=Pvj6YRsu6MSiFz7BWXXQUAF2DysWXlfqm9QPrSf+MZ7VvthUqqNWlB91lKBJoE54HlukgRZg
 vL7uzQUTSau3Bi1XgnN3XffoKB8fkAl0b76gZaS6HlKc8jC9i9/4yHiEmx+h2ha0k0UGTRigGVZ
 q3doWGfec4N8SyHysBdRkVTjPdHF0hFglu6PKnR0tsqzU1aTqNq5/uU2hr9Gh35XQCg8qvu8T9M
 PZC3UbZjfthUWOGhJxfFQG1GvL0rBoQEOzUDdThhNo2D/5GUt0cPRflfWjWLwSUyBE2mukp7hVk
 bxtpcFH/pHv6D+3xT5CZ3qM2BZFfDNJ/tSVYH+7Dz6oVQ==
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d56cc76bb5f537fc;
	Wed, 02 Dec 2026 22:11:59 +0000
X-Mizu-Trace-ID: d56cc76bb5f537fc
X-Migadu-Flow: FLOW_OUT
From: Cooper Morgan <ext-github@cwooper.dev>
To: stable@vger.kernel.org
Cc: Harry Wentland <harry.wentland@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3.y] drm/amd/display: Saturate refresh rates in v1/v2 FreeSync infopackets
Date: Wed,  2 Dec 2026 14:11:47 -0800
Message-ID: <20261202221148.1120643-1-ext-github@cwooper.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026120237-immovable-extrude-a2cc@gregkh>
References: <2026120237-immovable-extrude-a2cc@gregkh>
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

commit 76850a457474a629dc0ceffaafb3aed78ff5f469 upstream.

The v1 and v2 FreeSync infopackets carry the minimum and maximum
refresh rate in one byte each, and build_vrr_infopacket_data_v1() casts
the rate in Hz to unsigned char. On a sink whose range goes above
255 Hz the value wraps: a 320 Hz mode is advertised as a 64 Hz maximum.

Sinks that treat the field as authoritative misbehave once the wrapped
value lands inside their range. An MSI MAG 271QPX32 (48-320 Hz) over
native DP looks like a ~720p image upscaled to the full screen at 320 Hz
and runs its self-test pattern at 305-315 Hz, while 300 Hz (wrapping to
44 Hz, below its minimum) is fine. Capping the EDID range at 255 Hz, so
the packet says 255, gives a correct picture at 320 Hz.

Saturate the fields at 255 Hz instead of wrapping.

Capping v1 at 255 as a fallback was suggested by oystersuki in the linked
issue.

Fixes: 98e6436d3af5 ("drm/amd/display: Refactor FreeSync module")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/5988
Reviewed-by: Harry Wentland <harry.wentland@amd.com>
Signed-off-by: Cooper Morgan <ext-github@cwooper.dev>
Signed-off-by: Wayne Lin <Wayne.Lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 8f91c13d9a14085216725f60b55546fce5c2dd19)
Cc: stable@vger.kernel.org
(cherry picked from commit 76850a457474a629dc0ceffaafb3aed78ff5f469)
[ Cooper: Dropped the KUnit test hunks, since 7.3.y's
  amdgpu_dm_freesync_test.c predates the tests they extend. The
  freesync.c change is unchanged. ]
Signed-off-by: Cooper Morgan <ext-github@cwooper.dev>
---
I built amdgpu on 7.3.y (x86_64 defconfig, DRM_AMDGPU=m) with no new
warnings. The fix is the same on every tree, and I tested it on hardware
on a 7.2.13-based kernel: an MSI MAG 271QPX32 at 320 Hz shows a correct
picture and VRR works.

The companion fix 6a9d5e2f06cd ("drm/amd/display: Use FreeSync v3
infopacket for sinks above 255 Hz") also got Cc: stable, but please
don't take it on its own. It needs a follow-up that isn't in mainline
yet ("drm/amd/display: Store the AMD VSDB version for DP sinks without
Replay"). Without that, the v3 packet is never sent to DP sinks
without Replay.

 .../gpu/drm/amd/display/modules/freesync/freesync.c  | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/modules/freesync/freesync.c b/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
index f154a619b533..21165855cb92 100644
--- a/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
+++ b/drivers/gpu/drm/amd/display/modules/freesync/freesync.c
@@ -571,6 +571,12 @@ static bool vrr_settings_require_update(struct core_freesync *core_freesync,
 	return false;
 }
 
+/* v1/v2 packets hold each rate in one byte; saturate instead of wrapping. */
+static unsigned char vrr_refresh_hz_u8(unsigned int refresh_in_uhz)
+{
+	return min((refresh_in_uhz + 500000) / 1000000, 255U);
+}
+
 static void build_vrr_infopacket_data_v1(const struct mod_vrr_params *vrr,
 		struct dc_info_packet *infopacket,
 		bool freesync_on_desktop)
@@ -614,15 +620,15 @@ static void build_vrr_infopacket_data_v1(const struct mod_vrr_params *vrr,
 	/* PB7 = FreeSync Minimum refresh rate (Hz) */
 	if (vrr->state == VRR_STATE_ACTIVE_VARIABLE ||
 			vrr->state == VRR_STATE_ACTIVE_FIXED) {
-		infopacket->sb[7] = (unsigned char)((vrr->min_refresh_in_uhz + 500000) / 1000000);
+		infopacket->sb[7] = vrr_refresh_hz_u8(vrr->min_refresh_in_uhz);
 	} else {
-		infopacket->sb[7] = (unsigned char)((vrr->max_refresh_in_uhz + 500000) / 1000000);
+		infopacket->sb[7] = vrr_refresh_hz_u8(vrr->max_refresh_in_uhz);
 	}
 
 	/* PB8 = FreeSync Maximum refresh rate (Hz)
 	 * Note: We should never go above the field rate of the mode timing set.
 	 */
-	infopacket->sb[8] = (unsigned char)((vrr->max_refresh_in_uhz + 500000) / 1000000);
+	infopacket->sb[8] = vrr_refresh_hz_u8(vrr->max_refresh_in_uhz);
 }
 
 static void build_vrr_infopacket_data_v3(const struct mod_vrr_params *vrr,
-- 
2.56.1

