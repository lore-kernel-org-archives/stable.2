Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138895;
	b=OyOvRd2eGJhirtsiC7m+6kyMi0VtXZMuGBpHX0pvMeai7LBly88g7tB4YLPKFzju1PcC
	 FgMVoog/qqsTYY3jT9pK0+QpaUB3Lo4So7yCA48OQMbt8usAOWZoRqXC9XgnxGkUGXue0
	 QFm7jtg5SQ4FkwEUwashcKvvJWhEe+XPH7K4Gx+j1S/J8sy4MthZDegvUfl9MkbjQSMa0
	 biInKwqRLaMuLkg+lcpYRkg1aGldH6xRpZFQ71gCXgUPYRIpw2pEFTqgq68wGovN0cL4N
	 5hywW4Icu0gWyZi2x7u2A1ohYVumWsjxCwd0w+ODWskAgi2KF+cu+hNCbcruF/ydMnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
	b=ncFxqkkS/xmpQQzOw3AxpIPXBnRsPEi62htlfoDhzLJ2Md7cEJ5X4qVr2n6ncf72Qf7R
	 zvLFSkLKmsJ3B3zkB0TN7bDUcLM2/diDtohtB07QNFGSikYqIOLfdbNzSm3DZc0k4UO4t
	 0wOQeuqgGnihzgN1URBjCK7k90NF+cUWso0VbO10STJWm+8L3wsluMbJhWnbpbND+BneW
	 ts6gMvm7z8YXCMgtv4CgKcaI0GRlqSuhDOwjiHAhQOxlXsnfigdwSefnBVaVvw7vwBHcY
	 wYGs7YemJXy9h49GiWRRaByGlUtGq/30V854f+S0VizKyc4+Oolwz8g568BhukIu9lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aVn8vLyV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1694606A322
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 15:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1694606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aVn8vLyV
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so7004182a12.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 07:28:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138893; cv=none;
        d=google.com; s=arc-20260327;
        b=EtnkUIrqLO1ubwb1PjNasvz90WFY1zruLeGwGvYkSdIutwTcVyEPfASBZYDWFWyy3O
         xiF1xYZUAHO5UnkImangDXRTa3OGq8D8YqcRgUAW+zB9Pc+ZPjFULnl1QVgf45TPN4oV
         4AjArPkVg9B96hPi2ZwuUpJeVqpRKVKC+SnwwsvmJ7tehFDbTKireiX8amV18DoHPyfd
         mC6uri2QP5Yx6Cc6V7mjMsuTVzAIZqC+gcNyHIIFcDmSb9iMgHDktU3LZ3SNRWVHPjsV
         LHhI9SP8QT+ltv1MtGAtItb9RGyapwod82Oy8iQ7MEKcKy0C4CVmS9CjdJNYsufJsziu
         EaTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        fh=3PBC1Ozn8HJTodYZ6iiWS1JDXT0sR2r0rTmOR2eoLk0=;
        b=bAu+12cG5uz5cTL358EU8EPaLy3HgHmfg448hwj1ZzqL3XtxJwY+nSIE5Wk5RW/Trf
         txABSEFJFASn+T25WMyHUWY7f+aGubOxaxq8YyCPZJnYu6VjI41Ofaid+MsN8p2aDbVa
         PIAg5oEPsl73MUT5/Qrv+GtEUnzupDSut2WrCYdq38GYNto9iMQdAVIlNc1515OlJQNd
         SZmHwiB8rM8ArjgioIS6m9ZUU+DGyf8RRRTkFaQRWpHH5sElxCysLlBsbtnD5Ug8+EtK
         EzQb0uI/8KBbdswBN8bNMBYO1y9cTS+btTK0VQcEKp9irFF8uxnay5R48p8RQ6QWkGg2
         zz9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796138893; x=1796743693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        b=aVn8vLyVQuJO9B46hwxs6531FJp90Ifbw43xak8lBp/aMXJFsROvy2ffb5WMcmjeqt
         tv5eNobrQMUuu3jmpwfywBJ+aDDKmVFsuPCp6mbaKkg+WKeQWgqWfelTtOkrejcBdKtH
         YehtNoCulTGgx962kxfq6flIMoLNo3kvCzWi9gwl2D/irSa7ek29LwZ/vEZW0u7g5Hdd
         u7REK+UoA1hLvfg/NBqSsrUHopgIlaKMmE2h0dNXgFOnQU/fCWnYN4mEljAXzwIPXRik
         xAu3MOLIwVUWJ3H4yE+oQ6T7X0inGGCj3xzMy3cUcoKKV4dGRitDWxWHLop/Y2qt5UAX
         l+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138893; x=1796743693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIwi7DQHfX8VNy5/JvReZn638beFXqAm6mC+CSn+Kp0=;
        b=e0lZTFIJekbYBiVE1WhQ2s2sfeHAjPKQ903ySjc8sF24Wfq0R9wdwQ+SCAcfTxsmOb
         jVxFvltUw4neUCnHG+3B9ek8BwxK7dSWIkZxovKLxlShHD1aAbsmOSIccczCTT0+TlaL
         SYOvL40ofVzErJhvFHWQBiu9x6CFFJKsMNEcmY4tfPGOFa3Z4dS3eJRQIdMpgFbdQ6zO
         eXoPpur9VCtmyEDf6LCS9vBrrCklBLFmjlszx4oKXavG5YO+Ax3yM9QmBImWouE7/+jd
         hzZZBuLa14E2SbH4Sp4Aa2yM75PT6BAv75Zm6aQ+jCI6EA1o3Oo1rFIOI48AbJXhZIqH
         CdLQ==
