Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309806;
	b=EWwK/ncFRy2ZACLS/yzFwbxA7Hu0CjdlegxPZ0QPz23B8kM/Yu3UXWXowRJyPWkRhsid
	 YN4L0L1+d88H5WqKcZQayTZuz0W9pkPQktifMiW4HAEWiAFxfH4PtJBrntsA4xPK+NQDG
	 C+FVvaqJQFs/9beJH3eCGIoHrLtNx1mQkjTaLJdKn9EBrn45s/bhWqthNa8vnFE2buI5w
	 Z6oRlvXovIKwThtNf9GWJuC4XRUOwyV1er0eqmemWxCe4DNqWjJAfHcqmmGQ47S3YA7Wc
	 ld0xWao1tYzqVcE7ECo4ksIjG5XE8wHW+CyzPGVz5dt5sGyBwycouFchuoAAGEOdUdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309806;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=fwPNEkP6sxVfSZSbYf25u9T0uFTe11Cp1EO8P7W6RDA=;
	b=WRs2I7zobUEsp2EVV7Mp0bo8SaB9BKx3GnYPzBoLxwDFY5x4G5WCWYHbne//HzwbKCDa
	 NPuro4LtNFO9TPKno0E7BKDUc+CnnaOp3w37ZWI6DWpfSli9PGhVYTz6fyqBj5Rq5Zygr
	 EJf9Uk63I/XKnVwoDobDvz/0wEFWo6VJbOGR6/wPMbL6GtH+3bguwn2cB493jRZ5kPhB0
	 uDaSHcdu21fX9ECZT+y5bUsr6KrynfDh/wHkHdmLTDi+8SOhATH6MJG1bB0aLA0hH7VWC
	 zCae2to7aIr7S8sZNvGgPCM2rPFlhzWk7AlRghkJuFCiG//yGlPMf2XL2hE1XjP8qdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hsal.es;
	spf=pass smtp.mailfrom=hsal.es;
	dkim=pass header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=YaSHY8G+;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 341E9606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 341E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hsal.es
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hsal.es
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=YaSHY8G+
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jgHlD5KR6z8vS8;
	Thu, 03 Dec 2026 15:56:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hsal.es; s=MBO0001;
	t=1796309800;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fwPNEkP6sxVfSZSbYf25u9T0uFTe11Cp1EO8P7W6RDA=;
	b=YaSHY8G+1EVwvZJQY+y5d5VS5e3H/peVigEbV8bpOK4/KBIv5TY+H0NuH1r35zuJvKXdqk
	2RbdWhOF+r6Ygsm24vfRuHeDhcf6+sVQewaFx59JSj1txXFFLF5vfo6vF5TLtb6zlZEfJK
	CPJZ0exq8vG2QH14z7eUcTqY4XEk/jG3ihwT3cTPbrFGFE3o+x1TIIFrAvrUPg9fK5N4FZ
	HI0QCly8xDbGsFRwPqfH6A3kZ3Bb19Ch5dufeVpQtiFlutqNMRRS64obfGd5r5SiF1c03t
	SB4/eMCNnzmZM0sU3v0rdliZLKvM2o5+x75n1MOIZuqveyviZFhtTh+ddMfc+A==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of hugo@hsal.es designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=hugo@hsal.es
From: Hugo Sales <hugo@hsal.es>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3.y v2] drm/amd/display: Hold the VRR vblank reference only on active CRTCs
Date: Thu,  3 Dec 2026 14:56:38 +0000
Message-ID: <20261203145638.4169746-1-hugo@hsal.es>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <2026-12-03-1-daily-reply-0010@kernel.org>
References: <2026-12-03-1-daily-reply-0010@kernel.org>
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
X-Rspamd-Queue-Id: 4jgHlD5KR6z8vS8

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
[ Hugo: dropped the KUnit changes, since this tree doesn't export
  amdgpu_dm_handle_vrr_transition() to the test module ]
Signed-off-by: Hugo Sales <hugo@hsal.es>
---
Changes in v2:
- Drop the KUnit hunk. The new tests call amdgpu_dm_handle_vrr_transition(),
  which 7.3 doesn't export, so modpost failed with the test built as a module

On IPS: 7.3 already has an IPS problem on DCN 3.5+ without this patch.
After a suspend with VRR on, the leaked vblank reference keeps vblank
enabled, so the CRTC never goes idle and neither IPS nor PSR is entered
while the display is on, until reboot. With this patch, IPS is lost only
while all displays are off with VRR active. The follow-up fixes that
case, but it needs review first before I'm comfortable with it going to
stable

v1: https://lore.kernel.org/r/20261202143058.3202995-1-hugo@hsal.es
IPS follow-up: https://lore.kernel.org/r/20261202-amdgpu-vrr-ips-followup-v1-1-9ee6b801271e@hsal.es

 .../drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c   | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
index a51cf46d0e448..d5c511e2a30b3 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_freesync.c
@@ -338,8 +338,16 @@ void amdgpu_dm_handle_vrr_transition(struct amdgpu_display_manager *dm,
 				     struct dm_crtc_state *new_state)
 {
 	struct amdgpu_device *adev = dm->adev;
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
 
 	/* Only DCE gates vupdate on VRR, keep it enabled for DCN */
 	bool vrr_gates_vupdate = amdgpu_ip_version(adev, DCE_HWIP, 0) == 0;
-- 
2.56.0

