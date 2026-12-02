Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208000;
	b=sWXUayHPD8BieOADc6qGcICC7qIJSnfOUgEJI7WoKshi+bUUwBllWM9b0ST13f6Gsg1z
	 dIXLlEXYLUU5evCqlZumTLAkcsSUpGMIMlCcJ/5bh6FLuG7Jz0kDdNGQPF7quLU1qfCsb
	 60Z5tySePCxhEQu/bYs1bidOMsdmnjelclgZNZQHATUfEKyoDOpkPsSK6vAGVfTDFxFsv
	 q/uiY9JsMaoFtw2agXh1kjcobgbiZSRYpUmYZGPqqxlcKXiPwJ1vYUV3YArPf2Ln9UOto
	 T3B2ndZSy+FdbW7PJ4OqvrFX2kA81xKwqnb+f/DBa/PqncFCf2yjozDwaeGUnzir3Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3yA2EZIGDPuzQxIGSh1xe9cTZr059OR0a8y2yx4h4tU=;
	b=BnP+Xwuqqnwqh4xjNaPyNTs9+H3EucLQT2gBtb5V8houtM3+Ncxsr1uGk1E/FViZvVSu
	 keQtxaO2gVafhOIglGf95RhXJYWxfiExkLfc4nZuMY0fp29UTSoYBtwW5D0TuvApPiXzq
	 ozDCQW572Ky7iw1LQirTqVpXEjj+InQVHiRj7Y49EEg1xmwkpGBtYZTQF+Ln/cz5kheZH
	 3Lt1qG+3obc+6xpodGCryz8vNeEssXceRfQKJUQB4NiC5VW/IOf9Z6RmhoPLW0oijdjm5
	 bblg4Csf9OvkHLTVokVcpPnutjNS5fqhd53A+hQkswtIzm4lGf7peYQAVhroVr3LcmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gozJz7os;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF52606A686
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 10:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF52606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gozJz7os
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491846221ffso11273637f8f.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 02:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796207996; x=1796812796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3yA2EZIGDPuzQxIGSh1xe9cTZr059OR0a8y2yx4h4tU=;
        b=gozJz7osCptnT+V2eU747Kc0nbWDuADfYsfnX4hmq1OihyJ0NhRoRB6kP3cuyKT3eK
         QBm+/YsDp9g0/b5RywPzeIN/FXUTsIw0SJhNhbHdY8yCla4smI+U/yC947eJSaSOl5qW
         F7nDHWVzbVfOIre1ZN+GYVAzZ7g5JRm0ONEmRqR6VAFoKkqkGjJPsf6uhQAhApFpov3H
         MKNP/dXdNNtCB2u8wybhziEfosQHtN3u0EFUqmQN06T4hfDIgIuVA2WbE9moi4UtF/K1
         Vq6BhUPJdIxiwFroZi8RTWnYBPMVuTjpcjVyxRLsUR5bq3haoTJDzUgR9g8ZTk9nGFgK
         jLKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207996; x=1796812796;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3yA2EZIGDPuzQxIGSh1xe9cTZr059OR0a8y2yx4h4tU=;
        b=qovYMNfGIEqXzDCSWHxuos48hOFAwqndHtc020TzOAlpSWJ14rUJS2L0164J1FUJKx
         RSqPXK3KvFmg5GUHSCjWlfP47C1GzsP3p9sfeb3nX34ktaPYdPdCNEkIWfuGrC+O109R
         jJStH2VajmwguT4E8WZUfUgxDnkzfZXOTbn2baSnS5CUDi5S6dVXqpUNnc7tYQz7/h0H
         WEGKH3RI1S0z6aHGtdgJC7OmQvnwF07cyGl4CLkDoeMv+aBPUPoBCVdr4iRyMBdn+3Ji
         H02QRlKIfcaQV2w3uLT4fiEEegqZESM+6t2J9WALSQipivZxGQmjJlkdJ8Ch3U7RiMZd
         Dheg==
X-Forwarded-Encrypted: i=1; AL+hErFtHrnm0Ha2Vk+32OygnWQVgxDoKeeJSsggTBbZJAmMyDI0bVWHGJiyJ0zCUmHzYAQG/V43/X4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d34rR6FlwPHa3a2eMyZr4ADxlfasK7J2aqsnfwB3P7DhiJqeo
	6CyZNHSW/j53n/SuKgzXpBiQ06Cul21UfuAx7yVRlCkQeb/b2OQJH3xuvNOGwiGUBVY=
