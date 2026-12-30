Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591724;
	b=P+gDlSf7YXc6Np3mgRxV9cq6X3BuR+Cpyfq40IERFHXd89PTjtpu+PPLP7COjiQj3lCF
	 iWv9g1pefVG+FpSRA0iC6B6t4dUdAtAqFpcOSiwyytvdDfrP10mIqa6AtcxISe1hnuezq
	 Jl0mvhUT1EW2HtM8MOT6XAEuJiuDGNT8N4qgDJYTYT5fwsyEpDm04+dAEg51zCFoooQ93
	 OHTqX9AezdYQUNlPhK/AmVnq2YUNS9BBh8Z3zryduVe8+bYhl3r8AHbqjNwGket1/NicI
	 xcbvJruA9r88ZZZSOsKNp2DFNKs93bdkvZx3V+8pyd8X2/LOHIHcGlhqnWUNEXbPW2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591724;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=NiVYqgC6l+d4jjdnpWlDVkmI1OX2WgerWRKT8QRC9EE=;
	b=19VA3kk16hxMukOiuTvav7yzyAoNnU4QwtHVs+Q0tL/fHcvk9jXTPHuEkR4viPvLi02Q
	 byYgUlNaK7IJXaMmET2uZxo/Dq/rPsvD63gYL1CC2iMepOYH8gob/X8BBttAKA8fKuVkv
	 Qo31eHQSFy4XVYs+GPLpSatGgAyZ9DaWyD+WxEpLUqWaagb2c415K1gYVoXjj5n9OWMXj
	 ZCKOTJoFAUYj2+D4fB0ykw5ArbpCkuEzXmEQD7PablMqUeiM0+KNyZFw1J/4TTECcJeYu
	 LSiJPrzWYUnFNofswyQm/hoLVazb32CmB4Rf89JnqPyaGHl3x/LqYnlGCRA3u2zyeeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kUPy3oqI;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CAB606A682;
	Wed, 30 Dec 2026 00:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CAB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kUPy3oqI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798591723; x=1830127723;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=NiVYqgC6l+d4jjdnpWlDVkmI1OX2WgerWRKT8QRC9EE=;
  b=kUPy3oqIZuj7DqntLtj0m1iTZNTvP80Ob8R9lbyaVQqAQ9DzjhZNNYDq
   VEg3Fz/D+N4wOP4sX/tFB/wufvVbGWQLl7IdCyAsTZsoTWfQv/epvH6Nq
   x+X4u6zcWoGn1t2VV5QfQticofT6CWXcSuHNi8oeCK7jBnT1TAbWCK5AZ
   ted8fAd+JZpIOr2kjS09uL+PpeaR6HLcUOElsmmRI/nETqhcszF9/2DZT
   Kyv7ruFwdMsgXey5iX2rs0rOiBc7v6cRspPJGORERwMvouqrvndE97yat
   dsIrELMFUJ9fYAWCDNlnBPBca2iBQSBn7sQH5eItVf8LfEU92cViiEui0
   A==;
X-CSE-ConnectionGUID: 3VbOz7w3RmGrYDgLqoAzJw==
X-CSE-MsgGUID: VYQR6rUVRuimXQgLBbG+hQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7119596"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7119596"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 16:48:42 -0800
X-CSE-ConnectionGUID: ehx3DNTxTxq5Ys9GviJIww==
X-CSE-MsgGUID: riNTc4fFTu6LwlzvFVuaPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20422347"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 29 Dec 2026 16:48:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xihrp-000000004S1-2NPl;
	Wed, 30 Dec 2026 00:48:37 +0000
Date: Wed, 30 Dec 2026 01:48:15 +0100
From: kernel test robot <lkp@intel.com>
To: Hyeonwoo So <sid753855@gmail.com>, 3chas3@gmail.com,
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com
Cc: oe-kbuild-all@lists.linux.dev, horms@kernel.org,
	linux-atm-general@lists.sourceforge.net, netdev@vger.kernel.org,
	stable@vger.kernel.org, sid753855@gmail.com
Subject: Re: [PATCH net v3] atm: fix use-after-free in atm_pop_raw() and
 vcc_destroy_socket()
Message-ID: <20261230014622.yeBJHWfL-lkp@intel.com>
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
config: mips-randconfig-2200-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230014622.yeBJHWfL-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230014622.yeBJHWfL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230014622.yeBJHWfL-lkp@intel.com/

All errors (new ones prefixed by >>):

   net/atm/raw.c: In function 'atm_pop_raw':
>> net/atm/raw.c:44:4: error: implicit declaration of function '__sk_free'; did you mean 'sk_free'? [-Werror=implicit-function-declaration]
       __sk_free(sk);
       ^~~~~~~~~
       sk_free
   cc1: some warnings being treated as errors


vim +44 net/atm/raw.c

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
