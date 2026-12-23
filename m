Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013203;
	b=lWVAjtOD5cL8RbaPPv6R7KbFBdMtfT2OeyTotIEcKidWJgyDvNMpjnQ81OzYzZ0A8VyS
	 g4yOP9z/occKmwbp+1FQW6cBRBfadFe1RNKpf+ogSWmK+xVxioX/9sDizFfmO2LQHjEGn
	 U1ZOc438QnE6ZKKb3FXoY4r/slYUjjEpe5dmcZ6RpFSvTE53y+ifBSkaG9jvJZOU7ZcLZ
	 lxTJu2FZAKgrs4wEURj+bxR1Gd6jiu/aQa41PLo1nIWWwer7C0neg2vQGyM9EKIuNFrOZ
	 tjPqwYz2aQwgYh7ejCtWmCUodB9gjGPJyx/PVdAqMUwE2p+b1ZtHovx0qC4WmATtfHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013203;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=1VkqfD5AVVL2aEZl6lN5tVbK4e6ajdd5cPJIVPR60AE=;
	b=13la9AP+73TPyXU72RWb8M4dYtoDlTXObUYxECiqBOSaT/2ayLDw/ee0SZujFi3/xeoh
	 PL+xJ6hvGEDqFbC6ED0i1ZQbWOyvvx6jC2Ls7TvlIwf7MUFBVUjb87P6nyJIbpyGHHhNh
	 d+yZ7y+7IIm/y4sMyVARXkMXVIITmN5nQAVpvlMOkEWExb0v/pwFQTlJKBL9ngGUQmb4u
	 gxeMvkfd0Jftp8OjuNYLzPGgyMHXxghQYkVSYPNDwFSy3LGl7WASQy+hXxu9ynK4n+6Ce
	 G3tL9UyAwAGa0ozx55XNuI2yNkBNw494fh1b+LOPzF1kP/+QXnNXdbSoPkAjWCM1KNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hjl68LYk;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B7F606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 08:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hjl68LYk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798013202; x=1829549202;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1VkqfD5AVVL2aEZl6lN5tVbK4e6ajdd5cPJIVPR60AE=;
  b=Hjl68LYk/4JVvrecVUx2d93o7rgGrEegxUJp9Xsb/PaZPPBvsMd5nhpa
   dpTBDUOWBqovLMuPGgiwetp8SdNINCJbbe6EkyJNtLK89criTJ/pxHvpV
   VgiT7Bax49OnkYdqmOk60BhzH3C4f/2d5vz5L8j2+V+G5KGudAERfJFa3
   Av8Pz6WHIBdq9mNdTMwwEP5kbrWuQBOTERAaTLrFHEd61kyWiiogtT7WX
   pRQP+HZ8+QtPfETyzdgdJr6Ii8ybqNBMFLywIBPj9mKpNc1XmfyzcIakI
   0pF8GdUcblXWDABvReQ0dFwmwpEL1r9+C/Wjf8SaspGjUI2CHvrHkIUrM
   A==;
X-CSE-ConnectionGUID: QaKwC2+HQ620qESZMNeQmw==
X-CSE-MsgGUID: ykdKrH2tQx2BRTK+pVioLA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7263843"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7263843"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 00:06:42 -0800
X-CSE-ConnectionGUID: MjRb1LVQR1qwydWzYWXzEA==
X-CSE-MsgGUID: GymgR9HiTlueLEAxLCWX9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="20953592"
Received: from display-adls.igk.intel.com ([10.211.131.198])
  by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 00:06:40 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com,
	jouni.hogander@intel.com,
	Mika Kahola <mika.kahola@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v7 2/5] drm/i915/wm: Keep joined pipes together when the ddb changes
Date: Wed, 23 Dec 2026 08:06:32 +0000
Message-ID: <20261223080635.932158-3-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223080635.932158-1-mika.kahola@intel.com>
References: <20261223080635.932158-1-mika.kahola@intel.com>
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

A ddb reallocation adds only the pipes whose allocation changes to the
atomic state. That can add a joiner secondary without its primary. Only
the primary has a uapi event, so the commit does not wait for the
secondary's DSB to finish:

 [CRTC:690:pipe D] DSB 0 timed out waiting for idle

Add all the joined pipes when the ddb code adds one of them.

