Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081817;
	b=DGTK9M388sEmwXWb1WKFbgOc7FddalhyM/JelyZkCEIJnhoVzEjckbx1vM1uis1Y3Yqc
	 NREIdPM/iYScDnjwy0/xVFqslLdaFmTKONfcwv5a64UslXDvY+HdLO7B1lgH+XCg2vInE
	 +ZeVk6og3crZrWKQKUH5XqFlGIrN1gAeUVf3X6vzt2HYaY/S6zKPcQQAd36ZfQYcantMw
	 fR3TmYcqeAyZuzjhd0ZFkVT5ku8/cLxRyjRkdgfbKkodVUS2iKbtWtgVc2Jl3d6T9sjQG
	 xut1uPQSk6U1oASZpGwNQniw68gtQj3RHxym8Si9tnFZFsitHoX53inWHv7OvGrrcsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=1hu4mSy9Loc3LTs+sSR3UHnFMkIO3LRzNa7KZjqKO7o=;
	b=Dw+DWLjZzaqjeOtObmIIElOFssDDvEE4z7tPLPDCxOJxApyJ8P2OKOLlkwQczlBXvaOQ
	 RGq5KY7FF6VGL/6RnIhzzo00+9hYgyp+JLwLfdhsiKGS8CXxQMN11214xDwQGbvDFg4jn
	 uulV2NlmXlE//8c7x3tqFGSFZQ6a8qNuRX0MYeKc7+3IpXUoFz1EEs27ubiFCJDvuO0+F
	 JSbPE9tJumZL98iWrtQs92yiRd0OiSA8UbngDzrABV5cOFvYBWfwGWQ+g/oRl513YRa/k
	 NpJIUto3S2DrJPFt3YyWSTAUZcpYd0OwLQz6vxo7B9lcDtTL4HVqQUu9bCp09fssxGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sl5EEOhc;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0185606A327
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 13:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0185606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sl5EEOhc
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso866507b3a.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 05:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081816; x=1797686616; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1hu4mSy9Loc3LTs+sSR3UHnFMkIO3LRzNa7KZjqKO7o=;
        b=sl5EEOhcuW1w42v418oE6oXAH76mcuGOeS0eO2YejxW+s2Go4wUVMlb0H8G8S2rjhI
         3eSYf4UjtIXIto3OPiupkkB6UaS4ON+iomDDA5zokngOmfPG3Qwm3CCWLKL7iE7i1qqX
         ECML0aVPvoKC3zQh8kjfm2U+hKJAGt2tNAjGTSV/wVvY9RkGVCurCArphdVK1BkSp21x
         lgNRdAJjPA6B18z45JY6cdMfDEaf13nkSs03Mb/UuayC3XrEpWlQ+igyqxnssfM9jTjR
         CagJ5ud4mrDiiidHvdIunVVcyvSFHhvMzrESotlMKoTlPCgmxaEvt6TY2riZ3DCaOYpU
         vr+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081816; x=1797686616;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hu4mSy9Loc3LTs+sSR3UHnFMkIO3LRzNa7KZjqKO7o=;
        b=MKc5atqgx8kgwlXbEO7hQBziqrHcPEhPDRdvNhpXr/nza3WBRGTZvzXvokOiuRGC4F
         CMXOO9fnl/9gpryd+TEWrsmA9/wy9yzf+XWBMa6JfwmW68gtpWMzOBfDYcrTCvFr6uGd
         31kUN47lEapSasXicDq357et970XtqFJqjZAqGTCxoi19o8p4Z1PorYytunX+PMs1Ltc
         dl6Cl5J22KQR4+fi4z44c85+zCNbI1VmaxFZsbdACSRht5/Emik26yyPlG+esaKS4p7N
         NThjKNdk4AbvT9HKNEwtLwQN7u3btqA0n2NgAZl4wm5fVcs5Usj0UzZLB4ofh76XaqiE
         iQVg==
X-Forwarded-Encrypted: i=1; AL+hErGkLY/WIPeb+Z+sq5Otd5BbtUPk///VNPSTcSYaAfI3zYynryKMV6cTDfQIFsTzV9vTosjC14A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEVAzp86gftWsCJYb1G48ZgwHtYq+WgrD2SulvvLcyxXvqAhW0
	cods2BhGcA+1eVCoWJF1iaEePNlL8fl6rtjIda0xManxcppiRhkj1UU5
X-Gm-Gg: AZFdTZeA01DBtTk/l67tn7gzjQZW11A8LvkTRbdbwJMov+2CtUDm9YBTbkEpEKy37zm
	IP0rTSTsWUtPApO1cI03sBX0YsNQd5a8m3iP6ja3odVMS6BKp8oVjSydCSNxnRydnp3CmQhq/19
	iFXRO9XiiSMmghDdC3CEzHLmciIUz2CSfxx2Fh+QMjZZRq4Wd1YCzZhS4ifgNg6MOYc/QNATSAn
	+E7bmRtplVhBrSyumILPNwBGRiV5CzNTmQvW6f5KaJLF51vZgU/5adiAmIvqk2MWm/8hz955gi4
	GakJQKN9crAoFIBNUPJuEI7TF51tdCRF8ORGo258nVBvfavqfLkBb9txufNNLs8R9LpqSELgKm4
	uDwcQXeXuFjQpGQFq3Zfc6ibvSJe7p3F4P6dOqQ60MJOOwQucXJXIdzfjYZ8k7IWHkcjRfMs0MJ
	tRzfb96H1WBtIUK9shM18FdTrm5I+X96gfe+XlxUjvJPg0jq9h9C3tCLo0Bq3eiNWfLssAOBxzE
	4giYccCzKRB0xNM5LGu7D67u5aoFQaEpN5LWdEox3mY5NjvWu5gmO6xSNbySj6iXJNLgASgy+Iu
	MgAs/C89AzPSwf/GXwFieeI7LKlYNGYnTrRbhRnxiIcU9tD4OfjzeStpA/8KAtEh+NQ90JVkNOm
	PNgkO7loTw4ysRl2OVh4khqqSw1POR0bxfxA=
X-Received: by 2002:a17:90b:2648:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b8e0696f46mr1375222a91.26.1797081816148;
        Sat, 12 Dec 2026 05:23:36 -0800 (PST)
Received: from [192.168.0.102] (128.225.212.35.bc.googleusercontent.com. [35.212.225.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm236568b3a.15.2026.12.12.05.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:23:35 -0800 (PST)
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
Subject: Re: [PATCH v5 1/3] usb: typec: ucsi: gaokun: Return connector
 numbers from refresh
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
In-Reply-To: <20261205002923.1370-2-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
 <20261205002923.1370-2-getfeus@gmail.com>
Date: Sat, 12 Dec 2026 21:22:20 +0800
Message-Id: <179708174099.96393.9216386841992281434.b4-review@b4>
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 09:29:21 +0900, Lee Youngjoon <getfeus@gmail.com> wrote:
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 56f8bbab95c2..8b322ec4a6b4 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -326,18 +329,18 @@ static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
>  
>  static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
>  {
> -	int idx;
> +	int num;
>  

Please use port_num. Then

Reviewed-by: Pengyu Luo <mitltlatltl@gmail.com>

-- 
Best wishes,
Pengyu

