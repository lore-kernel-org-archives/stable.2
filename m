Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594184;
	b=bjZMEqn+5itcnRY5xaO1WgvuDwp0bVjAWncu4vJobzB/NjhBx70X5VKvaC8A2Pk4xRac
	 WKoVcPy6SwfAmCHZs07ytKiL+swnmp3xJp/29uiX/3S6GHvrasrQq7rcDfAcUGIvbul6p
	 4+JEHWv9xc/1jrzxnP33E/KPCp3fGR2U8RMAr7qWSlxPMPlAszfbPCugRWUHB5wvBR/xF
	 zA/AEeB2QriwBCAb3dqcGxgF7df5z/rnJNmFaQ5i26MzJt2gFyDz2CifUSVafKT0qDg3a
	 jtEwUnA/d5kzBXuqeWbMkW5MHCqalPFcArKJXR82oQiWQLYbMpGRXQz4Aio5eJZ/ajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594184;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dz6zJlgVv/TYf0ZRtQx0Os2S9yL4uQ4HE5M0ihZMWeM=;
	b=fIy56vmxMPeJwlOaZ4HYfNkoL53gZWq6ZiqURHmsJe3vTuVHQh2JmjWcRzssagmQjGqH
	 gpF4/dJ1XIbBfrKwD98SQ7M+FMT+aRO/3ojVmx2UUvDzucdcGpzBSA7NlFaY0hqwh9zZi
	 xDkjZskXzY81XiIgnCAriFA7jphT6N/RrnOeHc5gKGCtw59inE2l9hg1In+tEZf+mepqW
	 kubePDcjjjUUClJVoDMhDpj7VfjcbGm/88rkBLbw4qPX13kHkh8M1HHtBM9lOi4JRmaz2
	 RPSvRzFw6j17ghekPaQtz0MMdgxgg8yrgx0P3u8llrcjelko0X2s4/M6qLnGVJubTsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JWuy12Y5;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB7B606A335;
	Wed, 30 Dec 2026 01:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB7B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JWuy12Y5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798594184; x=1830130184;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=GnjEuHlrqRFfRTyyv+wHKvNya4UYTj/9fcogYqHPDrA=;
  b=JWuy12Y5s3y26+magIcnstJ/zyLBcUll6ZlKMkqIOlLA3SEZHK2lRcm6
   /kX1dHouWuB6uoYu00erNXw8YDahXvIve6ub1Y9qo50T3NOQce/sUf+JN
   u/rIr8FHliYbSA/tLnC1RAAHs742n/8l8dEZ+VmL5JyGjAoJZSbo5vh83
   hFwGYD9lOWyHYlTH567Uso9yh3LUTsg26hF/oHqRPrFXLeX6iv2yUOgm3
   txZOcoSmGRhnPc2E/OHxzZ/ofO64n292uq8fEupTXIhHIzv1qrHQ13PBD
   1AzUTXQwkAEFfdOmAPnMqDhKmQduGekurxlFZLL/5vOvHjKsrI0vTgAuf
   A==;
X-CSE-ConnectionGUID: AjAKxMRTRUmBDfAM56VX9Q==
X-CSE-MsgGUID: dyz9gO05RE+07J+D5wqYbA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="2270934"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="2270934"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 17:29:44 -0800
X-CSE-ConnectionGUID: /UQBxkCdQ9m3WV3EZ0KRtQ==
X-CSE-MsgGUID: kUmZ/pwsQS+4aS/vBOA8lA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="22304555"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 29 Dec 2026 17:29:41 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiiVW-000000004Sb-0WdW;
	Wed, 30 Dec 2026 01:29:38 +0000
Date: Wed, 30 Dec 2026 02:29:31 +0100
From: kernel test robot <lkp@intel.com>
To: Hyeonwoo So <sid753855@gmail.com>, 3chas3@gmail.com,
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com
Cc: oe-kbuild-all@lists.linux.dev, horms@kernel.org,
	linux-atm-general@lists.sourceforge.net, netdev@vger.kernel.org,
	stable@vger.kernel.org, sid753855@gmail.com
Subject: Re: [PATCH net v3] atm: fix use-after-free in atm_pop_raw() and
 vcc_destroy_socket()
Message-ID: <20261230022331.YVOFqSv7-lkp@intel.com>
References: <20261229144244.590-1-sid753855@gmail.com>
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
In-Reply-To: <20261229144244.590-1-sid753855@gmail.com>

Hi Hyeonwoo,

kernel test robot noticed the following build errors:

[auto build test ERROR on net/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Hyeonwoo-So/atm-fix-use-after-free-in-atm_pop_raw-and-vcc_destroy_socket/20261229-234244
base:   net/main
patch link:    https://lore.kernel.org/r/20261229144244.590-1-sid753855%40gmail.com
patch subject: [PATCH net v3] atm: fix use-after-free in atm_pop_raw() and vcc_destroy_socket()
config: x86_64-randconfig-2200-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230022331.YVOFqSv7-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230022331.YVOFqSv7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230022331.YVOFqSv7-lkp@intel.com/

All errors (new ones prefixed by >>):

>> net/atm/raw.c:44:4: error: call to undeclared function '__sk_free'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      44 |                         __sk_free(sk);
         |                         ^
   net/atm/raw.c:44:4: note: did you mean 'sk_free'?
   include/net/sock.h:1871:6: note: 'sk_free' declared here
    1871 | void sk_free(struct sock *sk);
         |      ^
   net/atm/raw.c:56:3: error: call to undeclared function '__sk_free'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      56 |                 __sk_free(sk);
         |                 ^
   2 errors generated.


vim +/__sk_free +44 net/atm/raw.c

    32	
    33	static void atm_pop_raw(struct atm_vcc *vcc, struct sk_buff *skb)
    34	{
    35		struct sock *sk = sk_atm(vcc);
    36		unsigned int len = ATM_SKB(skb)->acct_truesize;
    37	
    38		pr_debug("(%d) %d -= %d\n",
    39			 vcc->vci, sk_wmem_alloc_get(sk), len);
    40		dev_kfree_skb_any(skb);
    41	
    42		if (sock_flag(sk, SOCK_DEAD)) {
    43			if (refcount_sub_and_test(len, &sk->sk_wmem_alloc))
  > 44				__sk_free(sk);
    45			return;
    46		}
    47	
    48		/*
    49		 * Keep one unit of sk_wmem_alloc so that __sk_free() cannot
    50		 * run until after the sk_write_space() callback returns,
    51		 * following the same pattern as sock_wfree().
    52		 */
    53		WARN_ON_ONCE(refcount_sub_and_test(len - 1, &sk->sk_wmem_alloc));
    54		sk->sk_write_space(sk);
    55		if (refcount_sub_and_test(1, &sk->sk_wmem_alloc))
    56			__sk_free(sk);
    57	}
    58	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
