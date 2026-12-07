Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643730;
	b=qcGTNpnybGtHNT2FkDMggUYtZ4jWIneMsl9/6M+py5pzmzWH2NQjS7KPSuMCW+AKdGQJ
	 uyGhUDhEHgWy+U6a3bcsRyPvog6YrtLwDFIsgFDJ80MydcSKlZHOz8GyaTYiltXwOdEpi
	 g1KlzJTUgI6D0xpCqdQt8T74g8RAb2GYEVdjVV0acJtnDZje0soF5kXtXBTj/J0AewG3Q
	 fOikJKdEzm514m9aJSg+6SiGaxIxjdJDnhQPpAYBJMd+uXRI6XJM5QmYJd3wd8/5f2UNA
	 OcwRBh/9QILz/gG1iCTsZxyZFIMpNh3oBO7TUf6N2Vfpiu9X3aO1NKjD46A4i4BQT+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RPzkjzoBXjJZ6uUD5iBnSkrQoxsCUGjM6VkNNMohO4E=;
	b=YZFMRTLlRt26mL5thE1DU1uyza9gD/g7kkT908Wfvk1loYK6so//dm3msTXgO2dWwnpv
	 +AAZ+mwZGOm/LjsWRphXzKNGsTXVjQj/XhWpdoZQkjHTE/rxogevw1xphX2GTETdsN1Fe
	 zcwjPK4zjWEDWgqNx7x3YHnPrtnmnQ76jY35qlJ3Jnj3WvKFW6rM+h7Xk97vtL6Tfuh6V
	 3ZTSSQ2MvaGlHUuUnP3geTEe6ms9/hILQI5lrroKtUmdxn2kso2CWxE3JckIcQGnY3sMb
	 b64nSnxUt3DudnLzuRLna4ZzTkxkT6El27vhwQNTNe+1dsVFX4g9SNKJYltrXN2zGrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZBxvEYFr;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A859606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 11:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A859606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZBxvEYFr
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso21259865e9.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 03:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796643728; x=1797248528; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RPzkjzoBXjJZ6uUD5iBnSkrQoxsCUGjM6VkNNMohO4E=;
        b=ZBxvEYFrlJvLP5lN691QzHYZZRj6nBumMIrsGEm/uDvf14QHV7vMjz9/jQR5pXt5TY
         s3786jA158ba1o8LH4dzkMmWtZsqu9BIEEs9BIpyNXTCEcJFCgy1eJ4g/qXK2ZJSrZkr
         QHbaIZ+FbxuNPCARJ/cS6d87y6c0Dr6hTksXXBtDCo6J+V8qHwdxo7wMUSs/kPIPHG4b
         Ub1/gEa5vj8g8ezXq27GepxgIE527AOHQOmXah/V3VWTO+LGwCnN59dpO+A75C9DAbng
         IfYUMC8kR0lFxFq1tmlgcw7ZJJsUM7+4wZch8qQ7kG1OsEtDuCeH4vbxG1zuQAnodCGX
         +sKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643728; x=1797248528;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RPzkjzoBXjJZ6uUD5iBnSkrQoxsCUGjM6VkNNMohO4E=;
        b=0Nz66Fcd7r0DlxUt0GuJdo7MgiTXj+aB2+0j7TEb+Oxx91iVgU7tLHYMERjffRGwkR
         lDVEJfbAi8/CtD36/wRgOXtBcnDqRqfzgDWq5v4/cYfgUnZjGZlGeLHl8R6a32bSmo2W
         jWvoZqiS0mqAKdjXA2uLNhN0CJRtB662z7U3KZcU2a/Fes8JcpTvbme4cltnuDwpE05l
         X2nQkGY8rcdCA3wTweNc48YWQfVWVIdZfCjEdbkyS1u8KLiZLN0Gk/TPwPSMonq8dh7d
         9zVKF878kqS5/gQu9PLNkCWh3xNtFJAdbRkGzaAzD5Fbccn8oZ3A+kFfW0YWahD3AkD6
         1XFQ==
X-Forwarded-Encrypted: i=1; AL+hErFkEpXoCj09SgNbL6a3h+VsWMzDnaKxQ3NoXAdctyZVnH04/sChxNt7O9Vvxu5PCocAPcV7DEA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YZwVfbdcObiOxCVLxsLVcv+uxmd9jW6GAF4XYf9UrobKOIroQ
	r+h4OzMjSVerVd/bd+MTjfow2U0CE3EXTJlCsf8U8EqMtgkx6UyJ/qdA2IJzB3q1L1A=
