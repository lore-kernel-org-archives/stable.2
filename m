Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798849682;
	b=kzDXACz7Ka5AbOmzylkvySDUBWiq/bXhitxkq2uyAO6tK/uKNOdfTdfiIPaKZht4K+BJ
	 Awpkt/nzRWrPwsLTns3SZeFvSCxpF0NzADTLkZhdGqjkr7k5NYJ95MvPMPgVCbnxYpC7+
	 Ji6wGUt2PuciVgjAXGEfV+EQ28OkvB+Bd27AGk7q1TZsWtDyUtXgXCGtc1DgfyUkUauex
	 AfZTKnkZgH4rCu9nTVvNYIs7QMV8BNNnl8rO1LJwMH1WHS6uLJDS749femeV141QHfN0+
	 438uUTW+9TQOOxMAbt4Nqsl9oSU8kUV3yW+VUGIZH9iXUfbSQ5e8Kqb3e6fhCDjqYnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798849682;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=mOEzlXlPTUSpC+j7v2EdF2qCOUnhA2skmA3TxCGNCQo=;
	b=AL/LesYs1g3Lu+AYi6aJOZzSl5M5cs0Ec6n6LDiUt6LsnukDaizLkI/16tZUZfurVSwx
	 q4qxHNzOHbWTuSU1Z6szQpv7j74B5zlMmFwms2agFBDvBw9DWM8ZeYf25bfQeIWTtoN7Z
	 Q8KZjHJKgksFu822gf3hovW2jAcSqxNjNfopVyZ2TryYqo5AoaIgyAlIqEj2feJkx2rYJ
	 aiPmuKFiJXwLRYx/spMUst33WMUWzFtV5YRgGeQ7dhWNckRdG0Ou8iN5QcjMZTqb/Bblv
	 l1x3SG4gZ4OSzCtrB9HpAu/UripJo/NMgQb8bj55arSwtRNf0YSViNRExa9X7GMJuCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jz7qDoAa;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F90F606A683;
	Sat,  2 Jan 2027 00:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F90F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jz7qDoAa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798849681; x=1830385681;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mOEzlXlPTUSpC+j7v2EdF2qCOUnhA2skmA3TxCGNCQo=;
  b=Jz7qDoAabvRFfZ7aTm2TgDm/Of/YjQz3jPJvxU0ZxPwkQAF6dFgqTFac
   LMquJvCUU08jUwnCJ+bQkD8/wkCfOYBXbtzxNEeS6sXkkxfsGv+rCTqeu
   zo7GRu5qJtJwb3qlNjaecRKplDvyBRlz1scmih7nKc0RsVggEUnYrq2fR
   9YQ43tMJUDyWABuP8YItmCiIU05m5Op3ip2NVzxlPhxTMDmnJHULldaVe
   2BAsMqWCJiXhg7BSwbQqxX7GEByHKgYp1yZi1QrPGkvnBapX4eM2mocQE
   h6R89vYc9GtnXa8deYnBGwip5QcxjQ8ueIhhbVHm9Qt+rcMT1y2KsrOs6
   w==;
X-CSE-ConnectionGUID: R7dGA2EcQWGoO2Op3xnc7Q==
X-CSE-MsgGUID: cbR23XbjTIC0DKNCp889/w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7693694"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7693694"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 16:28:00 -0800
X-CSE-ConnectionGUID: R+kTKhpwRKyvjFoGARaUxA==
X-CSE-MsgGUID: BbRCSsKqQu+YMpkna5feuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21833384"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 01 Jan 2027 16:27:59 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjmyS-0000000015P-14sd;
	Sat, 02 Jan 2027 00:27:56 +0000
Date: Sat, 2 Jan 2027 01:27:35 +0100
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
Message-ID: <20270102012645.cA7Q5LGs-lkp@intel.com>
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
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102012645.cA7Q5LGs-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102012645.cA7Q5LGs-lkp@intel.com/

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
