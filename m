Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671784;
	b=x35fQARbA/Um7NwRagQC0IpY5vPYssCkxG4dSvyq3qSYDK7dwHKMUfvvoKYzRJSy7fe4
	 Rj1onxQiMcO4Dj6kLqDAs92jzKGfDeTPDOaeSbeZ3iYo0YsJ4YOLrHAXaR7eEwvYQ2XLk
	 1RUZe2cznZgdPcghUIj3DCEp39hX7Ybfwv3PCXfvfDA90bn1hZIyRm60S5Y+AaSY6UWLy
	 zMwETN1GNzCQ6v9wH1YUsYGfhTFlO0eM5MiVke70CSTB72yk73T5T65xZYjYKKmhQrjZ3
	 MF/9LrQ0VnwVIOeU4ELe+m6hDTwNrk2UOAl4QYVYAGy2TqDOUu8qM0DR6Z+qRbAqMsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671784;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Organization:Content-Transfer-Encoding;
	bh=UaHbBjWZlbOuTraiuI171WhDb+/F/w1k4pEpX+kV73w=;
	b=Ikdzmy7tQOSl5AaznbEWKc17hE/hqY2z0W127DxCxhSUVKNtXzZCGM4qhY2YnrsWriSk
	 +eUMhNDEc0y+iyL/ffaaLBm47Y9r6SdcZeIhlJ8KaIfwH3BzGg1YPmrj/Yx5zf1J4hL/Q
	 s30hx3FcZ7QfaK7tEuLpII4oc9dOmINJL5PxMKof+kEau7giJeHW5H5bReauGnG7RfLtd
	 WZC9iGo0qRaxrMS8Alrz8tUBOVyT3ijeYNbiUnNOdN9px/z6GaumB4VUky8PfTlJj5WKu
	 fCHYdYNo+YWqCP2tvJ4IVL04hxYFLNGBvLLMkja2IwAvv3pdOLraY2pNRwvxoLwuxqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kVAXLKeH;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83903606A32D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 19:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83903606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kVAXLKeH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796671784; x=1828207784;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=UaHbBjWZlbOuTraiuI171WhDb+/F/w1k4pEpX+kV73w=;
  b=kVAXLKeH1rKdPigaV8WlpO0fmHtbW4HGxTguXRK7BNI0Bau8q1v+8Qp4
   UJgt1/Pxjnbzdz+5S/ytONb0WYlLKqNfpjPYEhO7dSe4s1EBE2SldYqrA
   QwsPA6TBfduIHPah3Xiv2s+7CUK8DDgmzM5Nk6OXRK8TP49Px4lX1+ZaR
   3iNmy+7p3fA4f2NulZ2RNalG68bL2Ew9fBicFQTW1xy0kfE5wJ/KVHpHo
   uk4LQ+bfRy5s1L2LWKQKlHERux+hKXqrJMc3QbFTzBpdGzdEa2nw7BG03
   eoacUjKCfwD4NH6LCuvt0x1KhTqO0XrIDMTqjlKTQ4ixqgCxP+JgjjjlF
   g==;
X-CSE-ConnectionGUID: ZzVTFTTER/GQQBmcVMShmQ==
X-CSE-MsgGUID: kHZI7EZqRgKgywqBlPfsnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5707968"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5707968"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:29:44 -0800
X-CSE-ConnectionGUID: B1xScme1Sau13djAnfEnXg==
X-CSE-MsgGUID: PEImmjqWSjuHIo4haYS0PQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14707028"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.90])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:29:41 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: stable@vger.kernel.org,
	=?UTF-8?q?Mateusz=20Jo=C5=84czyk?= <mat.jonczyk@o2.pl>,
	"Barry K. Nathan" <barryn@pobox.com>,
	Holger Raschke <hraschke@freenet.de>
Subject: [PATCH v2] drm/i915/cdclk: Don't WARN for a missing DPLL0 override bit on SKL/derivatives
Date: Mon,  7 Dec 2026 21:29:37 +0200
Message-ID: <20261207192937.23703-1-ville.syrjala@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204231720.922-1-ville.syrjala@linux.intel.com>
References: <20261204231720.922-1-ville.syrjala@linux.intel.com>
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
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

Apparently most (all?) SKL/derivative systems come back from
S3 with DPLL0 enabled and locked but without the override bit
being set.

Suppress the WARN for the missing override bit but proceed to
sanitize DPLL0 to make sure it's in a state we want. During
boot the GOP does set the override bit correctly, so the
sanitization doesn't kick in there.

So far this behavior has been observed on HP 17-by0001nw,
Dell Latitude 7480/7490, Lenovo ThinkPad T14 Gen 1, and
NUC7i5BNH.

v2: Only suppress the WARN, not the sanitization

Cc: stable@vger.kernel.org
Reported-by: Mateusz Jończyk <mat.jonczyk@o2.pl>
Reported-by: Barry K. Nathan <barryn@pobox.com>
Reported-by: Holger Raschke <hraschke@freenet.de>
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/17997
Fixes: a6e9767ca2e3 ("drm/i915/cdclk: Ignore SWF18 in SKL CDCLK sanitization")
Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
I decided that since this only happens during S3 resume that it's
probably better to keep the sanitization and just skip the WARN.

It also looks like this might be how it works on all SKL/derivative
systems. In addition to the already reported machines I dug up a
few KBLs locally and also saw the problem there. Sadly someone has
removed all suspend tests from the CI BAT runs so we're not
catching any of this in CI :(

 drivers/gpu/drm/i915/display/intel_cdclk.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_cdclk.c b/drivers/gpu/drm/i915/display/intel_cdclk.c
index 5d50f0e3b0df..9e969ac9c7fc 100644
--- a/drivers/gpu/drm/i915/display/intel_cdclk.c
+++ b/drivers/gpu/drm/i915/display/intel_cdclk.c
@@ -1020,12 +1020,20 @@ static void skl_dpll0_update(struct intel_display *display,
 	val = intel_de_read(display, DPLL_CTRL1);
 
 	if (drm_WARN_ON(display->drm,
-			(val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
-				DPLL_CTRL1_SSC(SKL_DPLL0) |
-				DPLL_CTRL1_OVERRIDE(SKL_DPLL0))) !=
-			DPLL_CTRL1_OVERRIDE(SKL_DPLL0)))
+			val & (DPLL_CTRL1_HDMI_MODE(SKL_DPLL0) |
+			       DPLL_CTRL1_SSC(SKL_DPLL0))))
 		return;
 
+	/*
+	 * On most (all?) systems DPLL0 gets enabled without
+	 * DPLL_CTRL1_OVERRIDE being set during S3 resume.
+	 * Don't WARN about a DPLL_CTRL1_OVERRIDE mismatch.
+	 */
+	if ((val & DPLL_CTRL1_OVERRIDE(SKL_DPLL0)) == 0) {
+		drm_dbg_kms(display->drm, "DPLL0 override bit not set\n");
+		return;
+	}
+
 	switch (val & DPLL_CTRL1_LINK_RATE_MASK(SKL_DPLL0)) {
 	case DPLL_CTRL1_LINK_RATE(DPLL_CTRL1_LINK_RATE_810, SKL_DPLL0):
 	case DPLL_CTRL1_LINK_RATE(DPLL_CTRL1_LINK_RATE_1350, SKL_DPLL0):
-- 
2.56.1

