Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302149;
	b=Vro8mSAnYHltnxh5Zc8rgV1uWoxesyR9RbhsC1iYLLjo+yjdvOiaObmqNK6fnVOaZ1LJ
	 1KILlZ6TSNbYG5WkQSDbHB4aBVli6IWfbLvoM+H4ODdLxDvQrcuN4UzOy/Mzy5+8hv5OD
	 UNw36xR6k3sE8k0a5zj4s9pxhCC3C9dO8KCJH+CgQRzBtF/EKRRF0bl7bppEOP2+9mHx4
	 rurgXQ72TtHEW43olUyoupcLkIA+9jNlMcjuzHpncgEv9Kt46ju64SGv00xu82UO7/H8A
	 b8Itwfda0d7wVff4vrBANta3i0f+iwY0z3lFCOSjJHFPSPEGNxBL8zHE/eMLmomjqOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302149;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-Ironport-Invalid-End-Of-Message:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K+4AnkoMBYeMxtjDX66ZHGSX6ZqQ25I0TTXWN40ZruM=;
	b=YVxR2NJ9oP+95hdhDUjmYgeG5wCb3EUTFgOAH4S0SmlogoYUjEqIv3KS2+oZUDFXPEBd
	 rswgyFmBRnAGITGpu7rcfbtCYYP6lhEFat0gTmfs8dFBgbRyOOeb4DFmcWvXEfUAPjUo4
	 mB4ekTAq77aZdklA9BwJA201xjfYS5pCVjNbSs7ix/28XYg7HmohQndKkZ0W5xJurl8Cl
	 tBeuATIAhMB9OLvGglG2RUFMxj8FuPGS0t4ncc+WfNQuWo9JZ1YhwZGHgBHaTfnUWrvWB
	 7pJXDSFjgDqn56buHxGeL07unwaGSh6DwOuHR4YXj/z3Vceb4Zvb6pUS6CGp+R1N8Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=irwVVtYM;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B06606A31A;
	Sat, 26 Dec 2026 16:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=irwVVtYM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798302147; x=1829838147;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=K+4AnkoMBYeMxtjDX66ZHGSX6ZqQ25I0TTXWN40ZruM=;
  b=irwVVtYMLKH+0tJ/VQL7A3Xl8oDznSToMgHIM8nouGDv9tMrUeA1slfR
   sKCXawwggKvN2fpqBjk2dCyGBirFhUev2p+HtJXYXkjXHarrpQfG+2pOe
   ZtDVJiJlJpPZyuUtfYvhy62CgMpzoXn6oN0v8jrMSm/etRq8171OYDbZb
   vaNh+kZqHJwfkXjq2UqUgkMAizuye9Iy5wsqEUslXflXCzbcCYyDRCPFG
   EmPhMKJJ0qTuub00nsz6OhkoPIR1zw65+r04w9myKEDoRvodLL+S5N9Ko
   fmVK5nvezUrvPqiwNcHER5UP92D6P8TmVyM7d/K3gBg/jXRNNb38dcG8j
   A==;
X-CSE-ConnectionGUID: zuzgMECxTlK5jhnczzbwDA==
X-CSE-MsgGUID: LGgdtGNESdOFrAJGH+S/9w==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7318881"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7318881"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 08:22:27 -0800
X-CSE-ConnectionGUID: GlEp3l6hRjiAzPctg96sxg==
X-CSE-MsgGUID: IZUAypHUSaGOC1TCRGTHWg==
X-Ironport-Invalid-End-Of-Message: True
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="16542203"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 26 Dec 2026 08:22:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhUXG-0000000030l-3udG;
	Sat, 26 Dec 2026 16:22:22 +0000
Date: Sat, 26 Dec 2026 17:22:21 +0100
From: kernel test robot <lkp@intel.com>
To: Ibrahim Zein <zeroxjacks@gmail.com>, gregkh@linuxfoundation.org
Cc: oe-kbuild-all@lists.linux.dev, linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>, stable@vger.kernel.org,
	Rohith Kollalsi <rohithkollalsi@google.com>
Subject: Re: [PATCH v8 1/4] usb: gadget: f_printer: keep the io requests
 reachable across disable
Message-ID: <20261226171505.3dbNC1tI-lkp@intel.com>
References: <1798284044.7046-2-zeroxjacks@gmail.com>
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
In-Reply-To: <1798284044.7046-2-zeroxjacks@gmail.com>

Hi Ibrahim,

kernel test robot noticed the following build errors:

