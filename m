Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999490;
	b=FiKDWhabux34rGev2tbo/SKR7+DMMEwDutHmX/gUdJzFoc0zpB4fyrB9jyKiGL/bBEJt
	 xkvAiuWTxVxUp+nFPvPM2dQRKdfubr1spHeWL310IH668htxsZZy8E3gYQ8hBP1yjp3uK
	 r1FMGbB73NVPH2hWaK9rM8IDpiIQ1rRWGzeTBlwrTF4foWsxfnMnno8lRB20u7+uRlaK3
	 oMYbSPv728j6BIPvCrq7zWHutBuxA/5VoKuJJRUYQmU7ZC9rxyxOdTZjNjksd23p4qDOZ
	 iR/Mw1yy8HjOhorpivFNJZzZznKhsP4ieFVWtFn9UOTd5HD6Vjs6qBdyR+qouIum3rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999490;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:User-Agent:
	 MIME-Version:Content-Type:X-CMS-MailID:X-Msg-Generator:X-RootMTR:
	 X-EPHeader:X-CMS-RootMailID:References;
	bh=0R9Nlg/5JaDaQ9IDnCgC16Y86xJtrI1UpOtLUNTfYao=;
	b=K9m8A9PGS9Ry8FzX4CTWz5KFDMZVeiUIlzirq3UkzNP12Rwf3jZmrISItlhDnUsmUr1g
	 7TypH4zeXEseLK+pHzWTQygtW0ogDycfku6qJsRIye8LR/UKuPAvDwLWlI8ZOVF1FDL95
	 aK9I0RFULBMzy/prV+487BQ4Wa/LyBB9RORr3Ol6JpHy5gRrYWZRa4dFGseBaCs7Nsp60
	 4oS5RxpGfVoSI7WueujldVJpmGjrQvlxC2yV1sriIG8X3rw+mWLyG5GqM+9YVrNTrj/QB
	 0Bl8svFV33AVwjL0/OkopTodGe7FNEkX28blr5Tsi5/0hx7LMMT9YVj5tRcujzSWNlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=W6PpHHGs;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F8B606A331;
	Fri, 11 Dec 2026 14:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F8B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=W6PpHHGs
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261211143127euoutp0265e36b554d6b14e68c6fef428688723b~wOYNJrVwr0641306413euoutp021;
	Fri, 11 Dec 2026 14:31:27 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261211143127euoutp0265e36b554d6b14e68c6fef428688723b~wOYNJrVwr0641306413euoutp021
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796999487;
	bh=0R9Nlg/5JaDaQ9IDnCgC16Y86xJtrI1UpOtLUNTfYao=;
	h=From:To:Cc:Subject:In-Reply-To:Date:References:From;
	b=W6PpHHGsKE0nyFzqwATuPl/YS15mD76nyPemqhxn/pGVeY2j8T2hCFrbHCKazCD1d
	 fAx9KSUeddR4Jdc5XeMn3+HOVytlZLVK9vQCzpDXDGY3IbkgMyvLe1IG9xUKYTTGCx
	 sOKMjwHaVYiShrzOBdSO9MJv92ramtUyDeKXxQkw=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261211143126eucas1p1033ef1986b8287edb12eb7974ec852fd~wOYMXnQK62529925299eucas1p1V;
	Fri, 11 Dec 2026 14:31:26 +0000 (GMT)
Received: from localhost (unknown [106.120.51.111]) by eusmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261211143126eusmtip265870693c00ebef4813d7b685c3c4576~wOYMURS5B0705907059eusmtip22;
	Fri, 11 Dec 2026 14:31:26 +0000 (GMT)
From: Lukasz Stelmach <l.stelmach@samsung.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-media@vger.kernel.org,  linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,  stable@vger.kernel.org
Subject: Re: [PATCH] media: samsung: s5p-g2d: set drvdata before
 video_register_device()
