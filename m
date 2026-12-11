Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970254;
	b=OfxZef1iLmuHBShpFI69Jfz8QrQfgPVsDpPVJlQk7x8WMyO3bM9xoJpNuKoDdo2bcU3W
	 rDiXckk5aLXnwzy9BED2icGJ5pp2L8g5YMYmV5qhwkUmaI4cjNzIJ7RVh0IG9VaDr6MfA
	 BfkvsHveufDuycmjfQzWccubbkzfZlYBoocnCv+t4BvhsHKO/ZzjPXcbHHC9qSGbQB+Y0
	 SEanHQN+U+COU+JdvZqwOSmdMYpMlQgfoQEotwT8eEH+iYXdiwpPN1+gMjBNTE7zuMNWb
	 Ukal7LxijcmdD78OnvKTF077lNOE9y0V6g0G6QglO4vYYUJuaGDL/RoCsxLV5u6M+LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970254;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tUsTynvn5c23AM1p8SQVPFAdwWExplVvd+3X5ZoCHa4=;
	b=DhxYN0Se78V4QKUNgQuOkCqlF90huQ+DA2Sexgkpisfl0Miygeokz+dIbXQdRZ6wyTs8
	 WHrB+96CowhcQjS3N4Wq+2iDnLlvX1jxYMi+Vj72E2mHJcA4kxUQ6Mad2pRiFM84DM9IN
	 PjW9caR+U/IjImxs+3tnCd4ftBhB1SHGkJ0XsZWVDvV0d6DzSx1mfcL/KQBVvPcNLFNxa
	 HHd7+sDyDFOmBJGpLO5IS2i3qyqDiVN9mdA1wsOnriuCfd+1oe/9ZhrQ6mC72U8o8XfI+
	 YZ2bPFutPcDURTMUgUGL1nioZBqKtj5q5IQoIQKorC+51YFUaOuIKtQb6QG03P33afg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gfCnRgor;
	arc=none smtp.remote-ip=91.218.175.215
Received: from mta0.migadu.com (out-215.mta0.migadu.com [91.218.175.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCED1606A681
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCED1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gfCnRgor
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=M+9JWfqlVQJh1jdhxoqrU5ewBq/OM6UEjyp2f9G1gMI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796970250; v=1; x=1797575050;
 b=gfCnRgorRykvbcbRighw6Jd1pZ247C6brXSnqYTAkVEFdmNRZwcbbA+li4tkrZNl/Nq/se8T
 fYB/mN1bF8bjvtc1J5RKgffoO39MNI3+6LscNxUjGUvePa16tZG+eQcnV1QhSuoqWGwFYhZdWeR
 W0Phg+w0Cw90gu/NV8tAhv/M=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f10451734f8c5cab;
	Fri, 11 Dec 2026 06:24:09 +0000
X-Mizu-Trace-ID: f10451734f8c5cab
X-Migadu-Flow: FLOW_OUT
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
Subject: Re: [PATCH v2] iio: trigger: Initialize pollfunc IRQ to zero
From: Siratul Islam <siratul.islam@linux.dev>
To: Chi-Wen Weng <cwweng.linux@gmail.com>
Cc: jic23@kernel.org, andy@kernel.org, dlechner@baylibre.com, 
 nuno.sa@analog.com, benato.denis96@gmail.com, linux-iio@vger.kernel.org, 
 cwweng@nuvoton.com, stable@vger.kernel.org
In-Reply-To: <20261211000816.2455201-1-cwweng.linux@gmail.com>
References: <20261211000816.2455201-1-cwweng.linux@gmail.com>
Date: Fri, 11 Dec 2026 12:23:56 +0600
Message-Id: <179697023644.4241.1093094121794209048.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796970247; l=1429;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=M+9JWfqlVQJh1jdhxoqrU5ewBq/OM6UEjyp2f9G1gMI=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QBTVxf/VKO11I8gMpczht4crIWbHEnMRXvjD89wGxxKzH/7/idzxFm3pvzSZDVrOhxVtkyQn18O
 y2cjH1h/kWgE=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

> The suspend and resume triggering helpers check whether pf->irq
> is positive before operating on the associated IRQ.
> 
> However, iio_alloc_pollfunc() leaves pf->irq uninitialized until
> the pollfunc is first attached to a trigger. Calling these helpers
> before the first attachment may therefore operate on an invalid
> or unrelated IRQ.
> 
> Initialize pf->irq to zero when allocating the pollfunc,
> consistent with the normal detach path.
> 
> Fixes: 2837efdc7cef ("iio: trigger: allow devices to suspend/resume theirs associated trigger")
> Link: https://lore.kernel.org/all/20261129001728.41b338e1@jic23-hlaptop/
> Cc: stable@vger.kernel.org
> Signed-off-by: Chi-Wen Weng <cwweng@nuvoton.com>
Following the lifecycle of pf->irq, I found another instance if it where
it does not clear its value to 0 in "iio_trigger_attach_poll_func" after
attach failure.
But I won't ask you to change it in this patch. I'll send another.
>
> diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
> index 1078ffa8e06a..f4bfcf470713 100644
> --- a/drivers/iio/industrialio-trigger.c
> +++ b/drivers/iio/industrialio-trigger.c
> @@ -386,6 +386,7 @@ struct iio_poll_func
>  	pf->thread = thread;
>  	pf->type = type;
>  	pf->indio_dev = indio_dev;
> +	pf->irq = 0;
>  
>  	return pf;
>  }

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

-- 
Best regards,
Sirat

