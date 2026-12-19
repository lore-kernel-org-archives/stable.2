Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645843;
	b=wr3gy+rUtpw7A1EZsXBLFa7dJUVKKpe1LkoMsJtPD2SwhZRLR1Px6vI5rSRGiiHul1hk
	 NTFy2zrch0Gu6vj0RaGlz6QieSzYVX/fHCb40143JO7ix0sjnpFmXo3yzxNPITm+honvu
	 j3dZcOtWtCfnhrsQtN4WJEkjfNCly/7Y4v1i4unXYTAcLkbL/bL5Qi/aXbi8Lqffmpy9X
	 1XAdFGw4imFhDaMcWYqJ08kIPcVfVMVGDxi9YrWXISwCcGxJDaqKKIw1tIVm5fXP1yCco
	 9JV0OiFN4V42xGfMQQWGqY/dP8sMWPOzMYkTcFFtkpYDcJeoFm9BwXfa6yRRcftXVPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645843;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=OHDXukkdAwbJrs5J1/1kkV1mYhTR5JzjpTrH7tWPl1k=;
	b=fmBgFMddwTfJzzAOK7AUsIMSLG+0QhNuI0VtEzcwevwGbN4RK20GW7wVt7WpfiAG0PrE
	 qM05T2gDRsRZTK1yR3p3J6BmiX1pV1W0O92FYHsQTgDFLOaFTp5ki4zQQ1p2bkZxxTC9p
	 CGNMdHBYniXf7Cq36V4jWIBHVpB4ZMlaaVcdE3d1C4HT+IA0JyeyxAKwK5ASXLLComdrO
	 8lE42LEvxKBsztJU2fERZG+ahTzgJMUZj+tyTKDEAmjY9MVLCWGvx/D4JfS9m96m8P4nS
	 rrw6Tl25yX+LaTcWESbQR7nIhocwS0oBaCkWTGoxFsgQwFv+S3fpPruzCgy4TAdCUpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEGpNZfS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CA6606A32D;
	Sat, 19 Dec 2026 02:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEGpNZfS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428911F000D9;
	Sat, 19 Dec 2026 02:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797645842;
	bh=OHDXukkdAwbJrs5J1/1kkV1mYhTR5JzjpTrH7tWPl1k=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=dEGpNZfSP/fQPdF6smPINCre98+Wutk23k5Lvz/UpgfZ4w0CFnlqDSpa9B4jsOXNV
	 asAsU3LCUQy5JcnLTRSvBL7RRUxd6Usw6B6yLS3mLUJw5RrYypbWG3ASSAbXZb0Jkd
	 Ua9hxUXiUawWFABvooHGVan9BVDV4e1dkHD6wY80bbU3wigOuwLxZ+nXQfNE72bgtr
	 HaazQ4sf6t30pwXdM+6HUvQJa/EEzpckF3VhuQY2EfrNYxQd9UhLJEsW8Q46YuAbYR
	 vFVjOAmDLvb1BnZCj7JIaMu0dpKpjtUiuR4wR1yYIabX/G2IQHSoKkA4yuZ/rECsLo
	 PYbEyakYx2cgQ==
Date: Fri, 18 Dec 2026 18:04:00 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Andrey Misiurov <andrey.misyrov@gmail.com>
cc: Juergen Gross <jgross@suse.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, 
    xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org, 
    stable@vger.kernel.org
Subject: Re: [PATCH] xen/gntdev: don't unlink another thread's map on
 -EFAULT
In-Reply-To: <20261213162841.3746050-1-andrey.misyrov@gmail.com>
Message-ID: <6cad454d-3190-71f2-c87d-d80608477867@kernel.org>
References: <20261213162841.3746050-1-andrey.misyrov@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sun, 13 Dec 2026, Andrey Misiurov wrote:
> Commit 7620a997e485 ("xen/gntdev: fix deadlock between map ioctl and
> mmap") drops priv->lock before copy_to_user(). If the copy fails, the
> ioctl re-takes the lock and looks its map up again by index and count.
> 
> The index is not unique over time: gntdev_add_map() hands out the
> first free range. Another thread on the same fd can unmap the new map
> and map another one of the same size, which gets the same index:
> 
>   ioctl thread                        other thread
>   gntdev_add_map()  /* index 0 */
>   mutex_unlock(&priv->lock)
>                                       IOCTL_GNTDEV_UNMAP_GRANT_REF(0)
>                                       IOCTL_GNTDEV_MAP_GRANT_REF
>                                         /* index 0 again */
>   copy_to_user() fails
>   gntdev_find_map_index(0)
>   list_del()  /* other thread's map */
> 
> The other thread's map is gone, and its next unmap of that index
> fails with -ENOENT.
> 
> Hold a reference on the map across copy_to_user(), and on failure
> unlink it only if this map is still on the list.
> 
> Fixes: 7620a997e485 ("xen/gntdev: fix deadlock between map ioctl and mmap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

> ---
> Reproduced in a Xen HVM guest (i3.large) on a Debian 6.1.192 kernel,
> with xen-gntdev built from 6.1.192 plus the stable backport of
> 7620a997e485; the code of gntdev_ioctl_map_grant_ref() is the same as
> in mainline. The op struct sits on a userfaultfd write-protected page,
> so copy_to_user() blocks; meanwhile a second thread does UNMAP(0) and
> MAP(count 1) on the same fd, then the page is made read-only and the
> fault woken, so the copy fails with -EFAULT.
> 
>  drivers/xen/gntdev.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/xen/gntdev.c b/drivers/xen/gntdev.c
> index 385ba47..67d0017 100644
> --- a/drivers/xen/gntdev.c
> +++ b/drivers/xen/gntdev.c
> @@ -670,19 +670,25 @@ static long gntdev_ioctl_map_grant_ref(struct gntdev_priv *priv,
>  	mutex_lock(&priv->lock);
>  	gntdev_add_map(priv, map);
>  	op.index = map->index << PAGE_SHIFT;
> +	refcount_inc(&map->users);
>  	mutex_unlock(&priv->lock);
>  
>  	if (copy_to_user(u, &op, sizeof(op)) != 0) {
> +		bool listed;
> +
>  		mutex_lock(&priv->lock);
> -		map = gntdev_find_map_index(priv, op.index >> PAGE_SHIFT,
> -					    op.count);
> -		if (map)
> +		listed = gntdev_find_map_index(priv, op.index >> PAGE_SHIFT,
> +					       op.count) == map;
> +		if (listed)
>  			list_del(&map->next);
>  		mutex_unlock(&priv->lock);
> +		if (listed)
> +			gntdev_put_map(priv, map);
>  		gntdev_put_map(priv, map);
>  		return -EFAULT;
>  	}
>  
> +	gntdev_put_map(priv, map);
>  	return 0;
>  }
>  
> 
> base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
> 
