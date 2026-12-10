Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923556;
	b=BAQX/PG38MO/F9LgDXSpcWRTNhKKRW9/gtQzsBzMze1z5uXAIUx5EUdfz/XFql/WZf9u
	 dIVQhEnSkK9FSkvZd/73cdPg1b7ABq0ntZWutfHKgWgLx6VNfWuHDoXL9Fd+CQukEl+rB
	 n6mBeC72Tmlj+gDNELurDCdl9MjW7pK8g5T7Aaenns+ur1lQSpQmpOEYTWjbNptE0YLPa
	 8GyN0eF4UD5hntki68W7jHPF/sW5Fw49jojcO3/2Eix5SBuUxYNFvAsjw8xGn9QzEPJbB
	 G+W+2zY73z5M2NAHT1pBGj/mOBRoH3W6Wj/vXDQZ2XfVZ5j93d9TTK+b15TVc1iygNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jrOghI25VUCYWH5z+9+wRV6Luto2hvkr7qnlM9tDwNM=;
	b=ILGQorCOHQJ52aVAzXFKWix93n2yebPQoPfAqoVZQnwVEhwcyifosonzlBatyCIEjXd9
	 gYSuKEmI5c1iwsBRi0NJDCdKN28EqjEn8HKJiwy66xX5EK8bBnuK741n3QBGKD1IhaWzl
	 jE5IYFSEotn6sNtu/LZNzGacLkzsUmqnMssy7/wVehl4w7Bc0Hkhlx7j2y04/6qa6VofP
	 jyV9hN9rGDRe2gTS8N03Pp3sgvrif2hDcvuVsHId6L+xWS90sENNeC1XmKWl1faT2YF+N
	 Vze0QtFjHCVwn6JPH2V6OxP5o5Y8GpN3VHi9HG8HT+iQu81dHVKRsLjoUcaFunqMMIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G+qhMWkV;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A15D606A33C
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A15D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=G+qhMWkV
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48dee593f18so736218f8f.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796923554; x=1797528354; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jrOghI25VUCYWH5z+9+wRV6Luto2hvkr7qnlM9tDwNM=;
        b=G+qhMWkV5kA9dZzHtJik/lR4z75AtAVVECLgLyc6PzBWEyc7MMzRh0wHggctMnnJfE
         yIuLT2yxA+NGHTaibA20m5OfhcUg0AOzGmCbUdTrubu9a4jasq3BFbJRk6JOWCqgy9sk
         jpTCK2/huOxawIdzwTu6GceUwscUpX0aOOLEdU+A5CuaLUGQerCyjV1AxQ6Im6XE255U
         SVJPLZWdMju86VsDEzCNHYPT7xYMHDtay6yaY09B3XgZ5oECZbZfpCFN0zM+oqL2uuIT
         tQNDjlqSoorg/aMpTlXFN4uKBCGnWFHjSprf9X8s2S979QWrjHhEloahbCwxPp8lxyuM
         fPIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923554; x=1797528354;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrOghI25VUCYWH5z+9+wRV6Luto2hvkr7qnlM9tDwNM=;
        b=Jt91jYkPEf8KP0DYX3/+TfuZAy/GaCNKpXLn4mEt06hRJFTexMkOZgiTQrFTcp5FWv
         iN8wGc0ReFJqm23vxvLzedd7de7M95UfvYyKgge2DMDcbzshxyCRjhnfPwl6g/uh3IQl
         tm4IwPma+Ybc8UYudv80k2s9IJ0EefmxpAGmZq6bX3SaRgKg3Mtp8lbCDs100PzyHUIJ
         iAdAMIO2zAua3d6DgcodtEzvvFK6O0260vHJCDCnu9+W8rpiepQg01h8engJOPd3hLMy
         xDIuUzkKzVJJox8UHwwkMib2+zT85Gia4D6jwro1eE/kH8RHC56ALkej96h/mxxFVR1/
         BhNg==
X-Forwarded-Encrypted: i=1; AL+hErGyriHsNJliPNEis0a2aKAF3rVNj0c8fgpsVYu1+1jdVsbY5wav8EuEOk9S0Ef13ikWDMus6gM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJJldfuotsvpS6/qqlEypuFku+U5FmfE3DZFR1RJiutbqJEbyu
	Qj56MkIEZjfrhHJbVT1GHu/Bk1aeK7BEkTru3EXLClcT/BSpNTK40A1OKi+nOtvqeZo=
