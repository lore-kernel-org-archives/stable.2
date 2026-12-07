Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677352;
	b=tYJPdOHGPyw8bxHsvRDpf4LwBfW3JApaJ7xv0YHA26oBHsIsGmrKbtJaUR0p8bx6O/6+
	 1xbG1O+mpyJZF0tDxGgPH8BZHHiBwliGZQ4Q9JaKFi5T0IV+DNWAv1SnPTKbFRBxkL9hx
	 s876o4rB9c5IIk8+ms3nHkD/01M7v+uCbaS42hVn+7F8N/mKM6Kd7DDsZMKJ2yz1m5bzT
	 G2Lp+JXxaoHB+6KwvNzSE3zobCL9ZTIOE9aKu/R5ZxF1fzLmjf8yUBOBteX0cHJ9nYnUH
	 WU2PCT2ChXcSnXHNbT5PlF+Bv+tgp8fP+Tr7H6x4b+0Y0Og969DOJhaUUFjVrzICrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QPWe5vqXVRkT9DMwEr8OpibR4unoCmqHypONYP/GAoo=;
	b=oz5yufVeb/nfqWPkUYwlsEXff6G5afnIJvFosxSFE0EgPRXjIod9GjctpQoAv1IG6TPB
	 yEDE07nVLp2+BlXhPqa19s4p2d0ZHSWuYObMXLtzd5hZucQ6ubqddiXqinSby6LV0sPXG
	 HuFVrBubKfq9hx3r5vOCnymlXQGMBee3Iw3J4IQWDGN1enmvkNZjvoLYfEKftxsFqew63
	 +8MGeO5TFXLp4fmoRt78c3M98Lhren/nztD6sO5utpcHiToLvCjVXccGLvknnqWwXoKHy
	 uHpjPnVZh4oNRGciSsXwGxxUxJjHs7v/8udUJBPES7EAAAJYbe4xZx1Jp7X8STXU5Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xy3f8GQ3;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF58606A33F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 21:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF58606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xy3f8GQ3
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso4751246a12.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 13:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677350; x=1797282150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QPWe5vqXVRkT9DMwEr8OpibR4unoCmqHypONYP/GAoo=;
        b=Xy3f8GQ3jAZ/9BXGygFBlMMEGzdR1auF4l+cnA1XuNTq5qIjYcv4RyB+Zv2yTXF5Tk
         PLbhjp4cisq+rLwjVmSNJPZcG8gXxcQ+vus95luYBklm/mcWKyrfmYagtvRYMfjHy6Jn
         XWFSW+WUtAiy2rVt4qTD81VqgA+NcaWmhmQq9rdvRarWUhk6kDjfbLzDKw+lIXY/dzkk
         hod9YdaKPxyVgVgYmrVB15tB5GDy1wfGmxEFGoz2QODPvUEmi2RNxLFMJacptN5TAfrR
         Ag1WR7RAnZ4sdudo8wa5BAFCivrqd4a/UZveUyZ6nMSb5XMJDqkZYziw4em1HozKpnlH
         t5Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677350; x=1797282150;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QPWe5vqXVRkT9DMwEr8OpibR4unoCmqHypONYP/GAoo=;
        b=IuC8Lw6kPvmYRjplFe7vAB5YTOKCvsVVRYTpK6uBHyUXwCl3FHn+IeAdIhWoXJGU04
         YRM1TQcErq8vfd5Qr7sY5Hblia0Li7v6ek2RHRzQt1NxRiZ/KJcOsDVGqetXbbaHgcDM
         UQnG7gaCPsKylytQ1x0q8RxttC/Xqz1k0r6Bp/UTW0wfVh2SIGvJ4vSQMMHVRCnQ0o4G
         weyMIGVAbUYhx3TOnLGVKDHrPWlmfOuEJ68NIgNqksqGHlrKUr1dLz0qHm95WaOwoNRR
         Kx8S2ovefuBv7W7/kDQeiNVzBmt3yvWp9EGIuchMCe+6EmdmzWq9Nb8uzZzcwvqSQxKv
         G/hw==
