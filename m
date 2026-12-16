Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432320;
	b=u38RyFz8FvJR40RzK0crBLI6zVogejGCLQ+rdR0MsaahEBuhnId9JTK6gNBZn6WDVOnz
	 KIU9K3jp0bDZpgv0zQb82vfikQMdyff41mDYSrYHeUSplKRStZpU78lfVpb5+DXCbkDat
	 iUj2LZLKM+IJvApRvQYfS57sP2xPfo5Ba5/nCifllRRk0qrkNAenGEblS0I6ASMK1c8jO
	 cMQEY5PoDHy9WL7v63FG6N2lZYXs1mqLrr3+NRDcwmGewUtYwMBacCi6/ZDVceLXf4IAV
	 0Cdxzl9aY7FPbN1qrUdKVaUaqH8fmpPnUrBxyGnu3HFWiA45MIw/G10oUtccJfjAgJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432320;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=h5/4Vi/z1h3steOVUBk9+XaoU5ExSlusZD+XX/O0WT0=;
	b=oW5Qdy7OvximkhEs/OIm3hvldjwB3GahU3jzOx8ihPBRHlSUFF5Y7svg4sdsC8OgWBdd
	 ZOFCvddBwvealsBmmbrJrfXTBuR78cekyAAjdsqQnYqBnzDqudPyVtLjB+dVY0S9JjOsf
	 mW7Suc9nKzj4gfW1dyY6xQ7kkCNmFGU3h376NJDjpdylCmIb0UwjpVYdAEIrydJuN1z+5
	 ABPIEW9gInZDbI1g2oE+TeazfSkNQ1h80/Lmh4oqIzErbxIP9sQCv0TA99Qe1TWN/Jx4E
	 HqSNHnszAHkYuCWkhMgaRLFao4e0JL4AM91RI4Vj9xXYpuJz6wzGW5H2xUty8p++gjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squebb.ca;
	spf=pass smtp.mailfrom=squebb.ca;
	dkim=pass header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=EE4YXTYZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XYCSgl8b;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F4F606A32C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F4F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=squebb.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squebb.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=EE4YXTYZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XYCSgl8b
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfout.phl.internal (Postfix) with ESMTP id E912FEC01BD
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:45:18 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 09:45:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797432317;
	 x=1797518717; bh=h5/4Vi/z1h3steOVUBk9+XaoU5ExSlusZD+XX/O0WT0=; b=
	EE4YXTYZzsxK1g/hz1dfp/qVGcIKIa/e+XgE85azSGEeNGKVm90QXLYRamDPZftu
	ewtMQIbG9la99KLaBCxaS3TL2J3WLsuwj3B8rnYpH32FtyMBgTORv+Z5UNJydzLr
	X3X4N2hN1f8BjsE0f7vVUMmGmgDp0VMVwLzyQKAwpsfB+2PffUC9WVPsOWXppu+9
	sQClUkAz2WNVA4vaV637UbN/YlW5ZBOX5hJvSSJZa9crtFhmXZHlQin7bv5X1VJC
	Vt0pZ8Mh4r/u1nhn3XKaOPKROfUeWp6H7TQofXWdXA7BugjyR6OuWbrpA9YnYRwp
	TsviK2miTO/3bEW5ja4jzg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797432317; x=
	1797518717; bh=h5/4Vi/z1h3steOVUBk9+XaoU5ExSlusZD+XX/O0WT0=; b=X
	YCSgl8bJxUGiMSAzqpqP4+QNR/rUJJZsqJOAEapNLdpHa8XEsn9iV6JYti7xqTqc
	tO4M6nWkZwjqEY5tQ13c3i6CwT8C9fwS7eVFxmH5CQwZnE04AZ/loQDtKVbmNHtq
	E/Gx/aVMTuqL31oesVXwUD9FtI3n/Fq68OR9v59mIr86yXtwk6ZXuWcXsqCFIxLE
	F2ZYESER795G6TbJ6Gm3ZomIoCcAMdEVf9bIuudkPsW8cljBVZuQkzQLQlHtoJyU
	a/5FG7RxzstnzZ6G8P8KYx39ulncTLBKeDmNx6olVa/PPHPrWxpk9bZhnbgwTzXf
	OK76/ViR+2swQ9TBYlTMg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797432317; d=squebb.ca;
	mf=PG1wZWFyc29uLWxlbm92b0BzcXVlYmIuY2E+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:jC7Qy/XmbnPbYQC8NHaQmG7h+jDSuBWex/t8JaiAmXDBw+d
	ErXA+W5VQ6hX0vVqvZUDPMkV+0fqSO5wDasYh8ShkF20Yz+09R6dh+9HwyFqqrpr
	7BvuN+uRFA1OR2gu+/wgCUHV8iXETxrROHUjGORMJ5Q8W7dALedT4M2NSFyjmx8r
	mkEJTVaziRZ127Vic7NrtkNuD1ut/wGOD9g9zQ7X1rAG2wJRgraEkdwDERtQ9bej
	3JPUoaoO74dj4HYSevX7z+zg8tSbUT5Q3JAyOHtsncsZo5BgAP8bkduwAeDxrE5f
	3GDEnG1Hg4kSy3Jp8jO0EmNv+bD4plMRZEmGI7w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:8SwUJtH1Mo8WOSXabeCklqtAAgx7DD8K6TnMQpbwlag=:f2vM1I9r2DlIZPkJcSxPJZjb41ffanYDa+3h02eheyM=;
