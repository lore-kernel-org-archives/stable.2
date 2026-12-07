Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644868;
	b=YyulzjsP4JkgSf0UVf0p9rTOa6gwdXrkBthY/BjsAwtE14hb+/SQ9scaUUUwWTu3X8vN
	 V7K6dprX+o2W3zSp4l8dTo7/P7EEa/mDmr4f5c44Ei81knOgWFWmQmlheJP6AEZULwGtN
	 0IyjV7EUoMADLJWNAtmmkRdqRwk6kyMsK6MjgKDez8mIzeRxklIz7ds/NAoqS8NYeEyuO
	 ObzwxN7mToXvxs5mu/LIPI9gu+Vrkghk4q8rWvGLspjSdKJOYuINgyRMMCeGfqBibnMS8
	 iLMpsenzQsLrqVTEYD9SALo3luo5+FQvG5Mag/BR77oVXywUL6+eWZ++uFSLoHxOBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tAcCt/ex55ichQxl3zxQkYakApaZqZ4MAtug+CgGldM=;
	b=QtlDiehvz3I7HEyBTQUzF+TKOzdPJ+PiQCdWbUtJAF+b0TpdYZJ/3duOKicOKcI1mqZf
	 vUYeBR2f4gBeoeRNrxRyz3LKCxKpLssdolDKFDozsabuvOudaTg2aHJtAcqi16S8zxDAr
	 M0zIl+UswN3zo6K0fD0/awqXzgB5YmXzIlCN/Fx+GvJQznd/n6nphF3bKjjMVVTCmTHvd
	 ar9n7JeU/VxGBNmC8W+wYMHR0/8cj3XT+1WoE4E3wlKXNzb+5Sv4/ruZU0lQx9KsBV3n7
	 3cOZGszOqEOvXXXOMVRfRPv/zasfbTj1zncPNDDkHdBj59ywXcNt+7qAoOCiGCuSBdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pe33QrYh;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5411606A335
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 12:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5411606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pe33QrYh
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so23987215e9.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 04:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796644865; x=1797249665; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tAcCt/ex55ichQxl3zxQkYakApaZqZ4MAtug+CgGldM=;
        b=Pe33QrYhcQidSDv9SgpZslawTQMx9NFZViehWsjd19emILFv7wMJAU9ERUISLd5gAM
         6j+g1WfsMOgHkNZMm8vJQwe67q2Mu8QAnZ7GLxDuE+YqzCpawHByPWzr9e55pbHreEee
         yxg7fEwww3PF42w7DhrAs8BC7zRGt8VlPHgAyS+CLcDiW73ONPM9j5x+j7BC/sGnqp6c
         rWT+ff+I4nOmZIa9lHJg2pMwWWtYfhSpfKh2uTNFDDj2jvlV9aH3oiNwSwsdA+HQwWPd
         xcVrBJj04khJ+ycZKv4z+c4HInMxWivSwMFRgPdapvftGJ8PVGNhlp+0h7N4D6A3hCMg
         aR6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644865; x=1797249665;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAcCt/ex55ichQxl3zxQkYakApaZqZ4MAtug+CgGldM=;
        b=voBihaq1V4UzqnNq2Fmu3WO1aGtL29nWvdDkg1NuPfRg9ZAXdzlV39epE+mRQnlbwK
         4+s2/05vJSwnYbUI5NWWAgKtVygaFhpALIjCpVpxNVY2iCWEsb71jqrEebCv5rNvalBc
         OWNd8XNQONhjeShoPZLFzoXrsP1GRw+I27fLKWSt21kegwHkjA71qEcB4X/0W57oE4wj
         k9u02j6HWVEVDJzizLxmxKmmsyHaydLCPtKid/1Sbf1/G/y9qqfNVbrhikUrSutVKNgz
         9KF8jsSqZfIy7Zfmm8PwHu/hUJcZGT0eVSHY5mAeHpz6eBprZcntnjD2Jf+xg46IGB2/
         +jSw==
