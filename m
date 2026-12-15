Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378712;
	b=VH5L+9vry3IofU+5M58JoQdrCK3EgpK1TYWeXEo1a591jBuEKafON5V5bzA6mdC+4yRV
	 3mi4uv+DefZmeF6hEnEQVrCwvlGmp+pdcNSIrLZlHpkqdsj8ZFDFXAp17NsT9R7ojhLB0
	 JvK7RlwrSQ69zpzDQ+ooSxFF/38LccRvi0cO23Z5fzF7Sux5i9fuxhXpmxUngWbPYA7/N
	 ZDSgqMa9C7a0HzyQXbUDGWTD8Ci/xg4muUUUpkzJMsqqMSH4Co1YSqMvqoj22cq9Ej51m
	 zOZRQJEKSmj12jNQLe574q9wZikdPWV7OJN/yzD0/+AaiwdKZMMaesmfHdAT1bodd0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378712;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=67LUe0GMNMbVJFrmMSFk14cDZQNCeQzFdu1KQxPL2AA=;
	b=DSc5sTHOSeMlJH65Pl1CiSM8uu62NFQ9KFhISyW79WZBrv4n6UApljX8r/P9BIrS97X8
	 jmbq0HKOht0n+hxsDIQvHyEOvKfFKbfgGIap8fB7gljHuEy5WWp6xrQHidF2SworYYcC4
	 YwlZseQsZ2TOkbM4lhfLtBEhqKPn+9uxUiOsZKqovsSOQkU5GwKbv3BiqntCnJB9uPpDJ
	 qNdDlJBtVu51kzNkA6OV8cXsRWrmInJspC+5+T4YILWBSOTSpTlWraOFByEh+4Yf32eXP
	 /wXyQroIy8K8fLldkXl//fyUwhDmrjgm+en6c6WvB/oYkblfv8EyF7FpWs3/lx1aYFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbZ54REo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED611606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nbZ54REo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1424A1F00936;
	Tue, 15 Dec 2026 23:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378711;
	bh=67LUe0GMNMbVJFrmMSFk14cDZQNCeQzFdu1KQxPL2AA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nbZ54REon94fOs89s1aJ6IO439w7A5lKDVduoTabtY3110TksdQLere8RWJNMT1DB
	 lyzx+78QQO5ugNTcn2zdTUuiL8mUR+A7lnHVUKMYCHNmVRVzi7Xc07E/9tnSZRy+k9
	 31rmePxmqYHKTIhFAJvxaUy+xV5wNBjNTzqe5KBR3NVNdi0njNsCOStTRGBfgV8v7g
	 xm00cstAbqXP79lHuEKpUdrI8hJOBAgcEKotnF9Jdzn5s8v4qkwfi358J5HozfojAG
	 Kf8ZPiMCIvbKGzkqvfeJh+530cZZ6+a7ECxgnJ3TFTMTJaFg8byXIWe8o/bH5x56Eh
	 UxEjEN9cjVewQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Suraj Kandpal <suraj.kandpal@intel.com>,
	Arun R Murthy <arun.r.murthy@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] drm/i915/backlight: Provide clear description on how backlight level is controlled
Date: Tue, 15 Dec 2026 18:51:48 -0500
Message-ID: <20261215235058.324245-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121507-luxury-amiable-5cd6@gregkh>
References: <2026121507-luxury-amiable-5cd6@gregkh>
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

From: Suraj Kandpal <suraj.kandpal@intel.com>

[ Upstream commit 7dbfba0ba0b99661266c93cd9025d47197241511 ]

Currently it takes us multiple log prints to arrive at the conclusion
on how we are actually controlling backlight level. Make the logging
concise.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Arun R Murthy <arun.r.murthy@intel.com>
Link: https://patch.msgid.link/20260302040613.3324049-8-suraj.kandpal@intel.com
Stable-dep-of: 876c9f9097e9 ("drm/i915/backlight: Convert GOP PWM level to nits for VESA luminance")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../drm/i915/display/intel_dp_aux_backlight.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
index eb05ef4bd9f6c..923564dc1df7f 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
@@ -368,6 +368,16 @@ static const char *dpcd_vs_pwm_str(bool aux)
 	return aux ? "DPCD" : "PWM";
 }
 
+static const char *backlight_unit_str(struct intel_panel *panel)
+{
+	if (panel->backlight.edp.vesa.info.luminance_set)
+		return "NITS";
+	else if (panel->backlight.edp.vesa.info.aux_set)
+		return "Brightness %";
+	else
+		return "PWM";
+}
+
 static void
 intel_dp_aux_write_panel_luminance_override(struct intel_connector *connector)
 {
@@ -539,9 +549,11 @@ static int intel_dp_aux_vesa_setup_backlight(struct intel_connector *connector,
 		    connector->base.base.id, connector->base.name,
 		    dpcd_vs_pwm_str(panel->backlight.edp.vesa.info.aux_enable));
 	drm_dbg_kms(display->drm,
-		    "[CONNECTOR:%d:%s] AUX VESA backlight level is controlled through %s\n",
+		    "[CONNECTOR:%d:%s] AUX VESA backlight level is controlled through %s using %s values\n",
 		    connector->base.base.id, connector->base.name,
-		    dpcd_vs_pwm_str(panel->backlight.edp.vesa.info.aux_set));
+		    dpcd_vs_pwm_str(panel->backlight.edp.vesa.info.aux_set ||
+				    panel->backlight.edp.vesa.info.luminance_set),
+		    backlight_unit_str(panel));
 
 	if (!panel->backlight.edp.vesa.info.aux_set ||
 	    !panel->backlight.edp.vesa.info.aux_enable) {
@@ -564,9 +576,6 @@ static int intel_dp_aux_vesa_setup_backlight(struct intel_connector *connector,
 		}
 		panel->backlight.level = intel_dp_aux_vesa_get_backlight(connector, 0);
 		panel->backlight.enabled = panel->backlight.level != 0;
-		drm_dbg_kms(display->drm,
-			    "[CONNECTOR:%d:%s] AUX VESA Nits backlight level is controlled through DPCD\n",
-			    connector->base.base.id, connector->base.name);
 	} else if (panel->backlight.edp.vesa.info.aux_set) {
 		panel->backlight.max = panel->backlight.edp.vesa.info.max;
 		panel->backlight.min = 0;
-- 
2.53.0

