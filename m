Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990498;
	b=5ECBm+uq+hwu4Zwb+XUQ8799ymVjghBQeexNPwu0Xl9wXPNOrdjtUfaIgO3d/z0d0898
	 iChGwXBVUHk3eXNJY0T87MbwnBf3lQccbVqdcBQvxoQAWeflbR3fov8ULyj5aeio/bQtc
	 z+rPk2Ved3EXfEl6bEnbcyJgI09TzKySDXxAfk7/ZpA73bEbQg/kywIwPIM4pOKpINZe+
	 0N2mHJXHoSfOEI7BDKL9v8UroGhYKsIJwnTf+PnsAbVDR62QTp0QM5rdMJXc0wRVX4856
	 ZeOcc58h42nk61nhM+kIFQIaySYgjFT7QZziJ5mj/ZVRFSDvQoH9w41qKw46nWxSqSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990498;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p41eOLMzROkZAwXSake1NCjmwRy2+PHl8kCoJ1F5Sqw=;
	b=ZX0wzo9dPCL4vc8l8GeMNuXJ9HIL/MojgwByG6Zpq+pBIqVC+SgCIP4mhEclYCZucAOb
	 djpn97HeQ+IqOfnjpON8yIK8obGGFV9EHBpgbKh7VLeljILnHjD1WLX1mZZHx4y4qjnSd
	 epQ9EXuvXgknW1JnBzszHEE+n0DxjLlAvQYYvrV8cvPowjkTQgKGAaqOk9940QaOk+XoQ
	 d6CiV+Exfg8MwiU90cmd/sBIzoe7hQaBOF86ICpe0z+P3nqx7gA9RIuMOTyWpqfjUPuuh
	 +6Q/h5hyZHrbA3BnRRdLtvV1oktUTofPb7JZtG/79sKjTH8wWxF5YILsswbQHK+Tcsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XMsgb0B1;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC56606A33B;
	Wed, 23 Dec 2026 01:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC56606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XMsgb0B1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797990498; x=1829526498;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=p41eOLMzROkZAwXSake1NCjmwRy2+PHl8kCoJ1F5Sqw=;
  b=XMsgb0B1cSEYlA4hSGljtfmtHUlJ8JdrJqz3XlQyrCDseZ5v74aojjwm
   pGb2fTQDs+M2W4dTyz1XOStR1IMYm8P+KXwlSjako8ry42NAXQm3Sl3dV
   JeiEOv71Nhr8CnY29aBIDFqPNyO0KoVMUXanhG4yzoTu1ic0cEiZ6ch78
   atiIc0oWZ+AsRoMxJk0tbqtfVPoQOrQLG57YmlmcAsYd1X7qANh0wDH/U
   YUloCugz1cwtXiDULCM4V5Ya5MZzLgF7WQS0PjT2Ixv13WhRlM81zZpeJ
   0QtCgcpOMlMM0J60zEMbSMWBBuxaRZlG/FZdR2wRAB8yOFYXUxh5lFPhT
   w==;
X-CSE-ConnectionGUID: DBZbcJ/nTcaacAhwYFue/A==
X-CSE-MsgGUID: cdNCWVoyST+mqwURpXhs8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="236796"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="236796"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:48:18 -0800
X-CSE-ConnectionGUID: nxeGEdOPQl2EbtqWcJeb8Q==
X-CSE-MsgGUID: n2FDbYzxTF+P3zwey8K7Uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19431704"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa001.jf.intel.com with ESMTP; 22 Dec 2026 17:48:18 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Dave Jiang <dave.jiang@intel.com>
Cc: Daniel Byrne <daniel1.byrne@intel.com>,
	Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH v3 05/10] dmaengine: idxd: take an mm_users reference for the completion record copy
Date: Tue, 22 Dec 2026 17:43:02 -0800
Message-ID: <20261223014302.3414175-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <b6b1f8d1-50b5-4f2b-8394-8868e5967c8a@intel.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com> <20261211152113.597556-6-daniel1.byrne@intel.com> <b6b1f8d1-50b5-4f2b-8394-8868e5967c8a@intel.com>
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

On Fri, 11 Dec 2026 23:36:09 +0000, Dave Jiang wrote:
> This chunk feels like a different fix and should be a different patch?

Hi Dave,

Yeah, I will split it. For v4 the reorder will be a patch of its own
that comes before this one ("dmaengine: idxd: remove the context from
the xarray before the SVA unbind"), and this patch only takes the
mm_users reference.

Thanks,
Daniel