In-Reply-To: <8C96B5ED-AAF9-4711-972B-D041CA6CC522@stu.pku.edu.cn> (Yuanfu
	Xie's message of "Tue, 8 Dec 2026 20:31:25 +0800")
Date: Fri, 11 Dec 2026 15:31:21 +0100
Message-ID: <oypijdo6arkhxi.fsf%l.stelmach@samsung.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-="; micalg="pgp-sha256";
	protocol="application/pgp-signature"
X-CMS-MailID: 20261211143126eucas1p1033ef1986b8287edb12eb7974ec852fd
X-Msg-Generator: CA
X-RootMTR: 20261211143126eucas1p1033ef1986b8287edb12eb7974ec852fd
X-EPHeader: CA
X-CMS-RootMailID: 20261211143126eucas1p1033ef1986b8287edb12eb7974ec852fd
References: <8C96B5ED-AAF9-4711-972B-D041CA6CC522@stu.pku.edu.cn>
	<CGME20261211143126eucas1p1033ef1986b8287edb12eb7974ec852fd@eucas1p1.samsung.com>

--=-=-=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

It was 2026-12-08 wto 20:31, when Yuanfu Xie wrote:
> g2d_probe() registers the video device before it stores the driver data:
> video_register_device() is at
> drivers/media/platform/samsung/s5p-g2d/g2d.c:709, video_set_drvdata() at
> :714 and dev->vfd =3D vfd at :715 (master 292ac9b693fa).
>
> Once video_register_device() has returned, /dev/video0 can be opened and
> g2d_open() runs with video_drvdata(file) still NULL.  It stores that
> NULL in ctx->dev (:243) and the first dereference is
> mutex_lock_interruptible(&dev->mutex) (:248), which takes the lock
> address from the NULL pointer.
>
> Trace from a v7.3 KASAN test kernel with an unmodified s5p_g2d module.
> The open() came from a second CPU while the probe thread was held for 3
> s right after __video_register_device() by a kretprobe test module:
>
>  BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
>  Read of size 8 at addr 0000000000000120 by task cat/85
>  CPU: 1 UID: 0 PID: 85 Comm: cat Tainted: G           O        7.3.0 #1 P=
REEMPT(lazy)
>  Call Trace:
>   <TASK>
>   __mutex_lock+0x109/0x1500
>   g2d_open+0x154/0x360 [s5p_g2d]
>   v4l2_open+0x11a/0x250
>   chrdev_open+0x159/0x370
>   do_dentry_open+0x253/0x850
>   vfs_open+0x5a/0x1b0
>   path_openat+0x96d/0xe40
>   do_file_open+0x17c/0x2a0
>   do_sys_openat2+0xbe/0x160
>   __x64_sys_openat+0xd0/0x140
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000120
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>
> The lock is dev->mutex, the mutex mutex_init() sets up in g2d_probe()
> (drivers/media/platform/samsung/s5p-g2d/g2d.c:630) that vfd->lock points
> at as well (:688).  dev is NULL, so the lock address is 0xc8,
> offsetof(struct g2d_dev, mutex)
> (drivers/media/platform/samsung/s5p-g2d/g2d.h:17-30): what gets locked
> is the zero page, memory that was never initialized as a mutex.  On the
> test kernel CONFIG_DEBUG_MUTEXES makes __mutex_lock() first read
> lock->magic (kernel/locking/mutex.c:625), 0x58 bytes into struct mutex
> on that kernel: 0xc8 + 0x58 =3D 0x120, the faulting address.  Without
> CONFIG_DEBUG_MUTEXES the check is not compiled in
> (kernel/locking/mutex.c:43) and the same call faults on lock->owner at
> 0xc8; either way the opening task is killed by the NULL pointer
> dereference.
>
> Store the driver data before the video device is registered, so that an
> open() always finds the set up g2d_dev.  video_set_drvdata() and
> dev->vfd =3D vfd only depend on vfd
> (drivers/media/platform/samsung/s5p-g2d/g2d.c:680) and dev (:625), both
> allocated earlier in the probe.  No error-path changes are needed: a
> video_register_device() failure still releases the m2m device and the
> video device (:721-724), and the probe then returns the error with dev
> freed by devm.
>
> Fixes: 918847341af0 ("[media] v4l: add G2D driver for s5p device family")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/media/platform/samsung/s5p-g2d/g2d.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
> CONFIG_VIDEO_SAMSUNG_S5P_G2D=3Dm enabled and the s5p_g2d module built from
> unmodified v7.3 source: an open() of /dev/video0 from a second CPU while
> the probe thread was held for 3 s right after __video_register_device()
> by a kretprobe test module produced the report above in 3/3 runs.  With
> this patch applied the same test gave no KASAN report or Oops in 1/1 run
> and the device registered normally once the probe continued.  checkpatch
> --strict is clean; the probe order is the same on master 292ac9b693fa,
> where the patch applies.
>
> A reproducer is available privately on request.
>

Reviewed-by: Lukasz Stelmach <l.stelmach@samsung.com>

> diff --git a/drivers/media/platform/samsung/s5p-g2d/g2d.c b/drivers/media=
/platform/samsung/s5p-g2d/g2d.c
> index a18b13db19d5..2a213eb51475 100644
> --- a/drivers/media/platform/samsung/s5p-g2d/g2d.c
> +++ b/drivers/media/platform/samsung/s5p-g2d/g2d.c
> @@ -706,13 +706,14 @@ static int g2d_probe(struct platform_device *pdev)
>  	}
>  	dev->variant =3D (struct g2d_variant *)of_id->data;
>=20=20
> +	video_set_drvdata(vfd, dev);
> +	dev->vfd =3D vfd;
> +
>  	ret =3D video_register_device(vfd, VFL_TYPE_VIDEO, 0);
>  	if (ret) {
>  		v4l2_err(&dev->v4l2_dev, "Failed to register video device\n");
>  		goto free_m2m;
>  	}
> -	video_set_drvdata(vfd, dev);
> -	dev->vfd =3D vfd;
>  	v4l2_info(&dev->v4l2_dev, "device registered as /dev/video%d\n",
>  		  vfd->num);
>=20=20
>
>
>

=2D-=20
=C5=81ukasz Stelmach
Samsung R&D Institute Poland
Samsung Electronics

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXpuyqjq9kGEVr9UQsK4enJilgBAFAmscCTkACgkQsK4enJil
gBBdUgf/ci+TSliFHjvKucpERbKrhgPdtCnrqq2JHpHKG9CDNo8d5cjXmPFDhn6N
fLHqRt1q8liPUmqjPre9DOZ03lHNXWlKsXZwycf2DX6B+w+FqjiLCGFDlTMOZLcM
wcTkBdg/SvkEViqgkyHkdiYCIseK+Rr6yVxB6jCGX2ahND7AmsyNfV2Jq46kmlzU
ExUfOYdrkhEqLgoY/UbCgp10SgIayx0OODCeng/oCVMRSA/qpSpTFbgDAjNTe3xr
9/wmK3oFYSzn73vUmENMy2PwEQxZSajuVi+Tl9GyQ+EPbeyb5u7VQ4veFh9oUvjG
2okA9fLkCAv8xIQbheuOk4JRHNBRQA==
=BHvs
-----END PGP SIGNATURE-----
--=-=-=--