X-ME-Sender: <xms:_aMia9N_oVs4j8GfpEAT95avP0jwvRt-WuGAJuDVwFPV3vU-nwCBwQ>
    <xme:_aMia6zSrcjXgTC8TQoC9XZas8sX7JfIYFMdw-vbZ6PHnQ8zSoDZBXjjDX5UKVwuj
    ZhSXjhs_qJuhMck-BE1vTZ_VesXG1cq8cb8pQ639x9b0B0uAzkUby0>
X-ME-Proxy-Cause: dmFkZTGZ/JH7nihlGqa3eL+pz4exnIUZjx+8orS7nLxb+pNQRGWqOb/qJ4twPAgq+t1JDb
    6FW7Y9zlGT/7GYTE4dIoTjJwdIO5SSEMipLgEBgzTiT+6DsmFfM4QJIJ6vGF7n9+xSiSSi
    Z6v4cE3DAhTxwqRHCkTeuVwMqlKrW590sujnkBWJJ3/qCcFuqrKBs7iAJMOskysf7U2IYo
    1wm0oXRo20xaW4yzeVwU83VjwaEzA2Cfktjt7jByE3q+P+YQwsYtqjEmwiY3IxzuEeATXY
    yxqTkGNGby0zMSWkFDfny80NBFDfQ20OP4/aLSLoRo5qrJ5VeWjZkBalldWsuUXrvxK1TQ
    74g7wr45+V31ZZRe0QVWKdlv/x/x8HS0C9t4ULQIAHDW0PiNgm9SCMxSQ3G4OAK0QbAqpd
    FUx04d2Gciw6iOg9AkfLXBtvKYEazhqP1fI1nnKLQx0rmR0OkkztO5YeM5wRqFkrLmXz0K
    B9NA1K5saXliKM7MhlvueczBgdskHgqsexJ5hPaF+pud9BwMJXu/lhXd1ti2YxB1gpzoNG
    ckw7BBjrbTDlJ2S/h7bwze9MAWQXecGWYUAy/rbxNRiJUs1uKymePzmUf0PSwa0W3ZtRLa
    q+z2rSDAuh6/dpIuY74ADWn0WCrQ57vH/BhYX9jdBL5Uty/DRMfmTcrAsScA
X-ME-Proxy: <xmx:_aMiaypoO_a8L94yw_4xH8UzufFT4AKvhY6QriYhEQab6nSe3VsCBA>
    <xmx:_aMia1nLJbfAsrmcENuLr8d96-H8ubS3eJCdeGDG5NsVJPNsVnB2_Q>
    <xmx:_aMia7e6VRVwnfQy6a0NTzJa0wuFqhFkSosBh5qCpkO49N_2zBcVOg>
    <xmx:_aMiaxqglv-S1mucYB0Xd_7MUz-ILYkBDIDFO7oYTCJ7WvJt19wtZg>
    <xmx:_aMiazGX4CKs1_Kpc7wNASF4nDsOjf1p7xggCir-wF5OVt9PtsuTix0o>
Feedback-ID: ibe194615:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 514ED2C00085; Wed, 16 Dec 2026 09:45:17 -0500 (EST)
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
X-ThreadId: ARSScubt08fV
Date: Wed, 16 Dec 2026 09:44:57 -0500
From: "Mark Pearson" <mpearson-lenovo@squebb.ca>
To: "Lee Jones" <lee@kernel.org>,
 "Derek J . Clark" <derekjohn.clark@gmail.com>, "Rong Zhang" <i@rong.moe>,
 "Hans de Goede" <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-Id: <6a82547d-30fc-4c1b-afd6-63400f2e7c08@app.fastmail.com>
In-Reply-To: <20261213161447.3225155-9-lee@kernel.org>
References: <20261213161447.3225155-1-lee@kernel.org>
 <20261213161447.3225155-9-lee@kernel.org>
Subject: Re: [PATCH v2 08/10] platform/x86: lenovo-yogabook: Request IRQ after
 yogabook_probe()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Dec 13, 2026, at 11:13 AM, Lee Jones wrote:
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
>
> v1 => v2:
>  - Move yogabook_remove() into an error_remove: rollback label as
>    requested by Ilpo Jarvinen
>
>  drivers/platform/x86/lenovo/yogabook.c | 19 +++++++++----------
>  1 file changed, 9 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/platform/x86/lenovo/yogabook.c 
> b/drivers/platform/x86/lenovo/yogabook.c
> index 102f078f168d..871c9921f98a 100644
> --- a/drivers/platform/x86/lenovo/yogabook.c
> +++ b/drivers/platform/x86/lenovo/yogabook.c
> @@ -496,24 +496,23 @@ static int yogabook_pdev_probe(struct 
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
> -		goto error_put_devs;
> +		goto error_remove;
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
> +error_remove:
> +	yogabook_remove(data);
>  error_put_devs:
>  	put_device(data->dig_dev);
>  	put_device(data->kbd_dev);
> -- 
> 2.56.1.987.g2ec0ab4260-goog

Looks good to me.
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Mark