X-Forwarded-Encrypted: i=1; AL+hErE1t2XCT5+6ZKDPKgCQ6Un4DwH9CjuP71LRspUI16mYnYznndUtF6W8+/ch/m7slP4SIfhZzA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bnT90aNVRGPqUwIO3DKnwsNkOfU5PELLTx7xjDElPWCE3Xi04
	/5pAKQ1G5hMxnGaprEDlsUkH0FNYzsC/nJ7ES5W9uFJ1uDyESvqWhiiHipNMpV1oa4Y=
X-Gm-Gg: AZFdTZdwnL8Qmbi2GeUy8wK3NNnBbyENugLWHpyhhavk3jhUdL+LZXI0RHPjMMXxdrx
	UsULyYkIMrHTnOYXfzrwjx2QrQTJ9f6twSIeSnon55W2Jgg2YZM4ITx1ERF2L9/aoxocASvrBWK
	ygvT/AikhMENNXUy2MH4y/tkfdRjxQqq259Bxu+Fq6q7Q7dCj2UQuLP75PWSqc64wfvaoR3xjak
	CLCGRwcHuh7FcuFu/1/bteseKkMZ1knDeNx1bh/iIJY3m26PZbnxO29VkkWhIk8hcLhwnvtTnTI
	uGysIkkvZgD8ZbaS0uipKuCvPWZzYEKbNjnzsx6tz6ATT4fg3OGjYxK/BiZoTpQjQE0Va1oc1hx
	lvJwpN3GP9rjAv3OwuuDM5unX5Ducufj91aMJlRQOedGKipU9uJRMB+R/K9WP9SXcmQInAz9Ydq
	2ePGY1NNtJJGeTRQjTWmw45i7Xnen02MdBOQhuzdVy0lPmmWTigTXn3ny6j+iV4CtvRD7m2E3ka
	adlZkiuyKePf55XspYwy3zMGOjStaO926XGasGML9EHkiQKrKS2c8Z+vg2RmMb/Lj3HfjwAVuF6
	jhtH5hJyd82ZaS3AXktObzYeDUc=
X-Received: by 2002:a05:600c:a48:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bbeb8f8306mr206042075e9.34.1796644865221;
        Mon, 07 Dec 2026 04:01:05 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm22961073f8f.32.2026.12.07.04.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:01:04 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 13:05:05 +0100
To: Lee Jones <lee@kernel.org>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Naushir Patuck <naush@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 07/10] clk: rp1: Propagate determine_rate() return value
 for PLL dividers
Message-ID: <axag8VeJr7wHDkhe@apocalypse>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-8-lee@kernel.org>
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
In-Reply-To: <20261127192620.3443537-8-lee@kernel.org>

Hi Lee,

On 19:25 Fri 27 Nov     , Lee Jones wrote:
> rp1_pll_divider_determine_rate() assigns the return value of
> clk_divider_ops.determine_rate() to req->rate and always returns 0.
> Because determine_rate() updates req->rate in place and returns 0 on
> success or a negative error code on failure, every call overwrites
> req->rate with zero or a cast errno and discards errors.
> 
> Return the result of clk_divider_ops.determine_rate() directly.
> 
> Fixes: 41c9570e4178 ("clk: rp1: convert from round_rate() to determine_rate()")
> Closes: https://sashiko.dev/#/bug/linux-ce521c83-c4f2-4949-91e9-1e9702c8bbd1
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/clk/clk-rp1.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/clk/clk-rp1.c b/drivers/clk/clk-rp1.c
> index 1dd276dd2bb3..cfa7cbefad2e 100644
> --- a/drivers/clk/clk-rp1.c
> +++ b/drivers/clk/clk-rp1.c
> @@ -770,9 +770,7 @@ static unsigned long rp1_pll_divider_recalc_rate(struct clk_hw *hw,
>  static int rp1_pll_divider_determine_rate(struct clk_hw *hw,
>  					  struct clk_rate_request *req)
>  {
> -	req->rate = clk_divider_ops.determine_rate(hw, req);
> -
> -	return 0;
> +	return clk_divider_ops.determine_rate(hw, req);
>  }

Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

>  
>  static int rp1_clock_is_on(struct clk_hw *hw)
> -- 
> 2.56.1.839.g22a8290db9-goog
> 
