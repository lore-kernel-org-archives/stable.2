Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612871;
	b=qNI6b/Q65B6G1UMwFmaIoAC/EejBxyYlsGxnL0iUf21FxRxurrEzjfwah0y8piYqgjwk
	 /eXBQT9a5EpdKz9VLBtan8HEr1C5rT16ueFQaeBCcupaCZLvOUcKE12ql+5QP90dsjqbT
	 T9gXXYSxXLyD9XT6ys5KYUW1ISJzAu+2ehLk7jZJTlP2KMLUDBxNugPbkKYvGTatzrD7s
	 84LJ0D4ilNi612jdo6zX8LGOIjn5ZWC7KOlklszjA3uzJ8WOhEZ9ci7DNKPsNCoQiRFaz
	 GSOrtwnpkTkrwyjQgYBj0EybvWzYgDIetjwpFT2WnbXe9jn0byI7Vjh7kyWfj8kEAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612871;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=cez7PCxOmwAFG1NYj4TLFraBZyASI+3kv1XYkktYOO8=;
	b=S/dHWkR7RoSOtAm/iumptwnZxiuHvlHANA8j2DgdYvttzG2Akdb3EPvYYuUP+oGPhsOC
	 /R7IhDscb8wsm4PhKzCLFTQqx/B6V++G8XUygkY+z2/jLrd21ETFlHJlCAmDPy6Zj9ky8
	 h5ypGM/kDU4/IM3ISwY2j/0ZNti9t0+VrMXZNKq8fkLACDmkaYEuVZX10Rvh6FC9b97dU
	 PpH36/oZ33tPvb1Vf3lAk/At2WZgj9fMmNqOwooXc9TmobXGsfwuhv2uLE+s1Uyu6NfRe
	 +NJrR6yY2ZzbV8hSVH6h1fGsteyhUo3CG11XQ3RTQ3aoudksXNDzO5tNMwcuUzvrdBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=d3dY5mO8;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2F9606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A2F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=d3dY5mO8
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id eZtPxATAH4vCDebDyxhKUc; Fri, 18 Dec 2026 16:54:30 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ebDxxHNrykya2ebDxxPWk8; Fri, 18 Dec 2026 16:54:30 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b256546
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=MvuuwTCpAAAA:8 a=OUXY8nFuAAAA:8 a=jEtzuZW0Kq_AB1JnsUsA:9 a=QEXdDO2ut3YA:10
 a=cAcMbU7R10T-QSRYIcO_:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=cez7PCxOmwAFG1NYj4TLFraBZyASI+3kv1XYkktYOO8=; b=d3dY5mO8mXpO
	1oEeTA6Ke5K8V5pFSC9KBhnjgEIAsnvnQuSxaWAXEYOQGpIapFvc+4ORHWZp87OWnVh7kbXur5lVS
	T9W7sxckbnAnyozkoY6Xddgx0Vat9MMuiOTA/HhKN/OK0keFG9Uvw4l2QaG35S7PIDyQ2GSsL76Xs
	B51XddB/prwkPE8zOMldlgyoWDdXzGqaUsUCWKksYbzKdR3+29bzmaV43YaDdcsXXfJC6HIxDtaZA
	LUu8q30f9TxGHrnG7jxqV81keT0Mm5ckNIAKtBmf2FzNZCFibdiS0K3slhFG+kU6f49Tw9ZwJP9E5
	V37XcVZ75SZmvYMWNeR+Aw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56812)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xebDx-00000000k6X-1Lgg;
	Fri, 18 Dec 2026 22:24:29 +0530
Message-ID: <a6cfbd99-fcba-45fd-9e96-1be8d53a00dd@roeck-us.net>
Date: Fri, 18 Dec 2026 08:54:27 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] hwmon: (ina2xx) Fix INA234 power LSB factor
To: "Pradhan, Sanman" <sanman.pradhan@hpe.com>
Cc: "linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>,
 Jonas Rebmann <jre@pengutronix.de>, Ian Ray <ian.ray@gehealthcare.com>,
 Sanman Pradhan <psanman@juniper.net>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
References: <20261218160926.1140775-1-sanman.pradhan@hpe.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261218160926.1140775-1-sanman.pradhan@hpe.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xebDx-00000000k6X-1Lgg
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:56812
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 15
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHwP1jXBNxvKdPqLOtfSz0tj1EAISyxEWW5XB0XBoUBhe1Ml9BrLTiRnqB87d3zF+MXbrR0yTtNcFh2f7fyyyIuQBnKAg32n+xKYv4yBaYZyx0F39h5c
 +CWOdX/+TB0WDfUbSHo7GHGiAeIxnKckqu8TIs4XvD0cgLduwPz4ICm9w67OOZlRqsrGpUDs0mYY83jOINqoV6p4YqbTW7XTole7AW3kg11cIvxdppUinEov

Hi,

On 12/18/26 08:09, Pradhan, Sanman wrote:
> From: Sanman Pradhan <psanman@juniper.net>
> 
> Commit eeca1114d1e2 ("hwmon: (ina2xx) Shift INA234 shunt and current
> registers") changed shunt_div for INA234 from 400 to 25 and shifts the
> shunt voltage and current registers right by four bits. With that,
> current_lsb_uA, which is derived from shunt_div, is the LSB of the
> 12-bit current value and 16 times larger than before. power_lsb_uW is
> derived from current_lsb_uA, but power_lsb_factor was left at 32, so
> power1_input and power1_crit read 16 times too high, and a value
> written to power1_crit programs an alert limit 16 times too low.
> 
> The power register is a 16-bit value and is not shifted. Per the INA234
> datasheet (SBOS844D, section 7.1.2, equation 4) its LSB is
> 2 x CURRENT_LSB, with CURRENT_LSB the LSB of the 12-bit current value.
> 
> With the example in table 7-4 of the datasheet (8 mOhm shunt,
> calibration 2048, power register 7188), the driver currently reports
> 1150 W instead of 71.88 W.
> 
> Set power_lsb_factor to 2. Shunt voltage, bus voltage and current
> readings are not affected.
> 
> Fixes: eeca1114d1e2 ("hwmon: (ina2xx) Shift INA234 shunt and current registers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanman Pradhan <psanman@juniper.net>
> ---
> v2:
> - Commit message: power1_crit instead of power1_max, and mention that a
>    value written to power1_crit sets an alert limit 16 times too low.
> - Commit message: "now reports" -> "currently reports".

Sorry, I seem to be missing something. Does that say "I am deliberately not
fixing a bug / introducing a bug when writing the power1_crit limit" ?

Guenter

> - No code change.
> 
> v1: https://lore.kernel.org/r/20261217192055.1117785-1-sanman.pradhan@hpe.com
> 
>   drivers/hwmon/ina2xx.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/hwmon/ina2xx.c b/drivers/hwmon/ina2xx.c
> index 3ddc87986a42..7b81f77afd1f 100644
> --- a/drivers/hwmon/ina2xx.c
> +++ b/drivers/hwmon/ina2xx.c
> @@ -204,7 +204,7 @@ static const struct ina2xx_config ina2xx_config[] = {
>   		.shunt_voltage_shift = 4,
>   		.bus_voltage_shift = 4,
>   		.bus_voltage_lsb = 25600,
> -		.power_lsb_factor = 32,
> +		.power_lsb_factor = 2,
>   		.has_alerts = true,
>   		.has_ishunt = false,
>   		.has_power_average = false,

