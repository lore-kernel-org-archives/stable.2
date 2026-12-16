Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454702;
	b=vcT2u2ZNOx+0/WxqrOPBf3+HR9SJoJfqH3EqEg/fEtCblIhU21tKAWZUTsB1h/qXoDdp
	 f7Zv+UY+4dm3ajEwo25sKkTuLxFQ+yTCqQ48Y7mRNjyWGmk8tpvtw/1noWxdyFxju96v0
	 pE3NEU7I0qZjMWUCQ06fgDKzh+4rRKPQ8i8lX7t7X7otSQbNdqvDoT7hLcFUSdGDsalRo
	 ZuEc9qtnA7l5Y8UrRoAHYNDXl5Xc0JD6uQ+GLS8ZCBsCboxLZb/+F/GERuYoKOa96fPon
	 f0aJ+J3SnasF+VTCNzPB53smBMqkNy54fJ912I1cryv7A+wsAWPIX3yVzLNSy1+eJ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=69xf74rj8Xd+BXypoNQ0FyJSZ2FWzcSrTIdiAo1Yaf0=;
	b=X1PxFTAfsULdbweDsgX6fAIyinXCpPeUu7jfGggXahKbj+VgR2Fi8AtwQRu+aPw+T2Yd
	 cvN6wSf8C1lJHnfcuXAI7+TlrHmXrkMNQRon+tjQUX5jz5JuRaY8MCiYbfJFt1dTgAS/t
	 XnoE+Q3m3wW/Y5elsQHJaCJnbW933m7O0O4WDS2x7x0hoRfLWAUbIqHoIY6ebObtE/3gI
	 IJrF73ovyll2hJ1+aOaiT34ulRu2G2asIfcBJKbxu1dQ+EJYptKCaxC1Q+PgXAlyxTJFV
	 aagEPR5NDlWFgv9EsAEGpGJIgADXBIlOaWu+1kdHDucIMnnP4BDtCEetjZTJxZlonew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yCzfYm7X;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93617606AD22
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93617606AD22
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yCzfYm7X
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b02b618e6cso82221fa.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797454700; x=1798059500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=69xf74rj8Xd+BXypoNQ0FyJSZ2FWzcSrTIdiAo1Yaf0=;
        b=yCzfYm7XanOiJPKBfQnve5GylEmdtyLPjheML4/BVZpJnfgkZTNVqpI1HoD5xNt5Yh
         rykoXRIJKb+6YdDXHTCMwMJ+lV9jDT7rERfgPSQFVTAMC3WWjoITgzReMAZxdmN+CfwV
         jRLnhHvNPxtxyXCNmYV93fvG2PAVEVjvs33BrD8IDde7czIMLGrUDWWuE5e4GqddXKpi
         WbOwaSFxxHJpZYJglO+2A3CHX93h4lAi/0ZkwAGx+Rh0STd6WUjMro/dYQ/AerOyWAXQ
         P4gx7e8PHZZA9jjBCFmOdnEBYd1xOVpGoFDfVgvHWSTWb/yS9oss8OTVi+tOwvLjP6w/
         cq0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454700; x=1798059500;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69xf74rj8Xd+BXypoNQ0FyJSZ2FWzcSrTIdiAo1Yaf0=;
        b=l//g+5IbAUjJ7yt4HfqNrDf8uhkTtfsSBOWT1MHnAH8ECi1PUM+zZ2FdlhP5vubOcR
         +p+lZSkHbnJzlaQ3jmSARUwSpC8PV6TYa5YJkLncfzt9uR9IlM9bITDpXQN6ed9yf0Do
         sCL/C0WbX6bZYnGkRTKxaKxcEsoNhIirKFmuKUhZzSGOv+umJrz4tsI5TlWTQ9bH1OGV
         A7SqBwQoMXRmsPVv6gZqt8KAzMOwObpkiawImUMwgoCYyt+fD/tV+3pDO0uGc9yP1RKx
         dy4hbmPtMI2o9Pqy/R7uTdpf7MUPeG7laQihjVDATB5IVmza2x+BkAUdfp4hGxKGP4JV
         8usA==
X-Forwarded-Encrypted: i=1; AL+hErFxd2JSN4WE7gtZh4moYtm3U2Hdz16O9P7ytmu/IpFBqAv1+5W0mjHOTW+nFruwAySkuqqjIUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRKJ3RLg1Q+t8nnBWOxhoetmtum3aOxICgSYFaZ9L7vyOrEuLf
	TuXKwNDzI4VPGSrtMUXea2maEIb5O9kMjOgQI1wDmzPonsSQ/k5G+YqlxQmaaBMQe8Hn/6Mnn7n
	P8GgxWOw=
