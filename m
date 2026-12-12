Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081829;
	b=KnAjrXkNIJToJqI13jNJECcZ+ucnJDHO70Dwqxh9JFmjBft8r86gYDXpH5wYS0ANfqGf
	 1SPKZEZfcyZs5yaukvnMGbs+jhV1D74UlOUQ9BcoHuiOTb4gREX6gzv5jDJucL4JfHvZx
	 x4ju3BxikgIWcapOaPzgJ4qeEUr6s5LwmebeGP109sA+CYBQIE9Xo/sUAwUDT8oVz0YUa
	 VsDHjJE7XsQxKEhq+pheskkfFZEvJ+KLv85wn6XR52prOKCSDgbqKENy2tOabP8WMYS82
	 0uGUn9sjWmKUXFHGCriwZZWC3RkL5doouJIW/uMsihogweft8tkAMJg9gV6o0rxEMrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=cDNxvl0K2GyhM89vjgqAqlx7KurvZGD5iE8MWYsZu2o=;
	b=22/fCGcQl/92wO+CYHrxBktMu68ww1nQkKNztC/Wgy3+7ZeVg0yj0SC9EhwmJikI77S2
	 izkCLTWiyd7gGOT/tJvRav+ffKywj5uwUDBWHRKqjkUrzw28QgmmOse5CRF0hKQoMvT/4
	 XZ6C13SpHyGYUTyLYmoiOpB3S4MdL7kIA6DgNccGeXUh9armFUPVxJGTDsKslLW/M8XdT
	 DPKDJdxYdVV32d0QWSda2Y/a4crWN/FUWzsxEokvvkzq3FA6xKiSITvZadRo3K1Oeg3y5
	 F70e0gJ4hhOb7UdzJC0syj2mgv8Z0+mWJOqFLPBfW79zyNLvfFb8k4u9FC246fuow9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqp5HTxk;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A781E606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 13:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A781E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqp5HTxk
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso788596a91.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 05:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081828; x=1797686628; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cDNxvl0K2GyhM89vjgqAqlx7KurvZGD5iE8MWYsZu2o=;
        b=Aqp5HTxk8SWacp2GFpbuIq+rz53N+aS9I333Bmp1nQ7SHqxhMhwvjcqrE4LtJV+Da7
         pEt8y9hySv7QcxVYINRYSzCqU3GT6vNg3/h3ODj4p6UcMf76gS4p4tjx7Cng4DOnw/8R
         R1cUxKO61KCjfWtgsSsa8xEdqLhmbAMGdZ+TPV2Pf+UHgMmvFnE6a72Ryn9D0QnyFK0e
         2Ozy9WnZ37GFL6JwPoY1uB8JSBvyS4zbal0/GsKDVr+upNie5iFX7hatlbNZf+wTWUot
         KttdtJ0Bd252aEbR7jngatuKLVK+/kbjTJ0n4fexg6Hz4WfYKXARY06e1MDKzBO4HpXe
         IOiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081828; x=1797686628;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDNxvl0K2GyhM89vjgqAqlx7KurvZGD5iE8MWYsZu2o=;
        b=l6A79Sg1gYYSEX0jtxLti+7aJFT0S975JXFzf5fIq5CX7MAoPZHlEYNtRjirw3i1/D
         NtKnPwBCg4tSmE6pgMea+eOI3Q+rTT/56/cecK3hbjB/sRqK4ICHYovP90u4Q+4bnIW/
         MHpX61/m6VnMq7hbIJs12gzbgoW0UETnmfh96ua9ugw6nU2dn/zodCV04iMc7UQxecRv
         PbSWGXlgqQAbzg3DZwlBAcbDbGkCpwcY/FaWiT450LliHS5j/TndYL6n1lOtmIJPTXAf
         e8oGJ8FgPCrl6KEBjCNCibYepyYJx0VKrgJHEVVU6AW6Q/QIWVkGojmtxZw/xq6n4bnE
         yDqA==
