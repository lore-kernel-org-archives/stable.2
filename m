Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016857;
	b=mrsr7vAfnoKUGKWvwB7ADuLbd6OtH6x3HFqlAkkS3tCU4uPiaSDdAOIjVoriSmk2oNr8
	 X4JGnere+Y9A+F43NBOJjk7H544LdhbEcmWqxi+uZnT05rm2oBfLs1HtvhO+Gl6yEbyGI
	 wWbNpd+BVJPMD7BQJuqITrTIjYMtWDPp0go7ENvLSgie1+DCf005poO9wMdJRgZSd5yVB
	 s9Cfb0m8L2Bh7e5C9b00VZOM6knfYVmb8gsjkh/Zh/Pg0eXaNX5AK/ztZ9Rk+f3BhAc03
	 AH+h2PoGPj5a0sG5OMCZunrwQYgcqNg8Q16NTcx/N6jSxrDBFELBVps4pDXRk4HD/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=23qn51zhUKQmw41HIALN7E045cahlJVxaTSH72lFZvE=;
	b=gKaTeW/imnvPWeqxTGu9Yecfq9+GAkHisG+av9xFedr8LftXtkimXpz4Za7GGeyjifnL
	 c7lT9bn83G6voUAxbd0tweRoFAT0gsJiQNg2ZHDr/xrK9E3DhGVU1LmPZ6+X595aOPyXJ
	 owKfluaiJu0rZzzBVSsNyoXbjaTpl9xs1Oo502HrG1Cljx28FGcxF/6yA6ASvMU6i2FoC
	 d0QxMHkItBaGlSNC0tYLnalF6N5BxdORiHY1591cwpaV25dtkSQ0rjMC/alD/+xYz03f0
	 3OIlkbzWpu0Tl06828clt20uijT3WXqeIwgyUFWQoEkubPfvzxOwPkPU7iyK6DtOrtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gN57hWKF;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D38C606A339
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 09:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D38C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gN57hWKF
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso976571f8f.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 01:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016856; x=1798621656; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=23qn51zhUKQmw41HIALN7E045cahlJVxaTSH72lFZvE=;
        b=gN57hWKF3E70RzLdqfAYMAPqIvBDsAl3vmYAq88+oGJi8djZaig2Lr0SMjuIcg1G9N
         EvYxn6UUP9f/mQ5DCqYnsqZb68wdYjEl/QVbfvR3xOWDCm94ZDBwtjess33miVxkLZth
         HJ+8IwE8FIxGez75lWfpUi38/N1DkW0qTdV6CQq0D7sSMMzugo2qRhWEnXhIHQqcyQ/O
         bbINLSHVkQ/hErfVJEmjXCDqiJ7L+UVD4YHqhKvqNQ1aKDYZ6SLeZJm0VvXXXJ6AMPfN
         KSHpe/ccJ+janxC8cUClQoZh0pKo9bDieWXKn6ezAjEpEYNaxOha/IPVW4KhRgC/OmTe
         IWSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016856; x=1798621656;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=23qn51zhUKQmw41HIALN7E045cahlJVxaTSH72lFZvE=;
        b=kzglBLI77iqnX0IpEL81n/diFEOothbU4uam9rkzSM9wMvRvj6pYaIdumowVgs/wrT
         HOXtyiUNqhbZkB6dukICnmWG1Vx/nIWK0GPeKqqX191d+P1yHR3tJhZuJDVpmjdIZxzm
         sDYDe+jihD5RcpgkGO9F+EAD4yzGjv/0N4H1Ca26G8khdgMT02ThbJjUmq44UEKnW34S
         iwlS6ruc4Cezcb/heq7Yj5JTZYtghLl0dcWL9NmeXl6LgttJf4O/iRGeEY3jlszjiVO+
         RnwRSfPL2MefBade0Ulc4jwkxs1ekhGg6w7oOC5iuJQktKjhT1OlbJndHbWLmpkdmLBH
         r7sQ==
X-Forwarded-Encrypted: i=1; AL+hErHaqqEPfm2PtbvCBbsWvlORwTEr9mz+yYU/72ERSOHcU6PXMCr/9EKbS1FpeZRgEu5bKNxnJlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpicjbZXPjGXq4kChLO1yeCMyyRINndkC2fmO43aXUOG3fuSiC
	TIz9arnq89dgSDVUGz8YTsw49sF8G67l1lTUD8UtYPRyuBFbyX8hDQ3x
