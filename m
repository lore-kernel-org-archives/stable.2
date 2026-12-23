Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990499;
	b=Z5O5Ymbqk4LHlpux0vCHtRkfcnE/o54Fm53zOLUVcY0LT2RwnQQwA0CMyiAcswrAQA9G
	 7LK43lOB25hbbGtShdwxceS77+Km5uXPUgzsDlfOfzCJ0eoZhnaU2S2wXhKjGhcw4aRoU
	 DyZeIN8V6McLkw3S1WTi59D0oV1Qy9SfszICklz/8wClLkCmpf9UsOQViTF2Mo4/30E0E
	 Uw+0edk7wKgVOGc+Uq06tGYd2Vc6DHVawSITgXt6Mphg8n+RGCLfioy2Btf9KiJkQv0gW
	 uCKxJ7VqX7T9+FenbK0RzjmIA2oyLEjWzJG40ApLkkFn2XAvZqs0aMBUirs2zU8/M+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990499;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/lYpFv92x/cKhHLVB1A8eqTwXkuqMwTBDpfyiLoQ35I=;
	b=xG3UToXSFwiKFYIjlNLfNMAA5F1BucTM1sCk/KUyh4eyvojdues+zEzzLLQPEJqPrT7X
	 j7Hoiup4LCr5daTe8G1NMhtpqgztQuA9MZDhaVc1TTCLiDFFlQh9EdC9bI8tMTqXgthpu
	 sBXPEO8Wue4nAeOXsxz8T30E+6we30xRRPZ7GFWeUz6zpm+8IrE6wajf7hjGTHdz8teFr
	 bc0A8IqLgR+wfbtYSpXHBF2TRoBTfCZeTyT9FbwP/9U2ywv2cnd0MJaWRZ+S0PEr9bf2d
	 AS3CGLE5SMIDJK8rg1C6+IQ3E+Qlo6ObfTxthEObcVLLiny+0IcLk3F4d8zj1IExIZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bK0KOyvX;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF47606A33D;
	Wed, 23 Dec 2026 01:48:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF47606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bK0KOyvX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797990500; x=1829526500;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/lYpFv92x/cKhHLVB1A8eqTwXkuqMwTBDpfyiLoQ35I=;
  b=bK0KOyvXf/7plFORTnzkdEGVor/RZnVVhL08wOF3i53WbcrvqFB6AlV4
   o47Zk7NvMgzT4a67szz8vz4+s6+jGuD67tETZe6ZjylbtLIAlCQoZ56GT
   xuRSvdwM3yKqonHX/+u/WAEwgInYX31sk6M0Z00HcC/cZ5bB2cpHNpMsw
   gGupKkNM99O79RBiJX5WfeiwYhvCV0To/qAEPRi/v0SBm731kTTJ3YmHs
   hykVR2ULUoXb0GNqXCj/VDOeaGujcvdux81fsgyQL+2KiLScQgRv3i1T5
   XaB8lPRoXshKdEwNjimsDZ8RPRlPXUudTXUQwig0J5GPRNtddvj0DU7um
   A==;
X-CSE-ConnectionGUID: pUE8+XbrQn2TJ8qxjtZcvw==
X-CSE-MsgGUID: kR8UGdubRza5zoD+QTTvWg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="236801"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="236801"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:48:19 -0800
X-CSE-ConnectionGUID: ml9Y6zx/RdyDXiUjU+C7vA==
X-CSE-MsgGUID: kAtF3ytbQX2ZEQ1gz/sHyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19431710"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by orviesa001.jf.intel.com with ESMTP; 22 Dec 2026 17:48:19 -0800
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
Subject: Re: [PATCH v3 08/10] dmaengine: idxd: read the event log size under its lock in the setup
Date: Tue, 22 Dec 2026 17:43:03 -0800
Message-ID: <20261223014303.3414184-1-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <63ca81e3-48af-459e-a51a-197331c22a23@intel.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com> <20261211152113.597556-9-daniel1.byrne@intel.com> <63ca81e3-48af-459e-a51a-197331c22a23@intel.com>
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

On Fri, 11 Dec 2026 23:40:25 +0000, Dave Jiang wrote:
> scoped_guard()?

Thanks Dave. I will use guard(mutex) here and in the restore in v4.

Daniel
