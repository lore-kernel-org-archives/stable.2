Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411799;
	b=lHot6DNc4Ov8nEryp1JAkixgOle+ARPK+lIXTuA9+D7NuupcPfI5kP20t8cFXRS+j4j6
	 kUWjJWc690s/qapr/UAiz96O9JmT40kShLpztY8QTAniT6Gq0oB/jrrauhwzK8oenWMpD
	 +aXUTFvevO0vSDzeXw+AzbQqDEJq+DUPwEO9jBYMDFfYVZEEJi9xIk5/YZv2WMC5W12bc
	 IotnaYelySoGZK3NsdAT48wFwp36r+CcOLt+6V87Jfus6RyyhU251+NEBw7QlklD6B8l1
	 4djuKyoTq3BI6jkAzBOh+fB9rdulkbHhCchTMRANQlyJ5nxKWc9pTUmU6FTXY0+melA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411799;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=8EBPLgtEMb3JXFgvlK6JcBWsdJy7Vitb3M9EVZ9om+A=;
	b=HY7SbvggGeLRS2tI7XWZGoQhG0PArP/F7a9BpD1tUs7DqigDmyrq8ty45Q5Uj+GozmzN
	 2pL+bJnEKShN5ndHrpmN6R25CezzhxAuvtV/KNUn72t5ly874VDDbDUkAN/paWZiOvjLR
	 RIJpM7Pp4wWgKqIl0gLmcDXuz0PMnZne9qLMUTet+1/RECwZ7W4RkTEapHjFW15iywo4V
	 WvLJE3apxyi39O3K6EGuDRBmbdYmcRUbdNtl2X7A10oqnA/dyjmFvgqEOCT993S0AtlAw
	 VixGuGEGkwN4Wso3l+cjAwjLSY5MoeVLbir00QvAZcH8p0ci1m/nTMNk0TK/B54MUtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kRKu7sr4;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC5E606A32D;
	Wed, 16 Dec 2026 09:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAC5E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=kRKu7sr4
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=8EBPLgtEMb3JXFgvlK6JcBWsdJy7Vitb3M9EVZ9om+A=;
	b=kRKu7sr4468P+4ebpXYyFfIjaRWtVda4wFLhiZAOge2UHJpHRaeRIL8eVSlv39ApD0RTSm1ph
	kGDz1Q9C10w7103DrJjpUpaDZVhKbshj41IbNuBQTcFJCSo3AINvWC49UQXHoPSNc7+ZqjhpNNA
	303bop+tKRaTb1D6qVr+OsM=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jq7FT5FMwznTbC;
	Wed, 16 Dec 2026 17:01:33 +0800 (CST)
Received: from dggpemr500002.china.huawei.com (unknown [7.185.36.170])
	by mail.maildlp.com (Postfix) with ESMTPS id 818E24056C;
	Wed, 16 Dec 2026 17:03:13 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr500002.china.huawei.com (7.185.36.170) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 17:03:13 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 17:03:12 +0800
Message-ID: <66cdc939-83bf-4429-a79f-367be7115396@huawei.com>
Date: Wed, 16 Dec 2026 17:03:11 +0800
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
Subject: Re: [PATCH v3] ubifs: cancel write-buffer timers before stopping
 background thread
To: Ziheng Wei <zihengw03@163.com>, Richard Weinberger <richard@nod.at>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <8cc7ddeb-806c-4f05-b9fe-944bf76ac8dc@huawei.com>
 <20261216073110.406894-1-zihengw03@163.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261216073110.406894-1-zihengw03@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq100015.china.huawei.com (7.152.185.230)



