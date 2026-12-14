Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243136;
	b=WHmYMhvNvRcMRRUYOjXYPKi34kxQEUhz60L0uIqO2UNZ9j6SK4zRvHl92Tj0BdjWA8uC
	 rMbeSiT7GWYw2KAYHzCLx4uNAYzjffjmIJCZvqZc2wvA0VbMQA/SCiXsvmEqIRpz2lEuC
	 9azGqmFGar6lQE9AAV673Q++LppUg4u6GGvpFQNmICxbKEjU/6veQ50LN+1O3+tjSvzlw
	 acPGzxhWJfuAHfOca2VSAEvqOc/T7GuQLes7M3NAscXuMmibby9E+k9nCxj6awljGr95i
	 yz0fy5YBGafb6A6gCD0Fb2zxmJkYtUwnj3zp/a1wygprXkrovK5Tfc4o2FJ0ArlUw1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243136;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Organization:Content-Transfer-Encoding;
	bh=EAQBk7mVsem+XMu2VHnvvNLhCaYKg1yIV8pgaMZoTU4=;
	b=ozDEg3vFVXC7EI/OfpVIYGDzXFBGU+4gj231K2PloNH/yF1JvwUOBbtQN5M645b7UtOZ
	 7ORAlRCdx7mpSexKLKO26iaxzK3L9aEZnBSF8t1NAFXfGAtJNOe8aUn+EPzzYG8JlNAoQ
	 PCHaE7FDwdR4fNMmc6ETsSV3jnaa5QHZ1ke0GO8TuHUTujChHAn6GFR8wwn1yGVJOoPRc
	 ZOan3T/5m7t//gPffvMXcvaiRoNMijSCQEOj750EsZaVYjCMkp7cObdJzkU7PlE4LLsi1
	 Cii+gr86AZMvSReZcvTC/tHR9DlkhrrKUQ98Z3S7RC1jg/KAp1slVlfAdpvQXFEmZ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DrN58Tuz;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041A1606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 041A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DrN58Tuz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797243136; x=1828779136;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=EAQBk7mVsem+XMu2VHnvvNLhCaYKg1yIV8pgaMZoTU4=;
  b=DrN58TuzhEXpeyjizXOGyidyBcpB/YTIa3HCj8ZKbtcsVBLWL+3wk+RP
   8hSoPCkGwMWHtUDUWgB7lfvCveTxhZvsGKrj89HQ8SyW1MvqaokygvQp/
   0ZBfHz/ZmPf2nlyagkIWFkp2qIjhY36Ow8yb9TjFfxt7QneUhy5HEfTSS
   kpb0lSP4/RURZWo1Z5hqqCVsdpjf3/MYRlcKO2x+vzH5D4xoP3BmXg3pq
   VwpOJmmFghZ7O42w9zDJRhNap8tZ3Mu7+cZG56nBGOfBFxQt9K+0S3RcL
   tI+/sQ3Jt3FyEC93AvQT/oPNMWED9eEQp8pQ7OfOReT5RCiMHciUTXrc5
   g==;
X-CSE-ConnectionGUID: LGQ1UkSmRgmfhkd3TCs39g==
X-CSE-MsgGUID: 1SfvfkF3R7GkHEvWBSyBSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6149158"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6149158"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:11:07 -0800
X-CSE-ConnectionGUID: DVSXFs5CTM6vtxZYQGrklw==
X-CSE-MsgGUID: qMrY38x6Q0+irr2SKDv6rA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16496969"
Received: from dev-417.igk.intel.com ([10.91.214.181])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:11:05 -0800
From: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: arun.r.murthy@intel.com,
	suraj.kandpal@intel.com,
	michal.grzelak@intel.com,
	stable@vger.kernel.org,
	=?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
Subject: [PATCH v2 1/1] drm/i915/buf_trans: fix NVL's default buf trans table for edp
Date: Mon, 14 Dec 2026 11:10:52 +0100
Message-ID: <20261214101052.2162659-1-michal.grzelak@linux.intel.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261210103114.2557047-2-michal.grzelak@linux.intel.com>
References: <20261210103114.2557047-2-michal.grzelak@linux.intel.com>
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
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
Content-Transfer-Encoding: 8bit

It is reported that register values implemented in the default edp's low
vswing buf trans table for NVL result in reduced eye's height. This in
turn breaks compliance testing and causes screen flickering under some
conditions.

Use DP1.4's buf trans table for NVL when edp is in HBR3 mode or higher.
Also use DP1.4's buf trans table when panel requests high vswing.
Otherwise use edp's buf trans table.

Reuse edp's vswing selector from VBT#27 to check if panel requested high
vswing.

This commit does not make any changes to vswing/pre-emphasis override.

v1->v2
- invert low vswing check (Sashiko)

Bspec: 20142, 74493
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Arun R Murthy <arun.r.murthy@intel.com>
Cc: <stable@vger.kernel.org> # v6.19+
Fixes: c4b2da6dc110 ("drm/i915/ddi: Define LT Phy Swing tables")
Signed-off-by: Michał Grzelak <michal.grzelak@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c b/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
index cc5912178d9c..d44fceb72e1a 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
@@ -1778,7 +1778,8 @@ xe3plpd_get_lt_buf_trans(struct intel_encoder *encoder,
 {
 	if (intel_crtc_has_dp_encoder(crtc_state) && intel_dp_is_uhbr(crtc_state))
 		return intel_get_buf_trans(&xe3plpd_lt_trans_uhbr, n_entries);
-	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP))
+	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP) &&
+		 use_edp_low_vswing(encoder) && crtc_state->port_clock < 810000)
 		return intel_get_buf_trans(&xe3plpd_lt_trans_edp, n_entries);
 	else
 		return intel_get_buf_trans(&xe3plpd_lt_trans_dp14, n_entries);
-- 
2.45.2

