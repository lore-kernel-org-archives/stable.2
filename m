Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017334;
	b=zoJJaNIDwynD9470UMeudi6wvGeY/MFAcB3j4uSCmyv8jOqkE4Q+6Lxr29ufwbEcSsf+
	 /oIaRncpUKgrXB5nX2n2C//7we5YWXsX2/SgyQJrZjwC1/FWZUe38W7MsS1PKQztsmnsq
	 aF6BYJW5YPx+OfGUYewEyRkTgc3CyiofaIcV6su2f00PEuyGSaDaUJa3H8s2n7zLjOXEX
	 X+TsnYspOFwC1cPqHaABXGellmPf/9mYEmUQrTIij3MMx8ohI+Vd1Pl60ZUK/WwHkhrLO
	 yiVFEjnoAurxOlfVnqFz8i6VYvSVkpax0EkvqBN0qvHBGxFgQYCHVOmTaW3mgnH8dGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=htE/mxzxTvAaudy19TEL4wkhJbczZiLEq9vGhwQg5pM=;
	b=rknxX0QP+wZpttPQ2XxW8Niaj8AWN+NXKYc4mR5FmIKwRmc8YSF3+UGuQAbzYNE+hNJI
	 rOHlmOd0sb3krCxDvqiniln4n3/f+lKLNZAYYcHOtMVD7JCbo9icNgT+gIxzsEyFU8JVt
	 DeNih85uZ61h9J43n8xOSxhndDGaIjwP1xDfUFmCq/Gio13w3pKenDluaTyVTlcjpRcAY
	 Z9hsBcEQk8U8UHFPEzecsOZA9PH4lTGebzE+noJ9eRjP9hPeYWTKTn2yECjGAQsj6WTha
	 wOWbgGQyM43kAEG0GLGRCX/JSjs6gq5oIIpyhumbbcTmw90e6v95YyVlcYyZibTgBXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRwnRh78;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347A4606A32F
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 347A4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRwnRh78
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so12071031fa.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797017332; x=1797622132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htE/mxzxTvAaudy19TEL4wkhJbczZiLEq9vGhwQg5pM=;
        b=SRwnRh78QKp1Tm5AzOdMK5Obfvwel3DJC5C6ChDNawhEmhbzN+RgwiafuquUfqP1pO
         e0p/U+IsxUi+F1g4t9FdqShHaf7CfhO24NPz5x9nvFe37YeXH61sycLNjRfHzrqnmtmR
         L5NV8j2KjiQbkEQWseGh+AV053Ho0Empkvmvu6Io8HjR4p7l6jVeiXxVB8RdjxDEa+r9
         nv5KOoXgrZbHspGeANFjDMG2vhASymnGq1hmFuZKtY1ni7ZZD5znWLsnzg43Amy2aDpK
         nD+YxCdZc/DVzS9pKM9RKA7j0qghYrZen1SozR3NdFMhVimXfFK+EQWmRxxorQU3rANU
         S7Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017332; x=1797622132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=htE/mxzxTvAaudy19TEL4wkhJbczZiLEq9vGhwQg5pM=;
        b=ld+LV8M86icG6yALPTRku5vrGgydQeZ8lJZRQB4q4zxSKUPMO7E0xSFgt9pkwQKrQn
         EwxdkHXwZR5LnjOh3jCSv4aLKaPWIUW7Q+gA3kAHUw5FQE8QO0wd9RefwsJO4h1sdQW8
         ZDYcqJdkCLqHFjo/MV160BAGpn/I2MUZXrKffBSrGf7NmnEgKTQwPhkOxwOJwPbs6Vkj
         2urO2L7LqDHBWtNknuxonbYaNk/lBbNPXATb+tY5izfTdymlQT16B8k/z2yKY+AN4QFT
         vY+lG2lslQgdePfn08EBFVGBJUcv37l3VuAYoBBwL+bbZ46e+ILxvHY+FSQH+qHFo4fe
         XEyA==