X-Forwarded-Encrypted: i=1; AL+hErEGEgnQ1QQq726kmYrRyU1wQcYAWAlafkmboiw2cR26cPkom4OJHjh8xR+LNRlbvIiw6yOPDeY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQGTQoOPJwR0pAlWfaBLFv2xWHZiD+jU/5F87fItELGFq80+q0
	moNCZWGI5XbbziuGpPI+tjOAEdBnUkyVY8wHFGZ0tJuo0jN6VSoxv17B
X-Gm-Gg: AZFdTZcBfFWd2epb8TgghfRasepm0glaDakFwJ2tJOgtiziq5xFFsx31UMkoqIyl6TL
	0YZjiOWwMlAiMtkZspFYc8fi/dVl+8NXL0D08I01gFHHbhtVQpBBGL6qGAovLg7A88bzVbpPVEu
	OEEBoTUuR44kpSWHW+bZUx3C0tpnSEwBnxZLTnhQTDZ/6ANn+y5oZ26euCtxYZmqT0uWZOwq0Gu
	HEuH4WqnVzsr3nWgK8OkLcImYPuU5I7G9Wz3CMxQOVi/3Z2/ntHSY+bXQYRENUmrWI8LBkfBNvO
	q1SitsTyeeVFHyU06hYOJ14LWHTU92tyW2oV3Lb36bmUNtFzJPnpV8ItPAsV6F2KUoa9qeU0dMX
	NgUCTpmGyhHX/4PlMngWp45n0OQbkZdo8BBcnWNgcX1Fsw2B8X61T/uG7FlXfS7zlxs6e3hjvH7
	ceGRxOwwmV75vcERT9QLqaFtKtncUEp7c9nxMlj1n/zZ13PSu8PUk7OG89EkF0+sS6WvNACcPhp
	Q09TD/IWN6T93d3iQweHGnVAL2vD2zlQozOraOsLesULzUpRBMpVe3Oij+pO6J0OfxhpxeC7NWK
	6LigC0ggRInmCcGmN1e8omjWyMANFm29J7hS2P81UcykO0KNV0qcoW/V1jYnN64suJIwqN1Gtx9
	hRTTY8yMIokhGftijjdjxxglSyJgWCgTcSdI=
X-Received: by 2002:a17:90b:4ecc:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b8e9d2be53mr645260a91.4.1797081828060;
        Sat, 12 Dec 2026 05:23:48 -0800 (PST)
Received: from [192.168.0.102] (128.225.212.35.bc.googleusercontent.com. [35.212.225.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm236568b3a.15.2026.12.12.05.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:23:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 2/3] usb: typec: ucsi: gaokun: Validate port updates
 before acknowledging them
From: Pengyu Luo <mitltlatltl@gmail.com>
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 platform-driver-x86@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261205002923.1370-3-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
 <20261205002923.1370-3-getfeus@gmail.com>
Date: Sat, 12 Dec 2026 21:22:21 +0800
Message-Id: <179708174100.96393.11764144456235713079.b4-review@b4>
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 09:29:22 +0900, Lee Youngjoon <getfeus@gmail.com> wrote:
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 8b322ec4a6b4..22ffc13c49df 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -274,7 +277,7 @@ static void gaokun_ucsi_port_update(struct gaokun_ucsi_port *port,
>  }
>  
>  /* Return a one-based connector number, zero for an empty mask, or an errno. */
> -static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec)
> +static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec, int expected)
>  {

expected what? If I understand correctly, refresh specific port(idx)
or selected port(idx) makes more sense. We can talk, if I
misunderstood.

BTW, in the past, we used idx as possible, but we mixed num and idx
cross the file now, can we unify it?

> @@ -336,9 +338,9 @@ static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
>  		return;
>  	}
>  
> -	num = gaokun_ucsi_refresh(uec);
> -	if (!num)
> -		gaokun_ec_ucsi_pan_ack(uec->ec, GAOKUN_UCSI_NO_PORT_UPDATE);
> +	num = gaokun_ucsi_refresh(uec, expected);
> +	if (!num && expected == GAOKUN_UCSI_ANY_PORT)

As I said before, I hardly remember the hardware behavior. Is there
a way we can observe the usb event with null updt bit?

-- 
Best wishes,
Pengyu

