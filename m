Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892743;
	b=e3v0ofqWVqnYrWPNAk1lV/ykA4ZxMpsVKD273lML9zg3Cf+IcaSmH/dI470/vV8hce7f
	 IBzB7C0yJp5Z35yxOAqsx32O1VLdFfOFKc/kVkGR9bvgDExqWUB1BzZKCcWs7mMGq3R0w
	 cpPtkqafM4jCxJKuKKIjbyQpUUbFbWB9PUw6eseWVLKfjb8bwxohT6jOyhgB4RHNokSv4
	 iLFx+3ygwxKlufcBnK44ECEvhunOgFmFSHG2HdEShNEMxhaVuLwpietwykHj1tbDLWumi
	 Yy6aUTIBRSj14ibpRbSzrisAPxSl6hLkWyp1Ui3ZN4XgOVIHejfpQwwy/cu70J8oQ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cEMqrPgpqa29lRUlp7dCuyu/iVRdlb/kX9o0dNDz1WM=;
	b=r1iF3cZ661vthdXPXbqyUsqfJh+x/aCkrO+d0d051q/knM1DYX+2jEZKAItfj+6WcGd0
	 xMF20V5OT3FzVjxDoIg26UC7b78ZMQpGLWCKGOGId9iDWFg043nWhjrqS6lIzANkjMci3
	 99sjZHL8xHs4eGyg7zOj02MxCOMxJ+FkfKZEaXX881mifegIEOO7E4CCfziCWblaE1XRF
	 Pu1v2yyEasp6/woZywx9v7NhSCHPNQ6wdfr1lmmwBHHwUg8F/L89GRKHWfEfmjg5KTtuz
	 Oe+BKtuPQ5qoQVY7JkgOqjKoeeGJKsOlp+MMYVFdAimFvyJRbdANhlO1kRXg24YR+9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q58mfeh9;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F3B606A684
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 12:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F3B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q58mfeh9
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso41246545e9.3
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 04:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892742; x=1799497542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cEMqrPgpqa29lRUlp7dCuyu/iVRdlb/kX9o0dNDz1WM=;
        b=Q58mfeh9sWyjQo1M1wXMeZ+3cbqq16uBl7qhvgylqARVTwdFEL1uTcDI5Xu2ZrM29S
         WwI4G1U7LgMuAeSgKV2r/kBV6r0+JKXv+W1hJnfkDexyuSB8ie4p/PPhkdLlRomHB8CB
         +msl+utyUex0P2htEIRBiQp6GaDTxcmdNRPqsLVfPAdxPJ8MG7P6ysh1eTC7djn66vrL
         sSDUAjhnHYK827Ila5qSeDksPIUVkNBexcLvLryxTIT+ippbcAV2B7D4UjEAzaJKuTPP
         Mqhng6jgbo97FiJbYVj2Un1jpKXlpV6WJUZ9mYY/bBkH1EoNmMcsHPcgroq+pPdIQqXZ
         314Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892742; x=1799497542;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cEMqrPgpqa29lRUlp7dCuyu/iVRdlb/kX9o0dNDz1WM=;
        b=CGECxBApD2j6PwenzeJH4AvEXLEJYSqhqcqiJPrK6YPnLOaDwi5CPfmmwxXLG/u4Nq
         ZyFZgMPEfUAvYrs6AGV7VichvUx+mB0RFrbSrCjWiLDV5WuXOZh7vQN6vfHLFoO2W26C
         X5Z3ZeE1LgpBszulari91t7a+ocJp+gkYesKEZSqs3s95PN5UCpBjfq1gpS3ym5mHjEJ
         nVxdI72l7o4P0W0yKI4Z2yRFPlHmX4Us/ol0wfwo0juW4JeQklKgKhsJmWHeBDGBkZ/S
         eSSEsY8nHUaJ//hoxOTlBkA2Ti8fwHFoPmvesiyjTo756MQzwyWqyYEeJ6S6JvIihxCA
         w2JA==
X-Forwarded-Encrypted: i=1; AL+hErG7zEuW7Q1xWdZlvka2d+wX64N1YhvTbmFPVYT5A1iFYsHThcbN41oWLSyp53Xrrd4AjUf89zQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEldUWiU/8dwCUc2E/YKeBfyBB/1Lkmk8sfOA9Xh80tAGLNo1vH
	yAnzuiM7w2KDY01XK8+mFXX3mPW/+sgpCQADHr/2PDGA3KG1RCDWpJQgE3Jyymt8
