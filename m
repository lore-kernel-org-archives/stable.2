Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016974;
	b=OG4fuYCFDAv2+Cj3ZSSGa5Wt9Dy0dNpZe7pikvj7XqPLOUC9edW48WPwztbmVWOoRc3l
	 38HUtAKRM10JejMoZe5Xzx7fUtbno4WZgJ629csdsyZnjVL2ZFHLxjKSO4gWUMhX4Uvnx
	 ufYgLT9+8Z5rOUu3J7I7OGk7rrKr0W52mcf+h1/l1nU0xrrgpXo66Uiy9NH3MUr+gHnCN
	 7KgRGfJCnr8u3J3QzdREmYdwrzIiklpfCxWZSTNLnH6aBHTcKvxWO7XCaFHmt0it9hHcx
	 IQIftvqPMbZKkowESjLlhkoi3dohwNx4Zcaj+y52adPAvKbXuTKGeJ6kW/5Q1IbTw7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=dFSXB8OTUPYlYK+LA1uwA4XPJB4xHzm2JUNV8eeI1sg=;
	b=PUoMLbWLPwxZgwVEgwVZckGTI0rk4GuyZnVIQZcX2tCxyJM+WOHzkCDMRz5Or4D8s0ih
	 jRHH8iM2ThKkYGfJOlaJ5ZpBfsK81Drqlhq0Vk0Ie2rMWFJ/ljVPv0pt3SvwxwvgdZ78s
	 Z5Xe+7tMcpL9PcB1ShAGS/kazlrbidTDtUmspxFYxyZ6m4CiYGTN+yMW60RDUVj0gI9hi
	 K2igpEZNZ4I7sQgxT7JPxCeuz3/Gy/1Mu2moQSWIS+sGcJz+JmD0XzGKd1k9ucnWG2Uzv
	 z0zor5rQDEoytduLfrRWIHMYVKBtbJ72LWOErxwavQrR8FgXdMceQd+FnfdAhmdC20A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXvQ1wRq;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829BC606A336
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 09:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829BC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXvQ1wRq
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1150357f8f.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 01:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016972; x=1798621772; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dFSXB8OTUPYlYK+LA1uwA4XPJB4xHzm2JUNV8eeI1sg=;
        b=kXvQ1wRqjpiSKVCXxIzvn8kubBp9+1n5OHBNbNFUVE8985PS5GAF5lQFASFHwxFbb7
         TS/9sgZ9ZG9QqSnQUlwOaNWRd7Vaxo8ht2502X4PwXzAXpudhrIsfZ1WF/6f7AYybZ/3
         5W1NUEeA5jObnmDwEHDFGnkeX33Q3LAXlXVp4S7Flkc9rLAQmvEiod0zPe7n7GamInjd
         ibkzRmIgh9/EuORo8Pdvmy+ID0jUyCtu7D3ntM8U/DuMFOq1i0BFsWU1+90kWlylHpDZ
         X4wCajJI3+vGqsKAwkV9ei1rEbAtR0Y/PvuWDvbOhcSVgNWRqdkLiznuGVC7WbxK913X
         V4Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016972; x=1798621772;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dFSXB8OTUPYlYK+LA1uwA4XPJB4xHzm2JUNV8eeI1sg=;
        b=wnJPROoK1/iM4krVz2OamJVKUbD+PTeYnmQD5Ene73AIQui/G8JU3XwgFeapwY8IoF
         C8CyH8wdH6wAVg29OPc0kGEGoaWeDgd/0j33eYkCFFGboJbKuMZhTFbwEGZi0CmagPuK
         s51KyocJzASgiFcjv2adLt3OkvTAuuckEa5oyLhuhiaZtes6auXYhiSZ3+C+TbVHP1V+
         /twfB0I+/UPr4qH4E/WRBwnPo6Kz4YKBK11ara1uH2TOCC2dT1YS9I32pJ+5PQuJ3nLP
         MBEnqjH1xTeFE6dNir5JpQB/BfkIp78KUW02Xo9nbpx5AfRLGsrE/y9B0qL8NdHQ8tDZ
         xIvg==
X-Forwarded-Encrypted: i=1; AL+hErEeRUhlbo4m2bfL/MO8ThH3rcqJY83NXjQX+aDGQAi4ANgJaJsaxVFuGHIT/W0nr28XDoHf2GI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUHTGxTA++0Gdm6uzMjm+EK0wEsMTU8zSPcTaHzBWF52sI2bYq
	YyWJXxwYGdrsH4SNaVWa2PMkRSJdpWNON3V90forl3TMuk1MEQdMmxfJ
