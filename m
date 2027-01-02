Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875066;
	b=RF6x01n9M66zSU0RR3D59DRNPUlCUukRCWtkPGj+4xVOEyeYqVOkmXcZ+yLAddNHxp2p
	 WIkwhmXCl8tb3zacx60pWlyYBiBbneCNtlpmMFo8zoGBRdLcHEwNEp6Quw6vJeWhlhHjC
	 BTXTnQ6/JG8fmPaHXteJF1v19czL9E36xzwgFPHx/pehp7E8kgi9kZg9fB9QoDCb1MDKk
	 ph+5eD/MGuwDCjQoh9PYKMJnUOfCM9Hfq1dfCfWC2CV4zeJerPWmyz4ZfggSmRM+DTnEj
	 zKaLm4Ty1cK5eXuIO0hko1t7N2/bbQrF8zt1af+JutNKWBIQ3beQP4aRhWWg1jEvrWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875066;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=qcqsd4/WgaFl/eAJMZeUPOeGNdpdYtWeYwzRB3Vezu4=;
	b=ZKvQyrH/H3udzeeuXiJI5Dv3VuA1gz3wZz6Ejjj1utHhb9m94J4v3Yvh5UpByr8Axe5W
	 EMdK4ZAPM0ih4MeO++mE8acm/WNNwQ7EUoP+zY2cVQ+ljYAwNpa7nAXzxvuKWj2CDyl6C
	 fDOUNqMAcFfqw/fk6pyEBofCmxcC39U4yvl6LXhfLlXXsMPpoLcH3Ykk9bPmGWgvPxR9m
	 UGwouUZn/fBiaOXs92kXvUWGbnET1qwJi9IQ321dSOAf2zV441mdshICNSD2uNY74Sjwg
	 nzu6/8P9eP4la3Gsqxb12VSde+yVeeC2Ej6rw2/IYXD1n+7VGOLq2eDlC1Nae/hNPiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iPFgST1e;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FE7606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 07:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iPFgST1e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798875064; x=1830411064;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=qcqsd4/WgaFl/eAJMZeUPOeGNdpdYtWeYwzRB3Vezu4=;
  b=iPFgST1eqfyWpA9XlB0yUHAZfbhSWwGUMnoNsp1ow9PUqT6jUVfIqbws
   lcEbQchr+dHJ89PLQnPiE/xYtSx7dVGKMP56VemKvErH/MUWHCGGOys3i
   dMweHTqm2n4/ZX3ko/fJ9WbrH0Q7TOCQicHLIyFY264s8mAarySPoMXnD
   sjyzZqjtbZBYGjhE47zoHcTScIT+tcNRD7CXuQrTGv8kNrqJYNRGISA+Q
   YvczkOn6b584RNM9mZVg/QZXtd8MHmsyP9i/pFIsp9H4C5jwn2b/x7qdp
   7A/68BNx0ZDNP9OQAAjk25zxhw0GTv7rzGt7QeI+rv4TIdlA1bCMRJnhd
   g==;
X-CSE-ConnectionGUID: CW/UPlxiR4qUZ6zsJinWPQ==
X-CSE-MsgGUID: qtXx3mfQTCCC1I0PjumJvA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7837908"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7837908"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 23:31:04 -0800
X-CSE-ConnectionGUID: Up0U9jA1SKyNAyk1CGOzbQ==
X-CSE-MsgGUID: 8aFmUSE8Tc2nxRSIZpWpuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="21040765"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 01 Jan 2027 23:31:03 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjtZs-000000004UT-1XuG;
	Sat, 02 Jan 2027 07:31:00 +0000
Date: Sat, 2 Jan 2027 15:30:17 +0800
From: kernel test robot <lkp@intel.com>
To: Daniel Owens <dowens@arescorporation.com>
Cc: stable@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH 6.1-6.18] caif: fix stack buffer overflow in
 cfctrl_link_setup()
Message-ID: <aziniQi5CNpoP63c@468179ee2278>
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
In-Reply-To: <PH1P110MB1363BC312A6C12075DF219C6DA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>

Hi,

Thanks for your patch.

FYI: kernel test robot notices the stable kernel rule is not satisfied.

  Patch:   [PATCH 6.1-6.18] caif: fix stack buffer overflow in cfctrl_link_setup()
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
Link: https://lore.kernel.org/r/PH1P110MB1363BC312A6C12075DF219C6DA2DA@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM

Please ignore this mail if the patch is not relevant for upstream.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki



