Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144923;
	b=JpihLyIsRVjLuB+KGvVHFj93PnzPUPUSSgi06KN/dzoK9ApSLNr75Ov1w1ViAIIsSNp6
	 kjKIMmSHMOgeOgA+LXda2HxGVfri7a+4WpBfd2ta4zAtlBEX52F64eTnX1ZXKS5y1UJjY
	 O4KOV+I0piZNWCXA1GeUliaVCQx5r0CdgimLqH4a2v00Kh4ZJaDyWzjSb8sqvhgmczneD
	 kJsWJ2yypHpfyB3g9TDIBMmvAu+nbsvcVTnlzp0ZfdWx61AeDD0K+jOjpdvmlL46RMZNo
	 IihSaHIDFIuF/gdj06hK2QMqgeybGEddYQBl+zAropQ2M9vXZ7hTxZ2p7G6PJQxUTiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
	b=Q5AezCJsKJy1z+iS1EGdXhjfnxmkl4cJ9b3e2xI3BdtLHnW534lerLCA+jaqUbuzXMV/
	 Z+9FYJf3LvNotSTtwG8GhH/5Oxz8j8aK4PPxzt2S8XaB3/eHO8k7YfNeERwEeVO7CqloN
	 xWyF7jidfFIiXDdbYEL281Q80um6T9XacI7Qv72o0sJulf3/PivUOPvl4zawpQkkohF++
	 l0zWA9r+Nip0QbdcOy/pg9BSrhGFbfsmbaUGpfkSwRfCfRT+RxIqwM1OMSIFyo8fv1s3Q
	 Pl4PyP8IXLlft+3bfbVgkfkYrYQ7rDdU4mK/YIctru2xGCII/Nq9EdE/A05gTIZn5FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSJfsrIz;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DE7606A332
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 17:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4DE7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSJfsrIz
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1668143a91.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 09:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144922; x=1796749722; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
        b=nSJfsrIzL0dUqJqEqHABq0yuAdAjEY78JftPtjDQB6qrEQwJ9r9+bSgPJNYwRX7k/u
         GSGQJo7DzW8zocFyxqz5953SqrbuzEC8MglC/1ekMe0z7uMxSmFqn3k8y7pojFjcaM7p
         ogyAVpxZUyio/3IGLbY6JX/YsxEjk35HTZpBvMvvHBb0K9N8E9EKjYlVCbTeB5R2cV8v
         ZEzAynldxA59p4pYz2WnpwE+dj5Cuu4rSOMCJDZZ+mg/N5JVb9rh+0c6kHcS1OKZzxoT
         aWfFls7tcUkO9nljwCmk0V2JaP0y4JLI1bn8cPDHZzaa6RGF18eih/XR3YCLwdYiOsYV
         EKeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144922; x=1796749722;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vbSUmbWMenn17Z9Ryio7pznJtciW5/RODvym5cq56yk=;
        b=MEncUhXN/m+nNTFj8+CdtlgSHYZuQmYhQxOWtPi6P5o4OGr8eAuI4RsDNsHBnRiQ3z
         E2QIGWmeMXCnTCGi8/KjyAY7gL/ncqYKggMlRysETNoKetEINJatq78LxH8/RNavS7Jk
         32aY+jjW0NXz0LoCtAyt3iXQbPhkl/LacRv7y+u0dnCV07T7Nma0xSB3NloFxIYMe7hJ
         1YxtM8qoilTX5tNMWNA+Ktfw+sPs4hn4eiwi2FvSfo89H3KIz8yWwyOAKs/SaN8yzfql
         jmunsleMeKGtimavTBoSqaNlxQVqTesXgBM3rF0tsFgQXO2+eiueL4iGpYDUaN1jSP0f
         cvdg==
X-Forwarded-Encrypted: i=1; AL+hErFbB0SBTvR36Yf18B/rNyVHICX6NQedzcEVDdWRY+vzOaIjK9osmQ/7fpXxhxDCUfKprLY/o4c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9v0v5ZD9t79BUtEN/W7tFbNUK9Yk+ti7+MiHmYqcXNu/XL95e4
	EVLy4jlS8/RZcNYlGRC29Xk+30brKyAadffzirf2Q15M5Q2n3/UoGCo=
