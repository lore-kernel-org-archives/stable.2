Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143337;
	b=ZFdzsNtf0Kgk5sbpOs/xUgpOpVH9zDsMQxK4TnIdvElIpA1rWnlrQXegLXvP819l5xAE
	 s8OoB682Oeh2iJB0HxEyvlRyO9MVbuWq1le2QdzXL+mygVC7zo3OsV5MuzbljPXoi9bEV
	 0IezvBvmW4uNDkPRQl2zX9cIukN3tae2UcQw5HKE8ib5M/Ti3wcZsCnIJ4FFNutlcCJ7a
	 TDgw8K+1hT8cA9/fBnLlyrrI/3NAhsVDwsvOoa//x0mCIbwGXZyZdV0AI2vjRi1d0bE0D
	 dWUg9T4v6FpEw4xnRWDjbwbm/He1Ar5sbTKI9AM9s2+BNox50jTQKLUd3xGMvgE6fxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143337;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:From:To:Cc:Subject:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=M7vYJMpOnYe2sq7mCZFI9oR6KSLV/24SSwfpvhmKtKM=;
	b=sF6/VNVt1a+KPkcur7NbSDVA/9JNaQqbclX9708WlqVFNOpCL3XOzkmco5tEVCJ3kq8O
	 FQV2eo6iQxPlKtnnJcEw4iuGeBtyrui+NjBsWZZeRVmnUHkluqPjaH0QzZUDbSk92l8Z+
	 TjLQH5fP67tbguudyiibE4iUDf/Xog2T3wZxBIw7XCMUWnf5VCadkG8EfwV/8k+fAlR9W
	 TZeKYXUo8DdSKMvDbO5LRryGDaT7gMrd6YwqePgFNcJM3ZLCeXg+VL3e1hatOdwH9Z/Bu
	 ZQ3RDggSr6oxGdmUf2BGwmBR86DPqKzijH3qaLcswJmmK9iNdm1c+Ugcb10IrjIKTfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=jmmLQnwJ;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AE3606A327;
	Sun, 13 Dec 2026 06:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0AE3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=jmmLQnwJ
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id C1D64229;
	Sun, 13 Dec 2026 07:26:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797143168;
	bh=s6oYDxNzj6/UesCLNeMN/t1rfwmeMVnPr7yGqXu5sRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jmmLQnwJdQD0rWpVO8GuQQhZ1UjOkqdjtDfmxmsppodUxjR5YZEjTKBgQmqYdFfhJ
	 KOgQok1NEBLltyFa+m5CWHW/3mR737IySex5QNkV/0DTxn8H9yhBlUtgBS37I55VYk
	 ODmuqmTK5uO+UwMrKCdDDlnunTmITWJWULeoXIoY=
Message-ID: <372d764f6230a77af63d42a2d378b808@killaraus.ideasonboard.com>
From: laurent.pinchart@ideasonboard.com
To: Lingfei Cheng <chenglingfei@foxmail.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 Lingfei Cheng <chenglingfei@foxmail.com>, linux-media@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] media: mali-c55: Free the IRQ before media teardown
Date: Sun, 13 Dec 2026 15:28:49 +0900
In-Reply-To: <tencent_578CC72F2EF9C70DF2100C58875AD407BB05@qq.com>
References:  <tencent_578CC72F2EF9C70DF2100C58875AD407BB05@qq.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello,

This is an automated reply.

You have sent a patch or bug report that appears to have been generated
by an LLM. The commit message, code and/or problem description show
little to no real understanding of the issue and changes being proposed,
and lacks adequate testing on real hardware.

Such patches or reports require a large amount of work to handle. They
rely on maintainers to propose - and often even implement - a proper
design. The probability that the author will learn from the experience
to improve their future contributions is close to zero.

As a result, to make good use of maintainer time and keep the kernel
development process sustainable, your contribution has been rejected.

If you believe the change you proposed is important, take time to study
the problem, learn, and develop a solution without AI assistance.
Answering this e-mail or generating a new version of a patch by feeding
this reply to an LLM will only result in your e-mails being ignored.

Please note that if your patch attempted to address an important
problem, maintainers or other contributors can submit and merge a
similar or entirely different fix without crediting you.

Your contributions to the Linux kernel will be welcome if you genuinely
desire to invest your time and learn. If you however persist wasting
maintainer and reviewer time, your e-mail address will be added to my
block list.

Thank you,

Laurent's mail bot

On Sun, 13 Dec 2026 03:07:21 +0000, Lingfei Cheng <chenglingfei@foxmail.com> =
wrote:
> mali_c55_remove() does not free the IRQ requested by runtime resume. The
> stale irqaction can still invoke mali_c55_isr() after devres_release_all()
> has released the managed mali_c55 object; drvdata is cleared only
> afterwards, so the ISR reads mali_c55->base from freed memory.
>=20
> This can result in the following KASAN report.
>=20
>   BUG: KASAN: use-after-free in mali_c55_isr+0x47/0x440 [mali_c55]
>   Read of size 8 at addr ffff888012c30040 by task irq/26-mali-c55/186
>   Call Trace:
>    <TASK>
>    [...]
>    kasan_report+0x117/0x180
>    __asan_load8+0x94/0x100
>    mali_c55_isr+0x47/0x440 [mali_c55]
>    osnoise_arch_unregister+0x240/0x240
>    irq_thread+0x165/0x3c0
>    kthread+0x297/0x300
>    ret_from_fork+0x4da/0x800
>    ret_from_fork_asm+0x22/0x80
>    </TASK>
>=20
> Free the IRQ before media teardown and devres release. Guard the call with
> irq_has_action() because runtime suspend may already have freed it.
>=20
> Fixes: d5f281f3dd29 ("media: mali-c55: Add Mali-C55 ISP driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Cc: stable@vger.kernel.org
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
> ---
>  drivers/media/platform/arm/mali-c55/mali-c55-core.c | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> Tested on v7.4-rc6 (292ac9b693fa) in QEMU with a synthetic Mali-C55
> platform device and an injected IRQ during driver removal.
>=20
> KASAN reported a use-after-free in mali_c55_isr() in four unpatched
> runs.  The issue was absent in the patched runs.
>=20
> A reproducer and logs are available privately on request.
>=20
> diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-core.c b/drivers/=
media/platform/arm/mali-c55/mali-c55-core.c
> --- a/drivers/media/platform/arm/mali-c55/mali-c55-core.c
> +++ b/drivers/media/platform/arm/mali-c55/mali-c55-core.c
> @@ -863,6 +863,9 @@ static void mali_c55_remove(struct platform_device *pde=
v)
>  {
>  	struct mali_c55 *mali_c55 =3D platform_get_drvdata(pdev);
> =20
> +	if (irq_has_action(mali_c55->irqnum))
> +		free_irq(mali_c55->irqnum, &pdev->dev);
> +
>  	mali_c55_media_frameworks_deinit(mali_c55);
>  	if (!pm_runtime_suspended(&pdev->dev)) {
>  		__mali_c55_power_off(mali_c55);
>=20
>=20
>=20
