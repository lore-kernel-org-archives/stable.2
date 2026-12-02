Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220941;
	b=RTBdLgzqd/SESiH1fqS+bmqv5uUGlTsZLWEqpF/j3sikSe/2D1qgfyP7pLg9yfhqBEZb
	 /nfHSc1DJvGxj8eHlnmTCU7yJ5OovOlV04KMQq7SiziNt0w0UwkuVgQQMumP7wD8YriUS
	 1FC7o++vlkYycb0/bvoR8pIG5ZmB+DqDXFUl+Z0HojLbgNF47RlGvcVmJP2/7k3VMOEA8
	 zwexSKPvTIsXG3autOjoU6RsU+hWLinrx+9HqK/uNqlEEP0xmN8zZhJp/RWzjjGZVMM+b
	 IeHgpm3pCb+FLa55hQYJkub4zRZG9J8pt4RIVMsGue7i0iGBgCtw+DpJMK2ySYRKqqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220941;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=Spl8vUvRFfPULTlIxzY84IrnFnUptBuAeVXFifxY4Qg=;
	b=MQF+G+yXQQRA+oVzxWcwTo1JW+nwbqjjHUVdFANhkF2aqoD8j9jODHKEgsAL/sDB1NAS
	 FDrMn1Y8/FkkBDeJ2BXh7s3lzp6MeMyYiZ07DemdVxfB0csLlWDBW5eOFUq7oRINODcQO
	 Rr63dq/9oPR45GM/9W4SfIJhI6PtO9jC8dCmTQcRfE3fsBWcxONOiOpb2b5Q2HJ8Jdjm9
	 qH6iRklebAEer0plBFkMUtrPR7Vwx7mkE4YBGA3QhYAcCKJkz9fg6E/Av4wb+AUtGguwg
	 kCtCacKjC6o3kNEjLIDokn4erI+IYHe5nA+c9ou7fDYlMwgE/2vohOSOkY8ogpISKag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hsal.es;
	spf=pass smtp.mailfrom=hsal.es;
	dkim=pass header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b="NcI/jlkO";
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667D8606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hsal.es
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hsal.es
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hsal.es header.i=@hsal.es header.a=rsa-sha256 header.s=MBO0001 header.b=NcI/jlkO
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jfftL40H3zKnTl;
	Wed, 02 Dec 2026 15:15:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hsal.es; s=MBO0001;
	t=1796220938;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Spl8vUvRFfPULTlIxzY84IrnFnUptBuAeVXFifxY4Qg=;
	b=NcI/jlkOAJldqiyD7ON4yBskmGBEaH43xV0g00gD2aXHSQJ8VF/8MuxhbTLHG/ffDVqOvf
	LCDCVx039a9b4GFrBPugPRoDDl3dLn+cYps8/oW0/EONOXJVOWo9MAuKlN9QgtqEIVwym1
	dYkip3H9kpHpI3Et4YPV6sI5sLyjfBk+NFqc6EsiDfW1LChmyheymrFNfLSzZ8oE1sTcNp
	DJIG7iCEv8sWScE2OO680tBd51nFDQk/YQO4OopNZG2HNQlVL7hn/+ALIqg9a2NMhjzYpD
	V/90FUo13B42X62ObRqPhIKDr24XTNIQ6u4jjmjn4R9lieWST+0O20iR4mc9kw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of hugo@hsal.es designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=hugo@hsal.es
From: Hugo Sales <hugo@hsal.es>
To: stable@vger.kernel.org
Cc: Ivan Lipski <ivan.lipski@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18.y] drm/amd/display: Hold the VRR vblank reference only on active CRTCs
Date: Wed,  2 Dec 2026 14:15:37 +0000
Message-ID: <20261202141537.3124615-1-hugo@hsal.es>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <2026120214-skype-ungodly-24b4@gregkh>
References: <2026120214-skype-ungodly-24b4@gregkh>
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
X-Rspamd-Queue-Id: 4jfftL40H3zKnTl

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
index d3ec5c11abb18..8b5c5940b373e 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -9608,8 +9608,16 @@ static void amdgpu_dm_handle_vrr_transition(struct dm_crtc_state *old_state,
 					    struct dm_crtc_state *new_state)
 {
 	struct amdgpu_device *adev = drm_to_adev(new_state->base.crtc->dev);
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