X-Gm-Gg: AZFdTZdOsN2P8Pi4YWxZJD/RomL5qjN8drCrqB6yi/oxuYra4SWTLdSDbcunDOVuoEc
	gFCPDu3D347t5k8Xybodmusqmag2mFMT7dOjWGIW8CKvhU8/XOUjf1kVEWoj9rasGMYEF1SUpfw
	lZ71UnLrdRjEcinLpSvJaj1uTCcNYmEbF+661i+e1P+4iJHkstglLyYu7ZC+7CjyWf458deZFr2
	Ps245JTSMjlB3/uI/h6oMNIyb2koj/TTbrBs1In30wawc+vosHo3haRwDQMJasv6D57pfhqv1QX
	c6U/jpW/Pa379K6ljAW2LvcHbv3WaWUEuBG1BTypTRnc3XIrMlzT98PtHBBQ4yQ1XP/KuzAk+Hj
	lbqiV6lyzE8JFvDaNLnf7ooEYa338CxZ7fqr8pgVyvd/KluePptvj56bCrsl7qOpDVBYefpDYlJ
	FxFWvBPKlyDHlFrsDGfHQiBirr1ldsTtjSqJsIVQ+4iJJY7deDufmFfwEqb80mgs2iymUPy7Qu5
	8FfHpfTyzFNHtAQdRfTrzPhueIJfDUc926OD4JUrPebExvTea3HEOtJtzKvHXn1eIhY55FlgRYy
	RriJ1OCLjReqQPSeTTIE3ddGia0E9AE5MT5iqwamkggRx/BAc8A6qAgJWopmkCTrVvxYd8I=
X-Received: by 2002:a5d:584f:0:b0:4b9:8ac3:f5fa with SMTP id ffacd0b85a97d-4b98ac3f6d5mr46354431f8f.48.1796207996524;
        Wed, 02 Dec 2026 02:39:56 -0800 (PST)
Received: from ?IPV6:2a02:3033:27e:6449:f0e2:6233:74e1:8263? ([2a02:3033:27e:6449:f0e2:6233:74e1:8263])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989eesm75941695f8f.50.2026.12.02.02.39.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:39:56 -0800 (PST)
Message-ID: <500fbfc0-f9f3-412c-bcb5-978f341b8eff@suse.com>
Date: Wed, 2 Dec 2026 11:39:54 +0100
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
Subject: Re: [PATCH v3] USB: cdc-acm: restore the line coding after a
 reset-resume
To: Piotr Kubik <piotr@kubik.pl>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 Francesco Lavra <francescolavra@interfree.it>, stable@vger.kernel.org
References: <20261201164534.340923-1-piotr@kubik.pl>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261201164534.340923-1-piotr@kubik.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 01.12.26 17:45, Piotr Kubik wrote:
> A device that loses power during system suspend comes back at its
> power-on line coding. With USB persist, the USB core then resets the
> device and calls acm_reset_resume(), but acm->line still holds the line
> coding that the driver sent last. acm_tty_set_termios() sends
> SET_LINE_CODING only when the termios differ from acm->line, so an open
> with the same settings sends nothing. The port then runs at the wrong
> rate until the termios change or the device is probed again.
> 
> Send the cached line coding from acm_reset_resume() of the last
> interface to resume, which acm->susp_count shows, before acm_resume()
> restarts the URBs. The USB core calls reset_resume for each interface in
> the order of the configuration descriptor, so the control interface is
> not always the last one. Send it with __acm_set_line(), a new variant of
> acm_set_line() without the autopm reference, because reset_resume also
> runs in a runtime resume of the device, where usb_autopm_get_interface()
> would wait for that same resume and never return. Ignore the result, as
> acm_probe() does, because a device without USB_CDC_CAP_LINE need not
> support the request.
> 
> I saw the fault on my workstation while using serial consoles.
> Claude Code agent (Opus 5.5) traced the cause to the cached
> acm->line and wrote the first draft of this patch and this commit message.
> It also wrote and ran the test: a QEMU guest with the adapter passed
> through, and a USB power cut while the guest was in S3.
> Three other Claude instances reviewed the patch, the message and the test
> record. I reviewed the patch and I understand the change.
> 
> Fixes: a91b0c502285 ("cdc_acm: add reset_resume method")
> Cc: stable@vger.kernel.org
> Signed-off-by: Piotr Kubik <piotr@kubik.pl>Acked-by: Oliver Neukum <oneukum@suse.com>
