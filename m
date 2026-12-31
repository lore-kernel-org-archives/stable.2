Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798698923;
	b=4JcRfooDikmf9pwtsUxH1C2YAzxciomtyNchesLDqUHTMu9mbGpCNEIM422CR4+9By3J
	 tzUvReSEUJtvCl1/4QxMArf91XUVXwuiqPtvl6yWa9zRws/lk1jUhn+Ej5uFV4obOw4I+
	 /D4Nsm4kE7yOXNu5FU+BL7LAB7Wquj/E9lv7RkdUyVxtn9HdgpJtvTnTISrPUaR2xx5qD
	 5p0LrboXZepBtIFthm02UUzgD52NK3GOKeaww38mBg+bupCcKjugXohqnSAL668jffEkz
	 KJiz/xDK7GIRJalcy6R5svSTELC+A8piBNwsv0UUTDnqIhRIQqdFMUu2MBqXll4Lthw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
	b=I5L5Q6JXLoH8PBIE6N1VcX6k43iQw+GLj4Rdud989TAbq4xgdKJ/gxAPiwr4AnXj5eDQ
	 OifxCHDVBMJ6jZOugUdh5H3rx60pRvYD93HvBJ0nUMNZJ7FlXYDxaqg0PO9yGw55dELDg
	 Zdt9qS7itbddk7235JLo39IgleuL/gJSmtItiopabfAzt8laIEtimT7kf8axgvAkYYi+N
	 CvJRreIB99DdZx75o59hhq+a7lu6wIWEYDqe6ES8oCmqQOo0tKMgwkXT4iV014V3pxwou
	 0lNsj/7em1ruRpzlQd0S4Mj4kNjwBhytjWKeHNCzwFs+te5DCSjoxKm3Gleppwm+mMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=summations.net;
	spf=pass smtp.mailfrom=summations.net;
	dkim=pass header.d=summations.net header.i=@summations.net header.a=rsa-sha256 header.s=google header.b=OBkAuckT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D058606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 06:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D058606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=summations.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=summations.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=summations.net header.i=@summations.net header.a=rsa-sha256 header.s=google header.b=OBkAuckT
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so2476176b3a.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798698922; cv=none;
        d=google.com; s=arc-20260327;
        b=aoaJ5qnuhQV0FE6TmyMf+bOmruju4zS9UcJIvuvjDh1wt3Qf+NXdiVrsZKot/3Ua1y
         sOPysMV5eifKVeVgnWOlWtmOyVrcHLE6TwAxG/WY/MVhCS9tg6sYZxMJxrQHfGEwHPDl
         Z7Oxr9xH8NuFm2aYr+KR3ayLmSKNKFi3qxXJun4+b9W6vtVpxjZK2EJGqydnXEmQND4q
         IJgLOyTWEk79DM9wByDt2tSMUwtPzI59COR0GTO6ely49pYTxlt6LH+B8/tTOE5g6FRR
         2KoXUlDmbDh6MLuwJYrUwcBLdYOsiFfDkAA5ec6WeuqETe2eU4W08KnKAeq6NZPnPlsG
         khLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
        fh=6dyQTENWEH/VEUYmmd/9uvaA5pUPGKzFiYhn+tg3FjE=;
        b=JTrrilqBOmgVZ0c4iweezXS7IS9VEHMNa+mSssLrcIr1p++FjX/HxOXsUNy7qrHumU
         qAihtglB1iTaCaT7DfsXN2fH7OLVxfBpPmDiyDRUtKvjmexM2S4/jE36N/2HCTAvIb4J
         yZPus2lqe4qlPZpNPX6LYXvjt2XWeptELxs+5t6u0mEg0TEco0iEjxuy8rxczcD2roCN
         TaqY1VqSCp4ija/fui/lFHrVUksxdX7OP/rtibPjOL1hx45G4eLWhBQI9UgiKI2Bsuzp
         zpNeCUX2YAx7QvCM7p9kticeMxIl2ts7fuagdSndT0WOg4k79/pqgcBoh2KHOoW9gmdA
         /Xsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=summations.net; s=google; t=1798698922; x=1799303722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
        b=OBkAuckTwOrjvAKx6Ikuua+3W5ThNKEmhxoaosIHVLrvFM7/jPEUmOhIaPB3YSMI7W
         XhJZavvX6DLP2tM2W4Jgy2sCrgq+TzVZ6LRJLThWUCoGVlKC2jCaxuT1NJ6isr+SiNlF
         HnMoURa8bUDlFRXCfaT73okiHwGGyRqqfZlZ+PkUPFCKiiuoME7pgml/mjGGsEF1YY6f
         GZiKmW/pyL/Gg0RLdIZvRVrEJ/VYVcYE8dIfJraBfax3aeOrh9b5snVavkOpU/Fpx1Qy
         EK/XqzEFEL3Mxk4s7yWRe5AOpbe2n+CAQBvZGDFvR2I0SBqydJLZRJ3CcBSrJ+8BeQKU
         o6Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698922; x=1799303722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x4NG7vQNvDxU/6WpVU1kGX5ANxuruZLorMwXdfOOHBQ=;
        b=AA4+UivVVbkERa9xJ6ORloaHMe1Gb8xaT6VLmCBczj7JpQXPnmJ7L1/9IhkCVvsXFN
         +3iYoVWE8XRnZR+mvd2E3bJ7tFbOG69fWZFvqMMokWEZdruHqM/a03ATUU3YmVvBsYJ5
         6ln83l7tZsIxHE3NsJeBAWKU8w8CQODg+fbZ1t+s+oS3R+uCwo/F+RPF14roQ0MTakye
         DcIQdcVQp55cDN4CzjlJ5cFOHaXG1zGMDR0uhW330vEs12ApY1oOOeUGr186p0EWy+ah
         IQa63zRKGXRkVu1mAnJH67VjGuDsyHjhVdX+GvL50h6UTZeMmKNzCkMKVRyCaAGjIj4f
         wllA==
