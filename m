Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347046;
	b=zZ78b8DIOhLjs2qvIkXZZnogRX/IyyLnjRpSP3tuMYkgYKAhwF6KtaHVK4xVuXwHdYRW
	 tfYOxSY3NRIQDu/EMTn+foCjMu0WZiik5bkkHhsX5Jd/tbSrj4neof0yiHDpAItCpuMqZ
	 hCvziL3VZymsAYuiFOQdJziqT31Eu4TDQ1CJ4AsX7my9vNk5jBWhcpxYw0tjI4YxI9CfM
	 mYqAPAL6pD6QV3Ny5Fe4vVN3Pi8T21WEku4nvABHsh7gSUOOLiH8YHRhjRjzDPPk6f6Yi
	 CTsHabW+GD0ofadVFQBt/4InD4J6hWjt/wVBG/2P4ujg2Xn5P0RXMxo/8lmdcH4GK9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347046;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8oq4Pf13aQPTDvKfK3JzMQzh52qv/n2vD9A2ljbBckk=;
	b=DogiA0HxZi3vBssPeKNB8oglRtD6eRBExcv3ahaFxXzkYdhiOotOukmfN9VeBChnumlV
	 GBhnKbH7gjzJi08k0gcKkcmLsADoDfnPIaoE+YMzOxYcDZ3sajxdC7f0thGJ/lc0v87bt
	 fMrqdLkQ6tOTrjzCQnmG9cMjBX6gqwT+mi6yqb82Q9RcBe/yWGRZDIsV9enh2c/kyJzGx
	 ONORXp8IfrnPpYskb8cpG0jh4DXU+rJieqN+X7g6Aowx2A9I34topqmKUMMeFE8Qu1QRJ
	 M19f3yNizUJoFeyouMiFG0ocKLIDb2N14YhFx9qKT034aqSpx+OTbg5pFgNr8d2MuFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yryUMAhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0400606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yryUMAhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01C001F00936;
	Tue, 15 Dec 2026 15:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797347046;
	bh=8oq4Pf13aQPTDvKfK3JzMQzh52qv/n2vD9A2ljbBckk=;
	h=Subject:To:Cc:From:Date;
	b=yryUMAheB8reyZkDIPFhC/3vDGFwqSQfc5cBIIYYrYsRymV0XlJfAkPdCLR+EwCNx
	 skZ6fmJCnPZOzMz5s9vJCTmWqmVmXE8h7Gvao9g8hTFL9LwR/9eZsJtkhk7eHAMy4y
	 5PO4a0n7++BIPJP0+JWmb1iN8WXyvNabuKwiR+bc=
Subject: FAILED: patch "[PATCH] drm/i915/alpm: Track the configured transcoder lifetime" failed to apply to 6.18-stable tree
To: jouni.hogander@intel.com,animesh.manna@intel.com,jani.nikula@intel.com,joonas.lahtinen@linux.intel.com,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:54:57 +0100
Message-ID: <2026121557-sandpaper-manliness-304b@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x e464a6356398a7050c13099eb5d684b9d2fbb318
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121557-sandpaper-manliness-304b@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e464a6356398a7050c13099eb5d684b9d2fbb318 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>
Date: Fri, 20 Nov 2026 13:24:46 +0200
Subject: [PATCH] drm/i915/alpm: Track the configured transcoder lifetime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ALPM disable can access a stale transcoder when ALPM was not configured
for the current modeset, causing unclaimed register accesses during
pipe teardown.

Record the transcoder only when programming ALPM and invalidate it
after disable. Check it under the ALPM lock to avoid register accesses
on repeated or unconfigured disables.

Fixes: 504766382edb ("drm/i915/lobf: Disintegrate alpm_disable from psr_disable")
Cc: Animesh Manna <animesh.manna@intel.com>
Cc: <stable@vger.kernel.org> # v6.16+
Signed-off-by: Jouni Högander <jouni.hogander@intel.com>
Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Link: https://patch.msgid.link/20261120112446.1562267-1-jouni.hogander@intel.com
(cherry picked from commit 47ae8ebe01676821fe0366188d576696609d26ee)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>

diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
index f54b29e193ee..105006ca6be7 100644
--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -46,6 +46,7 @@ bool intel_alpm_is_alpm_aux_less(struct intel_dp *intel_dp,
 void intel_alpm_init(struct intel_dp *intel_dp)
 {
 	mutex_init(&intel_dp->alpm.lock);
+	intel_dp->alpm.transcoder = INVALID_TRANSCODER;
 }
 
 static int get_silence_period_symbols(const struct intel_crtc_state *crtc_state)
@@ -549,6 +550,7 @@ static void lnl_alpm_configure(struct intel_dp *intel_dp,
 	alpm_ctl |= ALPM_CTL_ALPM_ENTRY_CHECK(crtc_state->alpm_state.check_entry_lines);
 
 	intel_de_write(display, ALPM_CTL(display, cpu_transcoder), alpm_ctl);
+	intel_dp->alpm.transcoder = cpu_transcoder;
 	mutex_unlock(&intel_dp->alpm.lock);
 }
 
@@ -556,7 +558,6 @@ void intel_alpm_configure(struct intel_dp *intel_dp,
 			  const struct intel_crtc_state *crtc_state)
 {
 	lnl_alpm_configure(intel_dp, crtc_state);
-	intel_dp->alpm.transcoder = crtc_state->cpu_transcoder;
 }
 
 void intel_alpm_port_configure(struct intel_dp *intel_dp,
@@ -733,17 +734,23 @@ void intel_alpm_lobf_debugfs_add(struct intel_connector *connector)
 void intel_alpm_disable(struct intel_dp *intel_dp)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
-	enum transcoder cpu_transcoder = intel_dp->alpm.transcoder;
+	enum transcoder cpu_transcoder;
 
 	if (DISPLAY_VER(display) < 20 || !intel_dp->alpm_dpcd)
 		return;
 
 	mutex_lock(&intel_dp->alpm.lock);
 
+	cpu_transcoder = intel_dp->alpm.transcoder;
+	if (cpu_transcoder == INVALID_TRANSCODER)
+		goto unlock;
+
 	intel_de_rmw(display, ALPM_CTL(display, cpu_transcoder),
 		     ALPM_CTL_ALPM_ENABLE | ALPM_CTL_LOBF_ENABLE, 0);
+	intel_dp->alpm.transcoder = INVALID_TRANSCODER;
 
 	drm_dbg_kms(display->drm, "Disabling ALPM\n");
+unlock:
 	mutex_unlock(&intel_dp->alpm.lock);
 }
 

