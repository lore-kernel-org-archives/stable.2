Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220943;
	b=iW4zxRH+B78CuVkSsJfjPvf9aTnwyISy9H1LIod8x/YfaXEYhVBjsHixtyqdfQGom0gE
	 IiIwdEr4Kr+ei00hXuPi6k1CdjmIMnx2YCts9ZKX6TM8d4CYQd4PVf9vEiTOL/yLYgc0q
	 86f8RXeetPw6SkfDSBNhPhO70fIH5SHxnTzwx3Xsd8sSJfFOu3IPJaG9dHwkIOxAcStng
	 essJLY4KHIj9Xt24JbP+B3OSYbUsfwkHhbh55uBfvty6Yq6EeIBJc3Tl7+7jHm+pnNC3R
	 V9wjuIlMyBFvxw1cF8Jczyqka64VL7tUZut4TyibPJ8MoaHdONK3qMh0h8bR0a5WJjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220943;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=OMmpT/7AxW0lBJctoAJoY4Xk9BXBGIVaYLjpgTHbP2M=;
	b=weGz+vnRi80TPybEGZa76dvTc2JJO627TvjgaxzrdkXx661Nvojw4Q6uGgE5Q3JjBYKr
	 pCG8XTa+GcYjU9+aJ+XYi0pmkgZz7bOfckfp5ZT9l5pLc5CUOEPgtg8ImBUzjuG7PFA8s
	 hSop0UIHo5NTpxkXBUGBO/Wq9qF8z+kNL7RwrA0H4P17oK73UeOOGFITtOUkMtePpDGrh
	 WUAqSMc8TnJO3VPOOzyAWdCgmqIOuqk9uLiNSwneumfPSJEh36FqTFYINfOrDxQW4z1/z
	 E+/2x2rEJORpDFTm1/sl82xzYweIIWfDR2zdH3Zc+7XZPCTQs18Gnfqhy+boID7/cgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hsal.es;
	spf=pass smtp.mailfrom=hsal.es;
	dkim=pass header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=vuUkJeEB;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A379606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A379606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hsal.es
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hsal.es
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=vuUkJeEB
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jfftP2HL3z8vQc;
	Wed, 02 Dec 2026 15:15:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hsal.es; s=MBO0001;
	t=1796220941;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OMmpT/7AxW0lBJctoAJoY4Xk9BXBGIVaYLjpgTHbP2M=;
	b=vuUkJeEBwT2qJNcn032tD8SaVdivcHdz7wo2Z4UrVwjuG7IBrmkr3mMfnZQ/Ha0/BBEDR6
	TdaGJGtsBkpqwLrUjc79a0NFqr1uWBkzvFepfd9RE2CwumkBkiuSVdlnded8kZyOS0LFh6
	/86orMhlqwgq+1eH7zcdrdhHsr74POx64DFDGFzSHaLilqLMt46CX8G7LQkYA4lIhNVrjx
	HZjYDioNhoHhYuVSflciixA/wpngLkTkl5HYTqh1SLl8WZSTtchFGWr7qw8gdNg5Ksabww
	2/d86CPqZOClvehnzxdoScrquRgZzca+ITkAJppO/RwkvRlUM1tHZ/Egnk2lXw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of hugo@hsal.es designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=hugo@hsal.es
From: Hugo Sales <hugo@hsal.es>
To: stable@vger.kernel.org
Cc: Ivan Lipski <ivan.lipski@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.6.y] drm/amd/display: Hold the VRR vblank reference only on active CRTCs
Date: Wed,  2 Dec 2026 14:15:40 +0000
Message-ID: <20261202141540.3124695-1-hugo@hsal.es>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <2026120223-action-pronounce-6103@gregkh>
References: <2026120223-action-pronounce-6103@gregkh>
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
X-Rspamd-Queue-Id: 4jfftP2HL3z8vQc

amdgpu_dm_handle_vrr_transition() takes a vblank reference when a CRTC
state turns VRR on and drops it when a later state turns it off. It only
looks at freesync_config.state, and disabling a CRTC keeps that state,
so a suspend or DPMS off with VRR active keeps the reference

On resume, drm_atomic_helper_resume() first calls drm_mode_config_reset(),
which swaps the CRTC state for a zeroed one. The restored state then goes
from VRR_STATE_UNSUPPORTED to active and takes a second reference, and
the first is never dropped. The vblank irq stays on for good, so the CRTC
never idles and PSR is never entered

A VRR change on a disabled CRTC can't take the reference at all, since
vblank is off there and drm_crtc_vblank_get() fails with a WARN

On a Cezanne laptop with VRR always on, each suspend added one to the
eDP CRTC's vblank refcount, and it stayed at 1 rather than 0 after VRR
was turned off again

Treat VRR as active for the reference only while the CRTC is active too.
Disabling the CRTC then drops it and enabling it takes it again, which
balances suspend, resume and DPMS, and the get only happens once
manage_dm_interrupts() has turned vblank on

Fixes: 66b0c973d7f7 ("drm/amd/display: Prevent vblank irq disable while VRR is active. (v3)")
Reviewed-by: Ivan Lipski <ivan.lipski@amd.com>
Signed-off-by: Hugo Sales <hugo@hsal.es>
Signed-off-by: Wayne Lin <Wayne.Lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 4232ec2333ab3ef16520b399b30d50f17ceb9c63)
Cc: stable@vger.kernel.org
(cherry picked from commit ad40065dc8bd5a5e16b13523d9fef6ac94cf2b66)
[ Hugo: the function is in amdgpu_dm.c in this tree, and the KUnit tests
  are dropped since this tree has no amdgpu_dm tests ]
Signed-off-by: Hugo Sales <hugo@hsal.es>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index de16398e0ca07..d24b06e8c1313 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -8060,8 +8060,16 @@ static void update_stream_irq_parameters(
 static void amdgpu_dm_handle_vrr_transition(struct dm_crtc_state *old_state,
 					    struct dm_crtc_state *new_state)
 {
-	bool old_vrr_active = amdgpu_dm_crtc_vrr_active(old_state);
-	bool new_vrr_active = amdgpu_dm_crtc_vrr_active(new_state);
+	/*
+	 * A disabled CRTC keeps its freesync state, but drm_crtc_vblank_get()
+	 * fails there because vblank is off. Hold the reference only while
+	 * the CRTC is active as well, which also covers resume, where the
+	 * reset state lost track of the reference taken before suspend
+	 */
+	bool old_vrr_active = old_state->base.active &&
+			      amdgpu_dm_crtc_vrr_active(old_state);
+	bool new_vrr_active = new_state->base.active &&
+			      amdgpu_dm_crtc_vrr_active(new_state);
 
 	if (!old_vrr_active && new_vrr_active) {
 		/* Transition VRR inactive -> active:
-- 
2.56.0

