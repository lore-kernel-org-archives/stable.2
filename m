Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053807;
	b=BHXh7qfd8VmprUfeLi4n+mlJbXtThgBUhvvrLpC40w6DOfBSLnPKiEUvMzhQSMyTActo
	 DGBYPWxgjwWT4qStj/aa4VxpKj44PBDlWjQFU/8MhgMwJzr4SVDGQ5k33XA/ecA8PEFgT
	 +iWtMKonVXeSOF/VEYbDKna4D42ZH4HVKWljPNn4jtfcAUw6Yw/r7oacxn0ORwqZF+2am
	 fqRvEateB4IOPfFwWuFQHjlfwgxpiAPhzFcBHPsDofDsov0765o/UBjzh6OwPQBR9CcAj
	 lScnRCzT0fTO1j4Hh4Ci/Tz2McLBnHDvilBkt0/I8wNBlnxMlsCarniG0imBF57hoog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053807;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Q3p8dYvARI283zu2p0JZl1p8FWoGNg1yUCiKT/CSmik=;
	b=kQmIxrGk+n79uMoscvI0BiHBuRNu7UxdNAcU4kCM69nH7MtjgTLqZhZfA9DWSOqgeCAY
	 UR18jMZVzfdnGyXJP3BzSqBF8pfmF1BTpeQFihtCiFFdA/uX7LbVEvu9CIBG8rzbYKmQy
	 dZs7+VE3oI/bg9xQZMDMQa/1gqN7TecTPqy6iUsFSESuG5qU9G6lB7JMvvO+IvHjEACi2
	 eTvuYLsL+TK9iovwx92bGfnzQKp/YSWHZbhhfG5Kd26wjbQEOUBLfSdoqQdUkt6HugZf4
	 /idQELhwAcr19qiQ94D2EsyQ6Ebz/Yz4aCH2rnBDWNra1296kqL0rj6e4z6KxXz5gIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ycxb1hK6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3FC606A31A;
	Wed, 23 Dec 2026 19:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ycxb1hK6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFE351F000D9;
	Wed, 23 Dec 2026 19:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798053807;
	bh=Q3p8dYvARI283zu2p0JZl1p8FWoGNg1yUCiKT/CSmik=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ycxb1hK6oD6hdNaHQUzpVimZ04UW32GWnbw3X9tT+u/DVhah6B2+d8py3NqVV66xU
	 8MVtzLy7F6A9mg97ZxXASEu4dbPNOFNNvMKCuxx3XTaruflspxMaCYavyK9yfEhgco
	 fxJFnwB1c/dlflE22lizcRusDxGK3SfdFxIixwjctIcs5WlnFujXYGmHikWkXuIc5U
	 ww1LlS+llYg5Kr6TsCdI0VaW5PoB5FDUokrAKme3DLZj+cuTtWZ/tOTNlRcrUjiJ5V
	 My8xp0wztTmvI1XHRMqQx7rOxcShiamU+Wq6KDLsP9Dt09O8Nnc0Ps4M2ZOdTlQVca
	 U8VaMWZ7qvBYA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id A2A263B67C97;
	Wed, 23 Dec 2026 19:23:24 +0000 (GMT)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] ASoC: mediatek: mtk-btcvsd: back PCM runtime with
 managed vmalloc buffer
From: Mark Brown <broonie@kernel.org>
To: Ilia Snezhkov <iasnezhkov@gmail.com>
Cc: lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, tiwai@suse.com, 
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 linux-sound@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261217000841.23794-2-iasnezhkov@gmail.com>
References: <20261217000841.23794-1-iasnezhkov@gmail.com>
 <20261217000841.23794-2-iasnezhkov@gmail.com>
Date: Wed, 23 Dec 2026 19:23:23 +0000
Message-Id: <179805380349.962067.9044932869973965875.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1230; i=broonie@kernel.org;
 h=from:subject:message-id; bh=z+mDIqvME40YkvboiftAv9UaSr3KyqzWvWpf3QtbHTY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ15NdMjo8orPiicuq/xISH3yRC/2bf74w4eXRFSRfTI
 19TJ9NHHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIkDbDf6e2g691DFfM2CAt
 ZGvhcTKiQemMp0zfw9IAofey7ysOFzMyfFAwEvKb/KEsPN+p+WXDo645Tz/w6Tsbik1Zt+Rezd4
 fXAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> mtk-btcvsd implements .copy to transfer BT SCO frames to/from SRAM, but
> never allocates a PCM runtime buffer via .pcm_construct, leaving
> runtime->dma_area NULL. Because ASoC does not wire a .fill_silence PCM
> callback, ALSA core's fill_silence() falls back to
> snd_pcm_format_set_silence() on get_dma_ptr(runtime, ...), which
> dereferences NULL runtime->dma_area in memset() whenever userspace sets
> sw_params.silence_size > 0 (for example Android Audio HAL free-running
> BT SCO playback) or submits a NULL writei buffer, causing a kernel NULL
> pointer dereference during Bluetooth voice calls.

> +static int mtk_btcvsd_pcm_construct(struct snd_soc_component *component,
> +				    struct snd_soc_pcm_runtime *rtd)
> +{
> +	snd_pcm_set_managed_buffer_all(rtd->pcm, SNDRV_DMA_TYPE_VMALLOC,
> +				       NULL, 0, 0);
> +	return 0;

snd_pcm_set_managed_buffer_all() returns an error code, we should pay
attention to it.

>  static const struct snd_soc_component_driver mtk_btcvsd_snd_platform = {
>  	.name		= BTCVSD_SND_NAME,
>  	.probe		= mtk_btcvsd_snd_component_probe,
> +	.pcm_construct	= mtk_btcvsd_pcm_construct,

Check against current code too.

-- 
Mark Brown <broonie@kernel.org>
