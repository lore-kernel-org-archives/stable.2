Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070740;
	b=0EXKGYU6wl95Axg6M1CfV1v08+xYoPm/E8IPJAJJpv0NtDR/TbuuUmJkngP9bRMQs3CR
	 W1FSHe8YuHNXh8mx4lHN8NFBhgsE8p/Hft39CVBnlIFsIbMkbCUx4yWj09gZI0+pFD2qf
	 yypbB4lPfbaBpDT0fI9xvJB37pKGFNEg+aOYNxZ10b9azKInES4HiDHqp3Tk2R4CiKr4L
	 Orszt1rmbK8Dg4naAZKsxLHoaalTN8RGTzwbHCMdewfL8Qo6cwA6UoWRODOUUrEawrDUA
	 N2QNsTsZ3/rNnECGYrKKajJB6Zl1RhUuUwl4GhIoYU64yQBHSbYYsu+uLvyuG4T2MLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=edT7oB4x9rpBedjL2Ew2/zcqpwkweHJtgBxKCEMmEp0=;
	b=HqUCxhHH+ksrY3+0zRxYGR7Jw+Gi0N6rWN4IoZdfjr6npmqroLJfsXjyC4KeE+ZdRIF+
	 hMIIWkJiZvUcnUKKTbj391d2afE2YLfLFlx17gFJbDV4g1OkcuirVj4oESJ7tIdsc6vIS
	 OoXuHgL2T7szP9m/VaSksbjFgHjnQ7jMqJFRrqmYXhqPSk+yb1bjrDU50a+y31CHWMagk
	 Tax6+1q4PiuSv+D1EAex3EGEhtyYgvger6YVj5pYi1cg4TPVSbDnJhMjf8FuVmLlOk+9z
	 FqTzAZrr2Fg2GW4EHuoYOaWRQYE0wkrMTbJsf2HGua+aYLQTkPhFDMTp+gIvjNUFUTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uH3vm64K;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E535606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E535606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uH3vm64K
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c516a192844so226311966b.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070739; x=1797675539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edT7oB4x9rpBedjL2Ew2/zcqpwkweHJtgBxKCEMmEp0=;
        b=uH3vm64K5cX5OpcePzACWWEDiBkpV2vcwLMbn8EfJSAc84UYvyjb5aOOgjar3lBxam
         N3/PrdbvDIx+oRkB6u1RHSUX0kjss88ZtHzO85ci5z0l/N0LgnrtPChTPLQBTtjGYpdW
         KWx0CKDdgOM1yln2IfEnlsSEDBcDzinMp0pmsKj4yPOBBEJbxbvqrWhatnhHYw2Ow/x1
         w76J3o6XnH3dzQvLD6CYT0non2CAgL1yzEOC9eA+ygxL/kGugFg9ZwWH5tBMwkg3CU4n
         4DKdo/OvAxgbXDOqLpRYwyB1BFdWq6zmsPGxgV6Bgyx5nbBhZcyiH26S/zi0q9RatrGb
         zsoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070739; x=1797675539;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edT7oB4x9rpBedjL2Ew2/zcqpwkweHJtgBxKCEMmEp0=;
        b=bHdhhxUElcBsZ+RAoCv0vtIyDD8o0NW+2e1zmHBbAag2spSc9PvFQGL3d8+1yFUoua
         2CPAPdmDr+jqAGKcd2uefQXpMX71cZz2J+lHC+czwL2xcbb4zly0H40SIutsnYw3eyfZ
         eeuqqAPFFQ/re0kQYEVg+vsR4gkGPasY2KKChmAiZqhrVjsoTi3OT1Xp50FmX82IHNz9
         guSEeT/81xQqpGvBKIiaQnjZpsZNJ6HDGFBNIK4TSnpCRZreJrH+zGJ+DjjXEx6g+Fh0
         pmI62Tfex5SapkdPVUMaaQd4kdXrQnd9B4TUziNYzxxNQkNAdTqNCoFTSRgjzcShVd/r
         uDRA==
