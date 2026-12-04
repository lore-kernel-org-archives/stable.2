Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418180;
	b=Djzwf4EKfXp04In02M6m/XeuQXSShBQ1u6JGTRiWyqvVJAroqh1txN78xIvyOV6f6xXk
	 Ea2mygb+4KlSvPcaZc4OGvlSzaFf/ef0Hh7cb+P8c/eGosyAERyKTvFaify3lBKVoZ/TY
	 xjX0bMfpcOdgE65EkEIOhlTEYzrLweXFVHvmHB6a1QnwYXnwv2NENRQpBs3Y2FIa8AXdA
	 AVA6H5/uAEa4ciwyXon7O5nxteOtBX52IFImvOy3cQ90JVQjyT7bYyiGjCpVNMs7vBp2w
	 Mqeq8zMnOGEjEK60k+Nl+ETKRSkGV9R74lJSsJofJrb2UIj+YpthOkqe1yVM34PrOzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418180;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B2nVMCao8LMVDcrUOOeY7GtJQyJUhh0BePDTPtJdiOw=;
	b=CRQXKK0xvVM/EoqVOXAwQjN/GG4PpCXl4I+JzvHhZ2V8A1mERfDeBidNtpsYu8typ/mL
	 crN1egPSZPB/E42FL1S6zrjsBUVldVGYeJVJTpsfhWTJNSV2hNbGKouiVhWMoa7SjU4lU
	 8jEKCbLwpWyEUVo9GtKfhzGqaPmLvkQoc+rAqqH60mBcaJKtXUkDQesXB8691F2ZrByuw
	 auvnmHZqTPi20qcw9+ck3Dd6pTmnjKU/rRp0Pz3HQYOv1juS+xDDtAConjpxHLp5xd30d
	 9hCVhapB2z9DPO8vDVNmtmwh080Kx+Bszu4VzgmjrLCbroGFd3T9jlyxcHmeB9XFwkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GYvqPaUz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680BF606A322;
	Fri,  4 Dec 2026 21:03:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GYvqPaUz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983D11F0093B;
	Fri,  4 Dec 2026 21:02:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796418180;
	bh=B2nVMCao8LMVDcrUOOeY7GtJQyJUhh0BePDTPtJdiOw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GYvqPaUzRAZx/5Q5TwIbNNMtotdx0A8bzBEPHWr9L+IOCeuGeKcIS2wAfhrtYLv7p
	 VS3xeDJfaOADoWA1tUL2qm/SMWc0RP383QYGct/L2corhFR9SbZiqQW+JzwBsmxxUO
	 KuoX7y/6o+D0Sk/Kvk2Tsb5YRrInNMbUn6Mmq1IA=
Date: Sat, 5 Dec 2026 05:51:45 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Jiale Yao <yaojiale02@163.com>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] misc: bh1770glc: Hold chip->mutex while reconfiguring
 the chip on resume
Message-ID: <2026120517-liquefy-salary-b3aa@gregkh>
References: <20261204185103.1687865-1-praneethb2002@gmail.com>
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
In-Reply-To: <20261204185103.1687865-1-praneethb2002@gmail.com>

On Fri, Dec 04, 2026 at 10:51:03AM -0800, Praneeth Balasubramanian wrote:
> diff --git a/drivers/misc/bh1770glc.c b/drivers/misc/bh1770glc.c
> index 26bae1aec423..1d5197f54aa6 100644
> --- a/drivers/misc/bh1770glc.c
> +++ b/drivers/misc/bh1770glc.c
> @@ -1319,6 +1319,7 @@ static int bh1770_resume(struct device *dev)
>  	struct bh1770_chip *chip = i2c_get_clientdata(client);
>  	int ret = 0;
>  
> +	mutex_lock(&chip->mutex);

Your llm is out-of-date, please use guard() instead.