X-Forwarded-Encrypted: i=1; AL+hErFJALt4WZOqiVCT13wHhPUxMDtaxUnMPc50cNBhVpfgLitiWCqvIY2QsqDv/yPHwNKhJMUms30=@vger.kernel.org
X-Gm-Message-State: AB4q+uE92MweAWYunAmjMRTdn+XrSEt0amfDOH4KNcz7aAiOo0I0QX0/
	zYUASYpsDV9hb+obTq094/2AZaXZrI2FWrsI2XM4/5UGX43H2s2+zYbNWYXILO0cmp2RVum7tD0
	4iTRJCYtqrkWvMqG2s2KdOl3ysy4QWhjrB9Dj9GQSp3Y=
X-Gm-Gg: AZFdTZcgLLiNxQK8sfGF9hPIhdcj90AYzYFoq8BS2WIvLgPNmWKL96NyUBL8+oZuuYM
	GM0etVku4DgNY2dAXyS5/aq/lVQ0lZSeaYwQoKJD6t8/pNJgXm7CIbXHj4ihCyBPeuLpnTRzwbG
	UAH0lTtzaf0GxwwLlTLkjDpgA+9/1zvY7uGsXgcczhSCqeysChYC6RNEm1CZXPRCw944srbRQlF
	Oydnumb+OTmV8dJG23BmyWNRJytcyXhMFhaz69ckLgecvMMmeibfqZ4UyAWQwn5//wcOjZV+fSu
	Q/wcuCImHakmmbWSZFuTHrWoVMG4s/euZLqXO160FxcIZfYTW1kOfrTMEXheQtYCHO6YVDcDA80
	uFhZJhk5XKbD7cgJU7LgCSM5w7CBR4ELX9fzZu57K9HSbrrKAioPsgxK6nZtjF418/RuomW/r6v
	Jk/GVG3NZJtCuhBJy9AcG1DCr+yeoVQTf3AOc1eAJ6fXeJW2I=
