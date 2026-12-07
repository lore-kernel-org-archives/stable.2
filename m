Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671669;
	b=0gLXIuSoC2eXMXdZgFzbQ6X3LuXp2HPIVJrUPQ+bNKUU+o1GYCgK5FgkwGPjHBFszFIt
	 eOWH64LiMA41VW691hPbXdtVBZMJp0R/teTzoiLIBGXFqKXSzxn/2siyOPRYFRISZ/fku
	 4ka6fqTJmrhcSzZm9ql/M76jiECT0TXd98vr2Lo5AXvb8KHJyPfxVDfPkKjv05r5v6Hu6
	 wELeJ4JoeDrCBifHuBDAvQmu3dLVjencrdEulii3DzCDbktwH5baZwYsuPcqLLmN2s+0i
	 1cG8iTw5vbneyWMdpZYMAPIuk0Mb9Mp+uZtZdQhseg3Y6DydUpO09QeaDwDuk662VxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671669;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=PffLEQmF4+Lj1l73U3VS4GC5izEjXQI3jlOM3dIPFtA=;
	b=n1x7ORn4+jM6/XWTvxN04FjRP2tSGXpf4RouMJnRQyDacU1XrcJmkOmuNC0olKbhUlux
	 gBrySjkokCNUZttjOrS1g6ABj5OJCrzwqtj/PIy2o/pUARwHl/KlBy4c7ClzSohX9pw30
	 qjV/T5EOkEbuASIWqcY5xIInYZQ1MDVqdPncH6wmGqVZiH5r54bk1waORPZJU2WOOA94L
	 XWvhND+/sF97LdQ+S5Rm+npov3UzuPNNH24ur+/XpTT6tEwuI7apwe4MzSkMwjWsPnI3e
	 DmHQB8BXYVTQ30fcMno9g09VHnsivoKUvPnorb93mjaav9cz/qAVeorsYKkgAqumQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=OA1CULb0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HO7kNPc+;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271EC606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 19:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 271EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=OA1CULb0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HO7kNPc+
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 99E457A02F0
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 14:27:47 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 14:27:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796671667;
	 x=1796758067; bh=PffLEQmF4+Lj1l73U3VS4GC5izEjXQI3jlOM3dIPFtA=; b=
	OA1CULb0M4nWuMv1vgQpzN3Y+SYqA8ELHhAiOz/t1X0g9/x8txTLqE8sQ0IEq510
	sM77RVM0goqh6sxzXIVaz8bVKIEwSp6O/WdweAKdCodmUOiOX2QkOqvjbYs0DPqw
	Izbp8TSH5MexNCWJ4BQYqnVkY4VSfKwlf3qNHAcROJn+w9ZcpPSiULBMNIz0Ouu4
	rrknZcOVtRT0rXYGy7Vm9MAOKrn9VmgS+xgNqaEvthbSR05OOziF85z8caV/g/BX
	IaPDCEG25j/TZI6aO6r7jJwoVV9MVxo7F1GHglA+WD8Hx+6Mf+5IouO9zvQ7xPW0
	eHuqmih9RrzQ7SFDWFc3UQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796671667; x=
	1796758067; bh=PffLEQmF4+Lj1l73U3VS4GC5izEjXQI3jlOM3dIPFtA=; b=H
	O7kNPc+UUCsrneJcAM/AIPp1Bpq0WAxa0PxXUEYaHasfj5aF4YNm0m/rBB/9Hjc9
	uM9jbA2tCLzbJxdAIITam22dlU9ugULoTjs9KQflV5BWbnHbCb4LBIQ7QSEClCOh
	NNo8YKE+3vYKyusB2OEmdR+9ts8VLyl6gB1LA5wzgX0JBMU7kzbH/dADIgS2gLUl
	d+CRAQI2JiS+dbTsuMOAzpZNj2MQpX3Th1vaWCsU+0JSa23tU/MqvWY1ggYzrNQ8
	5hQhgiSUypFfUhJ1xqOycX57BvkAptCIVozVK/epa7gpAYkBaaaLPspNYlEWGkvz
	9qMYxxXO6JisK1/Ol8Z6A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796671667; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:eHCV7iUMTegxWNhqcfnttM8kUSurBUWd/B+48IbIOMc5z3w
	qgfClf3UrU57HO+Mja3IpvUTo1fGekovT+e3pXkfWmHdE5Y8wurjFl+CYIg7VGlL
	MJI48YeHTAadN35URaOZsEky73svqglaEVUbsuLjVxFzPzE7pPFWYv5w/pZKfzTr
	CpAvLerq82No8n5WaFNfwiiQjPzJTGHTw7KvjZhAG/BVvuz0YaPmvvZqOfAH/vxC
	49ErExl/VOgHNMLGn1ENqSqTRNs3yW/hQ/Q3cnew2SPBhZXqm/uwtAjZnfcNthiG
	Gslv96YrbN4+SZqGkB3clsPRkKPQDJtmYmg7mFA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:iKCRTjgVJ/0hUbyns3FW457LsI5NIM2EcOSFOyOgaQo=:ICVVDZfut2nS8QidOzu/fonjZsMLcB7CBLveIrXWxho=;
X-ME-Sender: <xms:sggXa-m_LKNrHJ98g-Yg_s8WPGqkWIv0i5TYYCWrUBKHxhWOnqaOAg>
    <xme:sggXawrg04LhBNmEsfNes5YKF_FD_oiOb6BgL4osadOgzHfPQqB3CtGSShCLyp6JK
    kvWbiVDB4ZaLdt18vN-beY59RHrAMeI0cKpgAaoMJyB_CZPF6MXvA0>
