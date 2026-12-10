Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898683;
	b=eKx2Op+ner5R/u/9ZSF3YzeugdkqIPeeCtFSzaZNSzspyQoiAycoKFZkzncbrj2kSm+N
	 P+SlEpwW80CCrMyrGaTB/4bAD2bES4MfutY4xRxYxtXLcv/87rhtBSJ9wki3lvhScX+IF
	 xFTOS6i9oWwC/Dc6hRcVV0YnI4pNi8lVXy744qWEkEBrhWsYx5KG3TrUl/uBQo5bON5bk
	 Q1y+wQuMT9ubcJvklvXABh20FL/C3viF8nP81x3W07s+McDCRVtVLCraWvBjfWPKTcOi5
	 7YfvldZE4XBD1rYXCqSREAvsZ1BhS+Dh4BC+P3JbSyZO4d3dSmMYf5jsPp/sTXz2ZkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898683;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Organization:Content-Transfer-Encoding;
	bh=3R9+U+ACW3to6EmfBl6/pMRo0X8Yk3tm8V+/+WJJoHw=;
	b=0BZNyIg98wg+T42NlaDLYnVTovvBVczm9vzhPP7FA41N74vT0iGA/TUgzU0pDOuApBus
	 t2DFC9sHh9e8/8ADfzpqQbfWYu9iJ0YGNNau7/Q67vgicbgCQT4FvDSjq1wjdzXcjHMzn
	 q/mnWSw9NkwRbvfqSIbkogPh5s+PzpAORkAQVpXxMq523zCX++al6jp0WgQ30cxb/Kvi4
	 GT9HVchav1IRgCNuSjT53PwDIseuX5+pWVSLohwlTeph6IBrqERH6zIwFzbuAXWR7eHWP
	 dqCaKGBYqTeLAI//9jiKM90v6VV5mlVsRlpxmqz1HgcpF6LHBihN3HTTLKGnp2d/AUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mODj5K3j;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D34E606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D34E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mODj5K3j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796898683; x=1828434683;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3R9+U+ACW3to6EmfBl6/pMRo0X8Yk3tm8V+/+WJJoHw=;
  b=mODj5K3j8FQmfK7sx8ThqptIlaYsuC6Nqfz3/2Sos9T/S0RFqIUbfBZB
   GElxXUckvVogEaRXPUtf95mny5TrSjJ827IPPKumvZ3cOZOqt66iw8pG6
   dph6J9uGwZNHulrWUoaCqZwa8pzyX859w+RVvbQuVc1LxsYoC7aEiKit/
   WKYh6Ht/0aoEEuW+7K1D/Ge8z+wbP02ViiBXIG+8lyvY5BsqTThrqxxd6
   F6ALsjinOQvZeComNv1AkAnE7t+UU4nJmi0UPTLa8jB8ZdL+DsdTHdu3b
   PqQtcmjU65dmor73ZiUcPzRDjcy8pkmuhkmUmid3JgKcnx7PiOPjydw+Q
   A==;
X-CSE-ConnectionGUID: opZ/gR8lRuiahG4fE0xvKg==
X-CSE-MsgGUID: O4ddilHHS5G3HDc9JULHpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5785441"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5785441"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:31:22 -0800
X-CSE-ConnectionGUID: ZgC696ZGSUeNStyAW2OUlg==
X-CSE-MsgGUID: FzACk+68SciTVquxfEXQFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15501341"
Received: from dev-417.igk.intel.com ([10.91.214.181])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:31:21 -0800
From: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Arun R Murthy <arun.r.murthy@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v1 1/1] drm/i915/buf_trans: fix NVL's default buf trans table for edp
Date: Thu, 10 Dec 2026 11:31:14 +0100
Message-ID: <20261210103114.2557047-2-michal.grzelak@linux.intel.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261210103114.2557047-1-michal.grzelak@linux.intel.com>
References: <20261210103114.2557047-1-michal.grzelak@linux.intel.com>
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
index cc5912178d9c..3cba97fdc50b 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
@@ -1778,7 +1778,8 @@ xe3plpd_get_lt_buf_trans(struct intel_encoder *encoder,
 {
 	if (intel_crtc_has_dp_encoder(crtc_state) && intel_dp_is_uhbr(crtc_state))
 		return intel_get_buf_trans(&xe3plpd_lt_trans_uhbr, n_entries);
-	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP))
+	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP) &&
+		 !use_edp_low_vswing(encoder) && crtc_state->port_clock < 810000)
 		return intel_get_buf_trans(&xe3plpd_lt_trans_edp, n_entries);
 	else
 		return intel_get_buf_trans(&xe3plpd_lt_trans_dp14, n_entries);
-- 
2.45.2