X-Forwarded-Encrypted: i=1; AL+hErHpATPsQjK6QymSoaOekXpKhWOYKV4Vw8GmvSkXcxDgAkbcOxIvspli07uXFGJaXMGbP0WlD1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uExZ6lIlTytPNkwxhdHZuOlRLPprVRui9q67GtFlup4Y3eu8bpg
	eNXNVBwp9Pwm14srqjzlq4ZW6+40NWEAaCbm4tONHnNJZx9+TuwG9GRS
X-Gm-Gg: AZFdTZduTjrNcis6elb1gFTHPjjWjYLm14b0oXvuZ+6zeAZrSsTLEpWmUVnN84yDg5d
	o+sVBe/1+k/H0b78xgsdzxJ/Y0nhLBfwwZRpYxET3XfJR+ekwskSIlhTtENfq1NzbDnMd1PEAZI
	1Yg0ec6cMEY5lDf8YhMQpInzflLYa9q/u14pB20iUMDW0NOqPAEmfr5PRMMI251CJ2DEkVdWlcy
	3i7F5JcXAmlpaWb7k1PODNmFHCHufhxr1MlG1WIheCoL5Qk6sa8XGDnydUI6oksn2hKedjOINy0
	XQQtKRiPqyxafAUPtiXPdiUtifm0nQ98yzQypCOzpudAw1daTozrCwqj6Ef4IY2p1DIpUavpNJY
	nEp+Sq8IrItLD24gGPY9gR+a4AHDkJOa5Py9EKfRVbjJt82xyQQcUACLUVmqwaZmgxX42fAtywu
	Z5bgVhXl200HqGKCS+TLgCbolZUwZ2INQROzoSCIaw7mm/ahF2F5D7Sa8bXL/KTBLMmL9DCNjSr
	JKavxcUMsdhuVKvdf+c99g/in83xbqz2m3/H0Wcvly5aaKpTxHzuk0WoGdRjkLOky4VEHzDDJj8
	zkaMJpn3V+9pnI0mzKoC2rWffucEkMtm6w7U3US4mPGicJsM+iJQi+VTvDpoBGYZpw0cjlHJrrW
	k9vlevxYD1H0XkxMryc7S86cG4qkycNU++kf3g2y/x/i6Nc96bta5/qua7ehdwT0Y0Jyvfvmhn+
	hQXv4Ic/j/MSgPtLGPOlh4ulySGN2sCF2tnmhMiCqf+C3mtnUy/MgP
X-Received: by 2002:a2e:a54b:0:b0:3ae:6450:ba8a with SMTP id 38308e7fff4ca-3b2ad3c5894mr7703981fa.10.1797017332023;
        Fri, 11 Dec 2026 11:28:52 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b292ef0cb0sm6921521fa.33.2026.12.11.11.28.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:28:51 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf ops
Date: Fri, 11 Dec 2026 21:28:40 +0200
Message-ID: <20261211192840.1105221-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
References: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 12:52:27PM +0800, Shawn Guo wrote:
> Taking a reference on fastrpc_user from the dma-buf would create a
> cycle, as fl->maps can hold the same dma-buf and is only released when
> fastrpc_user is freed. Instead, save the handle returned by
> dma_alloc_coherent() in the buffer and use it in the DMA API calls, so
> that the dma-buf ops no longer need fastrpc_user.

Tested on an SDM712 phone (Xiaomi Mi 9 SE), in place of the local fix
from my report in Loic's thread [1]: 7.3.7 with the v7.4 fixes, the
compute-cb rework and "misc: fastrpc: Keep compute-cb devices across
channel removal" backported, plus this patch, which applies with
offsets only.

Stopping the ADSP twice while a FastCV client waits in an invoke with
exported dma-bufs no longer oopses in fastrpc_release(), as the same
tree did without this patch. The ADSP and its fastrpc daemons come
back, and FastCV zero-copy afterwards gives the same output as the
copy path. Four CDSP user-PD runs leave MemAvailable flat (-5, 0, -6
and -5 MB), so the per-PD leak doesn't come back.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7

[1] https://lore.kernel.org/all/20261209215855.4142856-1-gabin278@gmail.com/

Thanks,
Andrey
