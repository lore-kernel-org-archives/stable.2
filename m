Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346684;
	b=iMGA1e68MG/LrHc0VaC9cqRTgRuP0MjT9JtVP+59BS0s3nAYnsksPB99UbtuzptZW2ek
	 RambiUpv8YKmudoDT8M303np2FC/DSZPsGJLMdmGT4FquC4k4r7Nb+GhDQUM+EXvVyd3V
	 8JNXHJ+9Fmm3Npw3iSvGoUHHY8tv/fegRpef/FccQ1RUFinCVk8tcYPPv+CPWZxTqiyPd
	 9AG1dBAVjnfOq4N9yD+QhiS5kNeL98N3OFvJBKIVRKX7UvoWXQnmYc0JF9X7A0qkwT2wi
	 MtcYE3rnozLt7cLTHeAxupwJ4BiXF5WxFuYsQsuDG9yJf+VOHCcB/PdD7YK/CBzH/Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346684;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zSrr0LgtmZwOSLXOkPrV3CqZM06luzAJWzYx6Y1M/TY=;
	b=kF2bgAFIX2okHqZx2XLA/9ylOTFM+e0igU5Sn25c8zWv2ycNPij46hY72oHNUFsbDUXk
	 WhzTvL+oJ6+25Rd6mxMVcBMrLHeJS3CKlHqEQQ+134jbKySGHGlulhhDJcq8VGrFqb6qk
	 YAlXLNNBLYm+aiw9C6JophTTpTau1YBaNMg3z6Ec5yEiT/DjVOdm1fBZHvmarnPknK3kx
	 KrNwSQsd29B9wuX8/fqXGX4d7IhHw76iMzttqCFKanaYneuxs4OkXeUrohBDal59qZhag
	 s1y3LH/R1u90kIgBHEf0786sNCoV6xDzdB7FndoPDXUksowjQH3ziGNu8pZ+glCr2JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+3qDhRu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DA9606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+3qDhRu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DF6C1F000CE;
	Fri,  4 Dec 2026 01:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796346683;
	bh=zSrr0LgtmZwOSLXOkPrV3CqZM06luzAJWzYx6Y1M/TY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I+3qDhRuKy44XYMxFIF4yWfcGWUpMIm5O9/XBNbnVpWFJazM04lEmk2MCVbBscsrX
	 O97QT5b7hwQqvtPMDADkQfYEdtLdafKl5D0FIBc8pqW+C4UsVqATAZZs87d+V3ra5N
	 22WZZwdoYvIfmAvLSe0SBapIfVvg0udjCf0ChyAm0zK1RNR77R6tBvD818gRxCgDUP
	 cGqMDaHyrcQ4TM4eWS0eusOYttZX4XuIyTMRTKViiRVOjmM8tgXr/7VdVugFoG0hpr
	 SjwT/inVszooAYPpHVC7TI8gmAoCtItEKkYDQC3j3/4EbbATxqcg36qk4/OkwYoNeb
	 BrqTTUsShs5HQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Davey Hughes <davidralphhughes@gmail.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] drm/amd/display: Keep FreeSync flip timing across plane resets
Date: Thu,  3 Dec 2026 20:11:21 -0500
Message-ID: <20261204010950.1585757-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120213-opal-dreamboat-48aa@gregkh>
References: <2026120213-opal-dreamboat-48aa@gregkh>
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

From: Davey Hughes <davidralphhughes@gmail.com>

[ Upstream commit fff46a322847a54cf11d5af3d7fc7fa07bc71b29 ]

dm_update_plane_state() replaces the DC plane with a newly allocated one
whenever the plane is reset. The new plane's flip timing is zero, and
mod_freesync_handle_preflip() runs before DC stores the new plane's
first flip timestamp, so FreeSync takes the 32-bit microsecond timestamp
itself as the last render time: the monotonic clock modulo about 71.6
minutes.

On a panel with below-the-range compensation (BTR), that engages BTR and
pins the frame time at the BTR mid-point (13.447 ms on a 48-165 Hz
panel). A panel without BTR (max refresh below twice the min) goes
through the fixed refresh path instead and locks to its max refresh
after six frames.

It takes a reset on every flip to keep the panel there, and color
management changes reset the plane. DRM sets color_mgmt_changed whenever
a color property is given a different blob, even one with the same
contents, and KWin 6.8.1 with HDR enabled and its color accuracy setting
at "Prefer efficiency" sets a new GAMMA_LUT blob on every commit
(current KWin master no longer does). Plane resets for CRTC color
changes, added by
commit 7316c4ad2996 ("drm/amd/display: Reset planes for color management
changes"), and later for plane color properties and colorops, made this
reachable on every flip.

Copy the flip timing from the old DC plane into the new one when the
plane stays on the same CRTC. Do it in amdgpu_dm_commit_planes() before
the preflip, after drm_atomic_helper_wait_for_dependencies() has waited
for the previous commit, so the copy holds that commit's flip and does
not race with DC writing it. This covers both the BTR and the fixed
refresh path. A plane that is newly enabled or moved to another CRTC
still starts without history.

Fixes: 180db303ff46 ("drm/amd/display: Add below the range support for FreeSync")
Reviewed-by: Harry Wentland <harry.wentland@amd.com>
Signed-off-by: Davey Hughes <davidralphhughes@gmail.com>
Signed-off-by: Wayne Lin <Wayne.Lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 4acf82d2a2dcca2d7df8649ecafb3da6c1245003)
Cc: stable@vger.kernel.org
[ sashal: Moved the helper to sit before amdgpu_dm_commit_planes() because the KUnit helpers used as upstream context are missing, with no change to the helper body or call site. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 0302109de6baa..3a257bc482cbd 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -9157,6 +9157,25 @@ static void amdgpu_dm_enable_self_refresh(struct amdgpu_crtc *acrtc_attach,
 	}
 }
 
+/*
+ * FreeSync times each frame from the plane's previous flip, and a plane
+ * reset gives the new DC plane zeroed flip timing, so copy it over. Do
+ * this at commit time, not in atomic check: by then the previous commit
+ * has finished writing it.
+ */
+static void
+dm_plane_inherit_flip_time(struct dc_plane_state *dc_plane_state,
+			   struct drm_plane_state *old_plane_state,
+			   struct drm_plane_state *new_plane_state)
+{
+	struct dc_plane_state *old_dc_plane_state =
+		to_dm_plane_state(old_plane_state)->dc_state;
+
+	if (old_dc_plane_state && old_dc_plane_state != dc_plane_state &&
+	    old_plane_state->crtc == new_plane_state->crtc)
+		dc_plane_state->time = old_dc_plane_state->time;
+}
+
 static void amdgpu_dm_commit_planes(struct drm_atomic_state *state,
 				    struct drm_device *dev,
 				    struct amdgpu_display_manager *dm,
@@ -9254,6 +9273,9 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_state *state,
 		if (!dc_plane)
 			continue;
 
+		dm_plane_inherit_flip_time(dc_plane, old_plane_state,
+					   new_plane_state);
+
 		bundle->surface_updates[planes_count].surface = dc_plane;
 		if (new_pcrtc_state->color_mgmt_changed) {
 			bundle->surface_updates[planes_count].gamma = &dc_plane->gamma_correction;
-- 
2.53.0

