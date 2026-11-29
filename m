Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795940191;
	b=kmmSIq+dnm3YQw4d81DiGRO4yv95S/s0RyeecA41ctRK8IhETMDrOyuGz8jpKy8/GNgz
	 Mnyz2CyzCtgALk/6zqak0eyPSF8+89JrNZxX8baDHXnTZIm3lehcrqYfiHI0JvmAznt37
	 WqH+R12j+Ytl0k8Yye4H0xTJRCGgie7kN8D+sp6R3ZMG3am3thk93QpBtQNLN1WKQKL2F
	 6qXG7Uvw/Z2ungdMBreQJTh4Mqhxn9OHI6Ne4kLLCEmFO5VsaHe0V5tGt1+PRWEaN8fO/
	 1p4iKUgfCxkOPWpzCwWXPOGhffa2djbM67AyDIZOy2ZpWGdxPJ5NDC2ZUT6bCkFxJ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940191;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=NcHQ0uQSP4WcuxxgnAAG6KB6s3/c5VB/8CtTd5+Ujgg=;
	b=OmSR1NKIM2BhJMym4c1gpknI8Wz9VmHOqhnFIK5GDNqB27E+vp6tQmt+brGteZCv1ytM
	 4nutqRSaX8auXyxnbEoTtN0Ed7Yw6kpS+gxG/u60lRonytR5N7jG8u/VHo2NSQEI1+Vfh
	 92LhuEja11YLTfIg7Sa5TXB41EppRx27xivJutxG7BuGBmV4kOnQH75eOCqtYCIjIlHfv
	 vC4gQ2Ucu2shvI+xxnOCXVhbRkbPgOaHWGDaxMUjNAM1ExITyl88TLKg29zW3lEkMC8KN
	 fp6H50FmttOx/Z9vXu20w40Jm/jIcV0qdWyndna8zO+z3Fwla8dHl/PJVcp31I2dj+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mj7LHmNm;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBF5606A323;
	Sun, 29 Nov 2026 08:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBF5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mj7LHmNm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795940191; x=1827476191;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=I7/aWABCnH7qZjsXvUYr/Izp6cPbcZf744nj5u97nAg=;
  b=Mj7LHmNmRFyjZHOYYf/1r07YIXn8Wxa/6XmYW8aGXqzVP/h0FWkn8Jec
   ad4QmHPj1p/5syGxiNIlkZIIvxODNdC/ZUD+iV7AyUfyMZuj9d0R54g9d
   FHAhSa6y8sPeRaoPo+ija5Qe5LiSDDGSo0NNNBJrup5qc6R/z801edf5h
   8VTO4sP19xCGjt7UuTzRVHbM9IocEjI1W5IvvwDx+T8wFEWQcqGJTMipr
   jV4FCxhfc2GiLya6mvG4zbxywD9HqJUSPt+ETnuQTAAJJ4FzZDZnaVJrH
   7b28Qv48rn9dmXkc51TRF2kCckLNESP19dEMJEuIPaBz+21O2FC4MK8/R
   Q==;
X-CSE-ConnectionGUID: iDIUKRq0QAOwDEvoMDyzqQ==
X-CSE-MsgGUID: 3RHOVPiUSum2dVeNgOhECA==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4628821"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4628821"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 00:16:30 -0800
X-CSE-ConnectionGUID: H6gM88ypSo+fgMDx5O+OuA==
X-CSE-MsgGUID: ENnaaZlqRe2WzWm/4mT4AQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="14443066"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 29 Nov 2026 00:16:26 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXa59-00000001Ye5-0ceo;
	Sun, 29 Nov 2026 08:16:23 +0000
Date: Sun, 29 Nov 2026 16:16:03 +0800
From: kernel test robot <lkp@intel.com>
To: Vladimir Bely <vlwwwwww@gmail.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2] drm/msm/gem: defer shared GPU VM teardown until last
 VMA user
Message-ID: <20261129161110.lCqUxpjD-lkp@intel.com>
References: <20261129011759.1025516-1-vlwwwwww@gmail.com>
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
In-Reply-To: <20261129011759.1025516-1-vlwwwwww@gmail.com>

Hi Vladimir,

kernel test robot noticed the following build errors:

