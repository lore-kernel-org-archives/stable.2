Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540295;
	b=AntoNYtI2v5Uy5a5ku3T3rSqSwSjdXz8fGxSxpVLfuqhAeFLW8KvV0HMrCWmWtOcIVB8
	 3bJwn76GqFTwkiEl1uNxyk/N0Gx1y7eyuz/Y+HiCFH3SRa5aUfMxMYJftywJgxe4yqyqs
	 KaNNrH1XWWChrLid2LWjn5szkyDy0YckILPl9l6zXnr0SOkSKJNFYbZw8/Jx1lDTxFVpo
	 mKqXc2WvtV5iXelbO6BYnTsMPJ0JXAL/A2H9DewouUALSsr7c9ombxYq4ftcqKYDfR7HF
	 P/SuyvsG5X4+hBJSR6hjU70fKTdRrIU/5P7CPssPvdram/t/E3a+V4KhLjRWO/ash1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540295;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VcqPUlGkuDzR3SHTqo74vksz3qolI3YWxRF5vz5RS1Y=;
	b=Gt+lDsu4USgsALk8fwViPaCuydrIW86CPxEd+/AYzb3R25UEhLvBwSwcVuHTO76siLJ9
	 8LWi6u44ie02aAJftPtZ9tiXLq9XYRzut5RCSUa6oFz6aGv8JrFBru1ToXlGlWKe0MsU6
	 ucTJiLaGa60e7waB0+EI1q2HArs5vu/Jy2u7QfCRzDAtAjcbjEjgh/55FGeQjoZ34Kk+E
	 rcYTzhWB95O3IeAJy9GQyW8WAO8WzPNILUTuhjoNUNEpR3m6s2keinrV8ZquPlfBp/avB
	 9iZd6avy1haVnKidzE1lcqZ4pblvDhGk0pAXjm+xn/xIlF6SkvyNFxvIcT4Sqc2uWOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pcz8Nm98;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64646606A32D;
	Thu, 17 Dec 2026 20:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64646606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pcz8Nm98
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797540295; x=1829076295;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=VcqPUlGkuDzR3SHTqo74vksz3qolI3YWxRF5vz5RS1Y=;
  b=Pcz8Nm98NMSLDAg3dujgFiH5x81oa0VUDF7XaLCP6O6PISN3rzO9tE7f
   3RsKRB+94rU6HqZyT3Y5nSrK7Gyjq5dc+pKZXB3sTbw0ykZab56W4+pBw
   67ItijxPS0bUMRD4m5uh+lBoQxSsMKC284zRZu3Jkbg3RCkQF5G6P1zVn
   sg1KSrWY6Q+DHimddV4DzUQmdfbfCsctwy5b9/L0NgbnO2XPHixsQBMZA
   7KyO9ye27qptGNJ/v4XfUDYCyTtpx1t4AtuIUXAbr9hVOIGphL2D5oZYC
   nu3brBxiGP3kIMHgNcSuoZz6Fpbg41JJXsuKE7TnOPKCdp5R35vPRKFOt
   Q==;
X-CSE-ConnectionGUID: 5eZPZcTqQdmus6iK9PrhWg==
X-CSE-MsgGUID: 1XoRaPNhQJKFjloFlUTgHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6818040"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6818040"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:44:55 -0800
X-CSE-ConnectionGUID: DBztoz2jTz2Jr9o3hMruGA==
X-CSE-MsgGUID: k+EZKSryTgKi+XITHVgITA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17691857"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 17 Dec 2026 12:44:51 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeILH-00000000OTL-3gp1;
	Thu, 17 Dec 2026 20:44:47 +0000
Date: Fri, 18 Dec 2026 04:44:24 +0800
From: kernel test robot <lkp@intel.com>
To: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>,
	lgirdwood@gmail.com, broonie@kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev, perex@perex.cz,
	tiwai@suse.com, matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] ASoC: mediatek: mtk-btcvsd: back PCM runtime with
 managed vmalloc buffer
Message-ID: <20261218043035.W3KKSN0N-lkp@intel.com>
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
config: s390-allmodconfig (https://download.01.org/0day-ci/archive/20261218/20261218043035.W3KKSN0N-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 9c4b495ab92255f36fe36b8492c58de401e91207)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218043035.W3KKSN0N-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218043035.W3KKSN0N-lkp@intel.com/

All errors (new ones prefixed by >>):

>> sound/soc/mediatek/common/mtk-btcvsd.c:1258:3: error: field designator 'pcm_construct' does not refer to any field in type 'const struct snd_soc_component_driver'
    1258 |         .pcm_construct  = mtk_btcvsd_pcm_construct,
         |         ~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   1 error generated.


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
