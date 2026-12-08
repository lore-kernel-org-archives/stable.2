Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695287;
	b=2/le0MmvA1YuFIvMQ1ySj3nPBrfbfzbU2lARRDQH5k7k7cuvoVEQPUEGx6w3CMjK94NH
	 0F7e7zlvoAXsP54aszbSwoJSg4qsChDLjd5RSaVLojd0jY83/TcaYrp1TXwdkPHIk/WYR
	 Xwc+T5VNHVCNg0xO73vZ0G7aFpfaZdPTo+0SUMk0A6KaHOO1ma0yHYC+6l/TGu9fDYPtd
	 CQyoUZ47i7A9NKBhWyfh+gq5/tRyrfgkg0s+CsDS/xpAVdzO/Vu+tKoFiLQswaO/r9CSQ
	 hcxxLvBc6VLstWvqDynI62FJ2WmuR6RzrP4h1tKbxZT2Z9kNzuS5AVykXRZIDHSqBaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695287;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:Content-Type:To:Subject:
	 Message-Id:Mime-Version:Date:References:Content-Transfer-Encoding:
	 Reply-To:Cc:Received:In-Reply-To:From:X-Lms-Return-Path:User-Agent;
	bh=L/r9aiWUVTDULEADjS4OnjiuCqo8OZbg0GB9plsENdA=;
	b=C2rb4w4cDI/UIfl2PU/mAViYibHU/++Y8EmMPxbhjGGMjSR6mMDUaHUOwD+yhZjMSWsi
	 M6OGXwNAEI5wmPUrvJoShz33nSna+s+QOvCfoSkkVe4yx1POe2UHR2dlPJfUkWUPdYo8T
	 vv6ggEbA1X0laFCyzilNmEC6EPUzvInW/G313JI/c/NWfThJY8xJJgo2XWiVLXVyZQAU5
	 4be7RFCg93JPX9wsJSOAyet8MlVaIVCR2muSGeUlh2kjbVsMS0d05H51hWN6OCMk8xDif
	 g4cVn2xkbLWSf6Iavsa3l25gDYp7nrAzIsVfRMka2P6Rx6Z9Ww7ncVBwJWGvNuab0EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=PJERI3zY;
	arc=none smtp.remote-ip=209.127.231.51