[auto build test ERROR on drm-misc/drm-misc-next]
[also build test ERROR on linus/master v7.4-rc4 next-20261127]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Vladimir-Bely/drm-msm-gem-defer-shared-GPU-VM-teardown-until-last-VMA-user/20261129-041758
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/20261129011759.1025516-1-vlwwwwww%40gmail.com
patch subject: [PATCH v2] drm/msm/gem: defer shared GPU VM teardown until last VMA user
config: arc-randconfig-1001-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129161110.lCqUxpjD-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129161110.lCqUxpjD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129161110.lCqUxpjD-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/preempt.h:11,
                    from include/linux/sched.h:15,
                    from include/linux/ratelimit.h:6,
                    from include/linux/dev_printk.h:16,
                    from include/linux/device.h:15,
                    from include/linux/dma-mapping.h:5,
                    from include/linux/dma-map-ops.h:9,
                    from drivers/gpu/drm/msm/msm_gem.c:7:
   drivers/gpu/drm/msm/msm_gem.c: In function 'has_vma':
>> include/linux/cleanup.h:298:9: error: unknown type name 'class_gem_lock_t'; did you mean 'class_read_lock_t'?
     298 |         class_##_name##_t var __cleanup(class_##_name##_destructor) =   \
         |         ^~~~~~
   include/linux/cleanup.h:416:9: note: in expansion of macro 'CLASS'
     416 |         CLASS(_name, __UNIQUE_ID(guard))
         |         ^~~~~
   drivers/gpu/drm/msm/msm_gem.c:59:9: note: in expansion of macro 'guard'
      59 |         guard(gem_lock)(obj);
         |         ^~~~~
>> drivers/gpu/drm/msm/msm_gem.c:59:9: error: cleanup argument not a function
>> include/linux/cleanup.h:299:17: error: implicit declaration of function 'class_gem_lock_constructor'; did you mean 'class_read_lock_constructor'? [-Werror=implicit-function-declaration]
     299 |                 class_##_name##_constructor
         |                 ^~~~~~
   include/linux/cleanup.h:416:9: note: in expansion of macro 'CLASS'
     416 |         CLASS(_name, __UNIQUE_ID(guard))
         |         ^~~~~
   drivers/gpu/drm/msm/msm_gem.c:59:9: note: in expansion of macro 'guard'
      59 |         guard(gem_lock)(obj);
         |         ^~~~~
   include/linux/compiler.h:165:17: warning: unused variable '__UNIQUE_ID_guard_549' [-Wunused-variable]
     165 |         __PASTE(__UNIQUE_ID_,                                   \
         |                 ^~~~~~~~~~~~
   include/linux/cleanup.h:298:27: note: in definition of macro 'CLASS'
     298 |         class_##_name##_t var __cleanup(class_##_name##_destructor) =   \
         |                           ^~~
   include/linux/compiler_types.h:16:23: note: in expansion of macro '___PASTE'
      16 | #define __PASTE(a, b) ___PASTE(a, b)
         |                       ^~~~~~~~
   include/linux/compiler.h:165:9: note: in expansion of macro '__PASTE'
     165 |         __PASTE(__UNIQUE_ID_,                                   \
         |         ^~~~~~~
   include/linux/cleanup.h:416:22: note: in expansion of macro '__UNIQUE_ID'
     416 |         CLASS(_name, __UNIQUE_ID(guard))
         |                      ^~~~~~~~~~~
   drivers/gpu/drm/msm/msm_gem.c:59:9: note: in expansion of macro 'guard'
      59 |         guard(gem_lock)(obj);
         |         ^~~~~
   cc1: some warnings being treated as errors


vim +59 drivers/gpu/drm/msm/msm_gem.c

    51	
    52	static void put_iova_spaces(struct drm_gem_object *obj, struct drm_gpuvm *vm,
    53				    bool close, const char *reason);
    54	
    55	static bool has_vma(struct drm_gem_object *obj, struct drm_gpuvm *vm)
    56	{
    57		struct drm_gpuvm_bo *vm_bo;
    58	
  > 59		guard(gem_lock)(obj);
    60	
    61		drm_gem_for_each_gpuvm_bo(vm_bo, obj) {
    62			if (vm_bo->vm == vm)
    63				return true;
    64		}
    65	
    66		return false;
    67	}
    68	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
