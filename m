Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878970;
	b=hxVIKiarq8TrEfqvXrJXa8GmXRzhbXdZVpa9pC14DHA8Xlr9akQL1gSAkC4T4/BdzNWb
	 3XvsLxL3W4jp4AJArC3V4WrIRt6HjfXRiV4wKRqdIP9p8XoG5NN8XKJfvywJjgDzVLfZJ
	 0SkPOQJH6iKsO/D3+K9MqDljWgPEv8rm6KoIDLKXo+8/pEpeBMoriPJm0gRi4a7jtTkyE
	 xOqwGrWNzZDy05pw4rCkJjhT5mSe14SmPK9qYKEP4drfzmIUXoIWC9Xr84swnwd8umXWZ
	 w4b7mhEVmSRlRZFEEiPv3fmf1m/JoShWPDra1TH9wDK2gD75egsFx6YhmE6HFevbgfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878970;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=CpbAKeGp3Er4o/kdOL5lV2o7GaR7jsMvf4DEbZTzLPw=;
	b=Uv25+i1kDOiu0W3T39rGnN31N21k7GDYogQpzFRoJ1x381jUfCqB9zBkTsZ7/aov1Mrg
	 qu2OFjvp/jTtQMOCW4pVvyTLjMLNqG/MJ0oVhYZTSB4/jXe3X03hLpe6AN2PZjMgNMQ7J
	 Pk6G4So4ZWB+YRpiq0R+mxeF9+W9D56Owpjg8U5pHvWOXr2hRMbNC4voDTwPqiIObirb5
	 91QPcRLEKnb6KvTd+ukI6Vdb1UAIz0dkqhiRynoIDrAgqRUHp98KczgyP3rojL3axMdM5
	 Qf7N45x6hFFrcfBxdCVHcuMqQzHQZ117Hz5mUoVZUcq4A7SkRoI0Re6nNrY0tOkTe0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=avzV7rH8;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104F3606A683
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 08:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104F3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=avzV7rH8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798878971; x=1830414971;
  h=date:from:to:cc:subject:message-id:mime-version:
   in-reply-to;
  bh=khWB7/0mbc+CPJQoo0r/uBtufnh3GFJ05tRHKXQKAGc=;
  b=avzV7rH8rZ1+OP/kkz9AhDj2f6aimUwKfnTuWofawkj7GKIsbKp8cNRL
   wfs2asa32+Vw5lZbWzpAdGp6tq8SYXGnADNdNJy/EEqEJphqqjeMqIvl1
   S4oOVSrV6D69nwIk9q9d+953cR2o2W5sP1ATLl/wFJIYTvlgGpClAoGhe
   P444n35NUGJgHDGhA8Sltg9t9Io5d7v8xoeF9EX0zIFJ/47erfPZm3NjG
   fGTOTtSOg6u8CftP5dR+Kq2+nF+r2SI3To8c/G1GApJtwYaVowO2Yy+1y
   D/4hG8R6vwKem5gGD5rb6CDymUeJSpy2dzdNtztTD0LBHOJSrf72vuP4V
   A==;
X-CSE-ConnectionGUID: AFWL/9zgQ52pyISZAZMtvw==
X-CSE-MsgGUID: rJPl4QNZQTCmgvvtMq9OPg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="1355512"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="1355512"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 00:36:09 -0800
X-CSE-ConnectionGUID: K1KU+APgR8WupKnkPiFZQw==
X-CSE-MsgGUID: QeyGwjuKRU+nTA0/OUfVsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21515113"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 02 Jan 2027 00:36:05 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjuap-000000004ZH-1RFF;
	Sat, 02 Jan 2027 08:36:03 +0000
Date: Sat, 2 Jan 2027 16:35:12 +0800
From: kernel test robot <lkp@intel.com>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: stable@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH v2] vhost-scsi: sync RCU readers when freeing workers
Message-ID: <azi2wKKSytvgvHTJ@468179ee2278>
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
In-Reply-To: <20270102083321.642245-1-0xbeac@gmail.com>

Hi,

Thanks for your patch.

FYI: kernel test robot notices the stable kernel rule is not satisfied.

  Patch:   [PATCH v2] vhost-scsi: sync RCU readers when freeing workers
  Found:   stable@vger.kernel.org is in Cc
  Missing: the "Cc: stable" tag in the commit message

To fix, pick one:

  a) For stable: add the tag in the next version

       Cc: stable@vger.kernel.org
       Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

     Already in mainline? Then email stable@vger.kernel.org the commit ID,
     why it should be applied and the kernel versions.

  b) Not for stable: remove stable@vger.kernel.org from the recipients

Stable takes only fixes for real bugs and new device IDs.

Rule: https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html#option-1
Link: https://lore.kernel.org/r/20270102083321.642245-1-0xbeac@gmail.com

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki



