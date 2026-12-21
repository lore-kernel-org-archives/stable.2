Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823279;
	b=VQUpIm76wmDX6AfZxGA+5OoTTs/vD+GLbUB0z7EEW1ouZ+GPSbHHR0lwhFfjOY+TrnG7
	 Y6FVwu1LBZp6TlBaJeKKVPmFwS35SysM113dqkOkEW/EeP3eKjFuVWwk8XZiAK9N2BHL/
	 gw55yfjUlOagoqgLG9wrfMvl0CTxycl4e/DZdk2PdqfwTRlF/exn9ZXJ3p3UarHCt7HuD
	 1cADxVfJgVOC8+faXUBoiAYa1k+PFjyUY3ejvpxhKaN23kCZTgeLVR5Y/wsVRErnOrXX8
	 c+mK/gsfsjz7e4o1cB0PMzLgZRMMaVzFwwSyEA02dqktKzuvKTsYVKYtTPc4wplzAFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823279;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CxLwF0lz9rZk5pFCwIHSSLhNY6hY6oHiYdi6U/zzvU0=;
	b=W2cNuLI5b5O+Z8C2J8bP/BNqlv4mkCK/VNkUj56+1unGWJbLJ++BhbjAk8pAWfDAZmZk
	 rxPB/v+tSOcFNFxK5+/SBLd6uLtKFLHfCv7Jt+4tanG7+xGkcCpgyqjvLF9d/lqR1GkWr
	 U0VVH/9DtNOLlUilxdxr+ztk+IhV94pPKUziHyn6dnkMA2ezCvOonUV23CL9Ewc6xwq7z
	 d7Fq32wxktPeZabDfd3aKCKrrn3V/UvuJ22TYtXEgBqetKkjIvuuyBVOD+0rHkSIzYIp+
	 A6T6Z1UK0DAqicnfdDt0S5ZVnEEZHB4gVMlXBWbqCeOAmBaD4bB+arVs0J1+/Hb9Jyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BtLpMvTg;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616EC606A31A;
	Mon, 21 Dec 2026 03:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 616EC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BtLpMvTg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797823278; x=1829359278;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=lAYqu1qxeV5ENyHrWXxIEyunDz/fucYfbfP+ctqWuw8=;
  b=BtLpMvTgIQ3u8clCKEkq2HB291C3+vQYjRxqGiw2+aKUtwV05L1cKIam
   ncGD4VUz9IZLcrd9Nugwf+GMC1OhGY+pje83pjwWluf+eqlR5aW45AkHT
   xdMbk9r8Zd6YAjn0zTVp9F5A1BJEjUx8x8YzGpYIbCEGjq+bAX8MNl1V1
   8qSyFrDwAM/b6Pmj73KQq4Ypfiluf4eT31F+il8mCvOBXsuC9SVMEH/fd
   lxg/L+qsUWFD3D9wqEVs0BqKOQOHqGDfnnQroOZDPV1Pkqj/KEKQI2IQm
   oVdCEIpulLXkMg2UXfFZqW6ffIq2VzOmUXtSJVqrTgCFuwZRB7euO318y
   A==;
X-CSE-ConnectionGUID: 3XSd5W8DTc6Zumr+tgUQJw==
X-CSE-MsgGUID: vqMAjZDWRWGiEnXtj3/fVA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="209062"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="209062"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:21:17 -0800
X-CSE-ConnectionGUID: P89z8JfHTOeRKehszuJIeA==
X-CSE-MsgGUID: 0xks7wQWTZOwuk60HSDyxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18312741"
Received: from linux.intel.com ([10.54.29.200])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:21:17 -0800
Received: from [10.107.18.217] (unknown [10.107.18.217])
	by linux.intel.com (Postfix) with ESMTP id 547C020B8CEE;
	Sun, 20 Dec 2026 19:21:14 -0800 (PST)
Message-ID: <d9e6c8c8-cae2-4f20-9aa0-3e2d202fe2b3@linux.intel.com>
Date: Mon, 21 Dec 2026 11:21:13 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 1/2] net: introduce helper to resolve hardware
 timestamps from skb
To: Jakub Kicinski <kuba@kernel.org>, netdev-bot+sashiko@kernel.org,
 willemb@google.com
Cc: davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 horms@kernel.org, kuniyu@google.com, gerhard@engleder-embedded.com,
 richardcochran@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 vinicius.gomes@intel.com, yoong.siang.song@intel.com,
 hong.aun.looi@intel.com, khai.wen.tan@intel.com
References: <20261210072314.3450417-2-khai.wen.tan@linux.intel.com>
 <179723489538.3136.13792339446721464993@kernel.org>
 <20261218161313.32cade2c@kernel.org>
Content-Language: en-US
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
In-Reply-To: <20261218161313.32cade2c@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/2026 8:13 AM, Jakub Kicinski wrote:
> On Mon, 14 Dec 2026 07:54:55 +0000 netdev-bot+sashiko@kernel.org wrote:
>> - [High] The fix is incomplete: TCP still exposes the netdev_data kernel
>>    pointer as a hardware timestamp.
> 
> Looks legit, let's try to cover all cases.
> 
> Please try to proactively reply to all Medium+ AI review comments.
Hi Jakub,

Alright, will update in v3. Thanks for pointing out.

Hi Willem,

Do you have any thought on the current update? Please do comment for us 
to update in v3.

Thank you.

Best Regard,
KhaiWen