X-Gm-Gg: AZFdTZfQ1/anqhFFCUtlMAL/oQLBcGIyAjt233s5XQvAef0dQDGRXMDQiA6FO6Np/px
	5fPQByL8sBibBXuL4RKciWayhfGW9Ke3SsW2cPMzwQVslHvA4ed4kvLOo61AbTMkqpNFdpPJksa
	+TGTSnP/aMyD38G2q4seQG1KOewlXCNCCVXQ2U+JmfG+e3RYJ8byFgIAY3bK87aLSBRKxgXBI9X
	bwIkbeqll/Ed0isOAvcif7KOpLbhdiLLMSTq4xTk0Nm049SGE5BhBDa+PoeNtA1Hz+X9ThiUgA5
	0skZIGcRYOSJOY3cw6CXYzzt2B42v1Wk5yhpqbv106vdHpQiLY5aENJlcqwqCE+6bF8d0BQ0KD2
	Iu+5Xrgj8EvhTRUB+gl2kFgIkMbuZ15PhDaeRmB/asrDQE7s0y982HW7sZQTDZdxteJX6X41REE
	h2FNQyfIclBnFltdZkDOANXQSRxr35G97/wDh2NJHA8stVSLNy9lQoIHWDX8Haa1TYvnfQ1l6yZ
	UR5WE4B+mhOiWSp6oAv0S5XTP21tN+ds9hKpFJvgwfAhjupesOArsMopQY89trZTwvlP8g6nvMD
	Tzt9WERb7apV+VE+wi2AIiV/XpVfs2giHe/Bs3tTop8je10=
X-Received: by 2002:a5d:5345:0:b0:4ef:8e1d:4cda with SMTP id ffacd0b85a97d-4f00e1e65efmr6175753f8f.51.1798016971805;
        Wed, 23 Dec 2026 01:09:31 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm30146924f8f.40.2026.12.23.01.09.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:09:31 -0800 (PST)
Date: Wed, 23 Dec 2026 10:09:29 +0100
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
Subject: Re: [PATCH 1/5] power: supply: core: report simple-battery
 temperatures in 0.1 deg C
Message-ID: <20261223090929.GE101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
 <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:46PM +0100 schrieb David Heidelberg via B4 Relay:
> From: David Heidelberg <david@ixit.cz>
> 
> struct power_supply_battery_info stores the temperature limits parsed
> from simple-battery ("alert-celsius", "ambient-celsius" and
> "operating-range-celsius") in degrees Celsius.
> The power supply class ABI, however, defines all POWER_SUPPLY_PROP_TEMP*
> properties in tenths of a degree Celsius.
> 
> The core serves these properties directly from the battery info when a
> driver does not implement them itself (e.g. max1720x for TEMP_MAX or
> TEMP_ALERT_MAX). The values are passed through unconverted, so with:
> 
>   operating-range-celsius = <0 55>;
> 
> userspace reads temp_max = 55, i.e. 5.5 °C, instead of 550.
> 
> Convert from 1 °C to 0.1 °C in power_supply_battery_info_get_prop() for
> all six temperature properties. struct power_supply_battery_info keeps
> using degrees Celsius, so drivers consuming the fields directly are
> unaffected.
> 
> Fixes: 27a2195efa8d ("power: supply: core: auto-exposure of simple-battery data")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/power/supply/power_supply_core.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
> index 4e8657f06bd03..5f454ec6fbba3 100644
> --- a/drivers/power/supply/power_supply_core.c
> +++ b/drivers/power/supply/power_supply_core.c
> @@ -1103,32 +1103,32 @@ int power_supply_battery_info_get_prop(struct power_supply_battery_info *info,
>  		return 0;
>  	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_CURRENT_MAX:
>  		val->intval = info->constant_charge_current_max_ua;
>  		return 0;
>  	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX:
>  		val->intval = info->constant_charge_voltage_max_uv;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_AMBIENT_ALERT_MIN:
> -		val->intval = info->temp_ambient_alert_min;
> +		val->intval = info->temp_ambient_alert_min * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_AMBIENT_ALERT_MAX:
> -		val->intval = info->temp_ambient_alert_max;
> +		val->intval = info->temp_ambient_alert_max * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_ALERT_MIN:
> -		val->intval = info->temp_alert_min;
> +		val->intval = info->temp_alert_min * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_ALERT_MAX:
> -		val->intval = info->temp_alert_max;
> +		val->intval = info->temp_alert_max * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_MIN:
> -		val->intval = info->temp_min;
> +		val->intval = info->temp_min * 10;
>  		return 0;
>  	case POWER_SUPPLY_PROP_TEMP_MAX:
> -		val->intval = info->temp_max;
> +		val->intval = info->temp_max * 10;
>  		return 0;
>  	default:
>  		return -EINVAL;
>  	}
>  }
>  EXPORT_SYMBOL_GPL(power_supply_battery_info_get_prop);
>  
>  /**
> 
> -- 
> 2.55.0
> 
>

Reviewed-by: Dimitri Fedrau <dimitri.fedrau@liebherr.com>
