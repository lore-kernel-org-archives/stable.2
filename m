Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041457;
	b=XB0w3mGVAtOh7D3SJCzeerp8uuPgr85wlkkYlR0u/KW+9wXiUhlEQj7munk2RsRS3zez
	 A0hq/SxZRLyekcRpocuLsdmQRyhqyv7/TVpdjGzl2j0T//WIjMIQs0d9vGaygNbtINEoS
	 KdvQ5D2I2OQlWGRdlY/n5ihHqwJSP/rbDVclaxx/v4hR8xmbB227JF9UkAXrTd8jYiAYE
	 w4+9KNsj/v+rdar3d9gwZqOlXzMO2DWcTQvswxXyGRiTWQ5L4FyCDYmD4Xmv4DnlquxSv
	 UqeAZSZNz4Rgp6DyyFg1N+O+glZEGwmO8Y86u7AK/KKGmb9xwKyOljvJY5SM+TlRdBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041457;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=pUA1o9/c/KuAmlKzFCGZYEVu8zoBewrr5Wfm5GhcvEU=;
	b=u2bX/+zG2JICeRZjiQ5wUWglm6bkKkbGlumnSQkmcnl2bcnRKqVg6ECmZr4O+KoBh2kO
	 j4QNV5UuwzDL3TeWxTSEQK58G8h3gDECa+TGwtKSMJM9Vkradg0bIu57J4zrNocKTXqPc
	 tKJ05JgHwMwbGp/xkV+d/ViUjI/bNFCZB34HCjy+2Pou5yXIxOvkmCZj9Bof639F/SaK6
	 K2hkyH2h+EnQyzVoBTem2AHI0zG0Ou0ENXC8fvRqvM7r6jeKtN2A7E0BJNI+Sq9tTKmPc
	 luSq73G8qwVeVuPbXlMazRqxP7d35ILdkc8ToGo6N+3ETB2Iv1FPMuJwsoBQ+gig6kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WTGpKvkU;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090DB606A31F;
	Wed, 23 Dec 2026 15:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 090DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WTGpKvkU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798041456; x=1829577456;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=pUA1o9/c/KuAmlKzFCGZYEVu8zoBewrr5Wfm5GhcvEU=;
  b=WTGpKvkUtKBvbIE6ScCVYUdk2Hk1DZO9+f+cWxauKrPDx5LJXm5QcWpx
   e2RZZq+UNW4fHySmTzn+UIVUQT9+AM7KNDprlzPxFb+K5cLSMmYqy9wE6
   ALAPGVpihNYc2DbHyyN+3QSyCqOql4qzWYU+pDuNAtlPbPfdtotXvkGyk
   wbHFYTkUNmKG26v0XTDngFaq4/PYNEohDUeCcWdTyNKiprXXHfGjI5p8W
   D9x+iqF6QRSYZDC8RhWkWUGLC+RpwR+k+xfxPx44oekCLIj3QoeOiszc3
   f2lDUZgCH2aTSn608ykguDKS7I0iplyiDxFk6fZ4koP5XtCXiRxr8ELy6
   A==;
X-CSE-ConnectionGUID: 6YdGza+FTeaoc0QEiKnUmA==
X-CSE-MsgGUID: ZHi4g9PCSva9o9F7cl88dg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7199082"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7199082"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 07:57:35 -0800
X-CSE-ConnectionGUID: Yt3uuTrAQpaZg4+DvNfLqg==
X-CSE-MsgGUID: Kby9gQ18TsKPeH4YBsB5Jg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="20985607"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 23 Dec 2026 07:57:32 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgOiY-000000001Nf-2jpg;
	Wed, 23 Dec 2026 15:57:30 +0000
Date: Wed, 23 Dec 2026 16:57:06 +0100
From: kernel test robot <lkp@intel.com>
To: Matt Turner <mattst88@gmail.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: oe-kbuild-all@lists.linux.dev, amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	Matt Turner <mattst88@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH 2/5] drm/radeon: byte-swap the CP read pointer writeback
 on big-endian
Message-ID: <20261223165007.rH5oZzw6-lkp@intel.com>
References: <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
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
In-Reply-To: <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>

Hi Matt,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 1fe77ae4352dad3841cca7eba06b14d7e08d4147]

url:    https://github.com/intel-lab-lkp/linux/commits/Matt-Turner/drm-radeon-use-the-PCI-bus-address-of-BAR-0-as-the-VRAM-base/20261222-152012
base:   1fe77ae4352dad3841cca7eba06b14d7e08d4147
patch link:    https://lore.kernel.org/r/20261222-b4-radeon-fixes-v1-2-874970a1e56d%40gmail.com
patch subject: [PATCH 2/5] drm/radeon: byte-swap the CP read pointer writeback on big-endian
config: x86_64-randconfig-2301-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223165007.rH5oZzw6-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223165007.rH5oZzw6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223165007.rH5oZzw6-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/radeon/ni.c:1454:24: sparse: sparse: cast to restricted __le32

vim +1454 drivers/gpu/drm/radeon/ni.c

  1447	
  1448	u32 cayman_gfx_get_rptr(struct radeon_device *rdev,
  1449				struct radeon_ring *ring)
  1450	{
  1451		u32 rptr;
  1452	
  1453		if (rdev->wb.enabled)
> 1454			rptr = le32_to_cpu(rdev->wb.wb[ring->rptr_offs/4]);
  1455		else {
  1456			if (ring->idx == RADEON_RING_TYPE_GFX_INDEX)
  1457				rptr = RREG32(CP_RB0_RPTR);
  1458			else if (ring->idx == CAYMAN_RING_TYPE_CP1_INDEX)
  1459				rptr = RREG32(CP_RB1_RPTR);
  1460			else
  1461				rptr = RREG32(CP_RB2_RPTR);
  1462		}
  1463	
  1464		return rptr;
  1465	}
  1466	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
