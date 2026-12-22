Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957400;
	b=LORG140iTdFA29IlFQeRix9g9OsG2nNJd5jjqKe+pSNrL0cLTYBsBlzZgAAavXPMsSDU
	 WxbWGhBkvaHA5XFaWV4s+d2+ViLiH3DLGeYOwH7DRpM/5XynRkorlWjO4fVFazHWmzx2t
	 d9ZFAAgOrg+ta7laCXjE2p+HdWPAzX/LypRv2MUIlkusaCgV5bJ1o1CotUIcWeClQUlHt
	 6BckeEABgfSVmFAAI9Y7b7kzW7ad2wr6TgzXB1fCZmFS7C4tiOoSYIeWuh1On/sbIeq+t
	 wrFCE7X0hqXwvCABBDBP9Zl3Bfx3LjptHSW/SXJEXTPUKV4fyLFxdbI4yQWGzZ/dh8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957400;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9S+ZWYpys8BDaAxeHqAyoz8TcVGQeDuVCkvvqaM6KVo=;
	b=LjKifnKQBR3ZkkEnnH6NZLeBiRXHwWUphebBD/Buoi8xXkDcSOtWlRx7jt7IlhSHk698
	 6Pl0+wtPpG7J+mmQ7uejuZdgGAukMNZ2mXb9psdEB8csgJ88UDeToQ31O/v2k5NDDLMgw
	 aiWRGMnokEIU1qTy1YTMuJmrSsU699b01AnDdquaj8XvkcAdaQZamGNPj8vSFTAGDkPfk
	 UBrHHZyw2nYuLknIYJyTNR3gZEqYGGx1ACCVbbuOx5+LzIE3h8QZaPpCqUEqABhqQjYHW
	 zw2fOTblXidha6kJiHMzWZKvQUhX1DB/rC7SQNzDyax4kJJbohRnCL0dUUzXB7F0uxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kcFN9HZ3;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938D9606A31A;
	Tue, 22 Dec 2026 16:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 938D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kcFN9HZ3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797957400; x=1829493400;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9S+ZWYpys8BDaAxeHqAyoz8TcVGQeDuVCkvvqaM6KVo=;
  b=kcFN9HZ3YUYeX64EQT9bMkm4cuXEcU0AsJ6gKRerz9vghVilbJv36gkA
   BOB/QoUMUe3RfpWHXSj1zEoV89AmD3E5I4vNYoeoqZfNhA9gxcc/tr2dg
   S6NsEkVeEXPYE6sH7cbjimYboNvBmHRehZCXo/IuFl3IB4+9du9KTsXCS
   Wn2DpLwj8T5bzs3qBqDnr9cZ9QircjHGXGZ1K5VjCP5nweVQXEiMVh4QH
   51Ng4ROefQGpUkhKS1b3tM1pnXxtOVN49212vNa+gic9hpfbG/w662eZz
   +Wrd5Ojr39kRujyYi+t7obpYL6FKaOCmm42QZW6cJDNkaxrOcjquxlox7
   Q==;
X-CSE-ConnectionGUID: jJ3XY9i3Ql6BZKsxQGvWRw==
X-CSE-MsgGUID: HaooIXWuQzOySN+DugM80g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7132401"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7132401"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:36:39 -0800
X-CSE-ConnectionGUID: NRwroFyzRleClo+1ide7yw==
X-CSE-MsgGUID: 7Lh3XKIzQSyKZYwl2GiwNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="10657101"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 22 Dec 2026 08:36:37 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xg2qn-000000000wt-47bU;
	Tue, 22 Dec 2026 16:36:33 +0000
Date: Tue, 22 Dec 2026 17:35:43 +0100
From: kernel test robot <lkp@intel.com>
To: Liu Weibin <liuwb@xiaopeng.com>, Vikas Gupta <vikas.gupta@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: oe-kbuild-all@lists.linux.dev, netdev@vger.kernel.org,
	Bhargava Chenna Marreddy <bhargava.marreddy@broadcom.com>,
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] net: bnge: reject an out-of-range HWRM response length
Message-ID: <20261222173258.ghfZJCYZ-lkp@intel.com>
References: <20261222084020.896514-1-liuwb@xiaopeng.com>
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
In-Reply-To: <20261222084020.896514-1-liuwb@xiaopeng.com>

Hi Liu,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]
[also build test WARNING on net/main linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Liu-Weibin/net-bnge-reject-an-out-of-range-HWRM-response-length/20261222-164019
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261222084020.896514-1-liuwb%40xiaopeng.com
patch subject: [PATCH] net: bnge: reject an out-of-range HWRM response length
config: loongarch-randconfig-r2109-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222173258.ghfZJCYZ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 64c41754d504403311cc333e8aa322736fb3e8c3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222173258.ghfZJCYZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222173258.ghfZJCYZ-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c:292:18: warning: result of comparison of constant 65536 with expression of type 'u16' (aka 'unsigned short') is always false [-Wtautological-constant-out-of-range-compare]
     292 |         if (!len || len > BNGE_HWRM_RESP_RESERVED) {
         |                     ~~~ ^ ~~~~~~~~~~~~~~~~~~~~~~~
   1 warning generated.


vim +292 drivers/net/ethernet/broadcom/bnge/bnge_hwrm.c

   279	
   280	#define bnge_hwrm_err(bd, ctx, fmt, ...)		\
   281		do {							       \
   282			if ((ctx)->flags & BNGE_HWRM_CTX_SILENT)	       \
   283				dev_dbg((bd)->dev, fmt, __VA_ARGS__);       \
   284			else						       \
   285				dev_err((bd)->dev, fmt, __VA_ARGS__);       \
   286		} while (0)
   287	
   288	static bool bnge_hwrm_resp_len_ok(struct bnge_dev *bd,
   289					  struct bnge_hwrm_ctx *ctx,
   290					  u16 len, u32 req_type)
   291	{
 > 292		if (!len || len > BNGE_HWRM_RESP_RESERVED) {
   293			bnge_hwrm_err(bd, ctx, "Invalid hwrm resp len %u: 0x%x\n",
   294				      len, req_type);
   295			return false;
   296		}
   297	
   298		return true;
   299	}
   300	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