X-Gm-Gg: AZFdTZf0Tla4+thuJXRF/V/VhTflgGmnyOQCJZ+WRN5jGldDNbLugSM/MnmwHPcnUeq
	zdRBUjGKoyjqYnmaK5LE9LJyUpeUEiOLKTVRIEduZIgdwv8dLnt57FfzyxMcLtEzKHMQ42Pm2JQ
	z1hzx5EAOj13ToGz0CxulEonw09LcTfGcRXrG1WPefZ2q9TtQsxojqV5Q9+1Op06gpcQlgXEGjD
	Lkpp0Ypw5MnXsyu8h5Pz79sGwtabtBlS83yKj1DbSqsha/FjQm2W22VFIgjUs1Ssq7OkOMrFJH7
	7cWRsqsbbNJon/Q+sGUprwbxQxXncgbBZnKKwSLNiBLh9irClKwZRw/1C2e66uSwDAfWFuPGxdb
	widv0wpd9FVikQK3pk2OxfR3mkF788OE4qD2xg1KqZD8p0iwPcJvM7tFUPiAuOtWpwuzAH+jRiJ
	Wy5N6tDC/RHczzmZ0AHJVCmDZzxr8k4aP5cQL9X4zAtVck0Spaf3i/ZMFWLasKVqwz3KmIY2rpi
	QUYnI9ajVWAgnzu2zTn4is7/UPnP7UtX0VBTaUcbmI/HWLn2qcmA3iPtZejzNV4sHR/V6+8cLqG
	XyKV6MGBIfkA9N5UEeHCA6n1Ag4=
X-Received: by 2002:a05:600c:46d1:b0:4bb:69f2:87f7 with SMTP id 5b1f17b1804b1-4bbeb8b07ddmr189962655e9.18.1796643728367;
        Mon, 07 Dec 2026 03:42:08 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm375028235e9.12.2026.12.07.03.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:07 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 12:46:10 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	iivanov@suse.de, andrea.porta@suse.com, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] pinctrl: rp1: use raw spinlock for gpio regmap
Message-ID: <axacgvjxg6M6vZZk@apocalypse>
References: <20261201090717.2470936-1-wangxiaolei01@kaihong.com>
 <20261201090717.2470936-2-wangxiaolei01@kaihong.com>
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
In-Reply-To: <20261201090717.2470936-2-wangxiaolei01@kaihong.com>

Hi Xiaolei,

On 09:07 Tue 01 Dec     , Xiaolei Wang wrote:
> The rp1 gpio irq_chip callbacks run in atomic context: irq_set_type()
> is called with the irq descriptor's raw spinlock held, and the driver
> itself also disables preemption/interrupts while accessing the GPIO
> registers.  On PREEMPT_RT, however, the gpio regmap is created with the
> default spinlock_t, which becomes a sleepable rt_spin_lock.  Writing a
> register field from that atomic context therefore attempts to sleep and
> triggers a "sleeping function called from invalid context" BUG.
> 
> This is reachable from ordinary userspace: requesting a GPIO line with
> an edge trigger through the GPIO cdev ioctl ends up in irq_set_type(),
> so any application using edge-detected GPIO lines hits it on an RT
> kernel.
> 
>   Call trace:
>    __might_resched
>    rt_spin_lock
>    regmap_lock_spinlock
>    regmap_field_update_bits_base
>    rp1_gpio_irq_set_type
>    __irq_set_trigger
>    __setup_irq
>    request_threaded_irq
>    edge_detector_setup
>    linereq_create
>    gpio_ioctl
> 
> Make the gpio regmap use a raw spinlock so its lock matches the atomic
> contexts the registers are accessed from.
> 
> Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
> ---
>  drivers/pinctrl/pinctrl-rp1.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index dd0e85c2ca33..99566a25ecb4 100644
> --- a/drivers/pinctrl/pinctrl-rp1.c
> +++ b/drivers/pinctrl/pinctrl-rp1.c
> @@ -1693,6 +1693,7 @@ static const struct regmap_config rp1_pinctrl_gpio_regmap_cfg = {
>  	.rd_table = &rp1_gpio_reg_table,
>  	.name = "rp1-gpio",
>  	.max_register = 0xb11c,
> +	.use_raw_spinlock = true,

Shouldn't we use .use_raw_spinlock = true on rp1_pinctrl_rio_regmap_cfg as well?

Regards,
Andrea

>  };
>  
>  static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
> -- 
> 2.34.1
> 
