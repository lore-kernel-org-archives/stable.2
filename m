Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925783;
	b=F2rdYCKJesRIp/4MdJoQ/Lnee56MIJyysiOu8t6fZU7IxJNBvUqe1kgfRYBb3RyMuf+h
	 sZ4/mzjGeUu/BAb8mO5nzVPEPlGgItwn9oAfkE8ilFkxZvrNxSjSH0//zxgM3bxWqKDEI
	 2NcVjyjhKy21zVALZMpsoL+SNaZ6/JkH1CIiSFBAP9qHrcxmJiSImM+x7qW+Lv3OLb7Qi
	 5hGKYOk+f5y172oKOvnLPx8cbQL7O6vwfaN5fdLZMttQ/+9UeLDePheVzOP7xN/zYxqQ9
	 R2JoZ0luMT2NcEYYy/a3HPAeVps7S6VzmGIs/Waq4VEJz2FTrl6ji0Tm1uhMjsv6K3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925783;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=NM0z48rugQked3iqPxvV92s8LPjt2/RDtCNwsibD50I=;
	b=bmjjbg7y+ActTdP7wYRVwmJYs9PDXdp8agYGFk5h6lquK7aRMgGeOAaUf8IgpUw4oEay
	 MTIPsN35XWqVxuPrnZr2gs6H9dFs5kNUHXfVN9wdeLgxbP/xfDJIVcjhHJTgAlULGvwro
	 YRvUZKBHCfzartm9NyeW7kC+h9bAPiG5Gd+n1O0Dtne9RkwHH1dgdjzITtldII4klgFgz
	 8jEiSs6glFao4a9MBOYt88Zu5rxlMcJT+c2ABYvJm1il9DCO4x633fvQyz6vqjXRY8cxs
	 wG4nhA0oudtZVaXZUx5sxkTL68MGMayiFmwc5qoQPYPW/NWiY6/xbXEZah4zD3NCYWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fQXBLQ5L;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31B1606A31A;
	Thu, 10 Dec 2026 18:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fQXBLQ5L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796925783; x=1828461783;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=NM0z48rugQked3iqPxvV92s8LPjt2/RDtCNwsibD50I=;
  b=fQXBLQ5LJh0yZ/5enGUssD2ijaqHuWZRISZrTp0UfDc7rpqhWulBzm4I
   Jzysm+j3R2zg1ol2B32r2eZkL2iIPit4jJs4T9Jz97YRiw5Lbuw6T6pQy
   etbP7PlR/es12fWDyiq45Ru2w17YUd0GZtB4GpzFqIZFY3aOkBkHkGtId
   y3i+iMR91CI3JRxJmBI9sA+PIoE2lDOvPFVHjJmU+bfoeGQgDJOVI+reb
   96l6q6dSnJe6YsQxsnakhlF6gNZL9CSALzxw//xaYJHYl/w7cq6BfK8OP
   V7EQ51jl+gnQ3vW8mp92juIkttEVkuh2a9Vy6BVAK43Aj3NAtkSN+HxzB
   Q==;
X-CSE-ConnectionGUID: XtvrI3IYRTe1k4V5dbz6rA==
X-CSE-MsgGUID: /6+MsspATVucsD2gO30ZZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5978599"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5978599"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 10:03:02 -0800
X-CSE-ConnectionGUID: /9M0xJAHSo6hwcer2/UqiA==
X-CSE-MsgGUID: RNbJ20F4SjGaknYKHM/Zbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="16056733"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 10 Dec 2026 10:02:58 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbiTo-000000006rl-0GzQ;
	Thu, 10 Dec 2026 18:02:56 +0000
Date: Fri, 11 Dec 2026 02:02:50 +0800
From: kernel test robot <lkp@intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>, netdev@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] octeontx2-pf: create the workqueue before
 register_netdev()
Message-ID: <20261211015639.cRj9AqTU-lkp@intel.com>
References: <5A84043A-BEF3-4FF5-B361-CA5AFF5C3FFF@stu.pku.edu.cn>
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
In-Reply-To: <5A84043A-BEF3-4FF5-B361-CA5AFF5C3FFF@stu.pku.edu.cn>