X-Forwarded-Encrypted: i=1; AL+hErFpj1Qvn3/QFtJRvq5BaEYKhsRcTK4HAdABXmNh2bz7Qn7Ea2N2WAk9abeRS1+87mR964cY0I8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGASkxINd2N0ogxg0URX9aeKjnYn9vcRjAPZ4bfaB3YyplSl/pa
	RGxc6tsh8DPz/S+jNF5DrDNERJ6ZMm9XixEZ1JBrEntxJTNRbpTRmrXg
X-Gm-Gg: AZFdTZedsIbJup1ORmw3lZVS8Ibaa8J3H3QMXBXe20NTbC+T8FxlEv3RjH8pwl66zVN
	aS1xdSNMWbXcD11vWwT8KJ48uSTLWbTyqs2G+j5iVCzmJy3gyFtatRP0Ar1E++5lAM/FiM2ghO2
	vb7Tk0esVxWw8byJui6GTT/HGEimDWPNOeCyn+C47FsiGrkKWUpu2o0Hxr/nZJNKMUoEZwXAHvQ
	dMk4nD7IKllOp1NjOqJtQ259x6Yu5c+H4yR1BrKOezkLk1q48Bvz0nMql7K2QgREq0+WY+YiKEg
	o8JZebFDA2aVcYUea0bs7XqLRt1qncZMeOGcJV/txuqhn1pfe6i02Z7B8hODO0UbFuWJ4j+3Mhx
	1bH4xIWKqPJM9EheFN/FKUIy45mYcL2FhwqIBRJsbAq6+eao+1+w0XOoIO19qTi+fqfw1G0Yv6m
	yp50HXLioHV+zJAVKc/JinVFXu3VVhospjv3WrUEcWBLQloZ2KIFJmNHnwH1SVVWUap+sqJ9QUt
	yvEh5cPKkYsWdAmGa+6hqUvdiq1fzlD9t+Ip0c6/ILdHkGneOdO1cpMJMCC8W+nGpluOfYdJcrr
	QjAME8KB9Zz5NvqCNhycDni6OjrlXT//1VQKENrHoXVa/Rb23lf4
X-Received: by 2002:a05:6402:5188:b0:6bb:ea98:5111 with SMTP id 4fb4d7f45d1cf-6bcc0c622f6mr7018825a12.28.1796677350054;
        Mon, 07 Dec 2026 13:02:30 -0800 (PST)
Received: from [192.168.15.130] (94-240-0-2.lukman.pl. [94.240.0.2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa2167sm3334930a12.11.2026.12.07.13.02.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:02:28 -0800 (PST)
Message-ID: <11086147-d0d1-499e-a943-e56d66ffedf5@gmail.com>
Date: Mon, 7 Dec 2026 22:02:27 +0100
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
Subject: Re: [PATCH] media: s5p-jpeg: reject zero-sized compose rectangle
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Jacek Anaszewski <jacek.anaszewski@gmail.com>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 stable@vger.kernel.org
References: <20261205012452.160-1-shxzhaosr@163.com>
Content-Language: en-US
From: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>
In-Reply-To: <20261205012452.160-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Shirong,

W dniu 5.12.2026 o 02:24, Shirong Zhao pisze:
> s5p_jpeg_s_selection() passes the userspace-supplied V4L2_SEL_TGT_COMPOSE
> rectangle straight to exynos3250_jpeg_try_downscale(), which immediately
> does
> 
> 	w_ratio = ctx->out_q.w / r->width;
> 	h_ratio = ctx->out_q.h / r->height;
> 
> A VIDIOC_S_SELECTION with a zero width or height therefore divides by
> zero in the kernel.  Nothing validates the rectangle before the divide.
> 
> Reject a zero-sized rectangle up front.
> 
> Fixes: 3246fdaa0ac2 ("[media] s5p-jpeg: Add support for Exynos3250 SoC")
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
> ---
>   drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
> index 7670cc7..2e8e13a 100644
> --- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
> +++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
> @@ -1703,6 +1703,9 @@ static int exynos3250_jpeg_try_downscale(struct s5p_jpeg_ctx *ctx,
>   {
>   	int w_ratio, h_ratio, scale_factor, cur_ratio, i;
>   
> +	if (!r->width || !r->height)
> +		return -EINVAL;

I think -ERANGE would be better here.

Regards,

Andrzej

> +
>   	w_ratio = ctx->out_q.w / r->width;
>   	h_ratio = ctx->out_q.h / r->height;
>   

