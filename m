Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334423;
	b=1pato50R6eepKMomQIEoT2tJb0UcMowQO1nrJFaq8zE0xc9D8wLPilfTF0gNC746v38c
	 wW6HsVFgr6Vz/tM6HeYmoDp945ZqhKciGHo4f8CWpCPWsc6dBdloLnMqC0B9AAQuls15z
	 6LftGKK2Xvn7TJRT+iTy+dobNxwn1qnLwa1Aj1WmEpICFRVTkDSIsZ8Km1enD7FzFLVaU
	 dM+r7M5hx9fvcMAft1CS1xgVgmJ1LbecNgPQSeiSYBC8+8qj0bJZTA0v25bo7oQwfpbwk
	 KiQFybAfJgaGs22TqQ0mqS3mbjoYljWlh29AtFszAtd33TbCqzb/zb+UEXRyBPl2xuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334423;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=qJ38w6yuBdPdC43cn1SSXBxV4htmVc2NUW8epA00s5A=;
	b=EjMjj0TnOEV3NUA8qtJ12UmlrrewPZPEMsQbA07N4MNJxTQFvdg2J+24zJ/pEJe4wbz9
	 pksoyV7r0g9LFlqQDfZABvILHsZpZ0gCJ7jRjjxWFiznoJFukN5wT4mxTfkyepEPHTrPZ
	 iQsQM3n+jAqd000pnV/Hk8rbMlj2H1wk7zUeUXECq5ThCU6d7NV7pDvv3qOfx0bV8jbTZ
	 gAy6vIrUXPXKh/EhonV6kpBRadRrkLhMCms/riceYBxXbbPI8b+DYwUonvEwkgTKIr6eA
	 BvXMnNfbc5W8J/QDXo7vcepQRxTlCvwzaB6mX3026H4CyW7paoIQ+lmQSvfOcxc1abQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jefsbUI6;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5447606A31D;
	Tue, 15 Dec 2026 11:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5447606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=jefsbUI6
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=qJ38w6yuBdPdC43cn1SSXBxV4htmVc2NUW8epA00s5A=;
	b=jefsbUI6EKZB0DmftnePEfa94Iuv9o6ZkX9/SHRiKBlMeT0kV2ndLQe+bLgL4Iyrem9nO6nTC
	BqOJ0V4uOpofrAIQW7jAm1Sx31zccX4FcnPoYUrRF3QacTJz7+m1EI668GPFu/R7dN2P5uwroF3
	tA2VS97ci66Hj0y6XikWXdI=
Received: from mail.maildlp.com (unknown [172.19.162.144])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jpZdb0dmlzRhQS;
	Tue, 15 Dec 2026 19:32:03 +0800 (CST)
Received: from dggpemr100007.china.huawei.com (unknown [7.185.36.44])
	by mail.maildlp.com (Postfix) with ESMTPS id 9EE284056D;
	Tue, 15 Dec 2026 19:33:35 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr100007.china.huawei.com (7.185.36.44) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 19:33:35 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 19:33:34 +0800
Message-ID: <8cc7ddeb-806c-4f05-b9fe-944bf76ac8dc@huawei.com>
Date: Tue, 15 Dec 2026 19:33:33 +0800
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
Subject: Re: [PATCH v2] ubifs: cancel write-buffer timers before stopping
 background thread
To: Ziheng Wei <zihengw03@163.com>, Richard Weinberger <richard@nod.at>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <710c7f02-46fe-43d3-8725-e3e5d4ac68ec@huawei.com>
 <20261215080850.363967-1-zihengw03@163.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261215080850.363967-1-zihengw03@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq100015.china.huawei.com (7.152.185.230)



