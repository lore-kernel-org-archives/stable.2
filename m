Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447495;
	b=raqm6VW24u6l3wqlEE1sof9bNQqLegdhCnpPHaJOEOLS5nTZ/JRj7iv6CSQzy9/bum6O
	 uTwdOyZT5BfRP8TH3g0Qf9SNBJi0X4JLwnio4X0BUhE5ohUaXWpARMlNVY3ZclVt+8E7z
	 C9E3kBjTXGKlr/ffpd9QnygdvJNCbIozhEkdRERIhr66gTHhyNndB9drRADNskgmPCPV7
	 YAmsnyDhYizRVqEhK6XmHHfLNq2WIVK+zkJVhDmixPJ5V51XHC+bTAXtjB1oTCX9xIK8o
	 ZqIqC15hZd48ibLTJqIY/EYJgyMM/d6/ZV++gfwG3K5MzfZG7BqwVVG47IijgF2dJ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447495;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sdU6yIAxHGHcMydEq7nUNFxACn/V193jgPHVnqzm2X0=;
	b=4p8H86KZ2pIkoQVyJO90ifvRraMKPAcX8Vg38UhH0mTxyE130n0NMUdbIZPdMO2rkuHR
	 QwRwNRpzkhvJVc95OFQVc5+Fr84rRRyVYQ8VTdODsSN2yH6Es5NteJZ7XIkJTIRsqA1jg
	 gQOjnyxTuBr7iEj3em8QithtuqlfJOb9DbtKwyb3dF1Q+i+5AJgNIbAf0XcVQN/UblYWu
	 cQJd0C6pocGTvX+OQqx0yzUqAuwtykSpUQ2UzUbL+GaNCtPiGa7JbKzk2UurvI+uMdQ6D
	 jm2FRJFkqznxou73QOwz+4uaPUkj0j93OFZcq8+zNu4NO7gxXE+pK7H/Mt3GtEj7wPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QmObcgnK;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D08606A31F;
	Mon, 28 Dec 2026 08:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QmObcgnK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798447495; x=1829983495;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=sdU6yIAxHGHcMydEq7nUNFxACn/V193jgPHVnqzm2X0=;
  b=QmObcgnKdpzLKlDxGJf4Ji4pUu+XWKLNGc4RZtW13uaEX2gy2xBgIWYq
   7j8VQ036UHD6V7MWjnXRj+w6gWGMinHiz8KDCmRNSZxXIrk7StdcBIbMT
   pUrvk8Jz/Z3qkWVgRFqEKmWemxoxerKfB2afZdGkaVRDEo/PWXYyg2e/2
   WbWyM3AaSG8putN6GNmwT6sB+DQScTxL4binegLlrbuhx++e56A9u+yHX
   ElvELYKELXNkFjbJUGWcRGniCXztYsYF0ChzLXP7Gg3NtFHka/X43ybob
   WvNTYUwMA/uLB+VnuV0s2uiIQb4nI+zOGJVbpWUoCE2iUwOhKbNqTle9x
   g==;
X-CSE-ConnectionGUID: k7RMG1sQSie4z/tCs6z2OA==
X-CSE-MsgGUID: YViXUcDDSIuvgJY5LoJOOg==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7520327"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7520327"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 00:44:55 -0800
X-CSE-ConnectionGUID: 6cbGbd6wSvmL23h8ZYTq4g==
X-CSE-MsgGUID: ZTxfKS+mSdyuJwC6PGqQiw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="22128140"
Received: from smoticic-mobl1.ger.corp.intel.com (HELO [10.245.245.136]) ([10.245.245.136])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 00:44:51 -0800
Message-ID: <4bc556ab-750a-49cb-8357-10a4a83cf361@linux.intel.com>
Date: Mon, 28 Dec 2026 10:44:58 +0200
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
Subject: Re: [PATCH v2] ASoC: SOF: pcm: set up the DSP widgets in hw_params
 again
To: Stefan Ghetu <stefan.ghetu@nxp.com>, Mark Brown <broonie@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
 Ranjani Sridharan <ranjani.sridharan@linux.intel.com>,
 Daniel Baluta <daniel.baluta@nxp.com>,
 Kai Vehmanen <kai.vehmanen@linux.intel.com>,
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>, Jaroslav Kysela
 <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 sound-open-firmware@alsa-project.org, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org, LnxRevLi@nxp.com, stable@vger.kernel.org
