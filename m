Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016808;
	b=s/cGf1TY58mPFKm0jQ+VzU78Ufy1lOzZJbvcFkjbmcQjMDGdXHt28SYzrHMBp9whwHiQ
	 YQb2Nkchbl/YgEaNsN5q3lkwI+RZUxxFyP13OMUCEw5cQVH39RPme9sS4ZakU5U5s823q
	 lnHWq7G7tWa58Ki/pHpmuRx8cxz/Wh46Kv3xtbqmqbWBI4OZMCuPajvbbtqcS//kRzhpW
	 O8bEK3XdNGtUfAO/p6Hi4xNMvmnGNZv+TW1jy/9S5z3Ykrh3MlXxagWgNJYq5Wco8zNnY
	 x/2HSWjbBp7hCjvyTaCsyYzTLgk5TGVStO4lw9QmfZCdnBbF7IfIcBXxvhp++x1chxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5GnMgYDU3OJqst3VjMiAQrLxv9udL7AEm0H6cVoTkQE=;
	b=ilbfgg2ykSC1dxPRhQCedDVU92XrlpF5d+U+nwU1TR0biTeJ3Q12yBXGOMuaweIk1NE3
	 oK1841k6XZKPXWxn8a4xDV/bkqGv5WxvUxgqDnGaYJjlpLsTAAywuVYp4cTkYkfxxwFw+
	 yaMsxoGcLqrrKPM2CaOohMJU35rsiwBF9Ei/b9YS2Nq0p+OrQE5zo+UxTA0dVISnLIpK0
	 mmPKfW2mNzJjJ0WfXWVNW1s9UEzEvlJTPGI8ZElxJfEjrhA6JMawB2Km85pW2LQ+oQAME
	 Ww/v6fOYTZLRMbXuaS8KlcYQUp9VXPBcbOF/sakECJRgH9c1taA14b7o7YBixafb8iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdDr78+7;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA539606A337
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 09:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA539606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FdDr78+7
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so13087035e9.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 01:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016806; x=1798621606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5GnMgYDU3OJqst3VjMiAQrLxv9udL7AEm0H6cVoTkQE=;
        b=FdDr78+71e4n+PMGbmGk8L0r9lKTQkvFzGVtvNXhPkJLtHmSkRggALRd+MsS9ifIA4
         2tjxhOHbMsmkRPyMGIoNyB95m20/hyXPLP8YhN6vP/AntZb5sl8N3w4Y7oTAC0j04lEP
         +tAc0S3kjNoAmos80hJz3Mu48jnpo3Vor1tEPc4nALMAJn4V3gCt6pqFJmwJBXdeK5oL
         KXOqnUfP9DtYL5SeQVKQO9aywjHeGYnvIA2Chk72o3FYng7G2J3QL4O2YmP5Thnsww7w
         dnnub53nunuA6Wen2hzfnvqSheL/MdU5WLkRUtyiljlzmo/Z4S4GzXR95UE43dzO4tNN
         fH6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016806; x=1798621606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5GnMgYDU3OJqst3VjMiAQrLxv9udL7AEm0H6cVoTkQE=;
        b=rrgmzdIWM3X5ZWS82CgQS0S+p9eHYqgztMfmVnGiY9U1SAX3vcOxMAf8jTiOnNqhAm
         zTy3g6ToKq43vd/LKc6rO53Jpx9Tn+xQkJRtXzhlkYcZ+23Fax1Jc81HO0iJ3+sBx/nD
         M/7kEZ8oGJat02h//eNC/Ms7TP9TmF8/jzejaea3XDfzfC4Zzv8qQiPz2FhlLXDnmUaT
         xMjOIcOT61FXHNVbpwavwhyCz1v655T0duyU/tb6IePk26w+P2Becok8meqywmuskLlw
         Vxxm64WlOHHgO3dhCWdVAWRGQFL9HZsG9ewL23G58+HdFOslTxbKQw9nBkVz7lLbEPI3
         IzpA==
X-Forwarded-Encrypted: i=1; AL+hErFXalOply4GI5tLM5ojM7iiZnPTE29B/XX+tumRYiS9ZYFz6/+Zt1cXmu4hsZ23pcjdrr+5/Ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxCqXUqeeszEkRxYo5q14Isn0veh0KEL5uw4L1qimroqotbQMD
	rwbmovSfKqRUQvFmfFhPU+CsIfh2aFeijF8x37rL5RX7TRkzKZBZRKqF
