Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378548;
	b=Q51uXlz4BCVYlx1PScIdbM64bafkLxv77xFX8FAhdcSHc4IFRjm3uDe0xpdZomK7fj4F
	 QZG5jFrwkpOd98sbV/I1aUawKaUNDSZi+V4vtKujEShBI/4K61iQUeqJYs2YW2AwpYGWF
	 hec72U5lFKROPNlp+k81fA9lY7/SnRlxK3jOUfvsIpo7m5Bh+3b182BJlKSdS4i/JKuku
	 6Vhf7p8lZs8AK2nw63DZZTC2rN/PnRQ1IBbTyKDN3n8vgHl487wJ4RMI/t7l7TtXN50MT
	 BO36kl0GbFpg3HXl9vHreq3udp5e0wr9mie1VVe2tYSb+BnFmlwF7ehJ56SYJLw1NCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5w2vnEwt9PbtxLAcEpWCCioWZniU51Uvcqpvz3FC1Zo=;
	b=Z+/lXxdFeyj52+hY6kGu/Fxma+sEQCE+/FaYBI44cTJuANHx+xMd8eRfg8yCALeOroEk
	 R8WN0t4mqODxJX5aKeKl+uUF5lK67B45JS5R2D4pRXaXH0L7eqZ80ot413QF52OdOPgt4
	 6Jq/jV7kWL02vAyZtF3ASuXHPLmSWo2TgDCMUF3KV3mBzkBgkzEHYWXSfZxxcA6kz1uAk
	 a3TzBumjDnLkcyvcuRYnVq7bF6FLzuDrG62WrwIXdqbU8o9o/wDjWseHo2NDkv/Ln8Di+
	 PU822l2PizPIIfZlCujf/JOCVUxhqQwBIfJ10ZXmaCaLA5RDGGoSUjIH9ZpU1302iXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NH+sVD+J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7552D606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NH+sVD+J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CF391F0156C;
	Tue, 15 Dec 2026 23:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378548;
	bh=5w2vnEwt9PbtxLAcEpWCCioWZniU51Uvcqpvz3FC1Zo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NH+sVD+JA6wLw5Mfu1qMXEgLiFNwEYlwozcHHaULmXuWPYonxB7SMx0vruinqNj4I
	 8O+JwUq754f4N6GMx0r/M8jZASRLhp2kSkAQSE78tEVh8bXd42aaF7bTZHWW7NJRIA
	 XpRMQFzs5591Y46Q2wehWuvIa91ayZlGALyZE0h1LznnHB7ZeMS4ux5ai/s7WO7jic
	 9ie9logDS2aCcHyEi5GABV/UgoTtDD9bdbi+JotirQCIeW0S2K8bXr+LW1U+5MVuMj
	 6AcvPwPVN0jKiMS7aTSAwV1UBRID5BTcXop8gmpsL2M/l4ns2BPUwStD10iLl9zNoo
	 8H99vKdCxNFqw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Animesh Manna <animesh.manna@intel.com>,
	Jani Nikula <jani.nikula@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] drm/i915/alpm: Track the configured transcoder lifetime
Date: Tue, 15 Dec 2026 18:49:06 -0500
Message-ID: <20261215234744.310874-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121557-sandpaper-manliness-304b@gregkh>
References: <2026121557-sandpaper-manliness-304b@gregkh>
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

From: Jouni Högander <jouni.hogander@intel.com>

[ Upstream commit e464a6356398a7050c13099eb5d684b9d2fbb318 ]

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
[ sashal: Replaced intel_dp->alpm with the existing intel_dp->alpm_parameters member. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_alpm.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
index 232a19cec34b8..43270fe04d067 100644
--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -50,6 +50,7 @@ void intel_alpm_init(struct intel_dp *intel_dp)
 
 	intel_dp->alpm_dpcd = dpcd;
 	mutex_init(&intel_dp->alpm_parameters.lock);
+	intel_dp->alpm_parameters.transcoder = INVALID_TRANSCODER;
 }
 
 static int get_silence_period_symbols(const struct intel_crtc_state *crtc_state)
@@ -363,6 +364,7 @@ static void lnl_alpm_configure(struct intel_dp *intel_dp,
 	alpm_ctl |= ALPM_CTL_ALPM_ENTRY_CHECK(intel_dp->alpm_parameters.check_entry_lines);
 
 	intel_de_write(display, ALPM_CTL(display, cpu_transcoder), alpm_ctl);
+	intel_dp->alpm_parameters.transcoder = cpu_transcoder;
 	mutex_unlock(&intel_dp->alpm_parameters.lock);
 }
 
@@ -370,7 +372,6 @@ void intel_alpm_configure(struct intel_dp *intel_dp,
 			  const struct intel_crtc_state *crtc_state)
 {
 	lnl_alpm_configure(intel_dp, crtc_state);
-	intel_dp->alpm_parameters.transcoder = crtc_state->cpu_transcoder;
 }
 
 void intel_alpm_port_configure(struct intel_dp *intel_dp,
@@ -569,17 +570,23 @@ void intel_alpm_lobf_debugfs_add(struct intel_connector *connector)
 void intel_alpm_disable(struct intel_dp *intel_dp)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
-	enum transcoder cpu_transcoder = intel_dp->alpm_parameters.transcoder;
+	enum transcoder cpu_transcoder;
 
 	if (DISPLAY_VER(display) < 20 || !intel_dp->alpm_dpcd)
 		return;
 
 	mutex_lock(&intel_dp->alpm_parameters.lock);
 
+	cpu_transcoder = intel_dp->alpm_parameters.transcoder;
+	if (cpu_transcoder == INVALID_TRANSCODER)
+		goto unlock;
+
 	intel_de_rmw(display, ALPM_CTL(display, cpu_transcoder),
 		     ALPM_CTL_ALPM_ENABLE | ALPM_CTL_LOBF_ENABLE, 0);
+	intel_dp->alpm_parameters.transcoder = INVALID_TRANSCODER;
 
 	drm_dbg_kms(display->drm, "Disabling ALPM\n");
+unlock:
 	mutex_unlock(&intel_dp->alpm_parameters.lock);
 }
 
-- 
2.53.0

