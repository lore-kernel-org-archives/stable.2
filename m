Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344303;
	b=dgQ1qLGLKcpfLrORmVJU+CHULPwGBSToTXlLbvR+U8OYZJQotSeewgJzSysjhpnhIfA8
	 rGB+fW9DrBWLSj9LmqoWQTRhkcLIJhNJig8GbGz8+BRrRkdNvalR3IkCClsiEKLI2PD32
	 /jDxqJYZ8X40I4ejqzX3ahYMRArnoN7Wb0DPUkA6C04XkkU2t+sf4XIcnKRt7wHy91L7P
	 YsnNDKgvekrHvsPJBEgF89gPonoyT/RXIWiYJKQBpjJVReycsrlyifNsM0reYhUwZkI02
	 6UP3NikSLU9RNdbGvpRByJDXwoA9pxwkJe+/KsbYkisPF18SbK1N/7XtvnlEVCnRL7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344303;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m85kRyYqtfH82ZD0uHvD764Ktw3U8SjaoXE9AcvUxLo=;
	b=5ZYZBRZkY3d/jo8zrRu1902zLdA6fDUBvlBvvFYF+qVBYCTEK2ktU7IzNA14zFZKiXXD
	 2WJvQLIDtPWBRiJmlTNLX1e7FTKndRjYAb03nUYCbDM+BQDvYjjQayl9smSuKd9Z4RV97
	 sTolliDAr0e6BDqt5xpU0Wl5ikhDqZhqMllN6uI2QZAsRp0gaHlBoIMFweOzA9L8u37zl
	 PPyGrRcJ1cZHYCVjfrsEL22OLE+x5iIMyohKIxeiyLqMzrLprn+dRVWiPcrEWbA8ViIu6
	 LrcLmgUO+PjJ/zrmrz5zzEXJcowI6ghsoAe41liCSMtJTisHHB4PqCvrN7+Bxa/aP9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKuDgcWb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27731606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKuDgcWb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53A641F000C2;
	Fri,  4 Dec 2026 00:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796344303;
	bh=m85kRyYqtfH82ZD0uHvD764Ktw3U8SjaoXE9AcvUxLo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lKuDgcWbLxdyDqkhFTCWjYdEpoQ/aAcNIGdzSBtISwElW1mE7DqiHu1H5a3tY5Fx2
	 cjc++/P5U0LLPGbLPieKpVueMit2wyY9nehu5thGd4vn/oUmsjyN9zUciS6zBAu9Ak
	 qz7dgYwfsDoXO7OvP7dnELAEPA83UXKBDqPPHhZycWPH5WWLsrywZqHZskMJE5zSO6
	 OFj3UmfgbHjFtn4BjZ8OVpj0n4z0xeOvmlAwS1qJStBnWhUS+tSQ+YcXLdiFTEqLh7
	 JsTRG/IuM2l0XZGiVoweWOTmHVI3rr6YzZ7jCGaozukJQ9xzW1o2WaeYQedOghWDPe
	 HGS5C8Kul0vaA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Imre Deak <imre.deak@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] drm/i915/ptl+: Fix TypeC detection for eDP on port B
Date: Thu,  3 Dec 2026 19:31:39 -0500
Message-ID: <20261204003011.1451981-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204003011.1451981-1-sashal@kernel.org>
References: <2026120219-reusable-stonewall-4356@gregkh>
 <20261204003011.1451981-1-sashal@kernel.org>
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

From: Imre Deak <imre.deak@intel.com>

[ Upstream commit b8c29d1e64a712decce01e3671bf7e6ec6bd70a0 ]

On PTL+ platforms with eDP on TypeC, port B's DDI is connected to a C20
TypeC PHY. Identify PHY B as TypeC and map port B to TC_PORT_1 when eDP
TypeC support is enabled.

Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9196
CC: stable@vger.kernel.org # 6.14+
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
Link: https://patch.msgid.link/20261029113017.618286-7-imre.deak@intel.com
(cherry picked from commit 20e3d954f70486bf14000fc1a6dac7c34e6e4f07)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
[ sashal: Adjusted context lines to the tree's older comment layout above intel_phy_is_tc() and shifted offsets, with a prerequisite commit pulled in to split out intel_tc_phy_port_to_tc(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_display.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 95bca3473ffa8..3dee634b4706b 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -1837,6 +1837,11 @@ bool intel_phy_is_combo(struct intel_display *display, enum phy phy)
 		return false;
 }
 
+static bool intel_phy_is_edp_on_tc(struct intel_display *display, enum phy phy)
+{
+	return DISPLAY_RUNTIME_INFO(display)->edp_typec_support && phy == PHY_B;
+}
+
 /* Prefer intel_encoder_is_tc() */
 bool intel_phy_is_tc(struct intel_display *display, enum phy phy)
 {
@@ -1847,6 +1852,9 @@ bool intel_phy_is_tc(struct intel_display *display, enum phy phy)
 	if (display->platform.dgfx)
 		return false;
 
+	if (intel_phy_is_edp_on_tc(display, phy))
+		return true;
+
 	if (DISPLAY_VER(display) >= 13)
 		return phy >= PHY_F && phy <= PHY_I;
 	else if (display->platform.tigerlake)
@@ -1893,6 +1901,9 @@ enum phy intel_port_to_phy(struct intel_display *display, enum port port)
  */
 enum tc_port intel_port_to_tc(struct intel_display *display, enum port port)
 {
+	if (intel_phy_is_edp_on_tc(display, intel_port_to_phy(display, port)))
+		return TC_PORT_1;
+
 	if (DISPLAY_VER(display) >= 12)
 		return TC_PORT_1 + port - PORT_TC1;
 	else
-- 
2.53.0

