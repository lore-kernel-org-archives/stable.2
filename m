Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596389;
	b=sdDpf9sGgm6MhR7xUZDFAJuDWlmkiUtIeutly5CCz++3KDB93fPAneJpI5eEmTQ4wg+c
	 SFMxbtaQyN2KwsRAHUKCX6WzNUZyvwo24m+7esDWyo3FrCY7Z6o+xTENaND+4ijRZTVtX
	 tTR9I2M6bBT6OlXikrXLabEOjJ1K7GYausaewXKYqLHKgcrgrFPT7lv9+s1zf2IaV5wQa
	 UZbwNk1S7SyYNsbPDm880W8aQ/XwPXw3Qco2UjuFfHvzCslX4AMVNv2oSaOsta8/7hJ8Z
	 J2V1M71vx7z108USvUzPcxWF1kj4lPgSzSWuMG1j7qfGTFCpNmiCbvp+wWpMqsZ1vOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596389;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6YvxqqpwEfUU5ExbAv6wpOG1l97WKgzlbMGLkDzgAAQ=;
	b=uPNe7NJdGl11QrZfQR8/H1WbpAkaomA1StDTFLk0TX53WhEOjbWakdMPYpKTXtFvtvct
	 UrMEhEysBeCIcWXtCemMRSg+stY3O7xrJEc76uwVou/CrDKekDqoJaZAJqBGJ+lfIe13F
	 74k8trA89SSJLORvXCvA0A8IZe/AuO4PHFvpyKrLb53mCf3W5EgoTXz/HAy0G50xOZ30r
	 JRIHWLJjvKMz/5etLejxm6bhYkPtgBcRWX/c4jPantgs8XgAM1HAtNWmpSNcu/ef3N9rL
	 2ZBGfBNsf2spFelKS8QSSN9eqSWzagvhYqQn+UXE/Vzxo4r9YONVBYzAFeM2l02robg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mJ5aiakm;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE09D606A689
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE09D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mJ5aiakm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797596388; x=1829132388;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=XIrDVQiJd88LtsffVK9yIEr2399Z/4Ieo86JTSitg8o=;
  b=mJ5aiakmHe0d1KMp3/4L8BGx5VTnYjd0CS65kJzPS210hai7F4PxpY1p
   /nLo9MuSDwGvRUTod0LGY8E1qRGmNzLMMYU/N7hRsPnCY3hZ1Y38+zOV+
   igr4ETNaJmuK10kGMm7qAIDMOxT686aWNrtxTlpeGKdmobTcDw87OkmRB
   gMUXG9x+bHTNSvx9N3bFM/iqEGTyyPHcWlZtu11oHPcGhLcq4w4gAUUIC
   d+/e9Z8WJnEkGRIY+txWS1u7SPJ7PmUHYXIawOloLbwXgUVMpSW/auLSB
   r6F2Ywrs1JvvsA+dMYOp/lHDEWzd4f3ZMfMoBuEl5C6FMP8zFnE08KnGF
   A==;
X-CSE-ConnectionGUID: F7zGrXQ+SWaDi520O4Y5xQ==
X-CSE-MsgGUID: mNTkb2VqSDC4LrCDlsvx+g==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1512549"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1512549"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:19:47 -0800
X-CSE-ConnectionGUID: izjbyxQqRl+2Fi0HHy85PA==
X-CSE-MsgGUID: Y8vLkmjXTYiW/gqroX3vxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19961189"
Received: from display-adls.igk.intel.com ([10.211.131.198])
  by fmviesa013.fm.intel.com with ESMTP; 18 Dec 2026 04:19:45 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Mika Kahola <mika.kahola@intel.com>,
	stable@vger.kernel.org,
	Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH v2] drm/i915/dsi: Allow 5 ms for link readiness
Date: Fri, 18 Dec 2026 12:19:43 +0000
Message-ID: <20261218121943.3767135-1-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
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

Some DSI panels take longer than 2.5 ms to assert LINK_READY.
Increase the wait timeout to 5 ms to accommodate them.

v2: Add stable@vger.kernel.org (Jani)

Cc: stable@vger.kernel.org
Signed-off-by: Mika Kahola <mika.kahola@intel.com>
Acked-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/icl_dsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/icl_dsi.c b/drivers/gpu/drm/i915/display/icl_dsi.c
index ea0cdb7822f39..921939ffa7ea8 100644
--- a/drivers/gpu/drm/i915/display/icl_dsi.c
+++ b/drivers/gpu/drm/i915/display/icl_dsi.c
@@ -864,7 +864,7 @@ gen11_dsi_configure_transcoder(struct intel_encoder *encoder,
 
 		ret = intel_de_wait_for_set_us(display,
 					       DSI_TRANS_FUNC_CONF(dsi_trans),
-					       LINK_READY, 2500);
+					       LINK_READY, 5000);
 		if (ret)
 			drm_err(display->drm, "DSI link not ready\n");
 	}
-- 
2.43.0

