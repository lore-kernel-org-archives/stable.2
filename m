Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305858;
	b=TP5+htaNJw0uSGGPJTRo+nXQA2WGnhFZDPk+mp+0/D7xgVrmOYZn8m0ks22GkyooMQSa
	 kbUTZ6YraFBgxrwLt2cLFhh8pE66JB9GlubCN4Afga/XIWlKQ7Nq33hZDVmRfu89uYOJC
	 9xmDo9+WilR+HIIZTNPTn9u13Bhh82ZruOiswYxsuz1PtVmZUk/2mbU0Qeb0tV6ux52Rd
	 Uh2gwUGlT5Wh+k9uK7/FBGk3M1TOS+qNJAiOJ0P8E5O6g2aNOgj4lNihhu0t9c7CYyxxm
	 jcULhI2M3/ki8cNMCLDamfA7PqpcjWhleNjzh8crgKn//p7ykvVwN7S06yIU1y+OP2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305858;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=v4mVqQIiArSqW2CpApobtIP3/zwxaEPubGN1dFQ61b4=;
	b=YeZBKhQ6sI6cj9OtY6VHFk9SkskUENUeOmmRNZTY7MIZlQIlS11smelOyk4OCpy5p0Fs
	 NwE6UkeGUccGMvM0SAt6PGQuWQTv5yy82MTVUcrD4qjZGiMCKMo8efF/S2S/qfiTbIaCH
	 sU2vaY5JTJyRleSfpz0FJkRoG1U/MSeDfep+OssxgTGjTLZpFcULvJnnA2UxJP1XTJn7h
	 MG4RG8k8niXqtJi/KbmeJyjYD0I4FiK2QSwzv/tWoSyqjftEjvfAZ0PAUdxql242plSjK
	 Xem9ooLYnx2pM9Y0Vci9fm9O6w+1G9bjN4PTCbMkuGEYPFI9FjSecfPew2MJpI71D6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=PmKfoVqL;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6114A606A324;
	Tue, 15 Dec 2026 03:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6114A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=PmKfoVqL
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=v4mVqQIiArSqW2CpApobtIP3/zwxaEPubGN1dFQ61b4=;
	b=PmKfoVqLwlALACQFLeBKmIWqZ0c+QSdtcpjQUOFtJBVFk110JtrGFzvaZnCtWJqUBVbyJitKM
	2VtAlmHFE4ip34X4VI4RoGGUssa5TW/dvu0EUG9bGEQtfIcsqiwDSbC3DtjNCylpg/NklBB1vST
	UZqocFtRi7vU5FDmhr7YWJA=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jpN486r9BznTVr;
	Tue, 15 Dec 2026 11:35:52 +0800 (CST)
Received: from dggpemr500003.china.huawei.com (unknown [7.185.36.129])
	by mail.maildlp.com (Postfix) with ESMTPS id 6C4FB4057C;
	Tue, 15 Dec 2026 11:37:33 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr500003.china.huawei.com (7.185.36.129) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 11:37:33 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 11:37:32 +0800
Message-ID: <710c7f02-46fe-43d3-8725-e3e5d4ac68ec@huawei.com>
Date: Tue, 15 Dec 2026 11:37:31 +0800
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
Subject: Re: [PATCH] ubifs: stop background thread and timers before freeing
 mount resources
To: Ziheng Wei <zihengw03@163.com>, Richard Weinberger <richard@nod.at>
CC: <linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261214132501.227820-1-zihengw03@163.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261214132501.227820-1-zihengw03@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq100015.china.huawei.com (7.152.185.230)



在 2026/12/14 21:25, Ziheng Wei 写道:
> In mount_ubifs(), the background thread c->bgt is started before
> ubifs_read_master(), LPT setup, journal replay, and recovery. On a failure
> after kthread_run(), the error path currently frees orphans, destroys the
> journal, frees LPT structures, and frees c->mst_node and c->rcvrd_mst_node
> before calling kthread_stop(c->bgt), while free_wbufs() also frees
> c->jheads without canceling write-buffer hrtimers.
> 
> During a read/write recovery mount (such as ubifs_recover_size()),
> non-synchronous journal writes can arm write-buffer timers whose callback
> wakes c->bgt. Stopping c->bgt and freeing c->jheads without first
> canceling those timers leaves both c->bgt and wbuf_timer_callback_nolock()
> able to access freed mount state.