References: <20261227162234.3708703-1-stefan.ghetu@nxp.com>
From: =?UTF-8?Q?P=C3=A9ter_Ujfalusi?= <peter.ujfalusi@linux.intel.com>
Content-Language: en-US
In-Reply-To: <20261227162234.3708703-1-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 27/12/2026 18:22, Stefan Ghetu wrote:
> Commit f462697680aa ("ASoC: SOF: pcm: Split up widget prepare and setup")
> moved the setup of the DSP widgets from the hw_params to the prepare
> callback of the FE. The BE is prepared before the FE, and this powers up
> the codec. So with IPC4 the DSP now configures its DAI only after the
> codec is powered up.
> 
> This is too late if the codec takes its MCLK from that DAI. On the
> i.MX95 EVK the WM8962 is the clock provider and gets MCLK from the SAI.
> It loses the register writes done without MCLK, its DAC stays off and it
> does not output the bit clock. The first playback after power on fails:
> 
>   aplay: pcm_write: write error: Input/output error
> 
> The next ones work because the SAI is still configured.
> 
> Set up the widgets at the end of hw_params, as before that commit. The
> FE hw_params runs after the BE one, so the link DMA is already assigned.
> The prepare callback still calls sof_pcm_hw_params(), which sets up the
> widgets again if they were freed by a suspend or an xrun.
> 
> Fixes: f462697680aa ("ASoC: SOF: pcm: Split up widget prepare and setup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> ---
> Changes in v2:
> - Set up the widgets in the hw_params of each FE, instead of setting up
>   all the FEs of a BE when the BE is prepared. v1 touched other FEs without
>   their locks and changed the order on Intel, as reported by Sashiko.
> - New subject.
> 
> v1: https://lore.kernel.org/all/20261227152524.3678075-1-stefan.ghetu@nxp.com/
> 
> Tested on the i.MX95 19x19 EVK (IPC4, v7.4-rc1 based): the first playback
> after power on failed 6 out of 6 times before and 0 out of 6 times with
> this patch. Playback and capture at the same time, xrun recovery and
> playback after s2idle with pm_test=devices work. Also tested on the
> FRDM-IMX8MP with IPC3 on linux-next.
> 
> Not tested on Intel or AMD hardware. After a suspend the widgets are still
> set up in prepare, as before f462697680aa.

Can you open a PR with this so it will be tested in CI?

> 
>  sound/soc/sof/pcm.c | 36 +++++++++++++++++++-----------------
>  1 file changed, 19 insertions(+), 17 deletions(-)
> 
> diff --git a/sound/soc/sof/pcm.c b/sound/soc/sof/pcm.c
> index b4305dc43d61e..1eac423db9e37 100644
> --- a/sound/soc/sof/pcm.c
> +++ b/sound/soc/sof/pcm.c
> @@ -123,8 +123,10 @@ static int sof_pcm_hw_params(struct snd_soc_component *component,
>  	const struct sof_ipc_pcm_ops *pcm_ops = sof_ipc_get_ops(sdev, pcm);
>  	struct snd_sof_platform_stream_params *platform_params;
>  	struct snd_pcm_runtime *runtime = substream->runtime;
> +	struct snd_soc_dapm_widget_list *list;
>  	struct snd_sof_widget *host_widget;
>  	struct snd_sof_pcm *spcm;
> +	int dir = substream->stream;
>  	int ret;
>  
>  	/* nothing to do for BE */
> @@ -203,6 +205,20 @@ static int sof_pcm_hw_params(struct snd_soc_component *component,
>  	/* save pcm hw_params */
>  	memcpy(&spcm->params[substream->stream], params, sizeof(*params));
>  
> +	/*
> +	 * Set up the widgets now and not in prepare: the BE is prepared before
> +	 * the FE and that powers up the codec, which may need the clocks that
> +	 * the DSP provides once its DAI is configured.
> +	 */
> +	list = spcm->stream[dir].list;
> +	ret = sof_widget_list_setup(sdev, spcm, params, platform_params, dir);
> +	if (ret < 0) {
> +		spcm_err(spcm, dir, "widget list setup failed\n");
> +		spcm->stream[dir].list = NULL;
> +		snd_soc_dapm_dai_free_widgets(&list);
> +		return ret;
> +	}
> +
>  	return 0;
>  }
>  
> @@ -319,11 +335,7 @@ static int sof_pcm_prepare(struct snd_soc_component *component,
>  	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
>  	struct snd_sof_dev *sdev = snd_soc_component_get_drvdata(component);
>  	const struct sof_ipc_pcm_ops *pcm_ops = sof_ipc_get_ops(sdev, pcm);
> -	struct snd_sof_platform_stream_params *platform_params;
> -	struct snd_soc_dapm_widget_list *list;
> -	struct snd_pcm_hw_params *params;
>  	struct snd_sof_pcm *spcm;
> -	int dir = substream->stream;
>  	int ret;
>  
>  	/* nothing to do for BE */
> @@ -356,20 +368,10 @@ static int sof_pcm_prepare(struct snd_soc_component *component,
>  		return ret;
>  	}
>  
> -	list = spcm->stream[dir].list;
> -	params = &spcm->params[substream->stream];
> -	platform_params = &spcm->platform_params[substream->stream];
> -	ret = sof_widget_list_setup(sdev, spcm, params, platform_params, dir);
> -	if (ret < 0) {
> -		dev_err(sdev->dev, "failed widget list set up for pcm %d dir %u\n",
> -			le32_to_cpu(spcm->pcm.pcm_id), dir);
> -		spcm->stream[dir].list = NULL;
> -		snd_soc_dapm_dai_free_widgets(&list);
> -		return ret;
> -	}
> -
>  	if (pcm_ops && pcm_ops->hw_params) {
> -		ret = pcm_ops->hw_params(component, substream, params, platform_params);
> +		ret = pcm_ops->hw_params(component, substream,
> +					 &spcm->params[substream->stream],
> +					 &spcm->platform_params[substream->stream]);
>  		if (ret < 0)
>  			return ret;
>  	}

-- 
Péter

