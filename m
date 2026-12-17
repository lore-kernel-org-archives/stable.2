Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511898;
	b=2412j1v5/Gq3W9oDiA8k325iIbBOhaTRCH19hm88m98uKn0+4dd5sbdBCnTG9CZ61L4v
	 ZPPkvkHmLhJUxM1yR/4gFTZg0/IcuKKpVjLZECgb6pA2hfd22PMn2nyNYY0apPP6Q3TqX
	 Bt2XJJSQk2BFJngQ1sQBtkB/8mGel3s+yb4h5rsrPs8RGulGchC5f0B5/8Y8qhbRFVsPX
	 fOKUwyNBP+DQ0iDQg9l4pYXlpcHj3XnNa1sFLlbQIF0eE2cx3jvKvap5LugUBEQf8qtOA
	 VqSG7O0TUPS3uZmt7cVtV+TydmYVoXUXXgYI2hZBCpsadXy/QhyDk45sGED0df3j09g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511898;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=aXzFxx7nIjpz4epBjIpEJzjDC22kuYGpqQJu3KLIiMc=;
	b=uvNjvn/w9nT8GFz2qH5/YMBMa3j0qFZyq3pOm33bwqS/L73oElFuvMOqaWL4Xfcm2pq1
	 mLRmr619T2G2jH8rSwoh7C7UmqCb+bp6Sr35S8ZqoAahl6UzyaOCMJUqg8Y5XtLxb+qZU
	 TZpYzIujyaTtpTzZS+gBqHmTiV28s3f/uHAgd5y3IIvrsfAymo7QsFJLtix3sAVyQkpam
	 ygt5gwBG3m1xnqvWcufMMKoaBGFCLkNHahITzjIE35jgxQeG9MO0Fx8VZwuFq/v+uHt0T
	 L3GAu3OTplDzVMfmrFxoyL7gr5eZTHUdIb6n2hE6BgSmkJEPZSN6mYGXo+jHXWgSZtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=qKHD7wXU;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650DA606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 650DA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=qKHD7wXU
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=aXzFxx7nIjpz4epBjIpEJzjDC22kuYGpqQJu3KLIiMc=;
	b=qKHD7wXUZNNq2AmCg0rcgRN7SLIOAEY4S/OAe4B+vzNOur5vQMoppg8mHz/PcMFvPsoYkAkt7
	DplI1/emS66Pg9Ziwz8pN2U74fcI5eW30XXAw113LDCuacAo0QKu2SsnGPDQ4HPH9OiVELsjCBm
	uB4TkMWcI7yiohYU6brGvS4=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jqrGR121zznTVd;
	Thu, 17 Dec 2026 20:49:51 +0800 (CST)
Received: from dggpemr500012.china.huawei.com (unknown [7.185.36.140])
	by mail.maildlp.com (Postfix) with ESMTPS id 3E69340563;
	Thu, 17 Dec 2026 20:51:30 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr500012.china.huawei.com (7.185.36.140) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 20:51:30 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 20:51:28 +0800
Message-ID: <454f1635-e77a-4571-b879-cfacbd7e7e94@huawei.com>
Date: Thu, 17 Dec 2026 20:51:27 +0800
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
Subject: Re: [PATCH] ubi: fastmap: Don't erase outdated anchors on a read-only
 attach
To: <malcmacd@gmail.com>, Richard Weinberger <richard@nod.at>, Miquel Raynal
	<miquel.raynal@bootlin.com>, Vignesh Raghavendra <vigneshr@ti.com>
CC: Sascha Hauer <s.hauer@pengutronix.de>, <linux-mtd@lists.infradead.org>,
	<stable@vger.kernel.org>
References: <20261217-ubi-ro-anchor-v1-1-071ec384b589@gmail.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261217-ubi-ro-anchor-v1-1-071ec384b589@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemq100015.china.huawei.com (7.152.185.230)