X-Forwarded-Encrypted: i=1; AL+hErF8kGzSgTuH2j7xdWU4zGxjlKhEW1e49XRYdIrPYZhWjNcwVmNzBlNJDidu/F0cUZJCnRCxgx8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+sQ5UwR7g3iBwQMasBjay4OGDKuYD1QobXwi1lxAp0Rb81qr3y
	a2r4aiTrOHex4vZalW+reRjjdx6RdnjlFnKGJ1Hu8K6F9+dkhvHlk9YS4J4mNaXBgfrNQliE6ee
	ojmfgeZSxx23U5v1UzrM7qMdHjTesoTD/JblcYeCC5g==
X-Gm-Gg: AZFdTZcCHNY6QXnAF6mo1hnRESxsMrOnyzq7pI1eJge9lzsED+pBNSbFvFDMxEzd/co
	Ju9LLKHdVAZ0Gvfg3PXUOCbN4OEl7Tw/4tCv0ZhK3qD7BKsWQ1vORjoR1W7B17VjJWM3yaP0jEH
	zC4ZmF1pjA3y1czDOMVCtiqXKHeN5kWdCjfh+uTpn9HrxqUw8HyWSg/9ZO5FAYT8XBs/WeWI1C8
	U6Ee+TOAd2Q9Y93rwNnTNzFZhgMtnU1JOmEeCMTd7sqKGG58zr5MK7XCUEKY/2o37ZT5a14TSj1
	U/5ZKhNqrfFjKn08P22RH2lVzsGykhm6QPJJ4pJ0Si368MOFtkuswV1sFZHJVq/Ai687Zg/j2gl
	X0DbBVZvuHEofQ8eZ8dd97Ix0l21x1jnuERc97dqr0owo/ibXeazIy1T0lkFj2lNZgCsAYOw=
X-Received: by 2002:a05:6402:400d:b0:6ba:7ab7:b44a with SMTP id
 4fb4d7f45d1cf-6ba7ab7b952mr23247094a12.20.1796138893087; Tue, 01 Dec 2026
 07:28:13 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org> <20261127-gs101-ufs-phy-oob-v1-1-144b0e04c3a8@linaro.org>
In-Reply-To: <20261127-gs101-ufs-phy-oob-v1-1-144b0e04c3a8@linaro.org>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Tue, 1 Dec 2026 15:28:01 +0000
X-Gm-Features: Aa3M54pxbxQcbnRE7MGmzr1WmY3px18z1ydVQxcy4qXzSrVj76vKdfCLI0nGHu4
Message-ID: <CADrjBPpzvtujE2PBEQgQgH1x8T3jvZ6q+Ot9RSHz7gsjvudKyQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] phy: samsung: gs101-ufs: terminate pre_pwr_hs config
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 27 Nov 2026 at 10:40, Andr=C3=A9 Draszik <andre.draszik@linaro.org>=
 wrote:
>
> Booting a gs101 platform with KASAN triggers a global-out-of-bounds
> read during UFS PHY calibration:
>
>     BUG: KASAN: global-out-of-bounds in
>      samsung_ufs_phy_calibrate+0x144/0x530
>     Read of size 1 at addr ffff8000825a894d by task (udev-worker)/179
>     Call trace:
>      kasan_report+0xb0/0x108
>      __asan_load1+0x98/0xa0
>      samsung_ufs_phy_calibrate+0x144/0x530
>      phy_calibrate+0x70/0xc0
>      exynos_ufs_pre_pwr_mode+0x280/0x2b0 [ufs_exynos]
>      exynos_ufs_pwr_change_notify+0x208/0x2b8 [ufs_exynos]
>      ufshcd_change_power_mode+0x58/0xd0
>      ufshcd_config_pwr_mode+0xf4/0x1f0
>      ufshcd_post_device_init+0x2fc/0x4c8
>      ufshcd_init+0x12bc/0x18a0
>      ufshcd_pltfrm_init+0x200/0x3d0
>      exynos_ufs_probe+0x48/0xa0 [ufs_exynos]
>     The buggy address belongs to the variable:
>      tensor_gs101_pre_pwr_hs_config+0x2d/0x40
>
> samsung_ufs_phy_calibrate() iterates through each configuration table
> with for_each_phy_cfg(), stopping only when cfg->id is 0.
> tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel,
> so the loop reads past the end of the two-element array into adjacent
> memory (offset 0x2d is cfg[2].id).
>
> Add the missing END_UFS_PHY_CFG terminator to
> tensor_gs101_pre_pwr_hs_config[].
>
> Fixes: c1cf725db106 ("phy: samsung-ufs: ufs: Add support for gs101 UFS ph=
y tuning")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/samsung/phy-gs101-ufs.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/ph=
y-gs101-ufs.c
> index a15e1f453f7f..d4af94f3fed4 100644
> --- a/drivers/phy/samsung/phy-gs101-ufs.c
> +++ b/drivers/phy/samsung/phy-gs101-ufs.c
> @@ -98,6 +98,7 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pr=
e_init_cfg[] =3D {
>  static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[]=
 =3D {
>         PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
>         PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
> +       END_UFS_PHY_CFG,
>  };
>
>  /* Calibration for HS mode series A/B */
>
> --
> 2.56.1.839.g22a8290db9-goog
>
