Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225665;
	b=QY+TR3x3N5fCynYEnz2K3SGvx+UoE+LSUKnXnsQG/oL/pRZa21E9b5j1DjcMl2f3oBe8
	 Mjq0a3jXGb5vWR2xCZAVdvroC4XwLndHBpaJBzL7ZTZzEpnCF63FtECF8aTzBcALkIw0o
	 NELbsLHpRrfiiG1DclzgoAoMU3oolP3GjZwTb/4ZzuvU02R60gpGlH1ZwpRHpD2iUpYE3
	 D4vKKyn1MvqyhOO8BXijbIGD39C0At34UpKfTN25zb+yRcjftpbtYRqN8oJHOP3JlFwCk
	 7BqFuT7IzxU/PilwNcr1Ltwztl6kRM4Widhh9X+nVrVTj24eSgWuEA/zQSgRhSncHkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=MU1nq8+7ZhcNHxj9ytrquAQTzadyiTo/qoDB1EfaIZY=;
	b=MNvaDMuJHr3ItXLl3GPURR6kOBlq0YJ70HampmGftnUd2Fl7NRlq7ZpjdmO97JFuzEZv
	 XAO0acxoUCtRNBxSohAJIUcFsrAHU1vqhwVsVP1kEe4LQhHvyMl0RgeDcmbC5qdOdwB8i
	 1EPzYVlV6/2vf5z1cQo/WpTnO+PdVqwRdsdzXV26GRREgGmdvjeh0XQcO2kFRUclktz3t
	 dfwRiPkLSWu8v05aSGkJ0v6h+z6KiJMx839xjujwvhxnUWURZ5KwmwX8rYp1zdmdwKEh9
	 lNE2oOVjz5Dya1+Yta+DFuUZ0iMGMp82O/GliwB/+G7ImfA4E3s5G1EL9Vk8OD6goWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYl8jys7;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68350606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68350606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYl8jys7
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so8103115e9.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 21:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797225664; x=1797830464; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MU1nq8+7ZhcNHxj9ytrquAQTzadyiTo/qoDB1EfaIZY=;
        b=gYl8jys7CUC6nWSF7a/F+qb4GQ7zDWFWL2eOlJ5laHnhiAgB1MxEj12c0rGRtxN+lU
         2FNoIGMVWshIpBbEGk1lLA67+b5HEhqzRxD0xFRRDv6sYoJdYXMehUak5TjhUHvbbPpf
         Ff1YLCf7yok7suhkZSjGab6njNKotbkWjrMa7BzJbse/30zSEk2vsF+02FAhBkswu+6A
         shnd5HJpckn8dhcqWLqpIsl1XOfbwLCPeJWQDvOhzQL5960TJ/c6tGQVq5dysQG9STJ9
         6yZkZhLwBrupBQn4095GVHgfKsOlxC94Inf+2Sv39YR18ZE5SKzfKOolZKnhaDOwc7Me
         R7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225664; x=1797830464;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MU1nq8+7ZhcNHxj9ytrquAQTzadyiTo/qoDB1EfaIZY=;
        b=wrDIdvmZnT+FCTy9CB6iNVA23pU78a50EekQQkRSmo0cOf/nAQjXWI55killsSgP4e
         +NDiS7rK5WQ6LzMaeouYxEjqz4qoGN0LMv6h4THTabmZiKPs2jRA/M/DFU0U+EJsyG+A
         +qw8aPDKvOs+PrWFFIe+pPBP/hRcqNfsyd2cRMvCv52nh+B7hNiIAjqqZJFZxn+lE6bF
         s/N1HD45QoJw1PnVOoSfu1IwkP7amJR/iz0tervMQI4gW2MN408dgL5TYJVm8BOUAMDR
         AY7fbMEbPl7KBq2b5SfgPKL3cyF948FBVQaF8Vg9Mf6k3Wk8RhJ4vyTkhNDt6W8/dzNs
         v1zA==
X-Forwarded-Encrypted: i=1; AL+hErGwYc1MjXaA2cqXxKS6TlwdwdbixRh/SOQ253kuOwUJtLqsPI9NeuI2QJbkwT0vLNRta6pNQiA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gNdnu9bIppHOXh5IRAwuq+3Xm2Cbfud7UuqN8lmhwdnegq6Cz
	P20w847b7779okaGytq1e4nFO3E1vtOCS0GTzzKIU2oq+DfPDmnnVxrz
X-Gm-Gg: AZFdTZeHakWAazHrgSrR6chhzMQzJsL7XX6CJj7ytzbKIgFUc+Bqi+t3u1JULrV8IjC
	ET4I0d4eboyTaJzWu46OBB8aEO+HsVDlrkFiE40v86E8+f4RR3Zm1SgBOJ2gpcmTjpBeoc18QH5
	FL3GD4bDtBZVLw45CQcCtMNOfFDlemsbWdfe2ci+Z5VYfdnhrgG9Xnofg4JatPcWB9ODtCbtBcx
	0x4dUmTOygloOLqewULG++rcJotsOOA4VX/TbvK6NXDlA5SZWE49CuladLEckl9LPo9+PQPKuEA
	2K1PsiLDcEJcAkN9sdkKtm2gOwwIHs3MmzrkIT1VGV66ZgyJ5CuaoDQ7m+G/5OEMV+xt7yNZgoG
	HTsAZv93zEtgS83ZUHJOIIheI96/MIayDzgrIUQhXpqQ2UO2l/kXEImwnJOxx2hMaQA64BK+cm0
	absrOJiW/l+B66cNOmSr9hgutgMqRfEi5+dEt3O/omxEhUqBgl3yQ+vdldjYHMZBP8CJkYOj13c
	CVVjHolu10N5T6FksoTBjWe+HtWgnwzjUzqOBevwGAWZ6oDTs0oYMmYAjc9BzJ4wLcP2ngkzkxk
	WMlokDYaQ5PMKiHwM6sND84cuH7629vz+VHJ+DVWMsBBRwusM9p99if4AZuMUeiKKB+WpzP1Ywa
	J5eqYjPa7GiDoK5PY6tBykW0WiCNpB3H/Nt6i3OTSP+3RDJ1KBDIugepjM9RbjcC7ugdsB/sx27
	fiER66VN6GsuIjlA==
X-Received: by 2002:a05:600c:6296:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bc31c25086mr118327085e9.6.1797225663600;
        Sun, 13 Dec 2026 21:21:03 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm327426845e9.8.2026.12.13.21.21.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:21:03 -0800 (PST)
Date: Mon, 14 Dec 2026 08:20:58 +0300
From: Dan Carpenter <error27@gmail.com>
To: James Kim <james010kim@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Matt Porter <mporter@kernel.crashing.org>,
	Alexandre Bounine <alex.bou9@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] rapidio: mport_cdev: fix use-after-free on failed
 RIO_MAP_INBOUND
Message-ID: <ax98uorMFgvkPoE2@stanley.mountain>
References: <20261214021935.1451944-1-james010kim@gmail.com>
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
In-Reply-To: <20261214021935.1451944-1-james010kim@gmail.com>

On Mon, Dec 14, 2026 at 11:19:35AM +0900, James Kim wrote:
> diff --git a/drivers/rapidio/devices/rio_mport_cdev.c b/drivers/rapidio/devices/rio_mport_cdev.c
> index 40d2953a9a7f..ae5187b2ddf4 100644
> --- a/drivers/rapidio/devices/rio_mport_cdev.c
> +++ b/drivers/rapidio/devices/rio_mport_cdev.c
> @@ -1230,6 +1230,10 @@ rio_mport_create_inbound_mapping(struct mport_dev *md, struct file *filp,
>  	return ret;
>  }
>  
> +/*
> + * Returns 0 if a new mapping was created, 1 if an existing mapping with the
> + * same RapidIO address and size is reused, or a negative error code.
> + */
>  static int
>  rio_mport_get_inbound_mapping(struct mport_dev *md, struct file *filp,
>  			      u64 raddr, u64 size,
> @@ -1248,7 +1252,7 @@ rio_mport_get_inbound_mapping(struct mport_dev *md, struct file *filp,
>  		if (raddr == map->rio_addr && size == map->size) {
>  			/* allow exact match only */
>  			*mapping = map;
> -			err = 0;
> +			err = 1;
>  			break;
>  		} else if (raddr < (map->rio_addr + map->size - 1) &&
>  			   (raddr + size) > map->rio_addr) {
> @@ -1282,7 +1286,7 @@ static int rio_mport_map_inbound(struct file *filp, void __user *arg)
>  
>  	ret = rio_mport_get_inbound_mapping(md, filp, map.rio_addr,
>  					    map.length, &mapping);
> -	if (ret)
> +	if (ret < 0)
>  		return ret;

It would be better to introduce a variable here like:

	if (ret < 0)
		return ret;

	new_mapping = !ret;

>  
>  	map.handle = mapping->phys_addr;
> @@ -1290,8 +1294,9 @@ static int rio_mport_map_inbound(struct file *filp, void __user *arg)
>  
>  	if (unlikely(copy_to_user(arg, &map, sizeof(map)))) {
>  		/* Delete mapping if it was created by this request */
> -		if (ret == 0 && mapping->filp == filp) {
> +		if (ret == 0) {

Then this becomes:

		if (new_mapping) {

regards,
dan carpenter

>  			mutex_lock(&md->buf_mutex);
> +			mapping->filp = NULL;
>  			kref_put(&mapping->ref, mport_release_mapping);
>  			mutex_unlock(&md->buf_mutex);
>  		}
> -- 
> 2.34.1