X-Forwarded-Encrypted: i=1; AL+hErFauQ6+YfdAbQSF7tFX1qvlsmXzGogFN5boNClTvtCWIOXYjHJZXnYAx3NE2jcBXnCkSH+gYHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CZAN7z11vbpfX0CAwvyOst8hc7V43QcIezbL25df+5B7R73fU
	qyVdaSa93Vf0iQ+kIKg0D8lBAKaXdqKqJM2oHsisH1Nno5KsqVf6rFbC
X-Gm-Gg: AZFdTZewjYyNCRYqLB41NTFvMmAt5W2jRvV1d/2Zlj+XU2BLaSSntCct3H5B4QNPeEY
	mIoy89ISVDVqhho0WhRCJEIUWDD9deJCvxsO00I7Cmab2XHX6/cN3X983nE+SUrglpQUin8ZUOF
	51zmZs5N8xk6GSEU4TeMMWIp0kQsdvWmViWzggZGRWNiI1lCMrQi1ZSmReIU1k+GC+eULEjKoZ8
	GiSk5DRQAIPVV0yfx5+kYCsTGs3uHQSz3c543NOulaOUmvg7nbWNK4c/Ynr98TeAqWJAGnb4iTw
	nY1TXJEdn/21IBlYr7NAcJEk4AgLzI+W2CtCZibjXocTN2aZ16v21rFwYb8NTONTrL9lyzMjOWu
	UrelaYExH1R46OGEh14LXRPy+/PCe2qUyGGpS+qXIaYno5CiMg5hevF56e4wqceQfhpVbkLDIOi
	izZria9VUaNhwTeTNHhDK3EXBNTTh772ybVxi2xb7EJFzvzi3nZdcbVGJdo1lZIIuIjGrZ92L08
	Sq9EYjQ58qPvSmMa1bZWyBIyEGgWWTsP9s9n6R0VBoqOthrfcgPgmYVG99Nm92obrsWSyvSeAFe
	cxVxyHaWlByBCIPTsCBGZy9n8nCqVSlAlqdAIq5kZVxu/zKPWFTy
X-Received: by 2002:a17:906:9c86:b0:c51:24eb:e5ed with SMTP id a640c23a62f3a-c55eddca0c7mr85755366b.42.1797070738305;
        Sat, 12 Dec 2026 02:18:58 -0800 (PST)
Received: from [192.168.15.130] (94-240-0-2.lukman.pl. [94.240.0.2])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm180404066b.23.2026.12.12.02.18.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:18:57 -0800 (PST)
Message-ID: <2dbd8850-2917-4c7c-a368-9782ead5f5be@gmail.com>
Date: Sat, 12 Dec 2026 11:18:56 +0100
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
Subject: Re: [PATCH v2] media: s5p-jpeg: reject zero-sized compose rectangle
To: Shirong Zhao <shxzhaosr@163.com>,
 Jacek Anaszewski <jacek.anaszewski@gmail.com>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
References: <20261208011652.353-1-shxzhaosr@163.com>
Content-Language: en-US
From: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>
In-Reply-To: <20261208011652.353-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

exynos3250_jpeg_try_downscale() is called from s5p_jpeg_s_fmt().
Please make sure the latter never uses a zero-sized rectangle.
Perhaps there should be a per-3250 variant check right after the -EBUSY 
check. Then at exynos3250_jpeg_try_downscale() call site it is already 
known that -ERANGE won't happen. IMO it is important to check early to 
prevent any changes to the queue(s) state in an unsuccessful call.

Regards,

Andrzej

W dniu 8.12.2026 o 02:16, Shirong Zhao pisze:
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
> v2:
>   - Return -ERANGE instead of -EINVAL for an out-of-range rectangle, as
>     suggested by Andrzej Pietrasiewicz.
> 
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
> +		return -ERANGE;
> +
>   	w_ratio = ctx->out_q.w / r->width;
>   	h_ratio = ctx->out_q.h / r->height;
>   

