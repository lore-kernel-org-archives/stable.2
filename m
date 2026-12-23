Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016924;
	b=BpcOlyA3rSC/7GRuIHchA5EPLzctyNQeAcjqN6CplIoucgjSRNhOWgM9O3vFQynsA69M
	 //2eCSRXebEMJFxRF6ZV36nqSn7Nlh12KDERNqVmo2AYqSvrELLbiKHef9h/Pp6lpsbdi
	 8/+2NNeXlNQUZay0on5YhCMTndLLvdAr6bo93aw3E+GV3Po+vQUnt+JIiMRKBut8IM8bG
	 E2uju6/Dv/Fs9zwF8xNMyjgyU1Nxxp6Sa/j2aXQJIrF6xEpdRtQfiWz21/x9cuyGOlf+e
	 HymTpSEC+mqMj1GVEll0ahtTfLZqMz+28j6IYIQgJ25039PBoTwE1QdNgogTT+0LcuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=o0TvOVFwxFCpsY52Qd2di3+/4rgbdoq7z22ufcWGv38=;
	b=vrofXnLDnnMQxJGmfB2q+SzS66ip99RrekSK34f3ErRsi3JUt2K4FvmqXTbgpMPSIcN6
	 UEyHH7BLgoy+GdEbVTO9OytSXjo51urXGkG/inOMlj0Dd+xsC6CieKV36DXAJgzKWvUdY
	 Z211qP13Kt7wxV1wCrNcS0q3pre+akK2l07qzv5+3sU5wiE7Ko0R6qjiBk7afE7T86AVE
	 0Rj/ewA2aA9F+oRqqD0pgz/4lSjaOCSn+ytdswt27WlW1PEsmXHoBcpwENIAV2Ftxc/YB
	 7AIaZJVTbHP/m9WG4gpgdb2INDgrTNhUpPlCs5kmKThTRURgizqryYoL0o0KNMrm5PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5T1JzdJ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02361606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 09:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02361606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5T1JzdJ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso560469f8f.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 01:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016922; x=1798621722; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o0TvOVFwxFCpsY52Qd2di3+/4rgbdoq7z22ufcWGv38=;
        b=o5T1JzdJ0LafYSNEmCk6O47DliPJ7NDyseADMIP7ilc3rtJFRRvtkJHR+tYa5BAVNR
         gzHi3aMOHZX3PbHiHzFBlCbDpFI3VBMCxPjHfGyzWVriAhShjfFucCdWF8GSe7LO2q/4
         Lo75rJqdVr4NDjCE7fj/o/mlGJBbx+XAYT/YBHDsmK/XxtejWOIM7i9f8VMtXBw1w6En
         DxEfT2/7HP61LwzRp1AsBoSSK59KsuNaEQXihld4PumyLf4aC+9ppRJN5GUUn/2vmSdr
         BDAEAx85c2kLKxio43tUcywRvxr6gyBLNbxWHudqT3agiLCg5ZPkYdD4sF9GTPWDLnHI
         6tQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016922; x=1798621722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o0TvOVFwxFCpsY52Qd2di3+/4rgbdoq7z22ufcWGv38=;
        b=fIUDcjYDRld5WP7O+0IXFdlkaLNCVfUIxmgZYvblFLwNhtvPqiQhZ1s6Pa534LD81A
         9OGq6KxNryTsgnTi/4yHkzFCM8RaJCk0Fl3a5OLM//OYAKsGUZ7FgwL9E/SnoW8wAxeB
         Ri8lgB+XzszZVu6/HGJ1/kanzHVXoykr7W3KYR2AppN0BGt1NRzctp+BY+vc6vd7VuN1
         v2VdOP34YA4ek8FLIasIt4RzQgkQ0agD+6V9bbB+4htgwJmtnWXHiiof+IrNY6+AexvM
         l5peRzR6DZjWgno+O4JGJ75Z97L/J45FcM9wO190AR+VpbcIZuciIv97q6ftA2e+Tzbj
         S1pA==
X-Forwarded-Encrypted: i=1; AL+hErGUazXpQA6W6R5fuGtLIHky7qXjrb0Wkicz/zg35wIVHqhmUv/SDN2VeKgqJyq3b0FnXTiAhtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgyVhvZU6HUPKXWOrlg5gIXTd72bdsD9Qz0dXLDGx0ou1vMHDb
	R2PzrB3Wk1Kb3kskuWHnDaJUQCBbYV9XWD1LLRWJCxiaU5BpbCPyCfhu
X-Gm-Gg: AZFdTZf2SqSVDyZOjNzkS4/hE3E3S8pR1VFAW24L7wv/NfuZ6aiBvYsNX3XWE7Oo46p
	XDCUbrLP5ygfHFa1VK8SmyVmzkrfIoxSRmSeOIDeqvecJbM+maBDuWLH37YXKw6eaiJWo745bLz
	i7WGzE3N6sWfPHJBx0WL0Rgy/Tqb3Ee2Yp/bstnZinhs18NYDC+JzEDWcDPofd5xt233yKjIePS
	VPImUjOmbTQkvKDe651MtVLRTp2NSRic4pULof0Q8LpIoXBST+5A2tutQMyacJ/Au8OOJm2RyJK
	jW/E+MdmuKiiq6n0pRf8hUnbIHSkbDSlVhFO91aZCq5aYfZNx2WnPCCo53rXit2nFHEQgdCpEDC
	S6Z//x5C8hPo9vov0A8v3fA77CwFaCrT8AaxKZAfujUqYRZ8gaSAs3SuZX2ZM5HYIHgjkOia6q1
	Ctd+MBkV7M4rPTLIFExwcdbzzBoIZKdrOhIJCWMc/udkQX4ozISil5j6sZWgzEHiNWoMJwhjmFU
	2cGw/p9P6AEpv3zXS4UFRSqZiCS+1ovcgUXX4txNs/mZLEbE/N7AhzOFGJNLyYEuPR13f68Y5/C
	La3m8/Qlpw0CF8we8HxSUoWewQPx+Hww897bWJOoFnostLY=
