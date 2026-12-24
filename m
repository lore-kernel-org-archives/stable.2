Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078671;
	b=vXHZncvSJziSCCtVaDvQCLSwaUHKbxMnAKfUmz4cJVtrg7nfCIiI0ljm1PbS3bSjcKlC
	 kCzaDBneblmk7OaDmT1yQpdcQeEWSz5Z9Ag/V0Ey+OSbxpo5baUUaiQ3hh59LQqYACSxe
	 NSQ01Rz2Lo9pzbSimFMCsaC0xp8s6dG8Xhon7IgHbq9miaF+0DnDaC8ltmIvzrUIHJ2rx
	 RTj4b5t78hdU7AqYoFWrGhVC9Dec+dI3+HExnJiiZuUpXPD3pP2K+M3BLN13tBAXV00fS
	 11yfhZGyfkoiTKV1hF1kE2tRfwdWhFLvUFspgr9TI07tPKXdQ04TyPcNvVHkjz02bPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078671;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=e8e2ugHQ7fteaTrRtVi+iErVOhEXKdDVW+xO/Q2jQkE=;
	b=QdCZ0wnVedpJwA5xBYzYxGixFk7IMIKZwU1ubKrLDtQv+DCx4NCKMiIUu7mj4oFvGS3B
	 Wmh/Jlm3BLLvOVLhtLSBPTJxIHCXOnAkx6gyLv+z+91gyU00TG4RvszYfy5zdCUpCl6eO
	 rB02kr+uAy2FZAnIxLA2K8aeiNv80vzDNYrtFgKqHs5KgELFxlLU/2guWaoPQFoU3VokV
	 861oedtrQ/JoTBKQQy4s3bKTVq0z7JoX8dgYcwHFkf/olrVOZSJcFHTFxsIHUSzProdKp
	 IaSoz2p+EFEZn9W/4GT95gQwNasp0VdduHUmnHY0t6CVLJHkFKCbckFHustOvEMDwCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="MpwnrX/V";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A67606A31F;
	Thu, 24 Dec 2026 02:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A67606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MpwnrX/V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798078671; x=1829614671;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=e8e2ugHQ7fteaTrRtVi+iErVOhEXKdDVW+xO/Q2jQkE=;
  b=MpwnrX/VvMPqd0iqsA5PyAyU+kfn3Q1GN+mtPs+uCCUXziMOgMvg/2PZ
   Q2AcpkCSgkpwj798yrennEqGveEztq89ON7Hc1xvSBb+RM3MRVnowsGIB
   z0XUW2yTxdUMG4mpBJ2XtGzsTjIZeYz/U+cZXc0Kvll1xnLy7XDjN9wZy
   /QyPX7wzsvUsKbW6gquOp/788sw5Dtbq5IbkNkPQ3L1WFvMMWnK37ETB3
   pshQUD8I6/oNWUjBbFagbw04Lxjr2zwsGjNSJ+WKqySZwCuF5vOPCE/cP
   ky1rDF4quiQZHn51c6a4iYV5nRFJE3kfICZ8kbLc22W6es2yRuCv3Wh4+
   Q==;
X-CSE-ConnectionGUID: BkYpoN2USHC2wl/Fk00loA==
X-CSE-MsgGUID: P9ujTKGoQxiwypwE7zHIMA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7196066"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7196066"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 18:17:50 -0800
X-CSE-ConnectionGUID: t3z9dK28T7C5dHv/FMeslg==
X-CSE-MsgGUID: BWpaDGI6Rf6XWvGDajM7vQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="16262210"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 23 Dec 2026 18:17:49 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgYOo-000000001dP-3WT9;
	Thu, 24 Dec 2026 02:17:46 +0000
Date: Thu, 24 Dec 2026 03:17:05 +0100
From: kernel test robot <lkp@intel.com>
To: Imre Kaloz <kaloz@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] MIPS: Keep emulated FP condition codes in the R6 FPU
 context
Message-ID: <20261224031424.53I9gAi4-lkp@intel.com>
References: <20261223124153.31917-2-kaloz@kernel.org>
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
In-Reply-To: <20261223124153.31917-2-kaloz@kernel.org>

Hi Imre,

kernel test robot noticed the following build warnings:

[auto build test WARNING on aebb7274476403040d582c61478df8f4a7bf9cd3]

url:    https://github.com/intel-lab-lkp/linux/commits/Imre-Kaloz/MIPS-Keep-emulated-FP-condition-codes-in-the-R6-FPU-context/20261223-134152
base:   aebb7274476403040d582c61478df8f4a7bf9cd3
patch link:    https://lore.kernel.org/r/20261223124153.31917-2-kaloz%40kernel.org
patch subject: [PATCH 1/2] MIPS: Keep emulated FP condition codes in the R6 FPU context
config: mips-randconfig-2200-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224031424.53I9gAi4-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224031424.53I9gAi4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224031424.53I9gAi4-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from arch/mips/include/asm/fpu.h:19,
                    from arch/mips/kernel/cpu-r3k-probe.c:21:
>> arch/mips/include/asm/mips-r2-to-r6-emul.h:86:12: warning: 'mipsr2_emulation' defined but not used [-Wunused-variable]
      86 | static int mipsr2_emulation;
         |            ^~~~~~~~~~~~~~~~


vim +/mipsr2_emulation +86 arch/mips/include/asm/mips-r2-to-r6-emul.h

b0a668fb2038d8 Leonid Yegoshin   2014-12-03  80  
b0a668fb2038d8 Leonid Yegoshin   2014-12-03  81  
3b143cca6e1397 Maciej W. Rozycki 2016-03-04  82  extern void do_trap_or_bp(struct pt_regs *regs, unsigned int code, int si_code,
b0a668fb2038d8 Leonid Yegoshin   2014-12-03  83  			  const char *str);
b0a668fb2038d8 Leonid Yegoshin   2014-12-03  84  
b0a668fb2038d8 Leonid Yegoshin   2014-12-03  85  #ifndef CONFIG_MIPSR2_TO_R6_EMULATOR
b0a668fb2038d8 Leonid Yegoshin   2014-12-03 @86  static int mipsr2_emulation;
304acb717e5b67 Maciej W. Rozycki 2015-04-03  87  static inline int mipsr2_decoder(struct pt_regs *regs, u32 inst,
304acb717e5b67 Maciej W. Rozycki 2015-04-03  88  				 unsigned long *fcr31)
304acb717e5b67 Maciej W. Rozycki 2015-04-03  89  {
304acb717e5b67 Maciej W. Rozycki 2015-04-03  90  	return 0;
304acb717e5b67 Maciej W. Rozycki 2015-04-03  91  };
b0a668fb2038d8 Leonid Yegoshin   2014-12-03  92  #else
b0a668fb2038d8 Leonid Yegoshin   2014-12-03  93  /* MIPS R2 Emulator ON/OFF */
b0a668fb2038d8 Leonid Yegoshin   2014-12-03  94  extern int mipsr2_emulation;
304acb717e5b67 Maciej W. Rozycki 2015-04-03  95  extern int mipsr2_decoder(struct pt_regs *regs, u32 inst,
304acb717e5b67 Maciej W. Rozycki 2015-04-03  96  			  unsigned long *fcr31);
b0a668fb2038d8 Leonid Yegoshin   2014-12-03  97  #endif /* CONFIG_MIPSR2_TO_R6_EMULATOR */
b0a668fb2038d8 Leonid Yegoshin   2014-12-03  98  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
