Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689391;
	b=sSV0j9nuuSiUvO4oYAytfFCjP8CTIJ6tIjyoMGN4DOkQ+z3+gr4EJlhjKAdUWoN/eXro
	 zfiMSB1zeM29M0kJuW9R5SKLek8Wvs6kQtY3ufcK+1A68UBpcRmaQ2swdehUf0IYePzWB
	 a7IjebHUyKO2Q+RnfVzwKlAmH1uZM52wXvFbkmHJ5I0EXpzJW6/7bkAiL7aBWmNeSt2/x
	 6gIC1NSCzIBoXzOiFNlGaNkapz0RGmO3fFJAx1WCAnv4TlXf5YUJ8XPEhJtdUGfHvt0Ml
	 Mct1qSREyofx4wTLGkxBjqBDcho1TLEIc5I5WnRkFbMrwIH5/SMS6SiK5Hibk/QX3uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=irqQnzyBhSI02i2yBVxL7dVVbq3W5Y/vNTZex6489mI=;
	b=Rz2oybP20EM1BFwfhNVXsuFvjSB7roegjgYtkzvzvou61FXvKo+fW5R5sGb70g6Pip4V
	 t4V+X2p8Ynx25Tsqh/hHw5E4iFNLBEszczX9r9ir2hUKqO7XxUhS3ul/37vZMdvdjunRQ
	 186jIBaC32kA/0lvbujOaS2tTIgTHJkRDByRUpQwmTvbuXya0Gi2pzBtrQND8/rApODVG
	 iH6nN/bpPBlT06O9k8VeHlFPuNzCC9QUorKLPeR2jtfT8stQaNOq+RqnOET10sd3Sb56O
	 RiCs5iV7FynlMguRStA5Y1vqz1dhV5PqQcntLFJlLmBIi9Rna3Wa2ovxxa8+6G0fKBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mina86.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9BI3SpJ;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5084606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 14:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5084606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mina86.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9BI3SpJ
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c566eb60272so481996766b.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 06:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797689389; x=1798294189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=irqQnzyBhSI02i2yBVxL7dVVbq3W5Y/vNTZex6489mI=;
        b=s9BI3SpJk2BsqFdE/kjpU3cDvDm45GGpfXTlOFKg0VOC/h0BUDxs6kE89UZZzc/3xg
         TbZHzh9IvncSX9icVqGqn3q40tEOenB3ULPwEQqaBQAMUrvOftQF7Bmm6VipfupMa9l5
         /DnOdyF5kqALLxH5oNiDg1+h2u0YbAqSg1hg82JC/uPDO9EOrfPWSM5YFnP6C7IFOWKd
         DHxMvdtqTTAP+rLM3eBHe3kcRztIhKS7bat0NIWMEXdDvbxexHjrUUpwBltIKPTHQSv1
         L5RvPGuF3VZmbULtlGDNxgJRT0lHsSlIvtLEd5i1L+UKBBdzWDmDiMzwKQOSvkrCBRBN
         pvwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797689389; x=1798294189;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=irqQnzyBhSI02i2yBVxL7dVVbq3W5Y/vNTZex6489mI=;
        b=KanIrhII7EKevpQvYwmgMu+3bVwrXrsq73FQnWYGRS78jOGvC7Uwf/3a0Lhyof8kpO
         aCQtd6yxyUSWHzR7uILam1mjng1MHyTBqRwPB+sNU1HAFvEz6G4v/7ry9AdG2/vQjXW+
         uH3fIYtMWpMalOpED8NJPMaUHrZAHjuUWMtflsu0fc08lEvoW4zLmuKKGCtWia1cscjg
         CduUbLK+jKOKBbtChHqcllOJDEQ9QcbOUgVkJ01ug+2g/imefXU5CZk7cVj5G5iBx4Oh
         1fJ2IkfZnsOFW2Nr+EVz3vswSBlrd8h9TI5lSLDexeoq/LDGwxJY0kOnf56YTcg19/eF
         UgPA==
X-Forwarded-Encrypted: i=1; AL+hErGanb7FKiXU9KVeYINmt2fwCGASPqS3Ldu9yoPaH18Kb6UBD9f39dcjkBHsCLTmU2CoGIyV91c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3pch4XYHi/+f4NPCMbV2pbpZJt3sgIE6p5lUlHkvkad5SySFd
	WkJ2R4zvpMTrKJQhPZqkgI+vWE0x/pB32UVj/iNtCbqvgivjG91kPC1M
