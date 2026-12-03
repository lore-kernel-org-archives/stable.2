Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318106;
	b=nsyGbls2CIm7WlKT64toSQuV906ZO1Mn52cItTa7vq4eh9N9EphdRtumUfwaiS4gTUbP
	 VG5Ltk0HFfRLzxPWUWf9qaJvGCtGbmXoQ+M+1/2snfja4/6neckcaK06YvRpQUcrK3qPE
	 GZbwVcYxiGUKSF6pZox2kKsnwslMJuRESeOBCzDAQ230dDIE/dFuN7/PeA0kpGTPbRJIm
	 f/rx2a+wkQA8a+nGGXRx7BnwpdGTd9hUfac6Z0k+LtJ0YqZUjAUU7Id+lITtHLuc4yZcK
	 n4pnAZzgCa2jeSuPIiXxLp/qi8NVMGiMgM4P6nRxaCy+QOJ83JQ3YCDo2niE/9v2RGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=CL79l7vhJRYC28dZMB0hWpwaKvufnQgaRslKRKDobq8=;
	b=HVeDoicJNGN+QSiDitJ6Dk6xpeTZm4rdZstLsklt8dBytNywFAybgq0y8HfxMcDk1Rr5
	 OJW/RppfPZV9TS2yNZnyJ9hkJ8VENxicYXSMOPh/mJbAe8BYN5Br2sHpEeKLELa5/vnVp
	 qf+6Uf11X5ysoSex8nulAr2Rxtytm5GinDlk+afvOfQoyctwtSo64uglRoREgz6YLakLw
	 2njZu15wTHLhgUWo+G5dLcz13iYBTLPvkDVutJTJSVaZ9G1BdV/TAu99W5aRZzbTKO3KC
	 +g8NUbHnNMqS4SAs5LqdoAs1j2Y1QCjcb2cwKW9QlqI0Axi1N4J4pMvO9G9RSnBqXDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jQfUkQ/d";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250BC606A680
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 17:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250BC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jQfUkQ/d
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso833002a91.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 09:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796318105; x=1796922905; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CL79l7vhJRYC28dZMB0hWpwaKvufnQgaRslKRKDobq8=;
        b=jQfUkQ/dFuG/Z0oNMI0MTC6rg/HA/tFogrohHtaVeYPHpDPpIepL4XXhP7tZXBES+4
         vrrDJo60+D9tcodir8hfy1Zfn3YgAvFdO7WaZHb0X2COyqcsXsb4qFtCZpEDQoBjWIga
         2TIK2i06gs/eIhd/VAO/8DtDn7Q+gVkBiViP0OvBtbBqprFk7Y5Wk7s45zVtkn2mHCSR
         KopX7zjp6JqqedyXNZy3cLUy8DTXSyFaiuHVCtSENts47dw9veaMlrk52M3KZo0+Qafe
         Zv+lTievg4FaeM3SrAeWj/RGsN50IadJvJCfNQ6AOE9ObEmYgj9ej2Uw/npLhyse7QSL
         vABg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318105; x=1796922905;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CL79l7vhJRYC28dZMB0hWpwaKvufnQgaRslKRKDobq8=;
        b=GSq+s4itY7xcVfiY7TsOvPodSPxQVRmHD4tE3nNq4VcCvwH/xMS9Lv3gkF28PIzSQB
         WM1pgcgTfvPm8AaGcIIWWJIit7XPqInRpT2l5QzM0xIHiRCU9r25yoDF8irGhKuJsq+i
         cN6lC1SL2UfAXXJEbSnfmW2j+gCqG0H1klFa1RjbOlFhfdEdtMDyG5VjY2iF/O7mqtss
         aVO3Ws5l0r/HJbliq7iFClCW8g5tVH+hKGLzziD41kuBBKIMjhGgu3qdPSjYgp4siBTR
         WN2v7w0hNpkNy+ArBdeYlSg6YGZnQxP07uwS0v+WxJQYc1Tzfi3h3+7Imr2w+dtcv3P/
         XdoQ==
X-Forwarded-Encrypted: i=1; AL+hErFIj4NWsr7TLchaUIBmmpG56nzG+MGywkSFyAI+ZW157bU9LwTZgh5wsLyRcsGdtBqoueFPtVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8f0VEv7yX4y3xLJMLVrGmsKawtQdElKTFwFtQ+Dhmq/fFsgYwP
	0eKzB3cSqio/8lLshiK2QZWeeefxyBg3Be4yiaqufyKtGbLDusqERh4=
X-Gm-Gg: AZFdTZdiHCD6bMSnrh2AvKuuVXnyyBBvLomp447Jg+1has/ufb4CedYffKwt6tPTuQy
	Y6kN6eMPRYIbIAycd7bgoSr0jt58teKSroSiYUp478SjPOgF/GCyzn9iuikMEMODEpikXWNBZHt
	M63qaC1y4/M/pNWBBVzHFSZZ8e87F1YeJCKpQtM3jEI81Bds/RTk8bQMdaMunqYKg7+CcGnK759
	cYgVS9akLnfQROHE+8PFcwn2JjTE5UjOcFu0d6WAO6VMnDo2i4o2vA1K/tNbKCGNzaSgFB9lfv+
	0DeqAJ3o6rACzYRBEKzIP9WQu6fuWu9cX8dyH0xzbVHhtqfbE6EFjSptqYk+QO8BLYWxr1tGCb+
	K60XAftOloXAMUUm4kRweg5qbRkkqiWDN51tjJ7PJFRqpaqTudh1dkdn/uKkOL6J0uYMQbPHQLt
	DFEVJhLMd8flO4JX/oJosrv8pPFJ7//3EOEmKbfYcJu/WUmPSf/bPcc/VmFQzSaWuEW86tvjKYX
	BAlKJ8os+jFmbEC5YFxy+rvfZVqiOkArcYd8oKRm2+duYIuiBH1WRA/7Qcdx/chw+zWD35BXsa4
	DiEsY8nMXVHXP1Sd/fAeLmT75ewMHwhWfienA4xXWDl+Nx3x4dE8pim+OSGn43OYqQPshzKfwlB
	8a3FcdA==
