Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798785340;
	b=N4zCf/SSEmlaTWNPZE/+r9CVqMX4TE5JYQcJ3Zd7aynHaNAGPGA36Jfdvs1+UUOJQ+LH
	 hUCtqTQbClz6QNbBqdkST3qdLWB2BX6MY1v3y3dlukqh3+LdF5SgUHfXe9oKZXUh2QMHn
	 cZyLdzcRYiKMy7wLJwlusxaKLmsgGU2RBhUCJWVDiQ/8uRWrzm7yImKjIUaXGdNvaeqt7
	 SsF0Mi9O/lpAwUSR3+b7/4Q8lRElERgfDeZL1C6mquCNCroc1Tm0QTV1TQst68XDsTzba
	 TdPrcM3olZhReynxKcLc4Eu26lvvYmffZAU4rLHLLOE3gKxe/itD8jfVCqM/cy/0XAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798785340;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cEnB+dlf2zbJ2B3qE9gUl81VY2+p3nJVUJzzdFioGmE=;
	b=NfnbAWCz1fDRR/MiZDu57FVYPeRGDKSNfcZof41YBzqCThr941dRQhAIiF7788XgeqnS
	 m2h/4XLwONejSy+ZAT/yVzIhSjdmrc+RFY00U9PaTxZ4UZZOZ8r0eoHiglV0nTaMNEDno
	 cRQ1IxeQM4SdVN/GctogklahWpcL6XXAgXdg+PDT1zPE818mOb5dPy12Hymu0ClygBJdb
	 IXqY/3axoSjNhzoTHelg20EY1oRp+Y5htf2Td/A7Jo2BbhLY+vaRun0dV1uZD7aKpHlaj
	 TYE03xzTeWkxA/JVNRKB+cWkE7WoAUH3ZcwW+/FjVRkgsuFxplwerg1vqc3HOboAwKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IYGI2jXc;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22ACE606A683;
	Fri,  1 Jan 2027 06:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22ACE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IYGI2jXc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798785339; x=1830321339;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cEnB+dlf2zbJ2B3qE9gUl81VY2+p3nJVUJzzdFioGmE=;
  b=IYGI2jXcKyrbdMmQLcBR44yb4bVnXxWQclULoBRiVMnj9WOkTC2E1rZo
   ljX7/koIqM7OPzLkgs85SGVfn9ADQ8wVIojBAz5Keh46C3Up/IZR0qyW2
   VXAM5XC99AQlaUPIuuP9hpQlOj+EBwp0AbA1UVZhu+RRpM2ZsL02sXURU
   CaIX3eleSfJD79XPMkACi+eInFksLo6KmPOwpoxQt1coF/ocYujOn02Rv
   ol/ZEMoD9NxA430dGkVgwEPzXWE7hsYMjgahBsyNOCyLZJ3kOU+jXg4RP
   qg0O66MmCVAXH2VDYP7UOM5PKTQv1wDLNz8l5pN3akk2VEuq+Qpb7GUVK
   w==;
X-CSE-ConnectionGUID: CRR0ATQAQlO2Rkymxn+jHQ==
X-CSE-MsgGUID: YYM1cRe9TLylMAaHRc42/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7580073"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7580073"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 22:35:39 -0800
X-CSE-ConnectionGUID: 3zxwYXbHQASalOZl++wnBg==
X-CSE-MsgGUID: fREIKAViSfukIBoWysSHzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="22984818"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 31 Dec 2026 22:35:36 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjWEf-000000000pn-3aN3;
	Fri, 01 Jan 2027 06:35:33 +0000
Date: Fri, 1 Jan 2027 07:34:54 +0100
From: kernel test robot <lkp@intel.com>
To: Yuansheng Yang <0xbeac@gmail.com>, Lucas Stach <l.stach@pengutronix.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: oe-kbuild-all@lists.linux.dev,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4] drm/etnaviv: quiesce GPU and disable IRQ before
 destroying workqueue
Message-ID: <20270101072629.LOEKU38q-lkp@intel.com>
References: <20261230092928.1506460-1-0xbeac@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230092928.1506460-1-0xbeac@gmail.com>

Hi Yuansheng,

kernel test robot noticed the following build warnings:

[auto build test WARNING on ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7]

url:    https://github.com/intel-lab-lkp/linux/commits/Yuansheng-Yang/drm-etnaviv-quiesce-GPU-and-disable-IRQ-before-destroying-workqueue/20261230-172928
base:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
patch link:    https://lore.kernel.org/r/20261230092928.1506460-1-0xbeac%40gmail.com
patch subject: [PATCH v4] drm/etnaviv: quiesce GPU and disable IRQ before destroying workqueue
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101072629.LOEKU38q-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101072629.LOEKU38q-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/etnaviv/etnaviv_gpu.c:1190:1-20: etnaviv_gpu_fence_alloc() asserts &gpu->lock is held but lacks __must_hold(&gpu->lock) or __must_hold_shared(&gpu->lock)
>> drivers/gpu/drm/etnaviv/etnaviv_gpu.c:1866:1-20: etnaviv_gpu_abort_events() asserts &gpu->lock is held but lacks __must_hold(&gpu->lock) or __must_hold_shared(&gpu->lock)

vim +1866 drivers/gpu/drm/etnaviv/etnaviv_gpu.c

  1861	
  1862	static void etnaviv_gpu_abort_events(struct etnaviv_gpu *gpu)
  1863	{
  1864		unsigned int i;
  1865	
> 1866		lockdep_assert_held(&gpu->lock);
  1867	
  1868		for_each_set_bit(i, gpu->event_bitmap, ETNA_NR_EVENTS) {
  1869			struct etnaviv_gem_submit *submit = gpu->event[i].submit;
  1870	
  1871			gpu->event[i].fence = NULL;
  1872			gpu->event[i].submit = NULL;
  1873			gpu->event[i].sync_point = NULL;
  1874	
  1875			if (submit)
  1876				etnaviv_submit_put(submit);
  1877			event_free(gpu, i);
  1878		}
  1879	}
  1880	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