X-Gm-Gg: AZFdTZcUUo6UTM6+0rDKnXbUCPSosvolRUAt5AeaNi2Tery+s21XFuOHOF+yZdqS1bJ
	F2Oez5QmQjOgETndbGI4HnPnonQvWye7s5yqP3nFco09LVMvI74j46WTkE4TdSOo8O/VRQW+/Q6
	HZTnZj5cGpkXyHoCUaOBg3F+/M5oOE0ER0RAVDooWAon4guHry3w7Fs7jqPjen1Im+gmexvaTsj
	Nl8y2Brt5BXaQosgSJ9DDlBJgtudIqA+ag9uhArvyYPYBa0GYoMANcDvJXXtVmW3JFgXdNrIMVZ
	HqGdtQmj2H2bqjKdr7/1EnC6nydIv14KoUN52s5ile7/nen3G1iGwBnZ/ex7NxyhtCAq4bI2Ojf
	hFalPzbJroY1QCL2kkDNaNggOIaHaqKY5bQP8zcO3CjqoTpWVvLjvp3C8I4woPCxUYoLFaX/7kU
	SQ8LpGVJbwiaxYxITmfkRMSd8NJwnrLvsWiAq1PZE/QkmZP3LQ1pBChuuoFQekLwzwd3Dv/3rJw
	PtbOy3zKo9QoJPWvCsbctfR/uNC8SG1te8XqPU8lcaR2tD+tr0Ap7W/GLk2pf1SHdTWoDjWJ+tB
	jvL4tHgaq1xzG1O3VAryQo1aaWKw1g3f25qH3t3pMvX2MHBZmB8WJvRxM95oHmh7CALuwg==
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdcf85bd45mr74547945e9.1.1798016806017;
        Wed, 23 Dec 2026 01:06:46 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm345836635e9.14.2026.12.23.01.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:06:45 -0800 (PST)
Date: Wed, 23 Dec 2026 10:06:43 +0100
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
Subject: Re: [PATCH 2/5] power: supply: max1720x: fix clearing health alert
 flags
Message-ID: <20261223090643.GA101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
 <20261208-max1720x-fixes-v1-2-8fd6760bc8dd@ixit.cz>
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
In-Reply-To: <20261208-max1720x-fixes-v1-2-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:47PM +0100 schrieb David Heidelberg via B4 Relay:
> From: David Heidelberg <david@ixit.cz>
> 
> Alert flags in the MAX1720x Status register (0x00) are cleared by
> writing 0. max172xx_battery_health() mistakenly called regmap_set_bits(),
> which writes 1s to VMN, VMX, TMN and TMX whenever any non-IMX status bit
> (such as POR or dSOCi) is set, permanently latching VMN and causing
> POWER_SUPPLY_PROP_HEALTH to report Dead.
> 
> Use regmap_clear_bits() instead, and only write to the status register
> when at least one of those non-self-clearing health alert bits is
> actually set.
> 
> Fixes: 4ad5c726706f ("power: supply: max1720x: add health property")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  drivers/power/supply/max1720x_battery.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/power/supply/max1720x_battery.c b/drivers/power/supply/max1720x_battery.c
> index 4686b871be680..7ce6aac5e4d55 100644
> --- a/drivers/power/supply/max1720x_battery.c
> +++ b/drivers/power/supply/max1720x_battery.c
> @@ -319,17 +319,17 @@ static int max172xx_current_to_voltage(unsigned int reg)
>  	int val = (int16_t)reg;
>  
>  	return val * 156252;
>  }
>  
>  static int max172xx_battery_health(struct max1720x_device_info *info,
>  				   unsigned int *health)
>  {
> -	unsigned int status;
> +	unsigned int status, clear_mask;
>  	int ret;
>  
>  	ret = regmap_read(info->regmap, MAX172XX_STATUS, &status);
>  	if (ret < 0)
>  		return ret;
>  
>  	if (status & MAX172XX_STATUS_VMN)
>  		*health = POWER_SUPPLY_HEALTH_DEAD;
> @@ -340,22 +340,21 @@ static int max172xx_battery_health(struct max1720x_device_info *info,
>  	else if (status & MAX172XX_STATUS_TMX)
>  		*health = POWER_SUPPLY_HEALTH_OVERHEAT;
>  	else if (status & MAX172XX_STATUS_IMX)
>  		*health = POWER_SUPPLY_HEALTH_OVERCURRENT;
>  	else
>  		*health = POWER_SUPPLY_HEALTH_GOOD;
>  
>  	/* Clear events which are not self-clearing to detect next events */
> -	if (status > 0 && status != MAX172XX_STATUS_IMX) {
> -		ret = regmap_set_bits(info->regmap, MAX172XX_STATUS,
> -				      MAX172XX_STATUS_VMN |
> -				      MAX172XX_STATUS_VMX |
> -				      MAX172XX_STATUS_TMN |
> -				      MAX172XX_STATUS_TMX);
> +	clear_mask = status & (MAX172XX_STATUS_VMN | MAX172XX_STATUS_VMX |
> +			       MAX172XX_STATUS_TMN | MAX172XX_STATUS_TMX);
> +	if (clear_mask) {
> +		ret = regmap_clear_bits(info->regmap, MAX172XX_STATUS,
> +					clear_mask);
>  		if (ret < 0)
>  			return ret;
>  	}
>  
>  	return 0;
>  }
>  
>  static int max1720x_battery_get_property(struct power_supply *psy,
> 
> -- 
> 2.55.0
> 
>

Tested-by: Dimitri Fedrau <dimitri.fedrau@liebherr.com>

Best regards,
Dimitri Fedrau
