Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535563;
	b=e2hUrt5G+9y3rG5YfBR1brct5oITdl40SA9ArOzHFDFZUW/SaRsTNs/1qNwq5l+vCkzk
	 XvGHNtjkkNjmVgWRbOwuNKaSJ70m/tHlOewK/tjwYBIjacwjDJdh0JatmafuaoSkq0THF
	 /fxBwj+ZIGznKuOMDpunH2cuk/0hZA86/WKPRYKlPUnuTVpvUhhiTT6SW5ZH4GJAtH6Iv
	 nfUlvT0+GJqe8tvZaLdfhXpW+WvJn2YJt7PWsw251zsM7hYYUEI8nQTZ2Nc1NsBCkMKq5
	 91ik7kAUA20VY0nlpyjE1BDdca153wRJoMAvpPNYl1H8Sixj+FKBAVo8/4kzoIrywuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535563;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=1Z6zm5+CGa29RPwGI9HVEsD96lG51Xbrz235NeP7jbA=;
	b=1rl4dnCk99bifX8yk/tdXGpJAjzlTIEa91zzTOtNwGcdoDVvESLyLPDi/2NKwl/Rdm3e
	 coOF9j5DfsGYOtOlSKLRq4kKndWCHwToh6MVOalpATLn6cOgQ+gXGwTOm80LyAtFEMz4J
	 XIMjM9/EEXqyUutPNqz9CRa7unko6yyvW2peAg0eu6BaUvbQCjJdWfmvAmUX4Inr/ZcKv
	 QY45LrCiFc3pydo5hYVRzFJLBgUHM24p3e1xuj5mLnsk0mAAkVPWySEILMLF6bBJvvpEU
	 7eSht4Jt3Tu5xoPGnrcgK4xpT3T1IIM09OlE3oCzSV9qe4UCGUtPH/ar/3j3TShK0FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0BaeDYlB;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0429606A335;
	Tue, 29 Dec 2026 09:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0429606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0BaeDYlB
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=1Z6zm5+CGa29RPwGI9HVEsD96lG51Xbrz235NeP7jbA=;
	b=0BaeDYlB/xBBmkj3dsAvx4kB0pP7G2aCIVbc0/HednHtRSbMAq6Aw6bNHdkSJNL6/xvkUDdnq
	s88k/GaMfGXEoY5++gr7aEEzV170D0Qchc56eZu5Mk8C9yNBmeINM8eY2pGjuzA54kzBqU9nt8u
	XWeTzYzBzjECd1Nn4J2G0aY=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jz6r06NRSzmV7y;
	Tue, 29 Dec 2026 17:10:40 +0800 (CST)
Received: from dggpemr500005.china.huawei.com (unknown [7.185.36.108])
	by mail.maildlp.com (Postfix) with ESMTPS id 3252E4059C;
	Tue, 29 Dec 2026 17:12:28 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr500005.china.huawei.com (7.185.36.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 17:12:27 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 17:12:26 +0800
Message-ID: <0fa04f85-3953-4969-972d-7c327c249f44@huawei.com>
Date: Tue, 29 Dec 2026 17:12:25 +0800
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
Subject: Re: [PATCH v3] ubi: fix out-of-range pread()/pwrite() in volume cdev
To: Ziheng Wei <zihengw03@163.com>, Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>, Vignesh Raghavendra
	<vigneshr@ti.com>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261229083231.2224698-1-zihengw03@163.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261229083231.2224698-1-zihengw03@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemq100015.china.huawei.com (7.152.185.230)



在 2026/12/29 16:32, Ziheng Wei 写道:
> vol_cdev_read() treats only *offp == vol->used_bytes as EOF, and
> vol_cdev_direct_write() does not check *offp >= vol->used_bytes at all.
> vol_cdev_llseek() uses fixed_size_llseek(), but pread64()/pwrite64()
> can pass *offp > vol->used_bytes. The following clamp then underflows
> count because count is size_t:
> 
> 	if (*offp + count > vol->used_bytes)
> 		count = vol->used_bytes - *offp;
> 
> The oversized read or write walks past the volume, and
> ubi_eba_read_leb()/ubi_eba_write_leb() index
> vol->eba_tbl->entries[lnum] with an out-of-range lnum.
> 
> Treat *offp >= vol->used_bytes as EOF (returning 0) in vol_cdev_read().
> In vol_cdev_direct_write(), return 0 for count == 0 and -ENOSPC for
> non-zero writes when *offp >= vol->used_bytes, matching mtdchar_write()
> and blkdev_write_iter().
> 
> Found by LLM-assisted static analysis.
> Compile-tested with W=1 on x86_64; earlier v2 was tested in QEMU with
> KASAN and lockdep using nandsim and UBI_VOL_PROP_DIRECT_WRITE prior to
> dropping the redundant clamp rewrite; not tested on real hardware.
> 
> Fixes: 801c135ce73d ("UBI: Unsorted Block Images")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
> v2 -> v3:
> - Drop the two redundant '*offp + count > vol->used_bytes' clamp
>    rewrites and the corresponding commit-message sentence to keep the
>    change minimal (rw_verify_area() already guards '(loff_t)(pos + count)
>    < 0' on the VFS path), as suggested by Zhihao Cheng.
> - v2: https://lore.kernel.org/r/20261227144504.2042860-1-zihengw03@163.com
> 
> v1 -> v2:
> - In vol_cdev_direct_write(), return -ENOSPC (instead of 0) for
>    non-zero writes at or past vol->used_bytes, while keeping return 0
>    for count == 0 (reported by Sashiko AI review).
> - v1: https://lore.kernel.org/r/20261227095120.1925434-1-zihengw03@163.com
> 
>   drivers/mtd/ubi/cdev.c | 7 ++++++-
>   1 file changed, 6 insertions(+), 1 deletion(-)
Reviewed-by: Zhihao Cheng <chengzhihao1@huawei.com>
> 
> diff --git a/drivers/mtd/ubi/cdev.c b/drivers/mtd/ubi/cdev.c
> index 8dd005ef376b..df949a163b86 100644
> --- a/drivers/mtd/ubi/cdev.c
> +++ b/drivers/mtd/ubi/cdev.c
> @@ -189,7 +189,7 @@ static ssize_t vol_cdev_read(struct file *file, __user char *buf, size_t count,
>   		ubi_err(vol->ubi, "damaged volume, update marker is set");
>   		return -EBADF;
>   	}
> -	if (*offp == vol->used_bytes || count == 0)
> +	if (*offp >= vol->used_bytes || count == 0)
>   		return 0;
>   
>   	if (vol->corrupted)
> @@ -264,6 +264,11 @@ static ssize_t vol_cdev_direct_write(struct file *file, const char __user *buf,
>   	if (vol->vol_type == UBI_STATIC_VOLUME)
>   		return -EROFS;
>   
> +	if (count == 0)
> +		return 0;
> +	if (*offp >= vol->used_bytes)
> +		return -ENOSPC;
> +
>   	lnum = div_u64_rem(*offp, vol->usable_leb_size, &off);
>   	if (off & (ubi->min_io_size - 1)) {
>   		ubi_err(ubi, "unaligned position");
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

