Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692454;
	b=GDWcIqJ4RgW8ZxtebrVh80dm0fLsHxYId5InR08MeZgzhlkj9JuJKnjvdP3ZYicDctoS
	 ciJ0ibGf37/RSiOSIUIW46y6hjnc3u018LVBt9Dh0cH4hpk/wgjQJHfVWgN4pdMVuj/4O
	 IP46dBuFzce1mKgHFqWbxN+J4o0kANm5rrxhREM1PUKea6dKdAuShLSNsDImmwno28sxV
	 uM1jiz0tM5vaPLGcftQQV9UYIEWIowRWJs+dQhigprkqFl6qOYhWUi+tlMdlVJ6qNrxLY
	 YoNm6fnuwSAiokx+uyJny+yq+sd1ighVuGHnEDy+ch4yI55Kk4byTOj50vkMU9VY5pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692454;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=c0Aunu5Gp2Qy21s2fZ8aZ+SURR+ZTDwtn2jB0tHaUuQ=;
	b=k4G2pLjXubGtKRt0fmFbgxzwVt1YcWkl7rQgcJaGWTzmF+BviPY+yZ5qx1uHj8E4JZqb
	 Zw5LO28+/6BfMHEsLrXdQ3yYr3jGGbGEDI37rvcyMPX6zoMJpt/1KOybAEmfDfO1y7PwI
	 /UH817i5wnMipOCkQUomkOTM3TXIQP/+FLTcFKhpkjuu51Wt4F7etFGlgll8pc69elbp0
	 vrfCoM8LPi86vy1IPsNpyCAQRzEvtO7tfaYwCbg/OPZADWeq9EtgdSA8EPElnb0pBSlbP
	 s216tHF3FdlWnGLzBXOyWzksrcGRLNiGB3ywUFQms/rI3X2LKb7awMR37DdmJj9BMSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=2n5RUW9w;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF49606A31F;
	Thu, 31 Dec 2026 04:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=2n5RUW9w
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=c0Aunu5Gp2Qy21s2fZ8aZ+SURR+ZTDwtn2jB0tHaUuQ=;
	b=2n5RUW9wlp3w5Cqn53ocfF8j7TgfwkpD7C/rEeY3BVn+hwrITdHNLxYWJbc0OC6wcasOxWhFt
	+8XtQipbnnGGqRr7K4h6dsBLpiuEapweW127pg2CvcKklYgi4i2VC1ADLT1XD2ESjO5xvgg7L//
	3naijdmEoehCYDTjVgSlnA8=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4k0DsB02y8zLlTC;
	Thu, 31 Dec 2026 12:45:34 +0800 (CST)
Received: from dggpemr500007.china.huawei.com (unknown [7.185.36.121])
	by mail.maildlp.com (Postfix) with ESMTPS id 0536F4059B;
	Thu, 31 Dec 2026 12:47:22 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr500007.china.huawei.com (7.185.36.121) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 12:47:21 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 12:47:20 +0800
Message-ID: <42110266-f7cf-4525-9893-047a5b311656@huawei.com>
Date: Thu, 31 Dec 2026 12:47:19 +0800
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
Subject: Re: [PATCH] ubi: Fix races in volume update and atomic LEB change
To: Yangxi Xiang <xyangxi5@gmail.com>, Richard Weinberger <richard@nod.at>
CC: Miquel Raynal <miquel.raynal@bootlin.com>, Vignesh Raghavendra
	<vigneshr@ti.com>, <linux-mtd@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261230104740.428001-1-xyangxi5@gmail.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261230104740.428001-1-xyangxi5@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 whupemq100015.china.huawei.com (7.152.185.230)