Hi Ziheng,
I think the problem can theoretically happen in ubifs authentication 
mode, and there is only one place ('ubifs_recover_size(c, false)') could 
trigger aysnc journal write. And I hope you can provide a reproducer to 
verify it.

I think a better solution looks like the error handling path in 
ubifs_bg_wbufs_sync, how do you think?
diff --git a/fs/ubifs/super.c b/fs/ubifs/super.c
index 38972786817e..7f4a64ae800b 100644
--- a/fs/ubifs/super.c
+++ b/fs/ubifs/super.c
@@ -1198,7 +1198,7 @@ static int check_free_space(struct ubifs_info *c)
   */
  static int mount_ubifs(struct ubifs_info *c)
  {
-       int err;
+       int err, i;
         long long x, y;
         size_t sz;

@@ -1578,6 +1578,13 @@ static int mount_ubifs(struct ubifs_info *c)
  out_master:
         kfree(c->mst_node);
         kfree(c->rcvrd_mst_node);
+       for (i = 0; i < c->jhead_cnt; i++) {
+               struct ubifs_wbuf *wbuf = &c->jheads[i].wbuf;
+
+               mutex_lock_nested(&wbuf->io_mutex, wbuf->jhead);
+               cancel_wbuf_timer_nolock(wbuf);
+               mutex_unlock(&wbuf->io_mutex);
+       }
         if (c->bgt)
                 kthread_stop(c->bgt);
  out_wbufs:

> 
> Add a ubifs_stop_bgt() helper above mount_ubifs()'s kernel-doc comment
> to cancel write-buffer timers and stop c->bgt, invoke it at out_orphans,
> out_journal, out_lpt, and out_master, and cancel wbuf timers inside
> free_wbufs() before freeing c->jheads.
> 
> Compile-tested only on x86_64.
> 
> Fixes: 1e51764a3c2a ("UBIFS: add new flash file system")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>   fs/ubifs/super.c | 21 +++++++++++++++++++--
>   1 file changed, 19 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ubifs/super.c b/fs/ubifs/super.c
> index 38972786817e..7e12b3105971 100644
> --- a/fs/ubifs/super.c
> +++ b/fs/ubifs/super.c
> @@ -875,6 +875,7 @@ static void free_wbufs(struct ubifs_info *c)
>   
>   	if (c->jheads) {
>   		for (i = 0; i < c->jhead_cnt; i++) {
> +			hrtimer_cancel(&c->jheads[i].wbuf.timer);
>   			kfree(c->jheads[i].wbuf.buf);
>   			kfree(c->jheads[i].wbuf.inodes);
>   			kfree(c->jheads[i].log_hash);
> @@ -1189,6 +1190,20 @@ static int check_free_space(struct ubifs_info *c)
>   	return 0;
>   }
>   
> +static void ubifs_stop_bgt(struct ubifs_info *c)
> +{
> +	int i;
> +
> +	if (c->jheads) {
> +		for (i = 0; i < c->jhead_cnt; i++)
> +			hrtimer_cancel(&c->jheads[i].wbuf.timer);
> +	}
> +	if (c->bgt) {
> +		kthread_stop(c->bgt);
> +		c->bgt = NULL;
> +	}
> +}
> +
>   /**
>    * mount_ubifs - mount UBIFS file-system.
>    * @c: UBIFS file-system description object
> @@ -1570,16 +1585,18 @@ out_infos:
>   	list_del(&c->infos_list);
>   	spin_unlock(&ubifs_infos_lock);
>   out_orphans:
> +	ubifs_stop_bgt(c);
>   	free_orphans(c);
>   out_journal:
> +	ubifs_stop_bgt(c);
>   	destroy_journal(c);
>   out_lpt:
> +	ubifs_stop_bgt(c);
>   	ubifs_lpt_free(c, 0);
>   out_master:
> +	ubifs_stop_bgt(c);
>   	kfree(c->mst_node);
>   	kfree(c->rcvrd_mst_node);
> -	if (c->bgt)
> -		kthread_stop(c->bgt);
>   out_wbufs:
>   	free_wbufs(c);
>   out_cbuf:

