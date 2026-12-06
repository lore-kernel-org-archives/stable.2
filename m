Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565267;
	b=lHVCNCC0PqQDbLTsVqG1gL2zYBNO3GvkWldqobT5BeRFvfl5mNYVmHyxisRpBcEQaVTj
	 +V9yuBUKJZ19XnlPYGYbQWQbIeiT7SWzHBnrMPJ7lIEuifJ9GiCTv/GiYdzNmBCgxkV4p
	 HBcP44mkVUVg3h2phjegclZ/IzitPiNsP3hc8M3NpFNPrel7nhdeYuwmfIz+OhTiUrFub
	 Tq+WUD42Kq2FjEQwI352UIM5Wg7qZWOZtuVVYPISmHpKXFukYTmFC/qS4CwujXmqK4msH
	 y3aDmu4MCedTIfX07YwiPCkH++7DBstRXvYrlvRWI1BA5W6OTwd7V3lx2ZWARELlacg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Gwbp6LBpTqW9ilY5HayI1atqJUgAoboYPc5Re0XXb68=;
	b=zucfHhGjWM2GR2wtI5/oRPwTXGC+4BH2gxhqWwsQbjoe1aofRiRhzycRAC3DESDV4BT9
	 4DAMFbThEzAmJGjl8RZjJ9/1ZhGeLko9CUou++MtO7CytoKkiHaP6Dimw/bT3QCko6g+R
	 vIlXwLFWFiGwobppkWOkayF+VlYq15YcA9gUVvJCe90NcwalbW7AAqfimOOV+xaiYvYdX
	 fkI56C9XAJux1V5bCpC91UezJbfRn0PAM9lba4qHhUeIH2y3kjoHcsrjIxVpvyvLzyuSl
	 QPeiT5MLQa3XFAg3QA4T7f/C8NsU8G37aEfFvRllxkTLvOWI/2/CpSaDHL4GJk/atHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=minyard.net;
	spf=pass smtp.mailfrom=minyard.net;
	dkim=pass header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=gZEE9ho5;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BFA606A32F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 13:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81BFA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=minyard.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=gZEE9ho5
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71b7b706946so1030749eaf.3
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 05:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796565266; x=1797170066; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gwbp6LBpTqW9ilY5HayI1atqJUgAoboYPc5Re0XXb68=;
        b=gZEE9ho5BiL/ElQUyv1K8XRoeF/EvssoAVg0KEhGYBqGmxsXVYqlhTfccKg0LCBzcM
         g625gpoi5ihot65RlhTjZm06lG7rwtBL8bbrWAThj8WEfrFPM9pklqidksd9dRPtkt1v
         bGIjIw/9XFh+eWXlG5W5mmYKekZT3JoUxaIex00N3a1JwiXR4ZLxxIHuA3DA2UjJcQUX
         8WNkG/g21t3GuYZ/Wd72JMS3nWZLH+RhezKhsBCXJi69htyCCvRbGOA4W6aTxqMjfRh3
         xgEuhhRG3t3o6iRiJ17zu6aVPeHbtSyTcHYg8sQHWYdJaw1hz3agjPRO9qzCQtcHsjbI
         R9LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565266; x=1797170066;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gwbp6LBpTqW9ilY5HayI1atqJUgAoboYPc5Re0XXb68=;
        b=f8PssxNDUSN2RDGINV6UsvgkysBTrq3lFvK3+SMV3suM2K31PorBWVMhCrGaDnBVqu
         sCUCFDHzTBGMAPbhoMtZyRuhFqxqg3MNaAwNW+jofk7Rcyyxn9P+LHB5/NliidP6z/ZM
         vRLk+bXz5pISrIPLPYvKMdi6ZRpy2eBmSXqHpFZ/2WAF0WlCiIjpj4YuWZuPvCmeqpfS
         NNsPT39QkSoh5uaYpkz6HoKLcdpvBgs7Sh8fmEU0HnBJobQXTxKQ871LtrDXo/jmQzlV
         jbIyuo+5ECSjF5E1GKv42uNDcyDkLZphtmpiqrdJZxwr+YoTr9cQv5srWlMxhP1F+/Tu
         oH4Q==
X-Forwarded-Encrypted: i=1; AL+hErFOddeo6+9Hm/mOD+quMu1DIpW2zr+HHXuV4hyQ9yK/rAUqcM1LzrvyKjmEcWe4iV9XjtWejig=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BzqCVZUTuBJ+N+61NiSbt43k/z0i4KSq1IGjSqQK+M5gPlCkC
	87wgssZyEk1ed0EMuD1iupaqzbLAkRmO08um+pi8GWBzIPfRdoxmmxGWCUQKNsjYvsGm09paSPF
	SdptooJ4=
X-Gm-Gg: AZFdTZfooL4TwaPH+iMlMHaN9Ec3+g2fkjVnrjUUFv90dT6W+bTNAmr9B07ZNmAeZG5
	wXMY3oQ4qKunwM07vGJlhjvzOo/WHLhxYsTw+68kdIobecCTLB9fWYGMVPbGuv1FF3B/NVHyDS8
	fvkQTjyIQJa004EzaduyTRMg0/AB2tR9b65VqH8tL965zLhGsiVjaSDnSnqXWj1Y0Xh650vPCKM
	TPT6iSPBjuTwmWNmc992Rd6GDwiq3aCIOfX6LBQwVbZU9FYpboAKXmykcpvT3FS62aRcpTHPFPu
	O5JzQZW1QyHV8G5IsuGO/Z+0sUXFmL8Qb4SskEGoD/7kk8EsWlHdxgcgEbWG70sfmSt7m3Z8GQF
	bmHfZx3CE3L/b/2XqqwQDCyBJOh3a5NEw6cN4HhU6tDq013XR8xAzgN6s6ADp9QqJ1uFwlnS2lm
	/3hHnC2+af01r4G5ixEubUcjq5t0NCnxqq3qgCFt64UUzfcDfpz5ipGozGWr+9NcffqKFu19LOz
	8iWPyTNPbpJB5YKwNDnzBWg9LsIbqFEq4d0UMHHxSBBJltaJNnzzVVpkLyZxwLi1wr8czFAOC19
	Jhl/kbWZuWnnPKcmWfNgveUhTHXaux6q+5vxj8mE40A5E4p5V1RDzsk1VfoSiaxucRnZEcLVsPN
	duJPzGE9QzqfNJYEFUUZJiQXA0DPEBDHvFHVsKXEVE+PjER4j
X-Received: by 2002:a05:6820:a65d:10b0:71b:c46:3ac7 with SMTP id 006d021491bc7-71bf1abcc5cmr4210013eaf.4.1796565266399;
        Sun, 06 Dec 2026 05:54:26 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:e12b:df64:db65:69b3])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e76cbsm7749255a34.5.2026.12.06.05.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:54:24 -0800 (PST)
Date: Sun, 6 Dec 2026 07:54:17 -0600
From: Corey Minyard <corey@minyard.net>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
	Asmaa Mnebhi <Asmaa@mellanox.com>
Cc: openipmi-developer@lists.sourceforge.net, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ipmi: ipmb_dev_int: initialise event handler read bytes
Message-ID: <axVpCcNOikGMRABD@mail.minyard.net>
Reply-To: corey@minyard.net
References: <20261203063440.3753378-1-ericyunlinchiang@gmail.com>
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
In-Reply-To: <20261203063440.3753378-1-ericyunlinchiang@gmail.com>

On Thu, Dec 03, 2026 at 02:34:40PM +0800, Eric Yun Lin Chiang wrote:
> IPMB does not use i2c reads, but ipmb_slave_cb() still has to set *val
> on I2C_SLAVE_READ_REQUESTED and I2C_SLAVE_READ_PROCESSED. It leaves it
> untouched, so a master that reads from the slave address gets whatever
> the bus driver had there. On aspeed the first byte is the address byte
> that was just received and every following byte is an uninitialised
> stack variable.
> 
> Return 0xff, as ipmi_ipmb does since commit 9f235ccecd03 ("ipmi: ipmb:
> initialise event handler read bytes").

This looks correct to me.  Queued for next release.

Adding Asmaa for comment.

-corey

> 
> Fixes: 51bd6f291583 ("Add support for IPMB driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---
> Notes (not for the changelog):
> 
> - Testing: a KUnit case on UML with KASAN, kept out of this patch and
>   available on request, calls ipmb_slave_cb() for both read events with
>   *val preset to 0xa5: before, it stays 0xa5; after, 0xff. A write of
>   two bytes is stored the same way before and after. Built for ARM
>   (aspeed_g5_defconfig plus IPMB_DEVICE_INTERFACE) with W=1, no new
>   warnings. Not run on hardware.
> - Tool use: found, and this change and its test drafted, with the help
>   of an AI coding assistant (Claude).
> 
>  drivers/char/ipmi/ipmb_dev_int.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/char/ipmi/ipmb_dev_int.c b/drivers/char/ipmi/ipmb_dev_int.c
> index 5edc2be85..4ccc75321 100644
> --- a/drivers/char/ipmi/ipmb_dev_int.c
> +++ b/drivers/char/ipmi/ipmb_dev_int.c
> @@ -292,6 +292,12 @@ static int ipmb_slave_cb(struct i2c_client *client,
>  			ipmb_handle_request(ipmb_dev);
>  		break;
>  
> +	case I2C_SLAVE_READ_REQUESTED:
> +	case I2C_SLAVE_READ_PROCESSED:
> +		/* IPMB does not use reads, but the bus driver sends *val */
> +		*val = 0xff;
> +		break;
> +
>  	default:
>  		break;
>  	}
> -- 
> 2.53.0
> 
