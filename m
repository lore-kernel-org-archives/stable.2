Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304068;
	b=ju4P+Hw1lBzh3H9emMpxJpRJ+9PK5jm/UY4cz8EvCZGfuaxBsldwdRmfM4aCG9Oweg1c
	 mq3Ejcy/Ws0Pm75GF2DoT1jP1B0sG6G0H3hr/2xyrkKb5ujdIVVuW2Fge6RTY24hEslJr
	 wNM6xeQyv9o9sYC/mjM4FZB51VbB2YFAbNKoaP+4Sf3jD5b5Ix9UycmIBdW1wLYzcXWW4
	 NSvVvCGAMNmnLCSZuWF6Ro1tlOM2gl82O9dxngVNnxSva9Cv9Zcn/BBRPyU5MK3tW7FCf
	 jvneGfvXnKo+VbdK3OoSlNhhh3B8dyE/3yXwLMzrwX9/3AzRcnvIfl1Gz/nEMtJAq4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304068;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=A9PqIm4W1K/UHaw7dhixsX8wjayhVbh7CsLDLsMnOZQ=;
	b=D7bPkZ5SvxgNpWBtMs7NID5HEeCu99sQprcz+rhDpqpD7mcdH4hXWPZxg6JY2y497H7q
	 OG5MEMrEmqGNZ7gMsPJrjXGD/zZSvfWbbb2Isz5x+KFs1EVvSs/nlbaLA2UYUTr4da9GH
	 ahgXJ1g45xMTA+X7BczxSm7Xz2HxM0hBz020vC2uLXXdhxCIr1nVUivFwgQDnOMRE6juH
	 vSCNqrBszcK5oC3XIolMeUegD+Q5f3b4ujMbzNhBvugor6V+twOSafJuaKBkz6QAKLzXE
	 Q1Pf/MrVFgBODn/+HYKeq4fSxeDeqmXDxQDZWDr6e8FabW26nkGL6qnWaeURKLgS/zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kMpMgRDz;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73DB606A31F;
	Sat, 26 Dec 2026 16:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E73DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kMpMgRDz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798304068; x=1829840068;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=A9PqIm4W1K/UHaw7dhixsX8wjayhVbh7CsLDLsMnOZQ=;
  b=kMpMgRDz5BJG2dQJtB8QURbsJ9gR8MhqpqNKqZKDohRzlLBqUvLKup+n
   R3oY1M60Yypf8XoMbIPQsKoUnuMUxPbpvxuftTRdzScvh4ypGSrX8y+ke
   8FTIPyWxDG88XryFFii89QaIUZ8gd8TC9I/yin3Z9fre/+r+rhKHWQt6a
   NAKtItViYzrEV2Jw/PE+Jvo+Fi2HK0pUE8XxHoGoV9/uI4eUIQ9HjEOJI
   enyH/m2F1p4o/OHbgKS2OI9D/+gooMyKCXY6zo0gUHDOo6y/KyvzQkpI7
   vm1JwvYsLf6UcXl1RxxC7Fvfjh44GUyQa2pBewSjOvjGrscY1KS/zoFfg
   g==;
X-CSE-ConnectionGUID: sbTJP9H+SGC0mHpQPdI9rw==
X-CSE-MsgGUID: 7wR8LYRUTDixHORSlc0k0g==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="6920230"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="6920230"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 08:54:28 -0800
X-CSE-ConnectionGUID: kdLmk7EDTGeQcx++Z5V6/g==
X-CSE-MsgGUID: pSzgLxj6QSaz5CuKXags7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="19984227"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 26 Dec 2026 08:54:26 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhV2F-0000000031H-2y10;
	Sat, 26 Dec 2026 16:54:23 +0000
Date: Sat, 26 Dec 2026 17:53:40 +0100
From: kernel test robot <lkp@intel.com>
To: Ibrahim Zein <zeroxjacks@gmail.com>, gregkh@linuxfoundation.org
Cc: oe-kbuild-all@lists.linux.dev, linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>, stable@vger.kernel.org,
	Rohith Kollalsi <rohithkollalsi@google.com>
Subject: Re: [PATCH v8 1/4] usb: gadget: f_printer: keep the io requests
 reachable across disable
Message-ID: <20261226174359.WhQQRs3h-lkp@intel.com>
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
config: csky-randconfig-2001-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226174359.WhQQRs3h-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226174359.WhQQRs3h-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261226174359.WhQQRs3h-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/usb/gadget/function/f_printer.c: In function 'set_interface':
>> drivers/usb/gadget/function/f_printer.c:977:9: error: too many arguments to function 'printer_reset_interface'; expected 1, have 2
     977 |         printer_reset_interface(dev, false);
         |         ^~~~~~~~~~~~~~~~~~~~~~~      ~~~~~
   drivers/usb/gadget/function/f_printer.c:923:13: note: declared here
     923 | static void printer_reset_interface(struct printer_dev *dev)
         |             ^~~~~~~~~~~~~~~~~~~~~~~
   drivers/usb/gadget/function/f_printer.c:981:17: error: too many arguments to function 'printer_reset_interface'; expected 1, have 2
     981 |                 printer_reset_interface(dev, false);
         |                 ^~~~~~~~~~~~~~~~~~~~~~~      ~~~~~
   drivers/usb/gadget/function/f_printer.c:923:13: note: declared here
     923 | static void printer_reset_interface(struct printer_dev *dev)
         |             ^~~~~~~~~~~~~~~~~~~~~~~
   In file included from <command-line>:
   drivers/usb/gadget/function/f_printer.c:984:33: error: 'struct printer_dev' has no member named 'interface_gone'; did you mean 'interface'?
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
   drivers/usb/gadget/function/f_printer.c:984:33: error: 'struct printer_dev' has no member named 'interface_gone'; did you mean 'interface'?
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
   drivers/usb/gadget/function/f_printer.c:984:33: error: 'struct printer_dev' has no member named 'interface_gone'; did you mean 'interface'?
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
   drivers/usb/gadget/function/f_printer.c:984:33: error: 'struct printer_dev' has no member named 'interface_gone'; did you mean 'interface'?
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
   drivers/usb/gadget/function/f_printer.c:984:33: error: 'struct printer_dev' has no member named 'interface_gone'; did you mean 'interface'?
     984 |                 WRITE_ONCE(dev->interface_gone, false);
         |                                 ^~~~~~~~~~~~~~
   include/linux/compiler_types.h:682:23: note: in definition of macro '__compiletime_assert'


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
   984			WRITE_ONCE(dev->interface_gone, false);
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