Fixes: 45c548642b56 ("drm/i915/dsb: Use DSB for plane/color management updates")
Cc: <stable@vger.kernel.org> # v6.13+
Signed-off-by: Mika Kahola <mika.kahola@intel.com>
Reviewed-by: Jouni Högander <jouni.hogander@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display.c | 28 ++++++++++++++------
 drivers/gpu/drm/i915/display/intel_display.h |  1 +
 drivers/gpu/drm/i915/display/skl_watermark.c |  5 ++++
 3 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 2c61f42771bf..cbec50e2488f 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -6449,6 +6449,22 @@ static int intel_async_flip_check_hw(struct intel_atomic_state *state, struct in
 	return 0;
 }
 
+int intel_joiner_add_crtcs(struct intel_atomic_state *state, u8 joiner_pipes)
+{
+	struct intel_display *display = to_intel_display(state);
+	struct intel_crtc *crtc;
+
+	for_each_intel_crtc_in_pipe_mask(display, crtc, joiner_pipes) {
+		struct intel_crtc_state *crtc_state =
+			intel_atomic_get_crtc_state(&state->base, crtc);
+
+		if (IS_ERR(crtc_state))
+			return PTR_ERR(crtc_state);
+	}
+
+	return 0;
+}
+
 static int intel_joiner_add_affected_crtcs(struct intel_atomic_state *state)
 {
 	struct intel_display *display = to_intel_display(state);
@@ -6458,7 +6474,7 @@ static int intel_joiner_add_affected_crtcs(struct intel_atomic_state *state)
 	struct intel_crtc *crtc;
 	u8 affected_pipes = 0;
 	u8 modeset_pipes = 0;
-	int i;
+	int i, ret;
 
 	/*
 	 * Any plane which is in use by the joiner needs its crtc.
@@ -6482,15 +6498,11 @@ static int intel_joiner_add_affected_crtcs(struct intel_atomic_state *state)
 			modeset_pipes |= crtc_state->joiner_pipes;
 	}
 
-	for_each_intel_crtc_in_pipe_mask(display, crtc, affected_pipes) {
-		crtc_state = intel_atomic_get_crtc_state(&state->base, crtc);
-		if (IS_ERR(crtc_state))
-			return PTR_ERR(crtc_state);
-	}
+	ret = intel_joiner_add_crtcs(state, affected_pipes);
+	if (ret)
+		return ret;
 
 	for_each_intel_crtc_in_pipe_mask(display, crtc, modeset_pipes) {
-		int ret;
-
 		crtc_state = intel_atomic_get_new_crtc_state(state, crtc);
 
 		crtc_state->uapi.mode_changed = true;
diff --git a/drivers/gpu/drm/i915/display/intel_display.h b/drivers/gpu/drm/i915/display/intel_display.h
index fbba7b9b4181..8c9fb2568607 100644
--- a/drivers/gpu/drm/i915/display/intel_display.h
+++ b/drivers/gpu/drm/i915/display/intel_display.h
@@ -378,6 +378,7 @@ u8 intel_crtc_joiner_secondary_pipes(const struct intel_crtc_state *crtc_state);
 u8 _intel_modeset_primary_pipes(const struct intel_crtc_state *crtc_state);
 u8 _intel_modeset_secondary_pipes(const struct intel_crtc_state *crtc_state);
 struct intel_crtc *intel_primary_crtc(const struct intel_crtc_state *crtc_state);
+int intel_joiner_add_crtcs(struct intel_atomic_state *state, u8 joiner_pipes);
 bool intel_crtc_get_pipe_config(struct intel_crtc_state *crtc_state);
 bool intel_pipe_config_compare(const struct intel_crtc_state *current_config,
 			       const struct intel_crtc_state *pipe_config,
diff --git a/drivers/gpu/drm/i915/display/skl_watermark.c b/drivers/gpu/drm/i915/display/skl_watermark.c
index 4351f460cc83..3163d565eb9a 100644
--- a/drivers/gpu/drm/i915/display/skl_watermark.c
+++ b/drivers/gpu/drm/i915/display/skl_watermark.c
@@ -577,6 +577,11 @@ skl_crtc_allocate_ddb(struct intel_atomic_state *state, struct intel_crtc *crtc)
 	if (IS_ERR(crtc_state))
 		return PTR_ERR(crtc_state);
 
+	/* Joined pipes are committed as one unit */
+	ret = intel_joiner_add_crtcs(state, crtc_state->joiner_pipes);
+	if (ret)
+		return ret;
+
 	/*
 	 * Used for checking overlaps, so we need absolute
 	 * offsets instead of MBUS relative offsets.
-- 
2.43.0

