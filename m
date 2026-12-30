Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.128.243.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633628;
	b=i89l1o1u9169Nh4dejMZ2woJcXY5gm3hiU/ALR5J3ie5y5neF9FouG0/lMjTwvZH0/rA
	 jKeToBol97LEDvTU1BQCh8L5ReUKT0qPLpLJStZF1wTsn8k3wVsvg6yMdZLrznQ1Jslxp
	 PrAzUzblvR/ImiSuH2n0uo8PgCCU37N6eVjGZzvMWgHMiLc19nJaIMHzleFguEIrTfQEh
	 JnMg0W8mR5rMH6PD469Po7p95BGhxV9ca4DP05gbeDUXQKtPwN58bf1RLXiMTKQA+BBQz
	 HRGOJcbO1/vUQJyj9W/uvWg4F0Sz++BxOugsN5hGNVySCQPK7VDL3d/YxdGg2Xc5BdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633628;
	h=DMARC-Filter:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XDCtbgnk4KJhnbTLWaEP8cLyJZ9wsvfDv5aIkZmZN6s=;
	b=5mhi3JFVHxLf//T5kkEFqiOglIvF7vUurElto6xpXTQm0OgCXnXIJQTNaJlE/kI8NM1a
	 afdiXPZZV32QpgCkxMYetKn7kupDFBetjGxTcMrzf9PI2HVwCi26S/dHH6YcuF91tnL3M
	 f/vOQl68jIbVJXzc15cDVyNCKIVs98m+zdqtqnPq8NbfxgKE+ctUCqK5lF1BoCezUHksK
	 83mdv0w7lWuBB9zbFX3/5nGg8MbBScRC2fLW/nb6Kk9DgRsgVNms2LOVsN7fbRAqqJXei
	 1u82oNYVJkAjBY2lzfQwcFfZI9Tim18hiLgrM7mLQroJJhz1IRDNlD0Bw4FJ6R/Mv8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asmblr.net;
	spf=pass smtp.mailfrom=asmblr.net;
	dkim=pass header.d=asmblr.net header.i=@asmblr.net header.a=rsa-sha256 header.s=1706450368.internal header.b=XLgWf9yp;
	arc=none smtp.remote-ip=85.128.243.59
