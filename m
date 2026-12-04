Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380487;
	b=rsrr7a4POBSfK/CtyP3WY/FyN7yXFvRsUzwNGFYFHAcAWHJ1kmOuJdnTj61yBQhzIrk1
	 WUNb/SE/XITFFIvGZArm5uUgIQAkcFDrNcNSAYoVYen+1dj1s4O6b4R+dk/xQ681rWsYo
	 vqfUb0yexhg2Knsu8cQ69+gdXfrzsfewG1xjqFfEiwny2IZ3WRRBZUGIl6CsOLmEISPvy
	 rWEdNJjRAVno9E/meYU08uqAAc1+jb4X1bRriCbGb8EfTwJPY2WCHa/QLiv0ya8GEIcgH
	 NezJjTzFx3V5qJXimfamI89fTd0dzht1rrhn7NCn4+tOrFSCTTYpIaZaqp++UtS7ZIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380487;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:cc:
	 Subject:In-Reply-To:Message-ID:References:Organization:MIME-Version:
	 Content-Type;
	bh=a5U737MGFzC06pMfB0geZk/NU/HgeoyD3lNo2RexvMM=;
	b=szzWwnR6huOvGxBC8gPdqY07WfrJRrU6RR5bYOWCmO3O5K/cLHw7b1TcMFmOMcGhG732
	 Z5mrnCk+rQtwXnGR5OpH14qoFRx84IX4/iKzEqo87o0tPlnf5pHFtypJnj/JumK5KCze0
	 lH0qIsCfrMfzNFP5Rj8RtL8h0y8WBHOLtM9RZ9CalZnd3dsN2Hdy4pPRA3qpG0Q5toDFl
	 mwPJu0cBGy2qXZ0MzhEwJb2N1ttDXkmJYlv01X2HPKpPJ/fmpmW8mPY4nC5EG5gQPzxKz
	 Lo9SwoNY5djNnp2RgZHaFs5O5Xw+G6NBxiSOxgYSlWtrNsYFM6cmyQJ+OL3k6LoXeaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L4Dsdxgs;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A93606A68E;
	Fri,  4 Dec 2026 10:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A93606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L4Dsdxgs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796380486; x=1827916486;
  h=date:from:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=a5U737MGFzC06pMfB0geZk/NU/HgeoyD3lNo2RexvMM=;
  b=L4Dsdxgs1OMPqqjuJpXvSn83TNCcxtcOecpQFPFvhPLFaTAkBg8S4XMH
   C1Ge17PZkhKp9tFHdx8OlTdFBg2hIfUJTk5bClA9eqRt76fcP6N5bt0Sb
   NXq3OsqyWbcgDdgWdzZBClvznS/l140mjaPN/ilQBNaWjnfzvhBaGQ4tW
   UrzIQkZMldv3oeBIOHcGFyVxdYPEeOTrtHREnwqwToiv5JiEMDzef+poZ
   aafXV2AgeUeh1g3xLJc/J3cC9SCAux9pcLy3upHHrVUWpwQ/PzQ7LQ3mo
   9qXO/PieUGv1o/XxFCFuF/jkWNMqoaJW/8tcyojRRlKDW5gFxdmYSKPNB
   A==;
X-CSE-ConnectionGUID: rQ524AVHSKOGwmwnZSp2ag==
X-CSE-MsgGUID: o04f1TahR2uwBrhuII9IkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5377001"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5377001"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 02:34:45 -0800
X-CSE-ConnectionGUID: 1ccOKJhsRaCEZD6muk3h2Q==
X-CSE-MsgGUID: U1I7sXOeRgSYPwGB+e5PDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14109975"
Received: from ettammin-mobl2.ger.corp.intel.com ([10.245.244.248])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 02:34:42 -0800
Date: Fri, 4 Dec 2026 12:34:31 +0200 (EET)
From: Kai Vehmanen <kai.vehmanen@linux.intel.com>
To: Yuansheng Yang <0xbeac@gmail.com>
cc: Liam Girdwood <lgirdwood@gmail.com>, 
    Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
    Bard Liao <yung-chuan.liao@linux.intel.com>, 
    Daniel Baluta <daniel.baluta@nxp.com>, Mark Brown <broonie@kernel.org>, 
    Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
    Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
    Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
    Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
    sound-open-firmware@alsa-project.org, linux-sound@vger.kernel.org, 
    linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] ASoC: SOF: Intel: hda-codec: fix double put_device() on
 registration error
In-Reply-To: <20261203190051.456176-1-0xbeac@gmail.com>
Message-ID: <6fb106ff-7be4-1e11-bba4-66d78bec7d40@linux.intel.com>
References: <20261203190051.456176-1-0xbeac@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7 02160 Espoo
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Hey,

On Fri, 4 Dec 2026, Yuansheng Yang wrote:

> When probing an HD-audio codec, hda_codec_probe() allocates the codec
> via hda_codec_device_init() -> snd_hda_codec_device_init() ->
> snd_hdac_device_init(), which initializes the embedded device reference
> count (kref == 1) and inserts the codec into bus->codec_list and
> bus->caddr_tbl[] without taking an additional device reference.
[..]
> --- a/sound/soc/sof/intel/hda-codec.c
> +++ b/sound/soc/sof/intel/hda-codec.c
> @@ -57,7 +57,6 @@ static int hda_codec_load_module(struct hda_codec *codec)
>  	ret = snd_hdac_device_register(&codec->core);
>  	if (ret) {
>  		dev_err(&codec->core.dev, "failed to register hdac device\n");
> -		put_device(&codec->core.dev);
>  		return ret;
>  	}

the commit is very verbose, but analysis and fix are correct, so:

Reviewed-by: Kai Vehmanen <kai.vehmanen@linux.intel.com>

Br, Kai