X-Gm-Gg: AZFdTZc1Vn1JKgbyrsFDlDVS6RtxlEnvIXb097iwxBR+vqxCtGaCCP4D3TvlTWBvQlM
	+PGlMRX37tRLpEcpm7wTzd40S/duYLgcZ5FNo1GwniRKYuNOSlMJeYzMOASepOWOTR4ay4bhnpe
	2q0RVoAA51+GXt3ar0V9Dx+9Z/EhmgV+BZni57prsL/iWlWfa3ZHbmLJggUCySS9fSwYTkUtuT2
	C9SRRnHq5mhdKw6oneP97sZfz3F+wxs+SNZM6uWIK0n8LvptN6ZCXsQGbqpMf1kImLSXDWAD0rg
	ftTSfGThcxxX1eFLrXvJGUXVdbsNg92QqCqQdg+kC067MvTpkQcbin0b+xZsVci4pwZOplHSCQp
	DiEzm014rEaCH/l9bI9dudkaWXlstWBDBHASliCjtOSbUmCtrqs1LfONOhsAMjUsJkoMDmnQ/zq
	7vFhSHocZd+zC9ODRu/iaofYUJvpDJbYIUDtiQaNztGflc9Q97/Ez1Dx54hVTAerhGfKYRX9Lqo
	obCWes1SyP0Uz+JU5qNKdNmz3akwfjyLHG0JbMWNUX0oZJGJkRHCvUssXkU/Q3VN2o0UBMtcZEK
	I41NSGROkXsZXmQ82LOGFIAcIE2L
X-Received: by 2002:a05:6000:298d:10b0:4d0:6857:b96a with SMTP id ffacd0b85a97d-4e047fecc57mr9185813f8f.16.1796923553748;
        Thu, 10 Dec 2026 09:25:53 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5b8bsm14916852f8f.9.2026.12.10.09.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:25:53 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:29:56 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	andrea.porta@suse.com, iivanov@suse.de, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the GPIO and
 RIO regmaps
Message-ID: <axrhlJF_lA8KGaj-@apocalypse>
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
 <20261210085905.3478639-2-wangxiaolei01@kaihong.com>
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
In-Reply-To: <20261210085905.3478639-2-wangxiaolei01@kaihong.com>

Hi,

On 08:59 Thu 10 Dec     , Xiaolei Wang wrote:
> Not all rp1 register accesses are made from sleepable context.
> irq_set_type() runs with the irq descriptor's raw spinlock held and the
> driver also takes its own raw spinlock around the register writes. On
> top of that the GPIO chip is declared non-sleeping (.can_sleep = false),
> so ->get(), ->set() and ->get_direction() may be called from atomic
> context as well; they access the RIO registers through
> rp1_get_value()/rp1_set_value()/rp1_get_dir()/rp1_set_dir().
> 
> Both regmaps are created with the default spinlock_t, which becomes a
> sleepable rt_spin_lock on PREEMPT_RT, so a register access from those
> contexts triggers "sleeping function called from invalid context".
> 
> Switch both to raw spinlocks so the locks match the contexts the
> registers are accessed from.
> 
> Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>

Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

> ---
>  drivers/pinctrl/pinctrl-rp1.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index dd0e85c2ca33..1cc037e38eb4 100644
> --- a/drivers/pinctrl/pinctrl-rp1.c
> +++ b/drivers/pinctrl/pinctrl-rp1.c
> @@ -1693,6 +1693,7 @@ static const struct regmap_config rp1_pinctrl_gpio_regmap_cfg = {
>  	.rd_table = &rp1_gpio_reg_table,
>  	.name = "rp1-gpio",
>  	.max_register = 0xb11c,
> +	.use_raw_spinlock = true,
>  };
>  
>  static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
> @@ -1702,6 +1703,7 @@ static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
>  	.rd_table = &rp1_rio_reg_table,
>  	.name = "rp1-rio",
>  	.max_register = 0xb004,
> +	.use_raw_spinlock = true,
>  };
>  
>  static const struct regmap_config rp1_pinctrl_pads_regmap_cfg = {
> -- 
> 2.34.1
> 
