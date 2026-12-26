Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304671;
	b=5e4JB3bMMBinEz+3GxxIXVSp6sCduSwNT+yxnhb0taTwOqBqHeUPggFWWH/rcrlL2THz
	 9slRzUc/G1Og9qXAi3LE08rZZ9NpCxi2b/2Kr4x897eJzqOQOfnVSMhn4goAAP7uyKR5I
	 U7RDBV0+fwan2ekdAgjqWK0EL/qCMwvrJ0GifL9e1q0GuUHhckK9Y7rQtaJhyl3XNp+jY
	 cUdgmDsIVcHLxyO99KD918xk7k90lGVtU0avNEdW1osPfT3zpyafK2gkWmK0FoJwuxTcH
	 zKYdI3yhdjohQrYk8PjlhTxZDMlLLPbpw5EIOgEXhTmH2zYtYeWZ8G7mOX8qzRaFatg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304671;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=i5uIWkxG7T9B1mxe8KcrQMjSitpykmdORQlY+KGw/88=;
	b=1OtO4qanWaQuHsoxWMUFrM9YosOqxFFTr3w+Nv0ezENVwSwRRQAhWsSBhkCyZS0JyWPE
	 NEmc772gcak0XoK70pUl6/mWI/yRId+DNvNQyPHRADL2FNUKD2sLABo98KoRhvHu6vanN
	 zBLCikk9NyY2qIe10kcv+sO8gSsMwDTlR79swnxh8y9sMGOgtpN3Ajez0zafPVMw/7FoD
	 ZuYb4y/FMH1P8tYF8ki1iVilGQb8lgOw9mbNDDVpfNXZH8m3/7w9S7xJwXLNW3UvqefN8
	 jO6pCh2GZ+V7wBMEpeR4GItgL+6AZVR5LSR/JYhKIUp9X9igBcrmn0XcxIe/1IvA3Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J7AKov6p;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E06606A31A;
	Sat, 26 Dec 2026 17:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E06606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J7AKov6p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798304670; x=1829840670;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=i5uIWkxG7T9B1mxe8KcrQMjSitpykmdORQlY+KGw/88=;
  b=J7AKov6pfHVPqXwafLouEmqp/O/jxMThlFh6nJQoEFvlZfehVPUmV+Q3
   7uwnh6iJAF8hSRgPswOP0RLBiMPEJrlo2+iqZuS/uj2QdhPqQmqP5VvWD
   FzTWNv1dhFgf9AjdWKX7NIfY39g9/kFkMdRbNAZffpAvvqFPVLxeUDq6C
   5PME2+ov5qfenFysSanMQhsk4aRdFqWYBJkyqbG4r0eOxMH9IjxOXDfk6
   /Uo5+mxgxaRZjKBQTKmrv2g6S3C4CAG4wwHmyS/4kWqePjZto3VVk1C71
   iGLhfBy12/hN+d6Tn82jQea3EGOhKoeXaAlEWq7n7fKqNz4m8LYzrA6wB
   w==;
X-CSE-ConnectionGUID: 8LgvHH27ShGmvva9TBjJ5w==
X-CSE-MsgGUID: 0a63rAnrQq212ObTKvnvrw==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="6920536"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="6920536"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 09:04:29 -0800
X-CSE-ConnectionGUID: xCrpMhKnTv+bnBEaJIdr2A==
X-CSE-MsgGUID: 7V0aL4peQIKgUUcb7Yg/ag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="19906849"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 26 Dec 2026 09:04:26 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhVBv-0000000031X-3wph;
	Sat, 26 Dec 2026 17:04:23 +0000
Date: Sat, 26 Dec 2026 18:04:16 +0100
From: kernel test robot <lkp@intel.com>
To: Xiang Mei <xmei5@asu.edu>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, netdev@vger.kernel.org,
	ipsec@lists.linux.dev, linux-kernel@vger.kernel.org,
	co+300a988eece0cda0@bugs.sh, Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: Re: [PATCH net] xfrm: do not let xfrm4_transport_finish() return
 -EINVAL
Message-ID: <20261226180133.94uXNOme-lkp@intel.com>
References: <20261224194259.3815118-1-xmei5@asu.edu>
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
In-Reply-To: <20261224194259.3815118-1-xmei5@asu.edu>

Hi Xiang,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Xiang-Mei/xfrm-do-not-let-xfrm4_transport_finish-return-EINVAL/20261224-124259
base:   net/main
patch link:    https://lore.kernel.org/r/20261224194259.3815118-1-xmei5%40asu.edu
patch subject: [PATCH net] xfrm: do not let xfrm4_transport_finish() return -EINVAL
config: openrisc-randconfig-2200-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226180133.94uXNOme-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261226180133.94uXNOme-lkp@intel.com/

smatch warnings:
net/ipv4/xfrm4_input.c:58 xfrm4_transport_finish() warn: always true condition '(-iph->protocol != -22) => (0-255 != (-22))'

vim +58 net/ipv4/xfrm4_input.c

    48	
    49	int xfrm4_transport_finish(struct sk_buff *skb, int async)
    50	{
    51		struct xfrm_offload *xo = xfrm_offload(skb);
    52		struct iphdr *iph = ip_hdr(skb);
    53		struct net_device *dev = skb->dev;
    54	
    55		iph->protocol = XFRM_MODE_SKB_CB(skb)->protocol;
    56	
    57	#ifndef CONFIG_NETFILTER
  > 58		if (!async && -iph->protocol != -EINVAL)
    59			return -iph->protocol;
    60	#endif
    61	
    62		__skb_push(skb, -skb_network_offset(skb));
    63		iph->tot_len = htons(skb->len);
    64		ip_send_check(iph);
    65	
    66		if (xo && (xo->flags & XFRM_GRO)) {
    67			/* The full l2 header needs to be preserved so that re-injecting the packet at l2
    68			 * works correctly in the presence of vlan tags.
    69			 */
    70			skb_mac_header_rebuild_full(skb, xo->orig_mac_len);
    71			skb_reset_network_header(skb);
    72			skb_reset_transport_header(skb);
    73			return 0;
    74		}
    75	
    76		NF_HOOK(NFPROTO_IPV4, NF_INET_PRE_ROUTING,
    77			dev_net(dev), NULL, skb, dev, NULL,
    78			xfrm4_rcv_encap_finish);
    79		return 0;
    80	}
    81	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