X-Gm-Gg: AZFdTZctfKH5lj66V4gOMHyXx2flT4yCYnKhW47/T36RqT2OnemVQFG5DlHJbPtkrvL
	6At1A4Zfr3iCMbJbY9qWawRypynOPwIyDdYhzFOM215OHSUqqWZFAczSC9f79wLbT9QdOom28RV
	900ndcSJbrlzP5BHpHgOKW4H2clV1iyw4dwHFPpvcUfxP+BXWgZV4T7L9izMmtO7mES7FprcQpJ
	Tob9Fq1psN/3dz8SqM8zUsoBlbPfbT9EFHNbmJDF+RClOMPOzNu8z6ucxt8xVIAzKd0C4iNhmok
	HFcfXcYUvWV/LN0fS7mC0yrsgX3hWVNxLnjjv5Oxv8xS1mUQZ3T6ENeH1cK8BDosk4/3ZKgJwxn
	PZrdV0yyqCk5rcEw1jW+7PuEKZKhlhwk7Np1WukeSIJ1oNtQulZurSy3jDwmKeY3nGUkQPKYZyi
	kU7vEkgi3vlGCJaL6qZiNeBhie6KzlA9g/cAFZUmWLYo32e+26DAfdyvHblxHAI8/Dnw+GbQI9R
	At0ctrBiBvQm7Mvq7pB7lxWDhHuKbB5FVrcGoj7iuvhzyaJaDyU3qDBajqlrNEZvzENKlg65bfz
	LGz/eXYa/421RLC3tcV0XqMY2HGm4LfLvHFQLh1eUpXaPPCaq+dtm6S2QlBQwz4gRuE41rI+zJj
	0UN1t1b//PAYPOXCSEDUuobEqPJfA
X-Received: by 2002:a05:6512:2216:b0:5c3:9015:7726 with SMTP id 2adb3069b0e04-5c54bca420dmr1331918e87.1.1797454699671;
        Wed, 16 Dec 2026 12:58:19 -0800 (PST)
Received: from [192.168.1.102] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5404005b0sm1402681e87.35.2026.12.16.12.58.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 12:58:19 -0800 (PST)
Message-ID: <1c21eac0-09b2-47b0-9f3d-aa92a795556f@linaro.org>
Date: Wed, 16 Dec 2026 22:58:10 +0200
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
Subject: Re: [PATCH v2 2/2] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, Todor Tomov <todor.too@gmail.com>,
 Vinod Koul <vkoul@kernel.org>, Wolfram Sang <wsa@kernel.org>,
 Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 stable@vger.kernel.org
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com>
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 16:16, Loic Poulain wrote:
>  From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
> runtime PM: the device is marked active while they are on, and the devres
> cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
> the device synchronously and so disables the clocks. The error_i2c path
> therefore has nothing left to undo and must not fall through the clk
> disabling.
> 
> With CONFIG_PM=n there is no such cleanup, as
> devm_pm_runtime_set_active_enabled() is a no-op stub and the clocks stay
> on for the lifetime of the device, so the error path still has to disable
> them itself.
> 
> Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>   drivers/i2c/busses/i2c-qcom-cci.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
> index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..b4e54249eee8660294a7a0428b9c3090481e8436 100644
> --- a/drivers/i2c/busses/i2c-qcom-cci.c
> +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> @@ -805,6 +805,14 @@ static int cci_probe(struct platform_device *pdev)
>   		if (cci->master[i].cci)
>   			i2c_del_adapter(&cci->master[i].adap);
>   	}
> +
> +	/*
> +	 * Runtime PM owns the clocks from here on and releases them from its
> +	 * devres cleanup, unless runtime PM is not built in.
> +	 */
> +	if (IS_ENABLED(CONFIG_PM))
> +		return ret;
> +
>   disable_clocks:
>   	cci_disable_clocks(cci);
>   
> 

This change has a conflict with the other change:
* https://lore.kernel.org/all/20261210-cci-imp-v9-1-2c876d45ebe9@oss.qualcomm.com/

What is important, it is not just another merge conflict, under the regular
CONFIG_PM=y situation devm_free_irq() from v9 1/7 above will be skipped, and
unlikely this has been intended.

I'd recommend to join two changesets into one to exclude the resulting new error
coming from two fixes.

-- 
Best wishes,
Vladimir
