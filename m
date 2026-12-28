Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433242;
	b=eGR90pg/Q4/UYyNBjWaMNOw52+ze7GfSxWh+PFfEQAhOGQdX/UcROatAnaqilLRVRZlA
	 xJ2Md38RRImj7Rg68rTke4iCGEaU3w+PnrQjdcx5PIePp5DCgkRGFZG1se9d5doKguDGq
	 QlVYHkMDSU2h0ISiKUTrtgtY9oAeVoStxF5ryGRWiY5HxBql9ta507Dvy3Nbij9z/0g1y
	 WTo5SOSGcdE7hh05SuFosOiRW2uBNtEu6zCZg08XC5G9VcjsvwCFTQXEAPQXmkevcPXlJ
	 3reL10++EqxRT8a0uUhiHXw2kw76+Aab+zNHZGpRLh7XBSIDLWFMpsIItyW4zaQMyJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433242;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=kQbTpgqDE0bqRJXwADJhUAABvOh5P+MVil7oC0NgEDk=;
	b=kcyCyZvRk5Ai0QE7RHlwY9ToS6DEm1Km0A2Gx85trS7uhNfJzw1qlJW3zkx1Ll8VyBrW
	 UDOxaGHunLkg294EJYLQ/sPryYys95/HdPvyZCc/gThv8tKcTU1eTTODgqc+NO4AykH7k
	 H5yHF1Yim9NtFU5iq92yk2QkUWN0nRSBc+8k4q+GBVL3vGyWVrtHp/WbgYgtLrHYq7tSa
	 HzPZ8AZcbSuUtmoCUawAbjma3kMvXLiCaH8y386pvHdUlCe4Iksbgl4dnpfQicvgMboYX
	 RM+Ugnyt6eNKZfUgqPGREY3v9NwwVb8EP8E6bJ+YfuhH1Udp5xe1IwaZQftk7N0r1Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=JoID2UbC;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0217606A31F;
	Mon, 28 Dec 2026 04:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0217606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=JoID2UbC
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=kQbTpgqDE0bqRJXwADJhUAABvOh5P+MVil7oC0NgEDk=;
	b=JoID2UbC5A6ewacXqNX5/7pt0dQc3W1lL30z1m88eGLr0GJ+VjeJA8oVQxYc0tKFMpyJxcfot
	DoDfq4xun6DgaTcdTmtsZPCVV/cxhhRx5DCEpK3RktP0csTFE66Qvhltv+oDgDvigz9xxVYGf1z
	hYQWMKF5b2tn0Ms2Q4ZinXM=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jyP0N6d6MzLlSW;
	Mon, 28 Dec 2026 12:45:24 +0800 (CST)
Received: from dggpemr200001.china.huawei.com (unknown [7.185.36.96])
	by mail.maildlp.com (Postfix) with ESMTPS id 1D86240586;
	Mon, 28 Dec 2026 12:47:11 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr200001.china.huawei.com (7.185.36.96) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 12:47:10 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 28 Dec 2026 12:47:09 +0800
Message-ID: <6b8ec718-3e69-4e26-9188-7d3ee7fdc5cd@huawei.com>
Date: Mon, 28 Dec 2026 12:47:08 +0800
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
Subject: Re: [PATCH v2] ubi: fix out-of-range pread()/pwrite() in volume cdev
To: Ziheng Wei <zihengw03@163.com>, Richard Weinberger <richard@nod.at>,
	Miquel Raynal <miquel.raynal@bootlin.com>, Vignesh Raghavendra
	<vigneshr@ti.com>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261227144504.2042860-1-zihengw03@163.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261227144504.2042860-1-zihengw03@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemq100015.china.huawei.com (7.152.185.230)



在 2026/12/27 22:45, Ziheng Wei 写道:
> vol_cdev_read() treats only *offp == vol->used_bytes as EOF, and
> vol_cdev_direct_write() does not check *offp >= vol->used_bytes at all.
> vol_cdev_llseek() uses fixed_size_llseek(), but pread64()/pwrite64()
> can pass *offp > vol->used_bytes. The following clamp then underflows
> count because count is size_t:
> 
> 	if (*offp + count > vol->used_bytes)
> 		count = vol->used_bytes - *offp;
Hi Ziheng,
How does the underflow happen if '*offp >= vol->used_bytes' has been 
checked pass?

> 
> The oversized read or write walks past the volume, and
> ubi_eba_read_leb()/ubi_eba_write_leb() index
> vol->eba_tbl->entries[lnum] with an out-of-range lnum.
> 
> Treat *offp >= vol->used_bytes as EOF (returning 0) in vol_cdev_read().
> In vol_cdev_direct_write(), return 0 for count == 0 and -ENOSPC for
> non-zero writes when *offp >= vol->used_bytes, matching mtdchar_write()
> and blkdev_write_iter(). Clamp with count > vol->used_bytes - *offp so
> the subtraction cannot underflow.
> 
> Found by LLM-assisted static analysis.
> Compile-tested with W=1 on x86_64 and tested in QEMU with KASAN and
> lockdep using nandsim and UBI_VOL_PROP_DIRECT_WRITE; not tested on real
> hardware.
> 
> Fixes: 801c135ce73d ("UBI: Unsorted Block Images")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
> v1 -> v2:
> - In vol_cdev_direct_write(), return -ENOSPC (instead of 0) for
>    non-zero writes at or past vol->used_bytes, while keeping return 0
>    for count == 0 (reported by Sashiko AI review).
> - v1: https://lore.kernel.org/r/20261227095120.1925434-1-zihengw03@163.com
> 
>   drivers/mtd/ubi/cdev.c | 9 +++++++--
>   1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mtd/ubi/cdev.c b/drivers/mtd/ubi/cdev.c
> index 8dd005ef376b..0be308e6d8df 100644
> --- a/drivers/mtd/ubi/cdev.c
> +++ b/drivers/mtd/ubi/cdev.c
> @@ -189,13 +189,13 @@ static ssize_t vol_cdev_read(struct file *file, __user char *buf, size_t count,
>   		ubi_err(vol->ubi, "damaged volume, update marker is set");
>   		return -EBADF;
>   	}
> -	if (*offp == vol->used_bytes || count == 0)
> +	if (*offp >= vol->used_bytes || count == 0)
>   		return 0;
>   
>   	if (vol->corrupted)
>   		dbg_gen("read from corrupted volume %d", vol->vol_id);
>   
> -	if (*offp + count > vol->used_bytes)
> +	if (count > vol->used_bytes - *offp)
>   		count_save = count = vol->used_bytes - *offp;
>   
>   	tbuf_size = vol->usable_leb_size;
> @@ -264,13 +264,18 @@ static ssize_t vol_cdev_direct_write(struct file *file, const char __user *buf,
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
>   		return -EINVAL;
>   	}
>   
> -	if (*offp + count > vol->used_bytes)
> +	if (count > vol->used_bytes - *offp)
>   		count_save = count = vol->used_bytes - *offp;
>   
>   	/* We can write only in fractions of the minimum I/O unit */
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

