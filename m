Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209875;
	b=Mw4VW84g8Z+EA005nIWEBWL/NXhCCEtbK1HuJ+2agUotplibL0WFuUfH6zH7yE5VhsyG
	 aCgnUH8Im3R1hd3bBzGknCC6a8Tx4H3PUs3gAk1tCXs+22DNtc31WZ3mrq6Iuq5CrFJKw
	 m4/YfNVLW/OzweuBU/qcwybAbuQqxoaY7RxRaK8+06oMAFQIAHHa9DvJzJkjBdxslTQsA
	 QRCZn6pFnTl15KcmftfgpNnCn2ee+GOnmsqOF3HN+PIxiXI+J1tH+szm1uGq48Px7kCwi
	 1CIgIipHE/Uh2ZlxCUL23VcR6cNYXtnTi95afjrWSLkucpFJWbiMX4NRtIza+Z0EA4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209875;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kwinwdRVBUqS8qdjnAtvkaNx77xXAkIYzv7eSeevQQI=;
	b=SEpNpbRXDSCQ2f27F07a90y0qu83ojHG8cv6uwdBRkwKMfcn6cP1C9lsgkiRLm412Di4
	 bOUYrpsYY4b+h/dfT84am/kq3zVICqk3b+3tLNxuNCTdHLGW7LcbSyUAHaHN1qi9yF6dM
	 je8AcxRDGGN97X96F/fkiSX8qlgCi+/28P4rDCTU2feCC7C2qKnV4tndHcyUaAnc3nbYb
	 RW//q0WtkdYVXqzFVTgi7Bl7efxDAbaxRZs1Nh4rAcwtlW2FsJ6dZfEED/TeCfi4q+rBv
	 RpzSL6F34EHXFr3w3w4oym+n0grhJMOegIBu4kuzrVJb3TL6jU73k7WuVSb00HdJCGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Zgy+b8/i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08571606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zgy+b8/i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C67E1F00893;
	Wed,  2 Dec 2026 11:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796209874;
	bh=kwinwdRVBUqS8qdjnAtvkaNx77xXAkIYzv7eSeevQQI=;
	h=Subject:To:Cc:From:Date;
	b=Zgy+b8/iUTj4jxQr4Kt4TFHYzi9P8s3YEVVHZZFLuEbjrsMvENtnfPtHmPuyptCCV
	 p0/y/naii/ADK/+XrW3tzpCUFKrKVMzj1cuGaWH7OuDibOj0PiF50j6Qzgp/8Ej3AH
	 We50C92+JRrDbQyy5hWD15WwhsPbdz87oSOMl77Y=
Subject: FAILED: patch "[PATCH] drm/amd/display: Keep FreeSync flip timing across plane" failed to apply to 6.18-stable tree
To: davidralphhughes@gmail.com,Wayne.Lin@amd.com,alexander.deucher@amd.com,harry.wentland@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 12:11:12 +0100
Message-ID: <2026120212-breeder-morse-452c@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x fff46a322847a54cf11d5af3d7fc7fa07bc71b29
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120212-breeder-morse-452c@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From fff46a322847a54cf11d5af3d7fc7fa07bc71b29 Mon Sep 17 00:00:00 2001
From: Davey Hughes <davidralphhughes@gmail.com>
Date: Wed, 28 Oct 2026 15:54:12 -0700
Subject: [PATCH] drm/amd/display: Keep FreeSync flip timing across plane
 resets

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

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 1b9f830b1c75..5d1b010bec9b 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -3858,6 +3858,25 @@ STATIC_IFN_KUNIT void dm_arm_vblank_event_pre_programming(struct amdgpu_crtc *ac
 }
 EXPORT_IF_KUNIT(dm_arm_vblank_event_pre_programming);
 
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
 static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 				    struct drm_device *dev,
 				    struct amdgpu_display_manager *dm,
@@ -3962,6 +3981,9 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 		if (!dc_plane)
 			continue;
 
+		dm_plane_inherit_flip_time(dc_plane, old_plane_state,
+					   new_plane_state);
+
 		bundle->surface_updates[planes_count].surface = dc_plane;
 		if (new_pcrtc_state->color_mgmt_changed || new_plane_state->color_mgmt_changed) {
 			bundle->surface_updates[planes_count].gamma = &dc_plane->gamma_correction;

