Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346068;
	b=wPrnS7hjKe6tdUAL3B3tBXfBtYVm7oDFrydISeTRqMshRcUirkz+6IL3ZF4cp/Q6pSbw
	 wELqSIZ6d7JLuQ79A07EViFnR8nhPlO2/Ad/9sFQmYk1Qf4K6Ua46l5ZeNJI0cG0a5ZWA
	 pzi4G537weyp6rqWKHcxlNhzSsJSRl2v4K/1NOXlMY+iObbhOzBSsDIcBgsy+79bnCpum
	 N2dfBxMu594YRGG506lUm6bz8hhRAuawE47MeRmoszpDn0B1DI0QJ4CujvIzzySDQZMV2
	 K2235q8WTe7cvWyLYNdYVdgUIWnDNQelZepPo+5X+fVxB8GIP+/4D4+k8w+23REs1LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pYGQ5raQeY4Lxqblukwe0X83TbqRCZaggWvfu25R89I=;
	b=RvfKmClcKtH6fGxbL5JKFhs63mcPGuM0I0roA8vrIqjuP9UhuNcoYE3FWOcMSWuUqX7u
	 2f3TSV/jHOU4cVkgbilxiI2raaKxZE4GELiuetO9KXr3gfwVM79O7NQoU7CkILvp7Yu4k
	 wlFeyZc6+n6+oxGc0epxQfBzmgiWln+inEHhllQ690irXZ/DrMGpzoOdx5LaRDFJ9pAWT
	 RtRqVIKQJeK1SCfZ3BOE+3Ao4Gh315jdd5xDWzWxie3Y/nJ74/0Pktil2NL2l7QvEDxkw
	 XooAchRuGAIwrNsBG6PUvFyZolwzgGjQLnAPfxDf8B6KTS0RFGVD91+fje8ixdWLM9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vm98WT3u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0EA606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vm98WT3u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8E8D1F000C2;
	Fri,  4 Dec 2026 01:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796346067;
	bh=pYGQ5raQeY4Lxqblukwe0X83TbqRCZaggWvfu25R89I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vm98WT3u2P0SPHZG54TDsz7CGgmkMsfPGq3P4tLxwSK1JiPcRgptrxdyiR54vGeHx
	 F37bIiZLDg5KhRttxRHem7kckxNt9S60QzjkwtyZ+DJZnVnjtyvsVjDhkx0ILWZTip
	 pfblf5ruu4ZQLqOuhR/FZmP04ABafKwtZuGoivf3bTwugt5ZhLwkTyIpzYBe9gFzTP
	 S8yuGCymMJ1ueL59riyluHp7KMS4e0hB9B7aQS+97BYZHva6HuRGt0/uV9JSIpnUlg
	 NKhQaq3Y85X5efmtHN9L8rq8YWdAv0aR1JifqzTG2CNT4BnIlR5G7ePI21WWOVFOkw
	 LqQdP0rp6oNsQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Davey Hughes <davidralphhughes@gmail.com>,
	Harry Wentland <harry.wentland@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] drm/amd/display: Keep FreeSync flip timing across plane resets
Date: Thu,  3 Dec 2026 20:01:05 -0500
Message-ID: <20261204005954.1567510-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120212-breeder-morse-452c@gregkh>
References: <2026120212-breeder-morse-452c@gregkh>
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
[ sashal: Kept this tree's struct drm_atomic_state signature instead of struct drm_atomic_commit, and adjusted the helper's neighbouring context lines to match the older function declarations and color-management check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 8124d554431f6..789211b66b5d5 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -9837,6 +9837,25 @@ static void dm_arm_vblank_event_pre_programming(struct amdgpu_crtc *acrtc,
 		drm_crtc_vblank_get(&acrtc->base);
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
@@ -9936,6 +9955,9 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_state *state,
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