[auto build test ERROR on usb/usb-testing]
[also build test ERROR on usb/usb-next usb/usb-linus westeri-thunderbolt/next linus/master peter-chen-usb/for-usb-next v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ibrahim-Zein/usb-gadget-f_printer-keep-the-io-requests-reachable-across-disable/20261226-132044
base:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git usb-testing
patch link:    https://lore.kernel.org/r/1798284044.7046-2-zeroxjacks%40gmail.com
patch subject: [PATCH v8 1/4] usb: gadget: f_printer: keep the io requests reachable across disable
config: arc-randconfig-2200-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226171505.3dbNC1tI-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226171505.3dbNC1tI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261226171505.3dbNC1tI-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/usb/gadget/function/f_printer.c: In function 'set_interface':
>> drivers/usb/gadget/function/f_printer.c:977:9: error: too many arguments to function 'printer_reset_interface'
     977 |         printer_reset_interface(dev, false);
         |         ^~~~~~~~~~~~~~~~~~~~~~~
   drivers/usb/gadget/function/f_printer.c:923:13: note: declared here
     923 | static void printer_reset_interface(struct printer_dev *dev)
         |             ^~~~~~~~~~~~~~~~~~~~~~~
   drivers/usb/gadget/function/f_printer.c:981:17: error: too many arguments to function 'printer_reset_interface'
     981 |                 printer_reset_interface(dev, false);
         |                 ^~~~~~~~~~~~~~~~~~~~~~~
   drivers/usb/gadget/function/f_printer.c:923:13: note: declared here
     923 | static void printer_reset_interface(struct printer_dev *dev)
         |             ^~~~~~~~~~~~~~~~~~~~~~~
   In file included from <command-line>:
>> drivers/usb/gadget/function/f_printer.c:984:33: error: 'struct printer_dev' has no member named 'interface_gone'; did you mean 'interface'?
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                                 ^~~~~~~~~~~~~~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:60:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      60 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/usb/gadget/function/f_printer.c:984:17: note: in expansion of macro 'WRITE_ONCE'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                 ^~~~~~~~~~
>> drivers/usb/gadget/function/f_printer.c:984:33: error: 'struct printer_dev' has no member named 'interface_gone'; did you mean 'interface'?
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                                 ^~~~~~~~~~~~~~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:60:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      60 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/usb/gadget/function/f_printer.c:984:17: note: in expansion of macro 'WRITE_ONCE'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                 ^~~~~~~~~~
>> drivers/usb/gadget/function/f_printer.c:984:33: error: 'struct printer_dev' has no member named 'interface_gone'; did you mean 'interface'?
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                                 ^~~~~~~~~~~~~~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:60:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      60 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/usb/gadget/function/f_printer.c:984:17: note: in expansion of macro 'WRITE_ONCE'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                 ^~~~~~~~~~
>> drivers/usb/gadget/function/f_printer.c:984:33: error: 'struct printer_dev' has no member named 'interface_gone'; did you mean 'interface'?
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                                 ^~~~~~~~~~~~~~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:28: note: in expansion of macro '__native_word'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |                            ^~~~~~~~~~~~~
   include/asm-generic/rwonce.h:60:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      60 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/usb/gadget/function/f_printer.c:984:17: note: in expansion of macro 'WRITE_ONCE'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                 ^~~~~~~~~~
>> drivers/usb/gadget/function/f_printer.c:984:33: error: 'struct printer_dev' has no member named 'interface_gone'; did you mean 'interface'?
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                                 ^~~~~~~~~~~~~~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'
     682 |                 if (!(condition))                                       \
         |                       ^~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:60:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      60 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/usb/gadget/function/f_printer.c:984:17: note: in expansion of macro 'WRITE_ONCE'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                 ^~~~~~~~~~
   In file included from ./arch/arc/include/generated/asm/rwonce.h:1,
                    from include/linux/compiler.h:394,
                    from include/linux/build_bug.h:5,
                    from include/linux/container_of.h:5,
                    from include/linux/list.h:5,
                    from include/linux/module.h:12,
                    from drivers/usb/gadget/function/f_printer.c:14:
>> drivers/usb/gadget/function/f_printer.c:984:33: error: 'struct printer_dev' has no member named 'interface_gone'; did you mean 'interface'?
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                                 ^~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:55:27: note: in definition of macro '__WRITE_ONCE'
      55 |         *(volatile typeof(x) *)&(x) = (val);                            \
         |                           ^
   drivers/usb/gadget/function/f_printer.c:984:17: note: in expansion of macro 'WRITE_ONCE'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                 ^~~~~~~~~~
>> drivers/usb/gadget/function/f_printer.c:984:33: error: 'struct printer_dev' has no member named 'interface_gone'; did you mean 'interface'?
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                                 ^~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:55:34: note: in definition of macro '__WRITE_ONCE'
      55 |         *(volatile typeof(x) *)&(x) = (val);                            \
         |                                  ^
   drivers/usb/gadget/function/f_printer.c:984:17: note: in expansion of macro 'WRITE_ONCE'
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                 ^~~~~~~~~~


vim +/printer_reset_interface +977 drivers/usb/gadget/function/f_printer.c

   969	
   970	/* Change our operational Interface. */
   971	static int set_interface(struct printer_dev *dev, unsigned number)
   972	{
   973		int			result = 0;
   974		unsigned long		flags;
   975	
   976		/* Free the current interface */
 > 977		printer_reset_interface(dev, false);
   978	
   979		result = set_printer_interface(dev);
   980		if (result) {
   981			printer_reset_interface(dev, false);
   982		} else {
   983			WRITE_ONCE(dev->interface, number);
 > 984			WRITE_ONCE(dev->interface_gone, false);
   985	
   986			/*
   987			 * The reset above disabled the endpoints, so the receive
   988			 * requests that were queued are back on rx_reqs and nothing
   989			 * has queued them again.  Do it here, or a reader that is
   990			 * waiting for data waits forever.
   991			 */
   992			spin_lock_irqsave(&dev->lock, flags);
   993			setup_rx_reqs(dev);
   994			spin_unlock_irqrestore(&dev->lock, flags);
   995		}
   996	
   997		if (!result)
   998			INFO(dev, "Using interface %x\n", number);
   999	
  1000		return result;
  1001	}
  1002	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