X-Gm-Gg: AZFdTZcmOL6UGTff1cCmAWbGQXJJj1EyfwolvrCSsZclsKF3azokaBs3VPcPFp3nZpB
	PifW9zE/TD7bckmMHFudwXAzZuta0Yz+aOBPBx1w+O8SJKbSCOVpUJL46AmOiFel+DLkQrsLyF0
	X2LmI+SiOIu8ks5OZrgQA+c2ZDtWrSMNAqYKRGOCVMqw5dtwnmDy2xdio/qdpv9Q2IeBFiB+8ZI
	szBHhpTWFo/ZlhsTr2ylh8rYtboddKDIpsmMPkdF+3pIyTg5vjAjBo1PT6pX2hcEUQqlPWjebtJ
	bNJTnmNFc2FHQGL/1+DWtSyVdhJbLu6cqMqmtnK61ffCIY/vrFpy7WRKt/8Mey/P9QPNIklxkNJ
	NUvatbFX+Cvo4DnkE/V5oy7H96EeRlnolXg5J8GILuQ+4Qgq1+v8PH/m8iVMLyHaUk43lZ11QXj
	+oMll8LEp7QQRHTe8wsuwp2F8pV5zcq6tGjuzARtMhnrJ48arkae+qsRUgRH97HBE0jlRHQL6KB
	83Uxs9uAiL5pfMbSO3vvdLFh/R8xxUGzJS6SsOyvC3JvVXIbvg/qFqsduvUoGrxTB8e/RTCU+F4
	Z3xlexixpB3akjCRdBvfdsI7ryUNmI08JL46TF8o6g76aSbhBIX/eVD/LLysxKJM4FUb9qXTzaH
	2
X-Received: by 2002:a17:907:f496:b0:c3f:c878:7c1d with SMTP id a640c23a62f3a-c599c55aa45mr92904766b.9.1797689388943;
        Sat, 19 Dec 2026 06:09:48 -0800 (PST)
Received: from erwin (109241130011.warszawa.vectranet.pl. [109.241.130.11])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65f07esm41875066b.82.2026.12.19.06.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:09:48 -0800 (PST)
Sender: =?UTF-8?Q?Micha=C5=82_Nazarewicz?= <mnazarewicz@gmail.com>
From: =?utf-8?Q?Micha=C5=82?= Nazarewicz <mina86@mina86.com>
To: Joshua Crofts <crofts@kernel.org>, Neill Kapron <nkapron@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Felipe Balbi
 <balbi@ti.com>, Andrzej Pietrasiewicz <andrzej.p@samsung.com>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org, Joshua Crofts
 <crofts@kernel.org>
Subject: Re: [PATCH] usb: gadget: f_rndis: prevent double-free of OS
 descriptor table
In-Reply-To: <20261219-usb-rndis-double-free-v1-1-820c88ed226f@kernel.org>
References: <20261219-usb-rndis-double-free-v1-1-820c88ed226f@kernel.org>
Date: Sat, 19 Dec 2026 15:09:47 +0100
Message-ID: <4wj09psc73rie80nn96i6gw1@mina86.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19 2026, Joshua Crofts wrote:
> rndis_bind() only allocates f->os_desc_table when cdev->use_os_string is
> enabled, while rndis_unbind() frees it and resets f->os_desc_n to 0
> without clearing f->os_desc_table.
>
> Because ConfigFS reuses the same usb_function across bind/unbind cycles,
> if os_desc/use is toggled from enabled to disabled between binds,
> rndis_bind() skips the allocation and leaves f->os_desc_table dangling.
> A subsequent rndis_unbind() then frees the stale pointer again, causing
> a double-free.
>
> Set f->os_desc_table to NULL after freeing it in rndis_unbind().
>
> Fixes: de7a8d2d534f ("usb: gadget: f_rndis: OS descriptors support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Joshua Crofts <crofts@kernel.org>

Acked-by: Micha=C5=82 Nazarewicz <mina86@mina86.com>

> ---
>  drivers/usb/gadget/function/f_rndis.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/usb/gadget/function/f_rndis.c b/drivers/usb/gadget/f=
unction/f_rndis.c
> index 7de1c5f8e326..b9e4dff9a12c 100644
> --- a/drivers/usb/gadget/function/f_rndis.c
> +++ b/drivers/usb/gadget/function/f_rndis.c
> @@ -949,6 +949,7 @@ static void rndis_unbind(struct usb_configuration *c,=
 struct usb_function *f)
>  	rndis_opts =3D container_of(f->fi, struct f_rndis_opts, func_inst);
>=20=20
>  	kfree(f->os_desc_table);
> +	f->os_desc_table =3D NULL;
>  	f->os_desc_n =3D 0;
>  	usb_free_all_descriptors(f);
>=20=20
>
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> change-id: 20261219-usb-rndis-double-free-03b553eb1b6e
>
> Best regards,

--=20
Best regards
=E3=83=9F=E3=83=8F=E3=82=A6 =E2=80=9C=F0=9D=93=B6=F0=9D=93=B2=F0=9D=93=B7=
=F0=9D=93=AA86=E2=80=9D =E3=83=8A=E3=82=B6=E3=83=AC=E3=83=B4=E3=82=A3=E3=83=
=84
=C2=ABIf at first you don=E2=80=99t succeed, give up skydiving=C2=BB
