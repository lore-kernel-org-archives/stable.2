Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873865;
	b=IkgWnbrsfOJtqL1owrZU7m9d5KEKLXY29ea6OSF/WkbuGF3hjGHBQtwStTwdCS60uFew
	 NiCPryUa07QVtK8ocLxuMuReh92w97Z0xY9O+mRy9kwJqIDsig+5XqKsAkj1aiq2KkjmV
	 ZLvxMutQ9SWcQw5GfpDthlJP0qoiPCrEYMS3tQ9BstStox2/t8vPkpFnCUarimf97zv6r
	 hCOwCNgZ24dwiA9ygDVRGFLLWb/E7G3MdET5f3oKWVff/z4Ay0kyUqD18eFu7f0wNvjpg
	 jjI+1xC2xFtOlT+LUDw8qwZ7ZLYaW+cExoLV86g2FzAivvxIdpLQngzOJrFJp1zO2cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873865;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=9Ob9WbAyuVmGjF1fh3bwSz4GVgbscI/k9NehFAPrhsw=;
	b=jNKtQOJEYKI5BU8ZKMBOXk5uhM1sAWBXHLD+/ltgjsew1/HAdSRAXQK5XsPv7dCXi5Bv
	 cFmRYvuV6uSc7uaEo/AeeOnrJPoJsKLq80/ULSTgYxa5Yt9GrxQi47nEg7JNHdzaFHpGS
	 Hin241Bcu/08AtK8vb6zzjI6KwJcCnIMUJr0d60Xq/56yxqGQ/OmXGT6QSaer+rUohsf+
	 I+JhbHSNkqa8RzgGBRglZ4YKXH/3RLyugNMekDA59ehAW8NaRrsNhpA8qUS6jfl92Ln7e
	 7fELKdJby4r+S4zVyIBV4D6u+M+PSbOAdkJ4d26VlWD90pSW2LiSZ7BIeMLLT2IFaqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="FI/C+rrL";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF68606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 07:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF68606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FI/C+rrL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798873864; x=1830409864;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=Te2PHqysV1+s4bR+RmTQdjpnjvpcU+ZLJG6EURpdQVo=;
  b=FI/C+rrLiWdroiLL6xoWjAbG+ck2HSeG2lHXN9U0URXJod1gY+qnso8W
   4if7UwE0V/nTaQlDzrdp6OytJeNCxQDglF+2jP+G8Ugs/n+IqavlFMtWq
   oUqYlbV8GUcrNt/2TkPZAqKqadAa89+twfu80r2rWcnqDGutSzVHFEO1c
   vslhHCDEr66o3IhdgX+26YlLOq8iqV37MRnnraDRD2W1sME5CEw5Ni8AX
   5V8PczmI8rjwSCCcBh9i0vS1H6IV7aFXBRfpP/CZlPPjaLK/zz1tJSQWk
   UxOGsEXpIY87EbOY3Gfnl0HkwnX/PSPgxikQ9S377NEv4bZ0OKwYUFIzQ
   g==;
X-CSE-ConnectionGUID: nBvAJz/XQB6kVZbx0IJttA==
X-CSE-MsgGUID: 0k1Tt3c+TE6vTXwY12wLrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="426902"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="426902"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 23:11:03 -0800
X-CSE-ConnectionGUID: SAiP8BKSQ3+OkwrFB1mzWw==
X-CSE-MsgGUID: 2Ic0xO0ATHyZ5hTrYC85Ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21039010"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 01 Jan 2027 23:11:02 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjtGV-000000004T5-35mC;
	Sat, 02 Jan 2027 07:10:59 +0000
Date: Sat, 2 Jan 2027 15:10:10 +0800
From: kernel test robot <lkp@intel.com>
To: Daniel Owens <dowens@arescorporation.com>
Cc: stable@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH 6.1-6.18] caif_virtio: unregister netdev before tearing
 down virtqueues in cfv_remove()
Message-ID: <azii0vMJoC-Yx27B@468179ee2278>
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
In-Reply-To: <PH1P110MB13639FF8D4362E921FA4032BDA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>

Hi,

Thanks for your patch.

FYI: kernel test robot notices the stable kernel rule is not satisfied.

  Patch:   [PATCH 6.1-6.18] caif_virtio: unregister netdev before tearing down virtqueues in cfv_remove()
  Found:   stable@vger.kernel.org is in To, for a stable kernel
  Missing: the mainline commit ID in the commit message

To fix, pick one:

  a) Already in mainline: put one of these lines above the commit text and
     send the patch again

       commit <sha1> upstream.
       [ Upstream commit <sha1> ]

     If the backport differs from the mainline patch, say why.

  b) Not in mainline yet: submit it there first, with this tag next to your
     Signed-off-by

       Cc: stable@vger.kernel.org

  c) Only stable kernels need it: say why in the commit message, for example

       [ Stable-only: <why mainline does not need it> ]

Rule: https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html#option-3
Link: https://lore.kernel.org/r/PH1P110MB13639FF8D4362E921FA4032BDA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM

Please ignore this mail if the patch is not relevant for upstream.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki



