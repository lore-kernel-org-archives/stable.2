Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535871;
	b=lkkhjECQdC2K6Ev7u7uYPO86Sfcd1LqpV+DBJlM9H/Iai3ObuMRGDR0VeDB7VAHHyR3i
	 zQmah8tGiGHSr7RXZWFsXZtWSOwJSlJQWkQR2QIpfHKFDSum8rFTiz7X3LJVT7/lfkc1g
	 91CPvNm5wn7yTmn83zj7V/FzcwfVLJOdDNpBBqR1NmYXAqz4TGGtvCO6aTLKBggxLO1Db
	 RrKTWkA8htNM4rJ03s8wz9yD2d1d4sWS9HHnmXPrbZrke0Z3UiDrTW9TSgF1Dd2eTF/R2
	 SWUw97RqaDJEsfnqWmigo8ebUXm45BEjkTd7rug29KeL+S95yPcCAUZ/2wQe1cswf5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535871;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=J+s/9Lwuo4TwaO3Th+PvIZeYAzHsTKpgawCH0qREqi4=;
	b=TCzurZoBaJTgjS04uyrazJOzWKuTLkIz/pmRXrk5uU3mEXfnstw5uPgKD2BSYMX6q2Oi
	 A9rS/VFnZST8OwxMhmmPW+CFT1XcV5mAOH3oNW/6CFWTbT6U7QJ1B+ZiycKwImjkLA3KF
	 ael+emlKFeEB9L56wj7vJRCxLHXfdwVK0Kmv+jZy+brhaXVlDKp+SzTEBwVCkuIfSXIBz
	 4/DkEkDi/m6ngABIjsDh0rZZQE6wYxMZGgLJ6ZmuPg4JLbHy+ymYcXOO5vFgnJ6uwNX8T
	 kBm6W3tLkvLhUxa4LIAWVKGjo96/uFVp1f/eN/YwpfZD7ffB1QZn8buSDO+thMx2HIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JusFe95B;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66ED4606A680;
	Thu, 17 Dec 2026 19:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66ED4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JusFe95B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797535870; x=1829071870;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=J+s/9Lwuo4TwaO3Th+PvIZeYAzHsTKpgawCH0qREqi4=;
  b=JusFe95BXkvl9dRMbux13NADsGz5J/yRoh4TQt1lGwGPHlo51MlJOwGM
   AnYhg3zpB7M3Ou1a+PKgOLZ5iVNQv0M8tCmuDSdjVFpHX3NmdBdKTv4Fv
   RrGzQ23NwbnxwE8ZQzBBJlMaTODOkPh/SmG0dmPCOq1i5b3WwX53DvmcO
   9FpAgOXYli9NU+mDBeCyKHJuFasyNy+YREXV8Sob62phxOJfbPjaLYEXG
   DqcwNMix6fYB3/hbodQ+8TSJEgytmIUXezY60o3D3Hii09/oyQQuqx50I
   68Ax9Xjq0NxA6JTmEJbKIZT8KdxmNFRyEGeHAdxF19X+BiXW6E4m/Wu1A
   g==;
X-CSE-ConnectionGUID: eUXKRaWCSP6b4rqKWOpLDQ==
X-CSE-MsgGUID: Eh3BuUv9Q12WQhXzla6jwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6812167"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6812167"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 11:31:09 -0800
X-CSE-ConnectionGUID: lnklAXVOQEy5CYmMvMl11Q==
X-CSE-MsgGUID: iq36iQX3R4mWg2Fex7lfRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17533355"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 17 Dec 2026 11:31:00 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeHBo-00000000OEv-2QWC;
	Thu, 17 Dec 2026 19:30:56 +0000
Date: Fri, 18 Dec 2026 03:30:41 +0800
From: kernel test robot <lkp@intel.com>
To: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>,
	lgirdwood@gmail.com, broonie@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, perex@perex.cz, tiwai@suse.com,
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
	linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] ASoC: mediatek: mtk-btcvsd: back PCM runtime with
 managed vmalloc buffer
Message-ID: <20261218032344.zVlcjb88-lkp@intel.com>
References: <20261217000841.23794-2-iasnezhkov@gmail.com>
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
In-Reply-To: <20261217000841.23794-2-iasnezhkov@gmail.com>

Hi Ilia,

kernel test robot noticed the following build errors:

[auto build test ERROR on broonie-sound/for-next]
[also build test ERROR on broonie-spi/for-next tiwai-sound/for-next tiwai-sound/for-linus linus/master v7.4-rc7 next-20261217]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ilia-Snezhkov-via-B4-Relay/ASoC-mediatek-mtk-btcvsd-back-PCM-runtime-with-managed-vmalloc-buffer/20261217-000842
base:   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-next
patch link:    https://lore.kernel.org/r/20261217000841.23794-2-iasnezhkov%40gmail.com
patch subject: [PATCH 1/2] ASoC: mediatek: mtk-btcvsd: back PCM runtime with managed vmalloc buffer
config: sh-allyesconfig (https://download.01.org/0day-ci/archive/20261218/20261218032344.zVlcjb88-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218032344.zVlcjb88-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218032344.zVlcjb88-lkp@intel.com/

All errors (new ones prefixed by >>):

>> sound/soc/mediatek/common/mtk-btcvsd.c:1258:10: error: 'const struct snd_soc_component_driver' has no member named 'pcm_construct'
    1258 |         .pcm_construct  = mtk_btcvsd_pcm_construct,
         |          ^~~~~~~~~~~~~
>> sound/soc/mediatek/common/mtk-btcvsd.c:1258:27: error: initialization of 'int (*)(struct snd_soc_component *)' from incompatible pointer type 'int (*)(struct snd_soc_component *, struct snd_soc_pcm_runtime *)' [-Wincompatible-pointer-types]
    1258 |         .pcm_construct  = mtk_btcvsd_pcm_construct,
         |                           ^~~~~~~~~~~~~~~~~~~~~~~~
   sound/soc/mediatek/common/mtk-btcvsd.c:1258:27: note: (near initialization for 'mtk_btcvsd_snd_platform.fixup_controls')
   sound/soc/mediatek/common/mtk-btcvsd.c:1247:12: note: 'mtk_btcvsd_pcm_construct' declared here
    1247 | static int mtk_btcvsd_pcm_construct(struct snd_soc_component *component,
         |            ^~~~~~~~~~~~~~~~~~~~~~~~


vim +1258 sound/soc/mediatek/common/mtk-btcvsd.c

  1254	
  1255	static const struct snd_soc_component_driver mtk_btcvsd_snd_platform = {
  1256		.name		= BTCVSD_SND_NAME,
  1257		.probe		= mtk_btcvsd_snd_component_probe,
> 1258		.pcm_construct	= mtk_btcvsd_pcm_construct,
  1259		.open		= mtk_pcm_btcvsd_open,
  1260		.close		= mtk_pcm_btcvsd_close,
  1261		.hw_params	= mtk_pcm_btcvsd_hw_params,
  1262		.hw_free	= mtk_pcm_btcvsd_hw_free,
  1263		.prepare	= mtk_pcm_btcvsd_prepare,
  1264		.trigger	= mtk_pcm_btcvsd_trigger,
  1265		.pointer	= mtk_pcm_btcvsd_pointer,
  1266		.copy		= mtk_pcm_btcvsd_copy,
  1267	};
  1268	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