在 2026/12/17 20:11, Malcolm Macdonald via B4 Relay 写道:
> From: Malcolm Macdonald <malcmacd@gmail.com>
> 
> Since commit f78e5623f45b ("ubi: fastmap: Erase outdated anchor PEBs
> during attach"), ubi_wl_init() synchronously erases every fastmap
> anchor PEB that the attach doesn't use, so that a later power cut
> can't leave an old anchor for the next fastmap attach to find. On a
> read-only attach (a write-protected MTD device, or any other reason
> for ubi->ro_mode) that erase fails with -EROFS, ubi_wl_init() fails,
> and so does the whole attach:
> 
>    ubi0 error: ubi_io_sync_erase: read-only mode
>    ubi0 error: ubi_attach_mtd_dev: failed to attach mtd1, error -30
> 
> An attach with fastmap off meets such anchors on any device that has
> a fastmap, because its full scan counts even the current fastmap's
> anchor as outdated. Fastmap off is the default for the ubi.mtd=
> parameter (enable_fm unset) and what ubiattach --disable-fastmap asks
> for, so a device with a fastmap can't be attached read-only that way
> at all. With fastmap on it happens when a power cut during a fastmap
> update left the previous anchor next to the new one. A read-only
> attach is what a boot loader or rescue system uses precisely because
> it must not write, so the device becomes unreadable where it is needed
> most.
> 
> A read-only attach doesn't need the erase. It writes nothing, so it
> can't run the fastmap update that f78e5623f45b protects against, and
> it leaves the flash as it found it: the next read-write attach sees
> the same anchors and handles them as it would have anyway. Schedule
> their erasure like any other outdated fastmap PEB instead; the
> background thread doesn't run work in read-only mode, and
> shutdown_work() drops the work at detach.
> 
> Reproducer with stock drivers (fastmap-enabled UBI as a module):
> 
>    truncate -s 64M /tmp/ubi.img; losetup /dev/loop0 /tmp/ubi.img
>    modprobe cmdlinepart 'mtdparts=rodisk:-(ubi-ro)ro'
>    modprobe block2mtd block2mtd=/dev/loop0,128KiB,rwdisk  # mtd0
>    ubiformat -y /dev/mtd0
>    modprobe ubi fm_autoconvert=1
>    ubiattach -p /dev/mtd0
>    ubidetach -p /dev/mtd0               # writes a fastmap
>    rmmod ubi block2mtd
>    modprobe block2mtd block2mtd=/dev/loop0,128KiB,rodisk  # mtd1 is ro
>    modprobe ubi mtd=ubi-ro              # -EROFS without this change
> 
> Tested on x86_64 in KVM, with UBI built from this tree with
> CONFIG_MTD_UBI_FASTMAP:
>   - the commands above, and the same steps with data in a static
>     volume: without this change the read-only attaches with fastmap off
>     (ubi.mtd= and ubiattach -f) fail with -EROFS; with it they attach
>     by full scan, the data reads back, the image is unchanged, and the
>     next read-write attach still attaches by fastmap. A read-only
>     ubiattach with fastmap allowed attaches by fastmap either way;
>   - a simulated NAND (16 KiB pages, 512 PEBs) that counts program and
>     erase operations: after 40 power cuts spread over the 33 program
>     and erase operations of a detach's fastmap update, each followed by
>     a write-protected attach with fastmap allowed, 3/40 of those attach
>     without this change and 40/40 with it. None of them writes, and the
>     read-write attach after each cut succeeds.
> Also on an iPad mini 1 (s5l8942x, raw NAND) with a 6.12 kernel that
> has the same change: its backup boot loader attaches the NAND
> write-protected, and now boots with the main kernel's fastmap on the
> flash.
> 
> This change was developed with an AI coding assistant (Anthropic's
> Claude, run through Hermes Agent): it traced the bug, wrote the fix and
> this changelog, and ran the tests described above.
> 
> Fixes: f78e5623f45b ("ubi: fastmap: Erase outdated anchor PEBs during attach")
> Cc: stable@vger.kernel.org
> Signed-off-by: Malcolm Macdonald <malcmacd@gmail.com>
> ---
> Not done: the mainline code ran only in KVM on x86_64 (UBI built from
> this tree as a module, with CONFIG_MTD_UBI_FASTMAP), on block2mtd and
> on a simulated NAND; the run on real NAND (an iPad mini 1) used a 6.12
> kernel with the same hunk. ubi.mtd= was tested as a module parameter,
> not on the kernel command line with UBI built in. nandsim was not used:
> it has no way to make the device read-only, hence block2mtd with an
> mtdparts "ro" partition. A script that runs the reproducer with data
> checks in a static volume is available on request.
> ---
>   drivers/mtd/ubi/wl.c | 7 ++++++-
>   1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/mtd/ubi/wl.c b/drivers/mtd/ubi/wl.c
> index 5a0db928a..694dcbdee 100644
> --- a/drivers/mtd/ubi/wl.c
> +++ b/drivers/mtd/ubi/wl.c
> @@ -1892,8 +1892,13 @@ int ubi_wl_init(struct ubi_device *ubi, struct ubi_attach_info *ai)
>   			 * must make sure that the fastmap attach code doesn't
>   			 * find any outdated fastmap anchors, hence we erase the
>   			 * outdated fastmap anchor PEBs synchronously here.
> +			 *
> +			 * A read-only attach can't erase anything and doesn't
> +			 * need to: it writes nothing, so the next read-write
> +			 * attach finds the flash unchanged and handles these
> +			 * anchors itself.
>   			 */
> -			if (aeb->vol_id == UBI_FM_SB_VOLUME_ID)
> +			if (aeb->vol_id == UBI_FM_SB_VOLUME_ID && !ubi->ro_mode)
>   				sync = true;

Reviewed-by: Zhihao Cheng <chengzhihao1@huawei.com>
>   
>   			err = erase_aeb(ubi, aeb, sync);
> 
> ---
> base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
> change-id: 20261217-ubi-ro-anchor-c550e8af5594
> 
> Best regards,
> --
> Malcolm Macdonald <malcmacd@gmail.com>