X-Received: by 2002:a05:6a00:84c:b0:8e4:4784:d8bd with SMTP id
 d2e1a72fcca58-8f274c6bd08mr24642209b3a.14.1798698921725; Wed, 30 Dec 2026
 22:35:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219111841.3283114-1-liuc63@xiaopeng.com>
In-Reply-To: <20261219111841.3283114-1-liuc63@xiaopeng.com>
From: Rahul Pathak <rahul@summations.net>
Date: Thu, 31 Dec 2026 12:05:10 +0530
X-Gm-Features: Aa3M54rabZn7KqwKL7ayfDQErt0J5Qc2GEZQUy3ewojfXmkC8BzxZGil-V2MNAc
Message-ID: <CABdD5xmXPuu7ppQXTJE+HWTZVCqdQ=CGQs9vUfTqT=8NBzC11A@mail.gmail.com>
Subject: Re: [PATCH] clk: rpmi: keep the number of discrete rates within the array
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Anup Patel <anup@brainfault.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Lin Qiaojie <linqj@xiaopeng.com>, Paul Walmsley <pjw@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, linux-riscv@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:48=E2=80=AFPM Liu Chao <liuc63@xiaopeng.com> wrot=
e:
>
> The discrete rate list returned by the firmware is stored in the
> rpmi_clk_rates union, whose discrete array holds
> RPMI_CLK_DISCRETE_MAX_NUM_RATES entries, and both the first reply and
> the follow up replies are copied without comparing their counts with that
> size.  A firmware that reports more rates than the array holds makes the
> driver write past the end of it.
>
> Refuse rate lists that do not fit into the array.
>
> Fixes: 5ba9f520f41a ("clk: Add clock driver for the RISC-V RPMI clock ser=
vice group")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
> ---
>  drivers/clk/clk-rpmi.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/clk/clk-rpmi.c b/drivers/clk/clk-rpmi.c
> index 921296aafa68..a1bed834d927 100644
> --- a/drivers/clk/clk-rpmi.c
> +++ b/drivers/clk/clk-rpmi.c
> @@ -243,6 +243,9 @@ static int rpmi_clk_get_supported_rates(u32 clkid, st=
ruct rpmi_clk *rpmi_clk)
>         if (rpmi_clk->type =3D=3D RPMI_CLK_DISCRETE) {
>                 rate_discrete =3D (struct rpmi_clk_rate_discrete *)resp->=
rates;
>
> +               if (le32_to_cpu(resp->returned) > RPMI_CLK_DISCRETE_MAX_N=
UM_RATES)
> +                       return -EINVAL;
> +
>                 for (rateidx =3D 0; rateidx < le32_to_cpu(resp->returned)=
; rateidx++) {
>                         rpmi_clk->rates->discrete[rateidx] =3D
>                                 rpmi_clkrate_u64(le32_to_cpu(rate_discret=
e[rateidx].hi),
> @@ -275,6 +278,10 @@ static int rpmi_clk_get_supported_rates(u32 clkid, s=
truct rpmi_clk *rpmi_clk)
>                         if (!le32_to_cpu(resp->returned))
>                                 return -EINVAL;
>
> +                       if (clk_rate_idx + le32_to_cpu(resp->returned) >
> +                               RPMI_CLK_DISCRETE_MAX_NUM_RATES)
> +                               return -EINVAL;

You can rearrange this check like this -
le32_to_cpu(resp->returned) > RPMI_CLK_DISCRETE_MAX_NUM_RATES - clk_rate_id=
x
to avoid potential wrap around on RV32.

> +
>                         for (j =3D 0; j < le32_to_cpu(resp->returned); j+=
+) {
>                                 if (rateidx >=3D clk_rate_idx + le32_to_c=
pu(resp->returned))
>                                         break;
> --
> 2.50.1
>

With above minor comment -

Reviewed-by: Rahul Pathak <rahul@summations.net>