X-Gm-Gg: AZFdTZdAezFOQ0nVSpTbcloTcoHQTMsPnjVdBW0n1I/c05QL0E5h4DPnLw5LDGUuXXh
	ForgQHR1SED5TgP9Akcz0s0JMN4dPoV879VTcoKqKQHOeDW4a0RWjMo/EB7jXOso29IMkkSxWfm
	cZ/n1ffPNab0ogDeEk1Q3orcdEAxXuoDbR51eS23PrZLuVXSjY9SyiwUT7/H8wtLzBMo2wuB9mQ
	zf6UUiZ+L18uG5x907+QxrP0t90C1mW0ZvLVD5FcTxTjRi7o3zweLPRxdHHv+GDDuvYCqR3rqNN
	EFjGmr+Sa8RwPjGxw+rsOIiHM3ofCUQoHWgeICaBXWDGj8OkpETVD/DbTI+vgn2WQxuNJ/oC8DW
	JRVLxLVzuer/lN9ZqYAOJK46S3rYIXefUuSHlxoAl1X8Oksp3K8NqIR9zl1NLO/VKugfDDoI7Fz
	uj4/sVgVC2hP6RwSZdwzaHYsEAoaoIKu7E9HebAWzMKRGbeluNgCZT6N01h9EZI/du5t+kbgDgG
	MqKLGMuoG3+RfttD4gBgPIubiyabCiPo8oEPfVtsS38ptkGUB3PF3Bf9EAtSig8FAfAyliLRgQu
	sV7Vtm7BSM0qHk4SoOsKxGBd7fKvlmC2COHXIBRgwDhPP26vdmlo4fpPQR3I2i+VVnYFfYWR9wP
	uy7TbaI0E6g==
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr334964995e9.7.1798892741684;
        Sat, 02 Jan 2027 04:25:41 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm1061796925e9.11.2027.01.02.04.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:25:41 -0800 (PST)
Date: Sat, 2 Jan 2027 12:25:40 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jingyi Sun <1045704958@qq.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, Ulf Hansson
 <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Thorsten Blum <thorsten.blum@toblux.com>, linux-mmc@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mmc: mtk-sd: use min_t(u64, ...) when setting timeouts
Message-ID: <20270102122540.179a6110@pumpkin>
In-Reply-To: <tencent_B967DC0D74D72B1C8598E1B1D0725BF84E09@qq.com>
References: <tencent_B967DC0D74D72B1C8598E1B1D0725BF84E09@qq.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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

On Sat,  2 Jan 2027 18:13:25 +0800
Jingyi Sun <1045704958@qq.com> wrote:

> msdc_timeout_cal() returns a u64 timeout value. Commit e634d9873bb1
> ("mmc: mtk-sd: Improve data type in msdc_timeout_cal()") replaced the
> 64-bit comparisons `(u32)(timeout > 255 ? 255 : timeout)` and
> `(u32)(timeout > 8191 ? 8191 : timeout)` with `min_t(u32, timeout, 255)`
> and `min_t(u32, timeout, 8191)`.
> 
> Because min_t(u32, ...) casts both operands to u32 before comparing, any
> u64 timeout exceeding U32_MAX has its upper 32 bits silently truncated
> prior to clamping, which can wrap a large timeout into a small value (or
> zero) instead of saturating at 255 or 8191.
> 
> Use min_t(u64, ...) so the comparison is performed in 64-bit width before
> passing the bounded value to sdr_set_field().

Just use min().

David

> 
> Fixes: e634d9873bb1 ("mmc: mtk-sd: Improve data type in msdc_timeout_cal()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
>  drivers/mmc/host/mtk-sd.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
> index c9c636755388..a8eece861ff0 100644
> --- a/drivers/mmc/host/mtk-sd.c
> +++ b/drivers/mmc/host/mtk-sd.c
> @@ -930,7 +930,7 @@ static void msdc_set_timeout(struct msdc_host *host, u64 ns, u64 clks)
>  
>  	timeout = msdc_timeout_cal(host, ns, clks);
>  	sdr_set_field(host->base + SDC_CFG, SDC_CFG_DTOC,
> -		      min_t(u32, timeout, 255));
> +		      min_t(u64, timeout, 255));
>  }
>  
>  static void msdc_set_busy_timeout(struct msdc_host *host, u64 ns, u64 clks)
> @@ -939,7 +939,7 @@ static void msdc_set_busy_timeout(struct msdc_host *host, u64 ns, u64 clks)
>  
>  	timeout = msdc_timeout_cal(host, ns, clks);
>  	sdr_set_field(host->base + SDC_CFG, SDC_CFG_WRDTOC,
> -		      min_t(u32, timeout, 8191));
> +		      min_t(u64, timeout, 8191));
>  }
>  
>  static void msdc_gate_clock(struct msdc_host *host)

