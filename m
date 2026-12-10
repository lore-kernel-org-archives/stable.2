Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895398;
	b=P5b22uV4NGlMGA16/cRWoXH4AVLDD9gVH+Al0aHWkLbhqqziadxUFcFBQ5a840AVSixg
	 mszGkVQyxuWzjhoUNJGkSKVP5OH+o2BNJuGN64LZATFuVxNuMG5JP3zivaSTdUQQMbbh8
	 /828Yf9wUyYlIykwCbzOWdn/7Acug+xF1fqJygBdzDhi334vDpnYdiu5FmpniYmhFWwok
	 bZ2u/+ewTaRr1N7ahEcVRLSlnDe3OIe8BQ4FGr+ms139Y7zEyDBpB1LUFYB7tRR2IxmBz
	 EkijIgDnNzClXBbI0S6LpkXBJoUhEnh7jgrKbNkPNvKwXAe/M4MsNGcky6XSGqD59JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895398;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DUiGTNypVUnkprObO3X2MMLOQ/qI2P8LtvOW0Ivg1RU=;
	b=lputb6xGMSYgzqXjJWhBTKjxQ9XWMonlwjcD0GqpgDWDAk6coHcUPTw+/i4ZFIc1/tqc
	 rTrhzmNij6aFoot2D82xJ3YQDvzpcYbDb7yHC1p7ndITOlQfISwgehiuZkaVlqN2ur7Sw
	 tkNjG+kPTB+yP6H6KaCLJsYnTtb/iTXleZ14Vqc1oumIHKSAwSAwfuCCc5ZstkRCojkJk
	 kgwrcennLfT1NlwanVruLrWHlKtFYNxMNmC8/J0DfToDptBZBWfW6gvoQs4jvWXUYqRy3
	 Gy/11AAC0J3d3iyp6k3eemYf2WOre8CHsTBl4219KzWfAqck5xdLkJ774BJOkE63PAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nM4HtaL9;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7CB606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nM4HtaL9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895398; x=1828431398;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DUiGTNypVUnkprObO3X2MMLOQ/qI2P8LtvOW0Ivg1RU=;
  b=nM4HtaL9BDAyxgUWu2jRWdksG4Vcgrxf5Pou3w0d2+j6TYMP+MEa855Y
   YlHrzOBcX43cjEJh0vEjpGpDoEaEeZLOSr01KwcEL841yQv4bI0YVgB8W
   by3mjbw0JtONLmPeQ3t8NHg38Rpk78oB6TCQV+Wz7elMO94aSyMZ4zIol
   fh6Dd3Qqzif+ggVJV+bosjCmAXGfXFwZpfNO2ZBeGmt6xTdHk7kToIea3
   zIZqji/zRLqR0v+s7h0RLNXsoCD8D2s9NXPYSFw9o1saZPsIfX1ZUzIx7
   AfMF9QAXoClNVzEC9NFxCHMenwrrTddh+9xGD+nuWlM0RabFACqT2p+tx
   w==;
X-CSE-ConnectionGUID: 3bqHmDTsTlCpqB61cjHO8w==
X-CSE-MsgGUID: CPMLMJ0qQIKjCUggRGXuqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5871678"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5871678"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:36:37 -0800
X-CSE-ConnectionGUID: 4VC6CjGzRK+1RwoipFsOqg==
X-CSE-MsgGUID: V+AEjh8aQ52H+jTL6RcJmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15433875"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
  by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 01:36:35 -0800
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
Subject: [PATCH v1 1/8] drm/i915/color: Clear plane_color_changed on crtc state duplication
Date: Thu, 10 Dec 2026 14:43:26 +0530
Message-ID: <20261210091340.1257377-2-chaitanya.kumar.borah@intel.com>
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

plane_color_changed is set during plane check when a plane's color
blobs change, and is used to size the commit DSB. Unlike the other
per-commit flags it is never reset when the crtc state is duplicated,
so once set it stays set and every later commit on that crtc gets the
large DSB buffer.

Reset it in intel_crtc_duplicate_state() along with the other
per-commit flags.

Fixes: a78f1b6baf4d ("drm/i915/color: Add framework to program CSC")
Cc: stable@vger.kernel.org # v6.19+
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_atomic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/drm/i915/display/intel_atomic.c
index 8badcd4c04ae..0f810461d3fd 100644
--- a/drivers/gpu/drm/i915/display/intel_atomic.c
+++ b/drivers/gpu/drm/i915/display/intel_atomic.c
@@ -269,6 +269,7 @@ intel_crtc_duplicate_state(struct drm_crtc *crtc)
 	crtc_state->update_wm_post = false;
 	crtc_state->fifo_changed = false;
 	crtc_state->preload_luts = false;
+	crtc_state->plane_color_changed = false;
 	crtc_state->wm.need_postvbl_update = false;
 	crtc_state->do_async_flip = false;
 	crtc_state->fb_bits = 0;
-- 
2.50.1