Received: from va-2-51.ptr.blmpb.com (va-2-51.ptr.blmpb.com [209.127.231.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2B5606A680
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 02:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E2B5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=PJERI3zY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796695278;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=L/r9aiWUVTDULEADjS4OnjiuCqo8OZbg0GB9plsENdA=;
 b=PJERI3zYrBGBYtFaagbuM9xLAalb0JAYMaOMdw9xu+E6zaweYW08qxOMQCC/UOJxvwoUx1
 FmWCDYl9M/ywKR77q/6CAA0vZVewSHnGsPAoAxnG8LJWFutLU8VS8e+M5ZLfbFa7twEOUB
 wjTAFUL5fGKUKA5kJTGH1niDi4J+o8k7H67MS6+5sJGTaoZzVA239xKCD3sQEcYJV29+N0
 K7RvvRuqPE7F6ftpTWA3RDvEdH5GeDlukqIsYUUnG1k7Y6Z2q15wO6/AaPbF8n4xz1LKq9
 JYlRZ8o0NJTblI7J3pAO9BSFpsQhov+pXTk8ZTq2sCsNo0jhM+lnfWF7c++V5w==
X-Original-From: yu kuai <yukuai@fygo.io>
Content-Type: text/plain; charset=UTF-8
To: "Thanh Nguyen" <thanhnguyxntester@gmail.com>, 
	"Song Liu" <song@kernel.org>, "yu kuai" <yukuai@fygo.io>
Subject: Re: [PATCH] md: flush running sync_work in stop_sync_thread()
Message-Id: <da621e4b-1cc6-4b2f-84c1-11d25b54009a@fygo.io>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Date: Tue, 8 Dec 2026 10:01:13 +0800
References: <20261201084150.1120-1-thanhnguyxntester@gmail.com>
Content-Transfer-Encoding: quoted-printable
Reply-To: yukuai@fygo.io
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	<linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>, 
	<syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com>
Received: from [192.168.1.104] ([39.182.0.152]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 02:01:16 +0000
In-Reply-To: <20261201084150.1120-1-thanhnguyxntester@gmail.com>
From: "yu kuai" <yukuai@fygo.io>
X-Lms-Return-Path: <lba+26b1764ed+407eee+vger.kernel.org+yukuai@fygo.io>
User-Agent: Mozilla Thunderbird

Hi,

=E5=9C=A8 2026/12/1 16:41, Thanh Nguyen =E5=86=99=E9=81=93:
> In md_start_sync() on the not_running path, MD_RECOVERY_RUNNING is
> cleared before calling mddev_unlock(mddev). After mddev_unlock()
> releases reconfig_mutex, both mddev_unlock() and the remainder of
> md_start_sync() continue dereferencing mddev (e.g., mddev->thread,
> mddev->sb_wait, __mddev_resume(), and mddev->sysfs_action).
>
> Meanwhile, stop_sync_thread() fails to wait for a running
> mddev->sync_work in two ways:
> 1. If MD_RECOVERY_RUNNING is already cleared, stop_sync_thread() returns
>     immediately without flushing mddev->sync_work.
> 2. Even when MD_RECOVERY_RUNNING is still set, it checks
>     work_pending(&mddev->sync_work), which returns false once a worker
>     has dequeued and started executing md_start_sync().
>
> As a result, do_md_stop() can finish stopping and cleaning the array and
> allow mddev_put() -> mddev_delayed_delete() -> mddev_free() to kfree()
> mddev while md_start_sync() is still executing inside mddev_unlock(),
> causing a slab-use-after-free.
>
> Use work_busy(&mddev->sync_work) instead of work_pending(), and also
> flush mddev->sync_work when MD_RECOVERY_RUNNING is already cleared so
> stop_sync_thread() does not return while md_start_sync() is still
> running.
>
> Fixes: db5e653d7c9f ("md: delay choosing sync action to md_start_sync()")
> Reported-by: syzbot+58beac388fb46ea52592@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D58beac388fb46ea52592
> Cc: stable@vger.kernel.org
> Signed-off-by: Thanh Nguyen <thanhnguyxntester@gmail.com>
> ---
>   drivers/md/md.c | 10 ++++++++--
>   1 file changed, 8 insertions(+), 2 deletions(-)

Same problem is already fixed:

[PATCH v7 0/2] md: fix sync_work vs array teardown races - Li Youhong=20
<https://lore.kernel.org/all/20261126083210.210866-1-dayou5941@163.com/>

>
> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 03e35386a..81c6318d1 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -5200,8 +5200,14 @@ static void stop_sync_thread(struct mddev *mddev, =
bool locked)
>   	int sync_seq =3D atomic_read(&mddev->sync_seq);
>  =20
>   	if (!test_bit(MD_RECOVERY_RUNNING, &mddev->recovery)) {
> -		if (!locked)
> +		if (work_busy(&mddev->sync_work)) {
>   			mddev_unlock(mddev);
> +			flush_work(&mddev->sync_work);
> +			if (locked)
> +				mddev_lock_nointr(mddev);
> +		} else if (!locked) {
> +			mddev_unlock(mddev);
> +		}
>   		return;
>   	}
>  =20
> @@ -5213,7 +5219,7 @@ static void stop_sync_thread(struct mddev *mddev, b=
ool locked)
>   	 * never happen
>   	 */
>   	md_wakeup_thread_directly(&mddev->sync_thread);
> -	if (work_pending(&mddev->sync_work))
> +	if (work_busy(&mddev->sync_work))
>   		flush_work(&mddev->sync_work);
>  =20
>   	wait_event(resync_wait,

--=20
Thanks,
Kuai
