Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797995216;
	b=ZroxTCtzzzko7Ts3unfoG+pfovCEWQApD6G44XC0RABJk6MPBQbqRPcinAaamSQx2vto
	 kJT8hdzC72Ig9S9GgrHWkMoa2dpiK3kLL2jnQYR7VNbaSieszzNxHD4KsR4vGdRA2PmSG
	 lXNR9EgNDBgbDGrJ+Bl3gh7NKIlzuQIubO010FDWc0P8Icavd9T0h1c/L/EyIzyyEGY2b
	 KBqyA2gmBhCEj1vwmQ9CuDzT6iFnjWLOOqK1PjsBK8K8BNcniYQnwSnxK+LI2bRQcMMjS
	 RfbimfM4pQbbVkrLin/Ax7zghMak4wgzBD46LLabVPHbHQwIBX6JRB9zmCzvHY8ODIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995216;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2Kzo8nakHaICYi0ne6Jf8Aj7iVid1N2btJ2SUrjdtWs=;
	b=KQZe16XG3tmCIJJb1m5mv5Fl0K32VLJh5cTqFF7EG1rxzABTDUBSrd4jikdCi1HawxK9
	 yVcqS/nFBdCDv8kgZ5L1E4si9l2GYSiZ/bNnQEDgoAMN60TZ6yrCzXRGB+0c+Luk5tgQ2
	 eWhPiM5vAplT47UN1tnSz6K52nUqeoftftvvp4fieoEXQHB/qZPnqPjSbCRd9fQpH2CB4
	 V/5lUmompuPi7Xun9Fuq5aiKCJ4Mkui4nx+2K7RLoBJQv2PNTzg8wFXpaKJFvnzCg1N8w
	 Hn85Q78Ur6ExfiJ9CEF7oKjNaaMXH6GN13LNCOfUG/FtChrwbXvVSZsH9WrLHPRST5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ssz2a0NI;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADF4606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 03:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ADF4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ssz2a0NI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797995216; x=1829531216;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=2Kzo8nakHaICYi0ne6Jf8Aj7iVid1N2btJ2SUrjdtWs=;
  b=Ssz2a0NIg5kRx3Eq0DHk/QzkNpcShK7Y2Ik+hUJmiLTVH0EaJBceXAnK
   LNdkMqtHbV2yQ2/MPsVsLkAroE8AHV8H6qULppjwCQ0LvaikxJHPHxUZO
   HskXR1mwWf7llqzGjjLZsg03cxtJtSUHFMu9YrIZQalLxUCSbKBZsPBxV
   M2YcPhKMLMWzgYRrIubI7TvF6Y+mpf7wf0ntMTDSbXj8GBihJhsiPxtm/
   ybwLK9lG+53/Zo+872K4iu9lW04E9wbU7kesDfKO9AKrzJmbXGGSN3e2T
   Uro42EsN59yJZ8JYs+OSNhHz/DaJCAGewtztSVr9LiDR4MPHemQ8e28cI
   w==;
X-CSE-ConnectionGUID: ndIvX1FhT8+UD8fg3K0vcQ==
X-CSE-MsgGUID: vv5ckfcXQEajbGHG9HXqCA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7112053"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7112053"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 19:06:55 -0800
X-CSE-ConnectionGUID: IXGJko4dSzOhSvvJtYtXXQ==
X-CSE-MsgGUID: 2VBiL1hHSwSN+4dxzp7Eag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19494026"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
  by fmviesa009.fm.intel.com with ESMTP; 22 Dec 2026 19:06:53 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: gustavo.sousa@intel.com,
	jani.nikula@intel.com,
	Arun R Murthy <arun.r.murthy@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/i915/display: Use crtc->pipe for pmdemand port clock readout
Date: Wed, 23 Dec 2026 08:31:24 +0530
Message-Id: <20261223030124.3789228-1-arun.r.murthy@intel.com>
X-Mailer: git-send-email 2.25.1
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

In intel_modeset_readout_hw_state(), 'pipe' is only assigned inside the
encoder loop, but it is also used after the loop, when the per-CRTC port
clock is stored via intel_pmdemand_update_port_clock().

If no encoders are registered, 'pipe' is never initialized and is used as
an index into pmdemand_state->ddi_clocks[], giving an out-of-bounds
write. Otherwise it holds whatever the last encoder reported, so every
CRTC stores its port clock in the same, wrong, slot.

Use crtc->pipe instead, and make 'pipe' local to the encoder loop so it
can't be misused outside it again.

Fixes: 4c4cc7ac207f ("drm/i915/mtl: Add support for PM DEMAND")
Cc: <stable@vger.kernel.org>
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_modeset_setup.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_modeset_setup.c b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
index 6ef68ac39a89..c3c46cffd0a6 100644
--- a/drivers/gpu/drm/i915/display/intel_modeset_setup.c
+++ b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
@@ -713,7 +713,6 @@ static void intel_modeset_readout_hw_state(struct intel_display *display)
 {
 	struct intel_pmdemand_state *pmdemand_state =
 		to_intel_pmdemand_state(display->pmdemand.obj.state);
-	enum pipe pipe;
 	struct intel_crtc *crtc;
 	struct intel_encoder *encoder;
 	struct intel_connector *connector;
@@ -744,8 +743,7 @@ static void intel_modeset_readout_hw_state(struct intel_display *display)
 
 	for_each_intel_encoder(display->drm, encoder) {
 		struct intel_crtc_state *crtc_state = NULL;
-
-		pipe = 0;
+		enum pipe pipe = 0;
 
 		if (encoder->get_hw_state(encoder, &pipe)) {
 			crtc = intel_crtc_for_pipe(display, pipe);
@@ -887,7 +885,7 @@ static void intel_modeset_readout_hw_state(struct intel_display *display)
 		drm_dbg_kms(display->drm, "[CRTC:%d:%s] min_cdclk %d kHz\n",
 			    crtc->base.base.id, crtc->base.name, crtc_state->min_cdclk);
 
-		intel_pmdemand_update_port_clock(display, pmdemand_state, pipe,
+		intel_pmdemand_update_port_clock(display, pmdemand_state, crtc->pipe,
 						 crtc_state->port_clock);
 	}
 
-- 
2.25.1