Hi Yuanfu,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Yuanfu-Xie/octeontx2-pf-create-the-workqueue-before-register_netdev/20261208-224700
base:   net/main
patch link:    https://lore.kernel.org/r/5A84043A-BEF3-4FF5-B361-CA5AFF5C3FFF%40stu.pku.edu.cn
patch subject: [PATCH net] octeontx2-pf: create the workqueue before register_netdev()
config: alpha-allyesconfig (https://download.01.org/0day-ci/archive/20261211/20261211015639.cRj9AqTU-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211015639.cRj9AqTU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211015639.cRj9AqTU-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c: In function 'otx2_probe':
>> drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c:3423:1: warning: label 'err_unreg_netdev' defined but not used [-Wunused-label]
    3423 | err_unreg_netdev:
         | ^~~~~~~~~~~~~~~~


vim +/err_unreg_netdev +3423 drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c

8e67558177f8f5 Hariprasad Kelam     2022-02-09  3407  
ab6dddd2a669a0 Subbaraya Sundeep    2023-05-13  3408  	otx2_qos_init(pf, qos_txqs);
ab6dddd2a669a0 Subbaraya Sundeep    2023-05-13  3409  
165475779ba1d4 Sunil Goutham        2020-01-27  3410  	return 0;
165475779ba1d4 Sunil Goutham        2020-01-27  3411  
ca57d1c56f4015 Arnd Bergmann        2025-02-19  3412  #ifdef CONFIG_DCB
efabce29015189 Suman Ghosh          2025-02-13  3413  err_free_zc_bmap:
efabce29015189 Suman Ghosh          2025-02-13  3414  	bitmap_free(pf->af_xdp_zc_qidx);
ca57d1c56f4015 Arnd Bergmann        2025-02-19  3415  #endif
efabce29015189 Suman Ghosh          2025-02-13  3416  err_sriov_cleannup:
efabce29015189 Suman Ghosh          2025-02-13  3417  	otx2_sriov_vfcfg_cleanup(pf);
b1dc20407b5920 Hariprasad Kelam     2021-06-11  3418  err_pf_sriov_init:
943f3b8bfbf297 Hariprasad Kelam     2026-02-06  3419  	otx2_unregister_dl(pf);
b1dc20407b5920 Hariprasad Kelam     2021-06-11  3420  	otx2_shutdown_tc(pf);
1d4d9e42c2406b Naveen Mamindlapalli 2021-03-18  3421  err_mcam_flow_del:
1d4d9e42c2406b Naveen Mamindlapalli 2021-03-18  3422  	otx2_mcam_flow_del(pf);
e99b7c84fd574d Sunil Goutham        2020-03-25 @3423  err_unreg_netdev:
e99b7c84fd574d Sunil Goutham        2020-03-25  3424  	unregister_netdev(netdev);
d0bb818e772f8f Yuanfu Xie           2026-12-08  3425  err_destroy_wq:
d0bb818e772f8f Yuanfu Xie           2026-12-08  3426  	destroy_workqueue(pf->otx2_wq);
fe079ab05d49ff Bharat Bhushan       2024-12-04  3427  err_ipsec_clean:
fe079ab05d49ff Bharat Bhushan       2024-12-04  3428  	cn10k_ipsec_clean(pf);
af7d23f9d96a3e Yang Yingliang       2022-10-10  3429  err_mcs_free:
af7d23f9d96a3e Yang Yingliang       2022-10-10  3430  	cn10k_mcs_free(pf);
f0a1913f8a6f94 Subbaraya Sundeep    2020-11-15  3431  err_del_mcam_entries:
f0a1913f8a6f94 Subbaraya Sundeep    2020-11-15  3432  	otx2_mcam_flow_del(pf);
c9c12d339d9336 Aleksey Makarov      2020-08-24  3433  err_ptp_destroy:
c9c12d339d9336 Aleksey Makarov      2020-08-24  3434  	otx2_ptp_destroy(pf);
05fcc9e08955b7 Sunil Goutham        2020-01-27  3435  err_detach_rsrc:
ef6c8da71eaffe Geetha sowjanya      2021-09-01  3436  	if (pf->hw.lmt_info)
ef6c8da71eaffe Geetha sowjanya      2021-09-01  3437  		free_percpu(pf->hw.lmt_info);
5c0512072f6517 Geetha sowjanya      2021-06-29  3438  	if (test_bit(CN10K_LMTST, &pf->hw.cap_flag))
5c0512072f6517 Geetha sowjanya      2021-06-29  3439  		qmem_free(pf->dev, pf->dync_lmt);
05fcc9e08955b7 Sunil Goutham        2020-01-27  3440  	otx2_detach_resources(&pf->mbox);
5a6d7c9daef392 Sunil Goutham        2020-01-27  3441  	otx2_disable_mbox_intr(pf);
5a6d7c9daef392 Sunil Goutham        2020-01-27  3442  	otx2_pfaf_mbox_destroy(pf);
5a6d7c9daef392 Sunil Goutham        2020-01-27  3443  	pci_free_irq_vectors(hw->pdev);
165475779ba1d4 Sunil Goutham        2020-01-27  3444  err_free_netdev:
165475779ba1d4 Sunil Goutham        2020-01-27  3445  	pci_set_drvdata(pdev, NULL);
165475779ba1d4 Sunil Goutham        2020-01-27  3446  	free_netdev(netdev);
165475779ba1d4 Sunil Goutham        2020-01-27  3447  	return err;
165475779ba1d4 Sunil Goutham        2020-01-27  3448  }
165475779ba1d4 Sunil Goutham        2020-01-27  3449  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