X-Received: by 2002:a5d:59c3:0:b0:4f1:4989:6efe with SMTP id ffacd0b85a97d-4f1498972efmr725561f8f.16.1798016922334;
        Wed, 23 Dec 2026 01:08:42 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm29783405f8f.17.2026.12.23.01.08.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:08:41 -0800 (PST)
Date: Wed, 23 Dec 2026 10:08:40 +0100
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
Subject: Re: [PATCH 5/5] power: supply: max1720x: use FullCapRep register for
 CHARGE_FULL
Message-ID: <20261223090840.GD101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
 <20261208-max1720x-fixes-v1-5-8fd6760bc8dd@ixit.cz>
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
In-Reply-To: <20261208-max1720x-fixes-v1-5-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:50PM +0100 schrieb David Heidelberg via B4 Relay:
> From: David Heidelberg <david@ixit.cz>
> 
> The driver reports remaining capacity from RepCap (0x05) and state of
> charge from RepSOC (0x06), but currently reads CHARGE_FULL from
> FullCap (0x10).
> 
> Per the MAX17201/MAX17205 datasheet, FullCap (0x10) holds the
> instantaneous empty-compensated full capacity, whereas FullCapRep
> (0x35) is the reported full capacity paired with RepCap and RepSOC
> (RepSOC = RepCap / FullCapRep * 100%). Reading FullCap (0x10) allows
> CHARGE_AVG (RepCap) to exceed CHARGE_FULL under varying load or
> temperature.
> 
> Read FullCapRep (0x35) for POWER_SUPPLY_PROP_CHARGE_FULL so reported
> remaining capacity, full capacity, and SOC remain consistent.
> 
> Fixes: dc90aa3a72e6 ("power: supply: max1720x: add charge full property")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/power/supply/max1720x_battery.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/power/supply/max1720x_battery.c b/drivers/power/supply/max1720x_battery.c
> index 0e4bb44de1039..a76c6642f5291 100644
> --- a/drivers/power/supply/max1720x_battery.c
> +++ b/drivers/power/supply/max1720x_battery.c
> @@ -48,16 +48,17 @@
>  #define MAX172XX_DESIGN_CAP		0x18	/* Design capacity */
>  #define MAX172XX_AVG_VCELL		0x19
>  #define MAX172XX_TTF			0x20	/* Time to full */
>  #define MAX172XX_DEV_NAME		0x21	/* Device name */
>  #define MAX172XX_DEV_NAME_TYPE_MASK	GENMASK(3, 0)
>  #define MAX172XX_DEV_NAME_TYPE_MAX17201	BIT(0)
>  #define MAX172XX_DEV_NAME_TYPE_MAX17205	(BIT(0) | BIT(2))
>  #define MAX172XX_QR_TABLE10		0x22
> +#define MAX172XX_FULL_CAP_REP		0x35	/* Reported full capacity */
>  #define MAX172XX_BATT			0xDA	/* Battery voltage */
>  #define MAX172XX_ATAVCAP		0xDF
>  
>  static const char *const max1720x_manufacturer = "Maxim Integrated";
>  static const char *const max17201_model = "MAX17201";
>  static const char *const max17205_model = "MAX17205";
>  
>  struct max1720x_device_info {
> @@ -427,17 +428,19 @@ static int max1720x_battery_get_property(struct power_supply *psy,
>  		break;
>  	case POWER_SUPPLY_PROP_CURRENT_AVG:
>  		ret = regmap_read(info->regmap, MAX172XX_AVG_CURRENT, &reg_val);
>  		if (ret < 0)
>  			return ret;
>  		val->intval = max172xx_current_to_ps(reg_val, info);
>  		break;
>  	case POWER_SUPPLY_PROP_CHARGE_FULL:
> -		ret = regmap_read(info->regmap, MAX172XX_FULL_CAP, &reg_val);
> +		ret = regmap_read(info->regmap, MAX172XX_FULL_CAP_REP, &reg_val);
> +		if (ret < 0)
> +			return ret;
>  		val->intval = max172xx_capacity_to_ps(reg_val, info);
>  		break;
>  	case POWER_SUPPLY_PROP_MODEL_NAME:
>  		ret = regmap_read(info->regmap, MAX172XX_DEV_NAME, &reg_val);
>  		if (ret)
>  			return ret;
>  		reg_val = FIELD_GET(MAX172XX_DEV_NAME_TYPE_MASK, reg_val);
>  		if (reg_val == MAX172XX_DEV_NAME_TYPE_MAX17201)
> 
> -- 
> 2.55.0
> 
>

Reviewed-by: Dimitri Fedrau <dimitri.fedrau@liebherr.com>

Best regards,
Dimitri Fedrau
