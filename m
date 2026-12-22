Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978902;
	b=miUwe12kBsG/Z3HwWqLrYl7LURLi/Fh6sDJ9Hw2i88MqsyISDs1hm+Id3NRyFTv+aHYG
	 n8GooVM62A02c5oNNs1lL68y7EW+hjcoZVONiU269jV63OyCn8syoOfEQnpTlYIJZ5rI5
	 f+uJchFjUwMZJK3WZW6a7excdEJOACzWJz9JM2suTIcPElCwRxh+EIsC5amrTjtMrt6BJ
	 lhny6m21spV659BKU54LLcGDXQQ5wupuVzeexhRAV5iJbnfz2E2TtYRQSH8DQPmmyXKt/
	 nBxmiZSRDgjeerN5a1No/azj1aoXlILVgpzTwGfUOijdpoteDqcKH1mKeR7nNrn28/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978902;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JICLOX+HQIe5CKbgQQNUIstu1YuiXxLr2Ayiif2Ae6w=;
	b=lKC/w7Si9G0DbHsjg1ZGoYnzP8vj1lwAJbxiGZ+n7brkpPKv25+Tq76nbc2drrIyHqaL
	 /vlRnFuJAypZPBx8VyiIq2PAkFtBL/nOolgzMMAsMOnvwjCnk89jLuJ16+r1JqPSdfX4z
	 AyG2NWXXm3/FafdMXsQBF89OsasO2l7q91+3c7/GMI1WByACT0HT/dSfjHwpg3rqiJ2w5
	 Ffdf9gmLs7cO8ipKt2BqRzlky9ZCb7OAgoTqog1qgPuX8wOKUvdFs171c/6XjOT8nzTYt
	 E1TEhPQQCOIAX99nCRm1n6K2hYAbkbV3CMIBEe9Dqrs3sRf8DA0ooUg2PNEvYktT8HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ioUqpsHJ;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8BF606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 22:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C8BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ioUqpsHJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=JICLOX+HQIe5CKbgQQNUIstu1YuiXxLr2Ayiif2Ae6w=;
	t=1797978901; x=2113338901; b=ioUqpsHJE53XrTgsaSaOYhFIuO+n+QVbu4df6P3BQ1hM1GU
	1SCTbBBzt1aEMr/36vAUQ4UHfFLjULmb6V3FerrWYW4c+tbrA8fqJoHYj1QR3pilhoPHy/AAQNARF
	/AH98JYDPUsc39Ru139yt+CpPi6okJ2fkMjTdHoPJOWdC+Q3r9HXjXaK5bHMezX6NkC2Q55ROv51G
	rgrHv5EVo+LSOwBCXACilwE52TYK+nrNnneh60RLCcqVApi9s2ueJdhPelhf1cmu/lLDLu6RC0Ntg
	/Unt2nt4bPqHaI77NglgWwodXMGUcojrRDWQRspao0nya42Ypdn8wnOGjvP44UiQ==;
Received: from d209-89-236-181.abhsia.telus.net ([209.89.236.181] helo=atmagalia.internal)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <siqueira@igalia.com>)
	id 1xg8RY-00000009HO5-2xTq;
	Tue, 22 Dec 2026 23:34:53 +0100
From: Rodrigo Siqueira <siqueira@igalia.com>
To: Harry Wentland <harry.wentland@amd.com>,
	Leo Li <sunpeng.li@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Alex Hung <alex.hung@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	kernel-dev@igalia.com,
	Daniel Wheeler <daniel.wheeler@amd.com>,
	Melissa Wen <mwen@igalia.com>,
	Rodrigo Siqueira <siqueira@igalia.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/amd/display: Only apply a new CRTC regamma in a stream update
Date: Tue, 22 Dec 2026 16:32:55 -0600
Message-ID: <20261222223422.1295414-1-siqueira@igalia.com>
X-Mailer: git-send-email 2.53.0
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

With Gamescope on DCN321/DCN401 driving a 4K DP display at 120Hz or
240Hz, a white flash appears for a few frames when the cursor is hidden.
While the cursor is visible, Gamescope composes on the GPU and outputs
content already encoded in PQ. When the cursor is hidden, it switches to
direct scanout, so the display must now apply the PQ regamma itself.
This transition changes the CRTC regamma without a modeset.

Without a modeset, the old and new CRTC states share the same
dc_stream_state. However, amdgpu_dm_atomic_setup_commit() writes the new
output TF directly into that shared stream before commit_tail runs, so
the stream carries the new regamma while the old planes are still in
use.

