Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895400;
	b=yX8dJ/jDKy8cAq7bL1yxYZ0yUMjNY/3LJhxMbRk2HPyRGv05Q3i1rOFzxvBM+Dvkpd8K
	 v59Sz3lqreJ7JrwQvQhEO/7sA3pfAJHmKPPOjeq1+D29CtSDI0P5UELuVivM8OzZif1K2
	 vlH6SZWGGmAlDeafi1R7Syjc5uYYB0CVXNsMavkWfWOtp1pWWgZb+PGaS+ZL/GdgVkjMy
	 gWf6IHcefIMK8p4Ap/ZRFegMUBRyPtrglXBR9mXZxvzAoVZrBperBS6eGFzp+FgzP1s3T
	 v8w0YFZDVw0OM4ROVL3BfRPWm80DH00Lpbg/hKcGHWbRi8nKiGgUjjJX5n7vLSG1CGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895400;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2DnQK2H0NR7rctGHaOcqo+7+zIfC8j5yC9MbKgauges=;
	b=0lEZVCKA1MhzWM5h68111pRpvxv5gd80AcAkO49rnY/kibcXY996Sgc1vfP/8N3uP/fP
	 N/cwf5XfK8ZaV4hd0sC/ExkmZwBijYUsSR7JsV5B0gag9mF4eoaTvXxpvXxdkfLKQZeg9
	 v3gdvsfGKrQwl7QXHXHt0xzvN4TfJrvwoO1x93dr6Ewy43F9/UJ0+exNZXDSDqnBmC9Bk
	 9CUkqZg2xVA2v2SNVuYLgm7jX98rMXgUbgUBXTvA6HePKbZHJTuHoRlJqCaCGAuzN2CkB
	 s3KvKBjO38KxdPi/jnn9aMv3DmzRdPHg9KHt14NadVtpdqmnyze8HuBRu9qDdi7ns2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="NFtYS/E6";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB87C606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB87C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NFtYS/E6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895400; x=1828431400;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2DnQK2H0NR7rctGHaOcqo+7+zIfC8j5yC9MbKgauges=;
  b=NFtYS/E6YaDExRtwsyUKgDJap1RZqObdCHa8Y0OlH/LYmEs+qb/QSfaN
   ecmXWVeiuSBvou3y3FaEUSQ02VeObcKN4/LjrYS10B/OBo2N6LbmpCCzz
   J8q9k2Tb+PWCkMZ8wu8G/ROAtR2MtfLwbDoKTmCow2LuZQ3QNseGTqJot
   DEyFv7WdMtAvbOpDMyCxLfl7dsAkbmexBKiR8Airo+oom+geTD2yLegK0
   ia80Mifnagb1g1ahh97bxzZ/7ln8LN2ZWEMQdl6tn6fTW8RtsN62MISMY
   P6Ddog+2Prgq9xBdZ3eod3n9/mZGerKfIqmAYCiBR7kcGq8mTxjI5H6+I
   A==;
X-CSE-ConnectionGUID: SHLkX8BeSEyquTbYZA39nw==
X-CSE-MsgGUID: mIknxw/KRrSYKZfNWAareQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5871686"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5871686"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:36:40 -0800
X-CSE-ConnectionGUID: EwJNZiUGR46YO97bzwWwIg==
X-CSE-MsgGUID: ADz+1A7UTtiTJ40ktnxQvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15433886"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
  by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 01:36:38 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
	Gil Dekel <gildekel@google.com>,
	Sean Paul <seanpaul@google.com>,
	Uma Shankar <uma.shankar@intel.com>,
	Pranay Samala <pranay.samala@intel.com>,
	Swati Sharma <swati2.sharma@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v1 2/8] drm/i915/color: Pull the plane's colorops into the atomic state
Date: Thu, 10 Dec 2026 14:43:27 +0530
Message-ID: <20261210091340.1257377-3-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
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

intel_plane_copy_uapi_to_hw_state() clears the plane hw state and
rebuilds the color part of it from the colorop states in the atomic
state. But a colorop is only added to the state when userspace sets
one of its properties, so a commit that doesn't touch color (e.g. a
plain flip) rebuilds the hw state without the untouched colorops and
the plane loses its color pipeline.

Add all of the plane's colorops to the state before rebuilding the hw
state. On joiner the colorops belong to the primary pipe's plane, so
add those.

Fixes: a78f1b6baf4d ("drm/i915/color: Add framework to program CSC")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_plane.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
index 4a430d6a0ba9..6e122eaf0b06 100644
--- a/drivers/gpu/drm/i915/display/intel_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_plane.c
@@ -974,6 +974,7 @@ static int plane_atomic_check(struct intel_atomic_state *state,
 		intel_atomic_get_old_crtc_state(state, crtc);
 	struct intel_crtc_state *new_crtc_state =
 		intel_atomic_get_new_crtc_state(state, crtc);
+	int ret;
 
 	if (new_crtc_state && intel_crtc_is_joiner_secondary(new_crtc_state)) {
 		struct intel_crtc *primary_crtc =
@@ -994,6 +995,13 @@ static int plane_atomic_check(struct intel_atomic_state *state,
 					   old_primary_crtc_plane_state,
 					   new_primary_crtc_plane_state);
 
+	if (new_primary_crtc_plane_state->uapi.color_pipeline) {
+		ret = drm_atomic_add_affected_colorops(&state->base,
+						       new_primary_crtc_plane_state->uapi.plane);
+		if (ret)
+			return ret;
+	}
+
 	intel_plane_copy_uapi_to_hw_state(state,
 					  new_plane_state,
 					  new_primary_crtc_plane_state,
-- 
2.50.1