在 2026/12/30 18:47, Yangxi Xiang 写道:
> get_exclusive() prevents other users from opening a volume, but does
> not serialize operations on the same volume descriptor.
> 
> Starting a zero-length volume update during an atomic LEB change
> overwrites vol->upd_buf and frees the new buffer while leaving
> changing_leb set, so vol_cdev_release() frees vol->upd_buf a second
> time. Concurrent writes can also race on vol->upd_buf and
> vol->upd_received.
> 
> Serialize volume updates and atomic LEB changes with a per-volume
> mutex and reject new operations while either is in progress. Replace
> the updating, changing_leb, and direct_writes bitfields with booleans
> so flags updated under different locks cannot race.
> 
> Free vol->upd_buf and drop exclusive mode if starting an operation
> fails, and clear vol->upd_buf after freeing it. Only notify listeners
> of a zero-length update on success.
> 
> Fixes: 801c135ce73d ("UBI: Unsorted Block Images")
> Fixes: e653879c2697 ("UBI: implement atomic LEB change ioctl")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
> ---
>   drivers/mtd/ubi/cdev.c | 56 +++++++++++++++++++++++++++++++++---------
>   drivers/mtd/ubi/ubi.h  |  9 ++++---
>   drivers/mtd/ubi/upd.c  | 37 ++++++++++++++++------------
>   drivers/mtd/ubi/vmt.c  |  1 +
>   drivers/mtd/ubi/vtbl.c |  2 ++
>   5 files changed, 74 insertions(+), 31 deletions(-)
> 
Hi, Yangxi
Could a more elegant solution be adopted to address the issue, such as 
modifying the condition of get_exclusive to allow only the first task to 
configure vol->exclusive, while subsequent tasks will fail? For the 
concurrency of vol_cdev_write and ioctl, we can add a memory barrier to 
the access to vol->updating and vol->changing_leb . After the resources 
are prepared, set updating and changing_leb in ubi_start_update and 
ubi_start_leb_change.
> diff --git a/drivers/mtd/ubi/cdev.c b/drivers/mtd/ubi/cdev.c
> index 8dd005e..64ba4b5 100644
> --- a/drivers/mtd/ubi/cdev.c
> +++ b/drivers/mtd/ubi/cdev.c
> @@ -122,19 +122,23 @@ static int vol_cdev_release(struct inode *inode, struct file *file)
>   	dbg_gen("release device %d, volume %d, mode %d",
>   		vol->ubi->ubi_num, vol->vol_id, desc->mode);
>   
> +	mutex_lock(&vol->upd_mutex);
>   	if (vol->updating) {
>   		ubi_warn(vol->ubi, "update of volume %d not finished, volume is damaged",
>   			 vol->vol_id);
>   		ubi_assert(!vol->changing_leb);
>   		vol->updating = 0;
>   		vfree(vol->upd_buf);
> +		vol->upd_buf = NULL;
>   	} else if (vol->changing_leb) {
>   		dbg_gen("only %lld of %lld bytes received for atomic LEB change for volume %d:%d, cancel",
>   			vol->upd_received, vol->upd_bytes, vol->ubi->ubi_num,
>   			vol->vol_id);
>   		vol->changing_leb = 0;
>   		vfree(vol->upd_buf);
> +		vol->upd_buf = NULL;
>   	}
> +	mutex_unlock(&vol->upd_mutex);
The vol_cdev_release indicates that the file has been released. The 
ioctl operation holds the file reference count, so here it should not be 
concurrent with other ioctls?
>   
>   	ubi_close_volume(desc);
>   	return 0;
> @@ -324,12 +328,16 @@ static ssize_t vol_cdev_write(struct file *file, const char __user *buf,
>   			      size_t count, loff_t *offp)
>   {
>   	int err = 0;
> +	ssize_t ret;
>   	struct ubi_volume_desc *desc = file->private_data;
>   	struct ubi_volume *vol = desc->vol;
>   	struct ubi_device *ubi = vol->ubi;
>   
> -	if (!vol->updating && !vol->changing_leb)
> +	mutex_lock(&vol->upd_mutex);
> +	if (!vol->updating && !vol->changing_leb) {
> +		mutex_unlock(&vol->upd_mutex);
>   		return vol_cdev_direct_write(file, buf, count, offp);
> +	}
>   
>   	if (vol->updating)
>   		err = ubi_more_update_data(ubi, vol, buf, count);
> @@ -339,19 +347,21 @@ static ssize_t vol_cdev_write(struct file *file, const char __user *buf,
>   	if (err < 0) {
>   		ubi_err(ubi, "cannot accept more %zd bytes of data, error %d",
>   			count, err);
> -		return err;
> +		ret = err;
> +		goto out_unlock;
>   	}
>   
> +	ret = count;
>   	if (err) {
>   		/*
>   		 * The operation is finished, @err contains number of actually
>   		 * written bytes.
>   		 */
> -		count = err;
> +		ret = err;
>   
>   		if (vol->changing_leb) {
>   			revoke_exclusive(desc, UBI_READWRITE);
> -			return count;
> +			goto out_unlock;
>   		}
>   
>   		/*
> @@ -359,8 +369,10 @@ static ssize_t vol_cdev_write(struct file *file, const char __user *buf,
>   		 * as we want to make sure what we wrote was correctly written.
>   		 */
>   		err = ubi_check_volume(ubi, vol->vol_id);
> -		if (err < 0)
> -			return err;
> +		if (err < 0) {
> +			ret = err;
> +			goto out_unlock;
> +		}
>   
>   		if (err) {
>   			ubi_warn(ubi, "volume %d on UBI device %d is corrupted",
> @@ -372,7 +384,9 @@ static ssize_t vol_cdev_write(struct file *file, const char __user *buf,
>   		revoke_exclusive(desc, UBI_READWRITE);
>   	}
>   
> -	return count;
> +out_unlock:
> +	mutex_unlock(&vol->upd_mutex);
> +	return ret;
>   }
>   
>   static long vol_cdev_ioctl(struct file *file, unsigned int cmd,
> @@ -413,15 +427,22 @@ static long vol_cdev_ioctl(struct file *file, unsigned int cmd,
>   			break;
>   		}
>   
> +		mutex_lock(&vol->upd_mutex);
> +		if (vol->updating || vol->changing_leb) {
> +			err = -EBUSY;
> +			goto out_unlock;
> +		}
> +
>   		err = get_exclusive(desc);
>   		if (err < 0)
> -			break;
> +			goto out_unlock;
>   
>   		err = ubi_start_update(ubi, vol, bytes);
> -		if (bytes == 0) {
> +		if (!err && bytes == 0)
>   			ubi_volume_notify(ubi, vol, UBI_VOLUME_UPDATED);
> +		if (err || bytes == 0)
>   			revoke_exclusive(desc, UBI_READWRITE);
> -		}
The rectification of the exception is irrelevant to this problem. 
Therefore, the exception can be fixed in an independent patch.
> +		mutex_unlock(&vol->upd_mutex);
>   		break;
>   	}
>   
> @@ -449,13 +470,20 @@ static long vol_cdev_ioctl(struct file *file, unsigned int cmd,
>   		    req.bytes < 0 || req.bytes > vol->usable_leb_size)
>   			break;
>   
> +		mutex_lock(&vol->upd_mutex);
> +		if (vol->updating || vol->changing_leb) {
> +			err = -EBUSY;
> +			goto out_unlock;
> +		}
> +
>   		err = get_exclusive(desc);
>   		if (err < 0)
> -			break;
> +			goto out_unlock;
>   
>   		err = ubi_start_leb_change(ubi, vol, &req);
> -		if (req.bytes == 0)
> +		if (err || req.bytes == 0)
>   			revoke_exclusive(desc, UBI_READWRITE);
Same as above.> +		mutex_unlock(&vol->upd_mutex);
>   		break;
>   	}
>   
> @@ -581,6 +609,10 @@ static long vol_cdev_ioctl(struct file *file, unsigned int cmd,
>   		break;
>   	}
>   	return err;
> +
> +out_unlock:
> +	mutex_unlock(&vol->upd_mutex);
> +	return err;
>   }
>   
>   /**
> diff --git a/drivers/mtd/ubi/ubi.h b/drivers/mtd/ubi/ubi.h
> index 8a9ac60..cd76c9d 100644
> --- a/drivers/mtd/ubi/ubi.h
> +++ b/drivers/mtd/ubi/ubi.h
> @@ -304,6 +304,7 @@ struct ubi_eba_leb_desc {
>    *                atomic LEB change
>    * @upd_buf: update buffer which is used to collect update data or data for
>    *           atomic LEB change
> + * @upd_mutex: serializes volume update and atomic LEB change operations
>    *
>    * @eba_tbl: EBA table of this volume (LEB->PEB mapping)
>    * @skip_check: %1 if CRC check of this static volume should be skipped.
> @@ -355,15 +356,17 @@ struct ubi_volume {
>   	long long upd_bytes;
>   	long long upd_received;
>   	void *upd_buf;
> +	/* Serializes volume update and atomic LEB change state */
> +	struct mutex upd_mutex;
>   
>   	struct ubi_eba_table *eba_tbl;
>   	unsigned int skip_check:1;
>   	unsigned int checked:1;
>   	unsigned int corrupted:1;
>   	unsigned int upd_marker:1;
> -	unsigned int updating:1;
> -	unsigned int changing_leb:1;
> -	unsigned int direct_writes:1;
> +	bool updating;
> +	bool changing_leb;
> +	bool direct_writes;
>   
>   #ifdef CONFIG_MTD_UBI_FASTMAP
>   	unsigned long *checkmap;
> diff --git a/drivers/mtd/ubi/upd.c b/drivers/mtd/ubi/upd.c
> index 962f693..8cc2ebd 100644
> --- a/drivers/mtd/ubi/upd.c
> +++ b/drivers/mtd/ubi/upd.c
> @@ -121,32 +121,29 @@ int ubi_start_update(struct ubi_device *ubi, struct ubi_volume *vol,
>   	vol->updating = 1;
>   
>   	vol->upd_buf = vmalloc(ubi->leb_size);
> -	if (!vol->upd_buf)
> -		return -ENOMEM;
> +	if (!vol->upd_buf) {
> +		err = -ENOMEM;
> +		goto out_free;
> +	}
>   
>   	err = set_update_marker(ubi, vol);
>   	if (err)
> -		return err;
> +		goto out_free;
>   
>   	/* Before updating - wipe out the volume */
>   	for (i = 0; i < vol->reserved_pebs; i++) {
>   		err = ubi_eba_unmap_leb(ubi, vol, i);
>   		if (err)
> -			return err;
> +			goto out_free;
>   	}
>   
>   	err = ubi_wl_flush(ubi, UBI_ALL, UBI_ALL);
>   	if (err)
> -		return err;
> +		goto out_free;
>   
>   	if (bytes == 0) {
>   		err = clear_update_marker(ubi, vol, 0);
> -		if (err)
> -			return err;
> -
> -		vfree(vol->upd_buf);
> -		vol->updating = 0;
> -		return 0;
> +		goto out_free;
>   	}
>   
>   	vol->upd_ebs = div_u64(bytes + vol->usable_leb_size - 1,
> @@ -154,6 +151,12 @@ int ubi_start_update(struct ubi_device *ubi, struct ubi_volume *vol,
>   	vol->upd_bytes = bytes;
>   	vol->upd_received = 0;
>   	return 0;
> +
> +out_free:
> +	vfree(vol->upd_buf);
> +	vol->upd_buf = NULL;
> +	vol->updating = 0;
> +	return err;
>   }
>   
>   /**
> @@ -175,15 +178,15 @@ int ubi_start_leb_change(struct ubi_device *ubi, struct ubi_volume *vol,
>   	if (req->bytes == 0)
>   		return ubi_eba_atomic_leb_change(ubi, vol, req->lnum, NULL, 0);
>   
> -	vol->upd_bytes = req->bytes;
> -	vol->upd_received = 0;
> -	vol->changing_leb = 1;
> -	vol->ch_lnum = req->lnum;
> -
>   	vol->upd_buf = vmalloc(ALIGN((int)req->bytes, ubi->min_io_size));
>   	if (!vol->upd_buf)
>   		return -ENOMEM;
>   
> +	vol->upd_bytes = req->bytes;
> +	vol->upd_received = 0;
> +	vol->ch_lnum = req->lnum;
> +	vol->changing_leb = 1;
> +
>   	return 0;
>   }
>   
> @@ -358,6 +361,7 @@ int ubi_more_update_data(struct ubi_device *ubi, struct ubi_volume *vol,
>   		vol->updating = 0;
>   		err = to_write;
>   		vfree(vol->upd_buf);
> +		vol->upd_buf = NULL;
>   	}
>   
>   	return err;
> @@ -414,6 +418,7 @@ int ubi_more_leb_change_data(struct ubi_device *ubi, struct ubi_volume *vol,
>   		vol->changing_leb = 0;
>   		err = count;
>   		vfree(vol->upd_buf);
> +		vol->upd_buf = NULL;
>   	}
>   
>   	return err;
> diff --git a/drivers/mtd/ubi/vmt.c b/drivers/mtd/ubi/vmt.c
> index 50192b9..c3df210 100644
> --- a/drivers/mtd/ubi/vmt.c
> +++ b/drivers/mtd/ubi/vmt.c
> @@ -175,6 +175,7 @@ int ubi_create_volume(struct ubi_device *ubi, struct ubi_mkvol_req *req)
>   	vol = kzalloc_obj(struct ubi_volume);
>   	if (!vol)
>   		return -ENOMEM;
> +	mutex_init(&vol->upd_mutex);
>   
>   	device_initialize(&vol->dev);
>   	vol->dev.release = vol_release;
> diff --git a/drivers/mtd/ubi/vtbl.c b/drivers/mtd/ubi/vtbl.c
> index 06d87a3..15f44e3 100644
> --- a/drivers/mtd/ubi/vtbl.c
> +++ b/drivers/mtd/ubi/vtbl.c
> @@ -534,6 +534,7 @@ static int init_volumes(struct ubi_device *ubi,
>   		vol = kzalloc_obj(struct ubi_volume);
>   		if (!vol)
>   			return -ENOMEM;
> +		mutex_init(&vol->upd_mutex);
>   
>   		vol->reserved_pebs = be32_to_cpu(vtbl[i].reserved_pebs);
>   		vol->alignment = be32_to_cpu(vtbl[i].alignment);
> @@ -626,6 +627,7 @@ static int init_volumes(struct ubi_device *ubi,
>   	vol = kzalloc_obj(struct ubi_volume);
>   	if (!vol)
>   		return -ENOMEM;
> +	mutex_init(&vol->upd_mutex);
>   
>   	vol->reserved_pebs = UBI_LAYOUT_VOLUME_EBS;
>   	vol->alignment = UBI_LAYOUT_VOLUME_ALIGN;