Received: from shared-aoh59.rev.nazwa.pl (shared-aoh59.rev.nazwa.pl [85.128.243.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F8B606A31F;
	Wed, 30 Dec 2026 12:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=asmblr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asmblr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asmblr.net header.i=@asmblr.net header.a=rsa-sha256 header.s=1706450368.internal header.b=XLgWf9yp
X-Virus-Scanned: by amavisd-new using ClamAV (8)
X-Spam-Flag: NO
X-Spam-Score: -0.625
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=asmblr.net;
	s=1706450368.internal; t=1798633625;
	bh=XDCtbgnk4KJhnbTLWaEP8cLyJZ9wsvfDv5aIkZmZN6s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XLgWf9ypCmUOZvV7eNOGulFKepoYZdjRVhXsYiLoUXJ/MlLsQ3/tbKo0I9aVXqvAv
	 ail/WbrTLpi4pzeqmI0m09pKFQtfnYaYDhcn/FmujwlG8CLc7v3zmjZey/ZX6kymFu
	 duOrS7CMuZ8P0SokTNix3ey8RPHMMEnfvl4wzbBi6WIzTOjFCX3MRFFIQyA+W3/KkF
	 pPA47yrKG1zhd/EkNE4gTSneVEr4JeqXsnLKvgqtnHS/BRhKFrJbj173spKSB/Gl+a
	 oK7r/IRDBeWHKO3nsj56Cijq0PovD9SKsCGlWoMZWjclq3z7vTp9zE6jJVVl7yoUJR
	 BA3ap8q1E/F0A==
Received: from milkyway (91-150-221-120.dynamic.play.pl [91.150.221.120])
	by server753313.nazwa.pl (Postfix) with ESMTP id 2BF3F1BE91C;
	Wed, 30 Dec 2026 13:27:05 +0100 (CET)
Date: Wed, 30 Dec 2026 13:27:04 +0100
From: Amadeusz =?UTF-8?B?U8WCYXdpxYRza2k=?= <amade@asmblr.net>
To: Ziheng Wei <zihengw03@163.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] ASoC: topology: validate standard kcontrol ops against
 header type
Message-ID: <20261230132704.127dea31@milkyway>
In-Reply-To: <20261230070053.2570788-1-zihengw03@163.com>
References: <20261230070053.2570788-1-zihengw03@163.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 15:00:53 +0800
Ziheng Wei <zihengw03@163.com> wrote:

> Commit 758beab02529 ("ASoC: topology: Create kcontrols based on their
> type") dispatches kcontrol allocation on hdr->type.
> soc_tplg_kcontrol_bind_io() and driver control_load callbacks still pick
> handlers from hdr->ops without checking that standard ops match
> hdr->type.
> 
> A malformed topology file can pair SND_SOC_TPLG_TYPE_MIXER with
> SND_SOC_TPLG_CTL_BYTES and TLV flags. soc_tplg_kcontrol_bind_io() then
> casts struct soc_mixer_control to struct soc_bytes_ext and maps hdr to
> struct snd_soc_tplg_bytes_control via container_of(). When the component
> provides matching bytes_ext_ops (as in SOF), registration corrupts
> overlapping fields and TLV ioctls crash or call an invalid pointer.
> 
> The reverse mismatch pairs SND_SOC_TPLG_TYPE_BYTES with mixer or enum
> ops. That binds handlers expecting a larger struct onto
> struct soc_bytes_ext. On SOF, sof_control_load() writes dobj->private
> past the end of struct soc_bytes_ext.
> 
> Validate standard SND_SOC_TPLG_CTL_* and SND_SOC_TPLG_DAPM_CTL_* info,
> get, and put op IDs against hdr->type in soc_tplg_kcontrol_bind_io().
> Vendor-specific op IDs stay allowed.
> 
> Found by LLM-assisted static analysis. Tested in x86_64 QEMU (KASAN and
> lockdep) with soc-topology-test KUnit (11/11 pass). A malformed
> TYPE_BYTES/CTL_VOLSW blob was accepted before this change and rejected
> with -EINVAL after; valid mixer and TLV bytes controls still pass.
> 
> Fixes: 758beab02529 ("ASoC: topology: Create kcontrols based on their type")
> Cc: stable@vger.kernel.org

It is cosmetic, there is no need to CC stable for it, topologies are
admin installed resource, and should be correct.

> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>  sound/soc/soc-topology.c | 30 ++++++++++++++++++++++++++++++
>  1 file changed, 30 insertions(+)
> 
> diff --git a/sound/soc/soc-topology.c b/sound/soc/soc-topology.c
> index 4024a3899e0b..377d515b5c28 100644
> --- a/sound/soc/soc-topology.c
> +++ b/sound/soc/soc-topology.c
> @@ -149,6 +149,30 @@ static const struct snd_soc_tplg_kcontrol_ops io_ops[] = {
>  		snd_soc_dapm_put_pin_switch, snd_soc_dapm_info_pin_switch},
>  };
>  
> +static bool soc_tplg_kcontrol_op_valid(u32 type, u32 op_id)
> +{
> +	switch (op_id) {
> +	case SND_SOC_TPLG_CTL_VOLSW:
> +	case SND_SOC_TPLG_CTL_VOLSW_SX:
> +	case SND_SOC_TPLG_CTL_VOLSW_XR_SX:
> +	case SND_SOC_TPLG_CTL_RANGE:
> +	case SND_SOC_TPLG_CTL_STROBE:
> +	case SND_SOC_TPLG_DAPM_CTL_VOLSW:
> +	case SND_SOC_TPLG_DAPM_CTL_PIN:
> +		return type == SND_SOC_TPLG_TYPE_MIXER;
> +	case SND_SOC_TPLG_CTL_ENUM:
> +	case SND_SOC_TPLG_CTL_ENUM_VALUE:
> +	case SND_SOC_TPLG_DAPM_CTL_ENUM_DOUBLE:
> +	case SND_SOC_TPLG_DAPM_CTL_ENUM_VIRT:
> +	case SND_SOC_TPLG_DAPM_CTL_ENUM_VALUE:
> +		return type == SND_SOC_TPLG_TYPE_ENUM;
> +	case SND_SOC_TPLG_CTL_BYTES:
> +		return type == SND_SOC_TPLG_TYPE_BYTES;
> +	default:
> +		return true;

Why return true here? In case there isn't a match I would return false
here, so new SND_SOC_TPLG_ needs to be explicitly added later, if
anyone adds new types.

> +	}
> +}
> +
>  struct soc_tplg_map {
>  	int uid;
>  	int kid;
> @@ -466,8 +490,14 @@ static int soc_tplg_kcontrol_bind_io(struct snd_soc_tplg_ctl_hdr *hdr,
>  {
>  	const struct snd_soc_tplg_kcontrol_ops *ops;
>  	const struct snd_soc_tplg_bytes_ext_ops *ext_ops;
> +	u32 type = le32_to_cpu(hdr->type);
>  	int num_ops, i;
>  
> +	if (!soc_tplg_kcontrol_op_valid(type, le32_to_cpu(hdr->ops.info)) ||
> +	    !soc_tplg_kcontrol_op_valid(type, le32_to_cpu(hdr->ops.get)) ||
> +	    !soc_tplg_kcontrol_op_valid(type, le32_to_cpu(hdr->ops.put)))
> +		return -EINVAL;
> +
>  	if (le32_to_cpu(hdr->ops.info) == SND_SOC_TPLG_CTL_BYTES
>  		&& k->iface & SNDRV_CTL_ELEM_IFACE_MIXER
>  		&& (k->access & SNDRV_CTL_ELEM_ACCESS_TLV_READ
> 
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