X-ME-Proxy-Cause: dmFkZTFajopDcFEU7rBFXITGGxNGhGHW1V1dAFXbcPOSCeIkYphlmC4cwQO/vOSkdq1YKA
    /VGNYEhRbxPmRllUX2wDApkvf4XFBoD9ITCyAhnGA9KJqF+reiOZHPl+VnnLtOV1CTS0mQ
    6ZpmmrUVKxXHu/+XM3BY96Vk6wBW53dzgaNHkDIS+8HxN4iXrG7S6za5MGpK1hWhDXqO6V
    vErztXyq0PlozHaVEL2zwTb5RrjfkmKxou9lkMitEFcqHnWJ1nRt1i0vj3pg+f8nxS+xz1
    XT9kWVJO6yGECmK/QYZ3Z/J23eBKdtU/q1Ub3TiUHj46TkmRFy/UBY4HWfBhXcEqU7wkmm
    qwCvCDrXShcXu8uzQvGlMEbzMuILwtFUHy9mimsp6Ch4BnTaeyOrOLShM1Js8+Tzbx8N1N
    0c5iMvaIT1RqCIARD0j4Hy9s3EbFtNgtDCYznwvPHUiR/z47tRs4xrHJTFtc79xrxMotGx
    glQDNdkXXqtdoKdTNlIDAraril9PWZixkRSWnOvsGTtY3RSEQDdBojbQk3ZBaIgKBJe1be
    qNuZrz77ybTu3cSk6w0Sb8DudLsLyYgKxozj+m78IhHgncnDmpWZnw2Lx5N5B37paJh/ch
    rklNhzfq7qldO8T3+MHhmJc6RVYx6bjjc2aqedxEw/VeLjDw0eXlSH0ZvobQ
X-ME-Proxy: <xmx:sggXa3CAaHlzcqrxU-qmfVDTbS1970vtLWci1J5QP8W2XuOOwjm-kQ>
    <xmx:sggXaycFsCnSt2EB2RXfcC_8dJJoxPys-7I7OY3iXdBokEUeRsBqKg>
    <xmx:sggXa21rB_jn3ASoFMBliqYYxk4vD7rlXDSXxfNgjx8u-I6xC-DUfw>
    <xmx:sggXa5hhyuX8r5eAekFYAMj5oPdZUagUDQXHfsPgf-sYjLmpanZlrg>
    <xmx:swgXa1mB3Ax3CQvmQ3VBejCrGGa7nr_fywfQ3bmZffvQoZngCHIl1AMW>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id AE8C72C00085; Mon,  7 Dec 2026 14:27:46 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AbWEvnCc_ZmJ
Date: Mon, 07 Dec 2026 14:27:26 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Lee Jones" <lee@kernel.org>,
 "Derek J . Clark" <derekjohn.clark@gmail.com>, "Rong Zhang" <i@rong.moe>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-Id: <224c8830-c42f-4b62-8102-80e26961d4a7@app.fastmail.com>
In-Reply-To: <20261207175250.1097664-9-lee@kernel.org>
References: <20261207175250.1097664-1-lee@kernel.org>
 <20261207175250.1097664-9-lee@kernel.org>
Subject: Re: [PATCH 08/10] platform/x86: lenovo-yogabook: Request IRQ after
 yogabook_probe()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 7, 2026, at 12:42 PM, Lee Jones wrote:
> yogabook_pdev_probe() requests data->pen_touch_irq before calling
> yogabook_probe(), which initialises data->work.  If the interrupt fires
> before yogabook_probe() runs INIT_WORK(&data->work, ...),
> yogabook_pen_touch_irq() calls schedule_work() on an uninitialised
> work_struct.
>
> Call yogabook_probe() before requesting the IRQ and unwind with
> yogabook_remove() if request_irq() fails.
>
> Fixes: 6df1523fa0b7 ("platform/x86: lenovo-yogabook: Add platform 
> driver support")
> Closes: 
> https://sashiko.dev/#/bug/linux-6e425505-27f9-4ff2-a77c-95aac646b6f5
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/platform/x86/lenovo/yogabook.c | 16 +++++++---------
>  1 file changed, 7 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/platform/x86/lenovo/yogabook.c 
> b/drivers/platform/x86/lenovo/yogabook.c
> index 102f078f168d..877cf9c07fce 100644
> --- a/drivers/platform/x86/lenovo/yogabook.c
> +++ b/drivers/platform/x86/lenovo/yogabook.c
> @@ -496,24 +496,22 @@ static int yogabook_pdev_probe(struct 
> platform_device *pdev)
>  	}
>  	data->pen_touch_irq = r;
> 
> +	data->set_kbd_backlight = yogabook_pdev_set_kbd_backlight;
> +
> +	r = yogabook_probe(dev, data, "yogabook::kbd_backlight");
> +	if (r)
> +		goto error_put_devs;
> +
>  	r = request_irq(data->pen_touch_irq, yogabook_pen_touch_irq, 
> IRQF_TRIGGER_FALLING,
>  			"pen_touch_event", data);
>  	if (r) {
>  		dev_err_probe(dev, r, "Requesting pen_touch_event IRQ\n");
> +		yogabook_remove(data);
>  		goto error_put_devs;
>  	}
> 
> -	data->set_kbd_backlight = yogabook_pdev_set_kbd_backlight;
> -
> -	r = yogabook_probe(dev, data, "yogabook::kbd_backlight");
> -	if (r)
> -		goto error_free_irq;
> -
>  	return 0;
> 
> -error_free_irq:
> -	free_irq(data->pen_touch_irq, data);
> -	cancel_work_sync(&data->work);
>  error_put_devs:
>  	put_device(data->dig_dev);
>  	put_device(data->kbd_dev);
> -- 
> 2.56.1.915.g69d5ec7298-goog

Looks good to me.
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Mark
