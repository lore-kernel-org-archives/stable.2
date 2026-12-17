Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518542;
	b=vzenrQC4h8bYcz1rY7tnFZzmkpzRPbJcHSOz1g9b2g7NCQX+FyUsD9WqmVVmzV0MXCao
	 T8K1/ueKd5JtkAsF52Nsh+h5IZLHHCNP+NXv4Jsl9i2Bp65GwNtwKLQaum/OsrHeqs4iA
	 QfzyeqL1NgtvbHBFwYA/V7NTUblKPzrkv0Bf0LJNa6aAvr7sJCFc9++e/7R1cJaeSxdR+
	 B+bO7x9V0bVfA2A4WFPgV3PiPTqfyUSLnJVCLXNLCdFmNnCeFf9dhrbFUnk9vNvaip/gS
	 yXxn3490ltlmwIlCfV2DdtcdnIW7AT+OlVCBjRqlxdipcy9V4ARLgyhyswLo07uQvJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518542;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DDZd/RAz21Xm9n2U/b88x4mVo50HMX/RwydKPNmMZTU=;
	b=VMg4Pqc6xq5o0osoFTh64jXEDSvoLboX9ZVKPI0ebU3L4mw0J7NmkVsTdxa1uIn//Jyz
	 qtb+5JTDdhvj+taFBnmHevevq8AdIi3hljhtRapAPx1D5lsY3gDKkRerAksCKJngOM7AL
	 t+ljgQ5wt5ueTTkRQv+2GX0XaMYWFN/XzKq+J07aYM7j8JjIywXEmWkwowIyTnZqOwOBu
	 jzOnEDHEHuYQxqxsLm8XIapx5bQ6zG1FtDFJD2rhi1rZtY6tzPP3pju7sflwvDAg1JYik
	 pr3WoVfS30qwNwGZAvLAhIpzO3MGaKOLI1765PcP81z6TSdGpcX771uSF0uYXx8es8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cDMLuC4Q;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E04E606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E04E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cDMLuC4Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797518542; x=1829054542;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=DDZd/RAz21Xm9n2U/b88x4mVo50HMX/RwydKPNmMZTU=;
  b=cDMLuC4Q4SxiCzOdRIgob+zaGuGiymAr28LGXT8NI2YirQ2kEpvQl6WH
   fGV2iCRz0j0eLxflUCKESvXm3qinfWkH0Mk5MXGrHyUuEp8AmtilO4vvb
   JCp+v98LdLigaXZxue+UOtmMDX17GDd+mi7xmGbXFIYpCVgrTcpIKb3uS
   mgmtphkmBVXLBHNssHe0ZuG/0PYzB3ZwP8UtFtv+KaWJddD/kxSOsmc6U
   sdoWapehUuyxPGMNoPQ/FgRblv/wTPnOFkEOH2EtgQYyYj1wzhO5EtLJW
   mubYx90+RrFKJu6O5dkCJuTUOu9THpR01ZhRpIXsr+tBV9H/DAJjBI7pP
   w==;
X-CSE-ConnectionGUID: i5+53zt4QqOR/lLH0DLpWA==
X-CSE-MsgGUID: C+TzzWKwRd6O0SSrEfqjnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6639754"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6639754"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 06:42:21 -0800
X-CSE-ConnectionGUID: oRPEKZAOSTaBFhn3tdt+DA==
X-CSE-MsgGUID: hK68OsTRRW2Dkok2idXogg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17795218"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa005.fm.intel.com with ESMTP; 17 Dec 2026 06:42:19 -0800
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>
Cc: Raag Jadav <raag.jadav@intel.com>,
	Ramesh Babu B <ramesh.babu.b@intel.com>,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	anshuman.gupta@intel.com,
	badal.nilawar@intel.com,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] drm/xe/i2c: Fix teardown race
Date: Thu, 17 Dec 2026 15:42:16 +0100
Message-ID: <20261217144218.428160-1-heikki.krogerus@linux.intel.com>
X-Mailer: git-send-email 2.50.1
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

Changed in v2:
- Hopefully prevented the potential use-after-free that sashiko-bot
  found in v1.
- Closed another race window found by our internal review tools - the
  one in amc_alert_reason_show().
- The commit message of the second patch had to be rewritten,
  including the subject line.
- kernel-doc for xe_irq_synchronize_irq()

v1: https://lists.freedesktop.org/archives/intel-xe/2026-December/154131.html

Heikki Krogerus (2):
  drm/xe: Add xe_irq_synchronize_irq() helper
  drm/xe/i2c: Prevent IRQ race and UAF during xe_i2c_remove()

 drivers/gpu/drm/xe/xe_amc.c | 23 ++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_i2c.c | 25 ++++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_irq.c | 20 ++++++++++++++++----
 drivers/gpu/drm/xe/xe_irq.h |  1 +
 4 files changed, 55 insertions(+), 14 deletions(-)

-- 
2.50.1