X-Received: by 2002:a17:90b:184f:b0:3a8:786a:cfed with SMTP id 98e67ed59e1d1-3b5cb8698fbmr1748423a91.37.1796318105231;
        Thu, 03 Dec 2026 09:15:05 -0800 (PST)
Received: from smtpclient.apple ([2406:3003:2002:639c:98c9:2a07:bd34:e694])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c79a37b1sm5240767a91.16.2026.12.03.09.15.03
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 09:15:04 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH] dmaengine: dw-axi-dmac: Fix channel unregistration on
 remove
From: Yige Jiang <yigejiang86@gmail.com>
In-Reply-To: <axGih9WWVJHyeLHk@SMW015318>
Date: Fri, 4 Dec 2026 01:14:51 +0800
Cc: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>,
 Vinod Koul <vkoul@kernel.org>,
 Frank Li <Frank.Li@kernel.org>,
 dmaengine@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <1A2D71F0-CB96-4E88-866B-92347AC50DDA@gmail.com>
References: <20261203032057.d20d61d8715f.dw-axi-dmac@gmail.com>
 <axGih9WWVJHyeLHk@SMW015318>
To: Frank Li <Frank.li@oss.nxp.com>
X-Mailer: Apple Mail (2.3864.600.51.1.1)

Sorry for that. Will do so next time, thanks.

Best,
Yige

> On Dec 4, 2026, at 1:10=E2=80=AFAM, Frank Li <Frank.li@oss.nxp.com> =
wrote:
>=20
> On Thu, Dec 03, 2026 at 02:28:00PM +0800, Yige Jiang wrote:
>> dw_remove() deletes every channel from dw->dma.channels. The managed
>> dma_async_device_unregister() subsequently walks that list to =
unregister
>> the channel devices. It finds none, leaving the dma<N>chan<M> devices
>> registered and their chan_dev->chan pointers uncleared.
>>=20
>> Devres then frees dw->chan[], which embeds each dma_chan. Reading the
>> remaining channel devices' sysfs attributes can dereference freed
>> memory. The channel devices and their per-CPU counters also leak. The
>> list was already emptied too early before the conversion to managed
>> DMA device registration.
>>=20
>> Keep the channels on the list and only kill their tasklets in remove.
>> The interrupts have already been freed, so they cannot schedule more
>> tasklets. The managed unregister can then clear chan_dev->chan and
>> unregister the channel devices before the channel array is freed.
>>=20
>> Fixes: 1fe20f1b8454 ("dmaengine: Introduce DW AXI DMAC driver")
>> Cc: stable@vger.kernel.org
>> Link: =
https://lore.kernel.org/all/20260727211146.D154F1F00A3A@smtp.kernel.org/
>> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>> ---
>=20
> Can you combine similar fixes of the same subsystem to one patch =
series
> next time.
>=20
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
>=20
>> Based on dmaengine next as merged in next-20261201.
>> Compile-tested on next-20261104: arm64, GCC 14.2.0, W=3D1,
>> CONFIG_DW_AXI_DMAC=3Dy and CONFIG_COMPILE_TEST=3Dy.
>> Baseline and patched objects built without warnings.
>> The code changes are the same as in that build.
>> No hardware or runtime test was performed.
>>=20
>> drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 7 ++-----
>> 1 file changed, 2 insertions(+), 5 deletions(-)
>>=20
>> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c =
b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
>> index =
7520c78f55ccf69294fdbc055d683469cf8c3078..cf8c4403d7ddae3bd0f3028098346e9a=
0a526d33 100644
>> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
>> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
>> @@ -1630,7 +1630,7 @@ static void dw_remove(struct platform_device =
*pdev)
>> {
>> struct axi_dma_chip *chip =3D platform_get_drvdata(pdev);
>> struct dw_axi_dma *dw =3D chip->dw;
>> - struct axi_dma_chan *chan, *_chan;
>> + struct axi_dma_chan *chan;
>> u32 i;
>> int ret;
>>=20
>> @@ -1655,11 +1655,8 @@ static void dw_remove(struct platform_device =
*pdev)
>>=20
>> of_dma_controller_free(chip->dev->of_node);
>>=20
>> - list_for_each_entry_safe(chan, _chan, &dw->dma.channels,
>> - vc.chan.device_node) {
>> - list_del(&chan->vc.chan.device_node);
>> + list_for_each_entry(chan, &dw->dma.channels, vc.chan.device_node)
>> tasklet_kill(&chan->vc.task);
>> - }
>> }
>>=20
>> static const struct dev_pm_ops dw_axi_dma_pm_ops =3D {
>>=20
>> base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0