X-Gm-Gg: AZFdTZeo0KGdlfhxk1gBgYxA3cL09zx81ndYXIXfC+iqeGQE8BFakgGZg2yARjRo9Bi
	eO9IHSz3uV/d5AZGxJAvjKoHIN8PtwOT0+1b7+4JPrVeYln/9DmnmfyuJRJnygqHqcLfxHiUD/w
	U113S9+PkmwIJeJDCtFBGXwO0xHO8yOgbtB1pLFejjODjTsTUCztUvRZbEAfHU6ulifkhoU8Q0R
	dhaDMz1rs75eIr2sPzfIML3ynMtwe0ZiqRSei6yLSASv72gdj53UNGaZWNwCvSrPxVLOmx18TFc
	EABZVFBCRvzj5cgnHAoZTi3KDoET5NWpzGuCb5WNgEmZeBkg14PKCjNekAGySc9xyT5+z68EvM3
	T8y6Q/WB1ybmNLBvsNPhsd3t0xoSXxIyhqe0NzwUGayTqkVRttDgH1u4vKSp0QT34Q5mmsyuDCf
	wA/GDSvi88uEY+uV+xbG68j3Ld8GXde30DY4gHkdxM6iGvPhoUAOs8Eeu78dMzmJ39SD53Lo00+
	RId3/rNo8i8n7WLWEb4zo3JTUJS4pUSqM4NtTMjEOEiHV+MVdTwuHCE+5vtaFaDL/glv1LFz5Vt
	hSzF0KF6TKMH3/AVHVWvz1wcEHDnrU4xjcm8YW7Gd6zF8BjyuOBoNn446bZs
X-Received: by 2002:a17:90b:2407:b0:3b5:728d:2d30 with SMTP id 98e67ed59e1d1-3b5728d2f81mr7177799a91.40.1796144921868;
        Tue, 01 Dec 2026 09:08:41 -0800 (PST)
Received: from smtpclient.apple ([2406:3003:2002:639c:cdc7:5dd9:6daf:e8c9])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde797af60dsm18619969a12.29.2026.12.01.09.08.38
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:08:41 -0800 (PST)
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
Subject: Re: [PATCH] interconnect: imx: Hold a device reference for main NoC
 QoS
From: Yige Jiang <yigejiang86@gmail.com>
In-Reply-To: <aw71FFXhTWEVqUm0@SMW015318>
Date: Wed, 2 Dec 2026 01:08:27 +0800
Cc: Georgi Djakov <djakov@kernel.org>,
 Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 linux-pm@vger.kernel.org,
 imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <AD91653C-3173-422A-A77B-6A9A0D4FEBE1@gmail.com>
References: <20261201183829.474c6efd48b8.imx-icc@gmail.com>
 <aw71FFXhTWEVqUm0@SMW015318>
To: Frank Li <Frank.li@oss.nxp.com>
X-Mailer: Apple Mail (2.3864.600.51.1.1)

Will send v2, thanks for pointing this out.

Yige

> On Dec 2, 2026, at 12:25=E2=80=AFAM, Frank Li <Frank.li@oss.nxp.com> =
wrote:
>=20
> On Tue, Dec 01, 2026 at 07:22:42PM +0800, Yige Jiang wrote:
>> [You don't often get email from yigejiang86@gmail.com. Learn why this =
is important at https://aka.ms/LearnAboutSenderIdentification ]
>>=20
>> imx_icc_node_destroy() drops the device reference held in qos_dev. =
For
>> nodes found by of_find_device_by_node(), the lookup supplies that
>> reference. For the main NoC node, imx_icc_node_init_qos() stores the
>> provider device without taking a reference. Removing the provider =
then
>> drops a reference belonging to another owner.
>>=20
>> Take a reference to the provider device when assigning it to qos_dev =
so
>> that both paths own the reference released at teardown.
>=20
> Move this after ---, needn't log into commit message.
>=20
> Frank
>=20
>>=20
>> Tool use: Codex helped prepare the commit message and check the diff
>> against the interconnect tree.
>>=20
>> Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
>> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>> ---
>> drivers/interconnect/imx/imx.c | 2 +-
>> 1 file changed, 1 insertion(+), 1 deletion(-)
>>=20
>> diff --git a/drivers/interconnect/imx/imx.c =
b/drivers/interconnect/imx/imx.c
>> index 9511f80cf041..f930a947a622 100644
>> --- a/drivers/interconnect/imx/imx.c
>> +++ b/drivers/interconnect/imx/imx.c
>> @@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct =
icc_provider *provider,
>>        struct platform_device *pdev;
>>=20
>>        if (adj->main_noc) {
>> -               node_data->qos_dev =3D dev;
>> +               node_data->qos_dev =3D get_device(dev);
>>                dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
>>                        node->name, node->id);
>>        } else {
>>=20