在 2026/12/16 15:31, Ziheng Wei 写道:
> During an authenticated read/write recovery mount or remount,
> mount_ubifs() and ubifs_remount_rw() call ubifs_recover_size(c, false)
> after ubifs_rcvry_gc_commit(). Writing updated inode nodes to the journal
> arms the BASEHD write-buffer hrtimer, whose callback wakes c->bgt.
> 
> If ubifs_recover_size() fails on a subsequent inode, or if
> ubifs_fill_super() later fails (for example, in ubifs_iget(UBIFS_ROOT_INO))
> and falls through to ubifs_umount(), the cleanup paths currently free
> orphans, journal state, and LPT structures (which bud_wbuf_callback()
> updates via c->bgt) before stopping c->bgt, and free c->jheads in
> free_wbufs() without canceling armed write-buffer timers.
> 
> Extract ubifs_cancel_wbuf_timers() from ubifs_bg_wbufs_sync()'s
> out_timers path and call it before stopping c->bgt at mount_ubifs()'s
> out_orphans label, in ubifs_umount(), in ubifs_put_super() (removing the
> redundant open-coded hrtimer_cancel() loop), and at ubifs_remount_rw()'s
> out label before freeing recovery/mount structures. In addition, move
> c->bgt creation after ubifs_mount_orphans() in mount_ubifs() and drop
> the now-unused out_wbufs label and kthread_stop() at out_master:.
> 
> Found by LLM-assisted static analysis. Verified in QEMU with nandsim,
> UBIFS authentication, failslab, KASAN, LOCKDEP, and DEBUG_OBJECTS.
> 
> Fixes: 1e76592f2c32 ("ubifs: Do not update inode size in-place in authenticated mode")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Reviewed-by: Zhihao Cheng <chengzhihao1@huawei.com>
> ---
> v2 -> v3:
> - Move c->bgt initialization in mount_ubifs() between ubifs_mount_orphans()
>    and if (!c->ro_mount) and remove kthread_stop(c->bgt) from out_master:
>    (Zhihao Cheng).
> - Keep c->ro_mount = 1 in its original position at out: in
>    ubifs_remount_rw() (Zhihao Cheng).
> - Call ubifs_cancel_wbuf_timers(c) before kthread_stop(c->bgt) in
>    ubifs_put_super() and drop the redundant else hrtimer_cancel() loop
>    (Sashiko AI review, Zhihao Cheng).
> 
> v1 -> v2:
> - Extract ubifs_cancel_wbuf_timers() using wbuf->io_mutex and
>    cancel_wbuf_timer_nolock() instead of calling hrtimer_cancel() directly
>    (Zhihao Cheng).
> - Cancel wbuf timers and stop c->bgt at mount_ubifs() out_orphans:, in
>    ubifs_umount(), and before tearing down mount state in ubifs_remount_rw().
> - Fix the Fixes tag to 1e76592f2c32 and add QEMU authentication-mode
>    reproducer verification results.
> 
> v2: https://lore.kernel.org/r/20261215080850.363967-1-zihengw03@163.com
> v1: https://lore.kernel.org/r/20261214132501.227820-1-zihengw03@163.com
>   fs/ubifs/io.c    | 16 +++++++++++++++-
>   fs/ubifs/super.c | 45 +++++++++++++++++++++++----------------------
>   fs/ubifs/ubifs.h |  1 +
>   3 files changed, 39 insertions(+), 23 deletions(-)
> 
> diff --git a/fs/ubifs/io.c b/fs/ubifs/io.c
> index 6c6d68242..3d1c4c0d6 100644
> --- a/fs/ubifs/io.c
> +++ b/fs/ubifs/io.c
> @@ -706,6 +706,21 @@ int ubifs_bg_wbufs_sync(struct ubifs_info *c)
>   
>   out_timers:
>   	/* Cancel all timers to prevent repeated errors */
> +	ubifs_cancel_wbuf_timers(c);
> +	return err;
> +}
> +
> +/**
> + * ubifs_cancel_wbuf_timers - cancel write-buffer timers for all journal heads.
> + * @c: UBIFS file-system description object
> + */
> +void ubifs_cancel_wbuf_timers(struct ubifs_info *c)
> +{
> +	int i;
> +
> +	if (!c->jheads)
> +		return;
> +
>   	for (i = 0; i < c->jhead_cnt; i++) {
>   		struct ubifs_wbuf *wbuf = &c->jheads[i].wbuf;
>   
> @@ -713,7 +728,6 @@ int ubifs_bg_wbufs_sync(struct ubifs_info *c)
>   		cancel_wbuf_timer_nolock(wbuf);
>   		mutex_unlock(&wbuf->io_mutex);
>   	}
> -	return err;
>   }
>   
>   /**
> diff --git a/fs/ubifs/super.c b/fs/ubifs/super.c
> index 389727868..373feaf8d 100644
> --- a/fs/ubifs/super.c
> +++ b/fs/ubifs/super.c
> @@ -1317,19 +1317,6 @@ static int mount_ubifs(struct ubifs_info *c)
>   	if (err)
>   		goto out_cbuf;
>   
> -	sprintf(c->bgt_name, BGT_NAME_PATTERN, c->vi.ubi_num, c->vi.vol_id);
> -	if (!c->ro_mount) {
> -		/* Create background thread */
> -		c->bgt = kthread_run(ubifs_bg_thread, c, "%s", c->bgt_name);
> -		if (IS_ERR(c->bgt)) {
> -			err = PTR_ERR(c->bgt);
> -			c->bgt = NULL;
> -			ubifs_err(c, "cannot spawn \"%s\", error %d",
> -				  c->bgt_name, err);
> -			goto out_wbufs;
> -		}
> -	}
> -
>   	err = ubifs_read_master(c);
>   	if (err)
>   		goto out_master;
> @@ -1403,6 +1390,19 @@ static int mount_ubifs(struct ubifs_info *c)
>   	if (err)
>   		goto out_orphans;
>   
> +	sprintf(c->bgt_name, BGT_NAME_PATTERN, c->vi.ubi_num, c->vi.vol_id);
> +	if (!c->ro_mount) {
> +		/* Create background thread */
> +		c->bgt = kthread_run(ubifs_bg_thread, c, "%s", c->bgt_name);
> +		if (IS_ERR(c->bgt)) {
> +			err = PTR_ERR(c->bgt);
> +			c->bgt = NULL;
> +			ubifs_err(c, "cannot spawn \"%s\", error %d",
> +				  c->bgt_name, err);
> +			goto out_orphans;
> +		}
> +	}
> +
>   	if (!c->ro_mount) {
>   		int lnum;
>   
> @@ -1570,6 +1570,11 @@ static int mount_ubifs(struct ubifs_info *c)
>   	list_del(&c->infos_list);
>   	spin_unlock(&ubifs_infos_lock);
>   out_orphans:
> +	ubifs_cancel_wbuf_timers(c);
> +	if (c->bgt) {
> +		kthread_stop(c->bgt);
> +		c->bgt = NULL;
> +	}
>   	free_orphans(c);
>   out_journal:
>   	destroy_journal(c);
> @@ -1578,9 +1583,6 @@ static int mount_ubifs(struct ubifs_info *c)
>   out_master:
>   	kfree(c->mst_node);
>   	kfree(c->rcvrd_mst_node);
> -	if (c->bgt)
> -		kthread_stop(c->bgt);
> -out_wbufs:
>   	free_wbufs(c);
>   out_cbuf:
>   	kfree(c->cbuf);
> @@ -1618,6 +1620,7 @@ static void ubifs_umount(struct ubifs_info *c)
>   	list_del(&c->infos_list);
>   	spin_unlock(&ubifs_infos_lock);
>   
> +	ubifs_cancel_wbuf_timers(c);
>   	if (c->bgt)
>   		kthread_stop(c->bgt);
>   
> @@ -1801,12 +1804,13 @@ static int ubifs_remount_rw(struct ubifs_info *c)
>   
>   out:
>   	c->ro_mount = 1;
> -	vfree(c->orph_buf);
> -	c->orph_buf = NULL;
> +	ubifs_cancel_wbuf_timers(c);
>   	if (c->bgt) {
>   		kthread_stop(c->bgt);
>   		c->bgt = NULL;
>   	}
> +	vfree(c->orph_buf);
> +	c->orph_buf = NULL;
>   	kfree(c->write_reserve_buf);
>   	c->write_reserve_buf = NULL;
>   	vfree(c->ileb_buf);
> @@ -1896,6 +1900,7 @@ static void ubifs_put_super(struct super_block *sb)
>   		 * First of all kill the background thread to make sure it does
>   		 * not interfere with un-mounting and freeing resources.
>   		 */
> +		ubifs_cancel_wbuf_timers(c);
>   		if (c->bgt) {
>   			kthread_stop(c->bgt);
>   			c->bgt = NULL;
> @@ -1932,10 +1937,6 @@ static void ubifs_put_super(struct super_block *sb)
>   				 */
>   				ubifs_err(c, "failed to write master node, error %d",
>   					  err);
> -		} else {
> -			for (i = 0; i < c->jhead_cnt; i++)
> -				/* Make sure write-buffer timers are canceled */
> -				hrtimer_cancel(&c->jheads[i].wbuf.timer);
>   		}
>   	}
>   
> diff --git a/fs/ubifs/ubifs.h b/fs/ubifs/ubifs.h
> index b85b45a05..e55d37cec 100644
> --- a/fs/ubifs/ubifs.h
> +++ b/fs/ubifs/ubifs.h
> @@ -1760,6 +1760,7 @@ int ubifs_io_init(struct ubifs_info *c);
>   void ubifs_pad(const struct ubifs_info *c, void *buf, int pad);
>   int ubifs_wbuf_sync_nolock(struct ubifs_wbuf *wbuf);
>   int ubifs_bg_wbufs_sync(struct ubifs_info *c);
> +void ubifs_cancel_wbuf_timers(struct ubifs_info *c);
>   void ubifs_wbuf_add_ino_nolock(struct ubifs_wbuf *wbuf, ino_t inum);
>   int ubifs_sync_wbufs_by_inode(struct ubifs_info *c, struct inode *inode);
>   
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