在 2026/12/15 16:08, Ziheng Wei 写道:
> During an authenticated read/write recovery mount or remount,
> mount_ubifs() and ubifs_remount_rw() call ubifs_recover_size(c, false)
> after ubifs_rcvry_gc_commit(). Writing updated inode nodes to the journal
> arms the BASEHD write-buffer hrtimer, whose callback wakes c->bgt.
> 
> If ubifs_recover_size() fails on a subsequent inode, mount_ubifs()
> (out_orphans:) and ubifs_remount_rw() (out:) currently free orphans,
> journal state, and LPT structures (which bud_wbuf_callback() updates via
> c->bgt) before stopping c->bgt, and free c->jheads in free_wbufs() without
> canceling armed write-buffer timers. Likewise, if ubifs_fill_super() fails
> after mount_ubifs() succeeds (for example, in ubifs_iget(UBIFS_ROOT_INO)),
> ubifs_umount() stops c->bgt but still calls free_wbufs() without canceling
> armed write-buffer timers.
> 
> Extract ubifs_cancel_wbuf_timers() from ubifs_bg_wbufs_sync()'s
> out_timers path and call it before stopping c->bgt at mount_ubifs()'s
> out_orphans label, in ubifs_umount(), and at ubifs_remount_rw()'s out
> label before freeing recovery/mount structures.
> 
> Found by LLM-assisted static analysis. Verified in QEMU with nandsim,
> UBIFS authentication, failslab, KASAN, LOCKDEP, and DEBUG_OBJECTS.
> 
> Fixes: 1e76592f2c32 ("ubifs: Do not update inode size in-place in authenticated mode")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
> v1 -> v2:
> - Extract ubifs_cancel_wbuf_timers() using wbuf->io_mutex and
>    cancel_wbuf_timer_nolock() instead of calling hrtimer_cancel() directly
>    (Zhihao Cheng).
> - Cancel wbuf timers and stop c->bgt at mount_ubifs() out_orphans:, in
>    ubifs_umount() (hit when ubifs_fill_super() fails on root inode after
>    mount_ubifs() succeeds), and before tearing down mount state in
>    ubifs_remount_rw().
> - Fix the Fixes tag to 1e76592f2c32 ("ubifs: Do not update inode size
>    in-place in authenticated mode") and add QEMU authentication-mode
>    reproducer verification results.
> 
> v1: https://lore.kernel.org/r/20261214132501.227820-1-zihengw03@163.com
>   fs/ubifs/io.c    | 16 +++++++++++++++-
>   fs/ubifs/super.c | 13 ++++++++++---
>   fs/ubifs/ubifs.h |  1 +
>   3 files changed, 26 insertions(+), 4 deletions(-)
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
> index 389727868..ad162cf1f 100644
> --- a/fs/ubifs/super.c
> +++ b/fs/ubifs/super.c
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

After looking through all 'c->bgt' callers, I think 'c->bgt' 
initializaion can be moved between ubifs_mount_orphans() and 'if 
(!c->ro_mount)', so we can remove the kthread_stop from 'out_master' to 
make the code cleaner.
>   out_journal:
>   	destroy_journal(c);
> @@ -1618,6 +1623,7 @@ static void ubifs_umount(struct ubifs_info *c)
>   	list_del(&c->infos_list);
>   	spin_unlock(&ubifs_infos_lock);
>   
> +	ubifs_cancel_wbuf_timers(c);
>   	if (c->bgt)
>   		kthread_stop(c->bgt);
Agree, it makes sense in the error handling path of ubifs_fill_super().>
> @@ -1800,13 +1806,14 @@ static int ubifs_remount_rw(struct ubifs_info *c)
>   	return err;
>   
>   out:
> -	c->ro_mount = 1;
> -	vfree(c->orph_buf);
> -	c->orph_buf = NULL;
> +	ubifs_cancel_wbuf_timers(c);
>   	if (c->bgt) {
>   		kthread_stop(c->bgt);
>   		c->bgt = NULL;
>   	}
> +	c->ro_mount = 1;
> +	vfree(c->orph_buf);
> +	c->orph_buf = NULL;
>   	kfree(c->write_reserve_buf);
>   	c->write_reserve_buf = NULL;
>   	vfree(c->ileb_buf);

I think the orph releasing won't affect the c->bgt thread? I do not 
object to releasing orph_buf later, but it is better to keep 
'c->ro_remount = 1' in its original position.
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
> base-commit: 4d95f1aff55cea527f723fd1df8cec0c8eaa7ec7