To address the issue where the stream is shared with the old state,
build the output TF in a buffer owned by the new dm_crtc_state and pass
it to DC through a new dc_stream_update field, out_tf_update, so DC
applies it with the new CRTC state. This modification avoids the double
PQ regamma and addresses the white flash issue.

Cc: stable@vger.kernel.org
Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/4877
Signed-off-by: Rodrigo Siqueira <siqueira@igalia.com>
---
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  | 18 ++++++++++++++++++
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h  |  8 ++++++++
 .../amd/display/amdgpu_dm/amdgpu_dm_color.c    |  2 ++
 .../drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c |  2 ++
 4 files changed, 30 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 83eb5a7a15c6..9055e6317213 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -4379,6 +4379,7 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 			bundle->stream_update.output_csc_transform =
 				&acrtc_state->stream->csc_color_matrix;
 			bundle->stream_update.out_transfer_func =
+				acrtc_state->out_tf_update ? acrtc_state->out_tf_update :
 				&acrtc_state->stream->out_transfer_func;
 			bundle->stream_update.lut3d_func =
 				(struct dc_3dlut *) acrtc_state->stream->lut3d_func;
@@ -5371,6 +5372,23 @@ STATIC_IFN_KUNIT int amdgpu_dm_atomic_setup_commit(struct drm_atomic_commit *sta
 		    (dm_new_crtc_state->base.color_mgmt_changed ||
 		     dm_old_crtc_state->regamma_tf != dm_new_crtc_state->regamma_tf ||
 		     drm_atomic_crtc_needs_modeset(new_crtc_state))) {
+			/*
+			 * The old and new CRTC streams share the same DC
+			 * stream; therefore, we should preserve the TF in this
+			 * scenario; otherwise, we risk having the wrong TF for
+			 * a couple of frames.
+			 */
+			if (dm_new_crtc_state->stream == dm_old_crtc_state->stream) {
+				struct dc_transfer_func *out_tf;
+
+				out_tf = kvzalloc_obj(*out_tf);
+				if (!out_tf)
+					return -ENOMEM;
+
+				*out_tf = dm_new_crtc_state->stream->out_transfer_func;
+				dm_new_crtc_state->out_tf_update = out_tf;
+			}
+
 			ret = amdgpu_dm_update_crtc_color_mgmt(dm_new_crtc_state);
 			if (ret) {
 				drm_dbg_atomic(state->dev, "Failed to update color state\n");
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
index b17bc1bfc45a..fede4eae54b0 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
@@ -1146,6 +1146,14 @@ struct dm_crtc_state {
 	 */
 	enum amdgpu_transfer_function regamma_tf;
 
+	/**
+	 * @out_tf_update:
+	 *
+	 * Keep track of the TF that is used in the commit setup when the new
+	 * and old states share the same DC stream.
+	 */
+	struct dc_transfer_func *out_tf_update;
+
 	enum amdgpu_dm_cursor_mode cursor_mode;
 };
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_color.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_color.c
index e09a8a686ec9..d5f35ddad325 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_color.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_color.c
@@ -1308,6 +1308,8 @@ int amdgpu_dm_check_crtc_color_mgmt(struct dm_crtc_state *crtc,
 		out_tf = kvzalloc_obj(*out_tf);
 		if (!out_tf)
 			return -ENOMEM;
+	} else if (crtc->out_tf_update) {
+		out_tf = crtc->out_tf_update;
 	} else {
 		out_tf = &stream->out_transfer_func;
 	}
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
index 8d25b034111f..5835463466f6 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
@@ -502,6 +502,7 @@ STATIC_IFN_KUNIT void amdgpu_dm_crtc_destroy_state(struct drm_crtc *crtc,
 	if (cur->stream)
 		dc_stream_release(cur->stream);
 
+	kvfree(cur->out_tf_update);
 
 	__drm_atomic_helper_crtc_destroy_state(state);
 
@@ -541,6 +542,7 @@ STATIC_IFN_KUNIT struct drm_crtc_state *amdgpu_dm_crtc_duplicate_state(struct dr
 	state->crc_skip_count = cur->crc_skip_count;
 	state->mpo_requested = cur->mpo_requested;
 	state->cursor_mode = cur->cursor_mode;
+	state->out_tf_update = NULL;
 	/* TODO Duplicate dc_stream after objects are stream object is flattened */
 
 	return &state->base;
-- 
2.53.0