X-Gm-Gg: AZFdTZdnj55NbN7IBbK0wtx9xGBge/bi1TGcg2CkiQLt1zcsvigHEBjNTb3CZwom1Dv
	87Ya/hbpx1xFguBJy3OGgvSykASTW/MSVcbQKvGTgzTbNtig/sKHh30TtBmk+yyEOBGgBc771f3
	bvxve5y8Afy/20qIFCuwrmDadH28Y85JDrMVHN7Da5Cof1JpGzNDYXhwTvTTTvNjEYJo5MgEU2H
	37jrZc4KAUR1SIIi0nJ3wbRyvrouPAWWE7JdUO+qUZTaxkSAkCTI6tQzwM2i9AvWHD7W4Sp6d1x
	6Eq3spYko3E+EyzslKks2i0+rpxJDAX8wxPpKbfBbKEqduzfMEzBEqpykYzMkeUrvO7PnNTVXNB
	abBtbx66OH4uujEfpHN2J6Stt7dO8WIM7MUr3ijuh62xA1/LdQ69Vkh7+k6SuICOeoF/pHszvv5
	2x8QOyjCYTwgIAEdX9Wm7zMOWdbYCW/6kwWqiQdtEtOGSWp3WaYQfzI/dn3Gqh9/61zp09C0Ab6
	l/iOycT2S9jkI1Rihx6AdWTBlhhLNRWg4Nr/d1lOjRFrVn/cd7qwrLNiXoRw3JkmN8OF4NVWlck
	Awp3ohmzVDrZHkZ59EXxujS6RLuM0qCnaFLUaxcsLSOMFM8=
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdcf8e8992mr91644365e9.35.1798016855773;
        Wed, 23 Dec 2026 01:07:35 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm324085935e9.15.2026.12.23.01.07.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:07:35 -0800 (PST)
Date: Wed, 23 Dec 2026 10:07:33 +0100
From: Dimitri Fedrau <dima.fedrau@gmail.com>
To: david@ixit.cz
Cc: Sebastian Reichel <sre@kernel.org>,
	Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
	Thomas Antoine <t.antoine@uclouvain.be>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-pm@vger.kernel.org, stable@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 3/5] power: supply: max1720x: return -ENODATA when TTE or
 TTF is unavailable
Message-ID: <20261223090733.GB101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
 <20261208-max1720x-fixes-v1-3-8fd6760bc8dd@ixit.cz>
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
In-Reply-To: <20261208-max1720x-fixes-v1-3-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:48PM +0100 schrieb David Heidelberg via B4 Relay:
> From: David Heidelberg <david@ixit.cz>
> 
> The MAX1720x TTE (0x11) and TTF (0x20) registers report 0xFFFF when the
> estimate is not applicable (e.g., TTF while discharging or TTE while
> charging). Currently the driver converts 0xFFFF to 368634 seconds
> (~102.4 hours).
> 
> Return -ENODATA when either register reads U16_MAX, matching other
> ModelGauge m5 drivers such as max17042_battery.
> 
> Fixes: 479b6d04964b ("power: supply: add support for MAX1720x standalone fuel gauge")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/power/supply/max1720x_battery.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/power/supply/max1720x_battery.c b/drivers/power/supply/max1720x_battery.c
> index 7ce6aac5e4d55..8109c73c0433a 100644
> --- a/drivers/power/supply/max1720x_battery.c
> +++ b/drivers/power/supply/max1720x_battery.c
> @@ -4,16 +4,17 @@
>   *
>   * based on max1721x_battery.c
>   *
>   * Copyright (C) 2024 Liebherr-Electronics and Drives GmbH
>   */
>  
>  #include <linux/bitfield.h>
>  #include <linux/i2c.h>
> +#include <linux/limits.h>
>  #include <linux/module.h>
>  #include <linux/nvmem-provider.h>
>  #include <linux/power_supply.h>
>  #include <linux/regmap.h>
>  
>  #include <linux/unaligned.h>
>  
>  /* SBS compliant registers */
> @@ -397,20 +398,28 @@ static int max1720x_battery_get_property(struct power_supply *psy,
>  		val->intval = max172xx_capacity_to_ps(reg_val, info);
>  		break;
>  	case POWER_SUPPLY_PROP_CHARGE_AVG:
>  		ret = regmap_read(info->regmap, MAX172XX_REPCAP, &reg_val);
>  		val->intval = max172xx_capacity_to_ps(reg_val, info);
>  		break;
>  	case POWER_SUPPLY_PROP_TIME_TO_EMPTY_AVG:
>  		ret = regmap_read(info->regmap, MAX172XX_TTE, &reg_val);
> +		if (ret < 0)
> +			return ret;
> +		if (reg_val == U16_MAX)
> +			return -ENODATA;
>  		val->intval = max172xx_time_to_ps(reg_val);
>  		break;
>  	case POWER_SUPPLY_PROP_TIME_TO_FULL_AVG:
>  		ret = regmap_read(info->regmap, MAX172XX_TTF, &reg_val);
> +		if (ret < 0)
> +			return ret;
> +		if (reg_val == U16_MAX)
> +			return -ENODATA;
>  		val->intval = max172xx_time_to_ps(reg_val);
>  		break;
>  	case POWER_SUPPLY_PROP_TEMP:
>  		ret = regmap_read(info->regmap, MAX172XX_TEMP, &reg_val);
>  		val->intval = max172xx_temperature_to_ps(reg_val);
>  		break;
>  	case POWER_SUPPLY_PROP_CURRENT_NOW:
>  		ret = regmap_read(info->regmap, MAX172XX_CURRENT, &reg_val);
> 
> -- 
> 2.55.0
> 
>

Tested-by: Dimitri Fedrau <dimitri.fedrau@liebherr.com>

Best regards,
Dimitri Fedrau
