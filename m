Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220942;
	b=Tv94zH2DueI//6QkfrDg1vYj02zHDeve+hgfdgSAqqo3b/9eISnRl6quJL5PYQ2bumcV
	 BqqYLp+ls1b59LczxI4JwxAKm1hwvlVQhQxyTy/5JamueG/uXjZTY20J6UYeHRMsSVApy
	 PbfC6ZGTwFbpBGPZ5pkPRvOqL0ZYeqqR97T+DyOWDABnb2Z16lFlQN0F1MYZbLHCwQgMz
	 4Ry8sOTJOqbxGGXqAs3boTD1MvRg+mSaBPs8MJW/53kuAshaAKJLn9Jm9nPfGXwsLxgEL
	 SwlBNt/o+6Pzje20aJjb9EoyfgoOJ0zQnSE0XFXqgvA3HmONybq8pnIs8OsHN06Z1zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220942;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=8hTUJaz1eLDrlWQczYHf8oUJfOFsSRFWRmhqHy2wshU=;
	b=ce9iscGNO6qLMfo2e78ANQ9+ThDaW/4y3HRAsQyIGo6DGuDkeqSEiOeTR6qokdJ8C0ql
	 qe5TsQQkUO+JhmLHkywrCV7w1/wEBojXlWWp4x6J5dOqmjvpyl8cnWbxABqGbNA4iaSY0
	 2VFNIgiOsu0yVYpzlnfqP6AZTXxEToShm3h9HrKnbS/BNo+hi4+1VUJ2EhxYyBdXPO3pu
	 rnshOYX8EaEKfaMC9AoJNk0X8znskd80swcyj/E0U2NouqxFMbSodn7Mw0MCtApwkKRpt
	 D5uDE5C0n/hC9uTz0B88zyAvSSYN5jrUOpQnGK0Q2LOc994Yv5EuZTza1wP0v9Tn22w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hsal.es;
	spf=pass smtp.mailfrom=hsal.es;
	dkim=pass header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=zLDIPxb5;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884DD606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 884DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hsal.es
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hsal.es
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=zLDIPxb5
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jfftM6yNVzKnlF;
	Wed, 02 Dec 2026 15:15:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hsal.es; s=MBO0001;
	t=1796220940;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8hTUJaz1eLDrlWQczYHf8oUJfOFsSRFWRmhqHy2wshU=;
	b=zLDIPxb5OxWPayk/s8x+XbnGnBLouCyjDZeA3kOS+IHSudp3Lazi8UGO9RHLzCdORy3rYf
	/01rIWoj4nWShhChWPqGop5A/pvwR2GpibQVylrSHVSjig+FxmQKJfeIKpPgrv0i3TbkH/
	VFdD8YAQMfqZHtLlq4zOmymm5T20HkOrfvBKOqF26h1fChkQUwvi5uu86B6YjGl4ybah8J
	qfa/YsA7VxbhGTAzNH9NqlwvowBkVJOxeOqesbT5dFUOR+r0/ZqGnxRO5T2/YSpcux4CTf
	5iK5RE0XfD0uixbLK6O1a5Uh95CKgLurtYPwwmgoBRnhwBLHO+vccNZeKMzlig==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of hugo@hsal.es designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=hugo@hsal.es
From: Hugo Sales <hugo@hsal.es>
To: stable@vger.kernel.org
Cc: Ivan Lipski <ivan.lipski@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12.y] drm/amd/display: Hold the VRR vblank reference only on active CRTCs
Date: Wed,  2 Dec 2026 14:15:38 +0000
Message-ID: <20261202141538.3124639-1-hugo@hsal.es>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <2026120220-escapist-flagstick-b258@gregkh>
References: <2026120220-escapist-flagstick-b258@gregkh>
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
X-Rspamd-Queue-Id: 4jfftM6yNVzKnlF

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
index 0302109de6baa..170bdedeb1f2d 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -8984,8 +8984,16 @@ static void update_stream_irq_parameters(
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

