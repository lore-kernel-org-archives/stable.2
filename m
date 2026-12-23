Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990498;
	b=dF7nJHrKfXb9ZmIyXGbNQoik8BmQ48y/A6xlEOOO1Ncoo+UucJByMqYmbj58t+Z0phRo
	 1MDjppGea1+PAL18Vac491/1A1LUypFV+E5TSyb5vjcxpC2a5aMqLaOI77dMAfFzqhIfo
	 rIsv2IkFB/sfd649vnGRchNHeHG2EMS9lXXext/PxaTi3/7yLNZ7pw0sQrlNZeVQfeDjt
	 Vg6ukxhzFBS6Ffo0JDy0P4ez5YkROWPastrynoQ2u+EFb/9ee0v5zDsctIotSdlhIOXkA
	 I5tgZIxoEGLx2L/ZCG69GBbzK0hjf+cUSxmrFmeOqgHBoeVD/oT1vdXrEvRC+XpvnKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990498;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bXVrAVP72L0q1iazd3xrKbUyC8xIOl/+WjFlWnpZVXY=;
	b=Srf1ipw4rLZGp5A6dVDi4jGFT7VQ7eTJgTeycaBSjorx9fsxAv+YDoRstD66RN5w6Trf
	 BttuXmh02YoWtlXDSRFlpDaQ4u8ftuMxE+2GUkX+i0b7s771oTRzSJ39wT0DOv3J+iJcg
	 UHBa/7emenvBuibUDAk6j6LjiE9nQS0K2rDPJdbmDgOsLuwr6WC78QRkh/oU1nAQ9KVhM
	 yueElOAX/3ApG117NzszUOt3azTiyJYuCofwk/6gvn8QYDNEB0d48YoTqJ8qk5ycCoAxU
	 QAvW4ftv1WJvzrA4iAJsV8zgMW33tywCkb9Oulen+fnOTXhneb+NmrGUsBDDTccNC6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="QMq0/LDP";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EC6606A333;
	Wed, 23 Dec 2026 01:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97EC6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QMq0/LDP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797990498; x=1829526498;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XcNgcUQhluufrow0fKioRIpa/Hq3wR5pnbSzsjURb/Y=;
  b=QMq0/LDP2nPV6UE8L9K7BP4Ops2mtQUMRGUApGqJpGBUFuRomMuDq7bH
   Fmu3DXF1Lxig67piCqbRhTUjDmN9jyxHmQmpv4nbKNSJ4NoXS/5z17JSw
   7uFuXniAC++dh4FHuHLRkYeac6ogQiYLgkei304a2gJK0l3Tx4afNB5wM
   frIVqodzz+qGfOfAWZxFqxDdWIu0wAoRWl4vdSn0fIafBa51ROsdYXSxc
   PMtTs6ihn76PGc/GQfwbkHG73hAjS/TL6kCwWBO1EajE4lkisxbtxkYTB
   mk4AoD291QUKYmGAzF6sVLFiWBfTz2L9LPqaNhj/EIAY5aRlTRNwYhez6
   Q==;
X-CSE-ConnectionGUID: GkJcLvagT+iCQ1w0F4cvCA==
X-CSE-MsgGUID: W5TqBNwRQPmCRwPcdQuAEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="236792"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="236792"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:48:17 -0800
X-CSE-ConnectionGUID: N4cjxFWBSROflcUWvRLZ/w==
X-CSE-MsgGUID: gi0Ofk1NRFCunScNHxeiig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19066174"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa003.jf.intel.com with ESMTP; 22 Dec 2026 17:48:17 -0800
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
Subject: Re: [PATCH v3 02/10] dmaengine: idxd: detach the user fault workqueue under the event log lock
Date: Tue, 22 Dec 2026 17:43:00 -0800
Message-ID: <20261223014300.3414167-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <49ec1605-d564-413c-8402-121084ccb2ca@intel.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com> <20261211152113.597556-3-daniel1.byrne@intel.com> <49ec1605-d564-413c-8402-121084ccb2ca@intel.com>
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

On Fri, 11 Dec 2026 23:28:43 +0000, Dave Jiang wrote:
> why not just do
> 	if (!evl)
> 		return;
>
> 	guard(mutex)(&evl->lock);

Hi Dave,

The workqueue still has to be destroyed when the device has no event
log, so it can't return early there. In v4, I'll introduce a small
helper so that there is no conditional locking.

> This is kinda awkward. Maybe just use a helper function. the wq->type
> doesn't need to be under evl lock right? Suggest to avoid conditional
> locking pattern if you can help it.

Yeah, it is. Since the walk checks the pointer under evl->lock then that
is good. I will drop this for v4, so the probe sets wq->wq and the type
as it does currently. The patch then only changes how the workqueue is
destroyed, in the remove and on the probe's error path.

Thanks,
Daniel
