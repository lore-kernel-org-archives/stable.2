Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796878276;
	b=AEXLTfv96LMKDraf6IaCt74sj8sEeoRwZRqzoU/CiMskxmfvU3aAf1hB0fTeEG5E3nPj
	 6M5cpegZtWaZFxpQewnvHeIlgR1lAQPsDNe+HGqJS5OHxl9RAlEWLxcXbExfuyEPuWKFs
	 vRZ6I9dAelxKz8EwG/0NQn/FkKsvfdzhHlDo62wnuCrKfddL0zxMy1P0ja/X0j3kWeIhM
	 Au5GWeJoJytyo81nAjFgx411ol6T/+t8dljs4ejcdKs/PZUu6GIy6L52J+SJATB3fS+Pt
	 nhqRVkgCNcdeA1yDhzzMZzIjH6TzGj8HZS8QnTkP5cv06n9TKeSMB4BwAOalFNQw9yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1SbNKnQPhSkRUOAgFfA3+0SzXFPC0wilgB7+GVwbit8=;
	b=hfCBWKnvckxr+20fKAhDj21BXYVWTzRraGGC05hh0avYlBqREDPvpwQl/dqS+WvYdtvy
	 HB4eVTxUqncJMPD+K1xOwKLNfN6NmgRUv2hXDZoA8eCAaMVsjx4Z9IbE3lSkX24at440H
	 iUjUCIZ3c2z3YhKW1Bz2UPFbvs+gQKFsuKYDcjyJfzTefUQF4aBF/KiYLIbWdL7NC9D8n
	 vgU/gIS0dx1TUtAKcJun8QIDhTxVbtQ0jxiQyPSvOPU1WpiHhjlJpbWCO7w4nosytHPYV
	 S/QNW3s7P8OdNPka1tZR7JbA8pq1rSoZUOMbEZm/o0UAw1oDmkSX5oPEmpg8ffdc+Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXPoOGYo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.129
Received: from mail-qv2-f1.google.com (mail-qv2-f1.google.com [74.125.230.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5B9606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXPoOGYo
Received: by mail-qv2-f1.google.com with SMTP id 6a1803df08f44-91b85af9aa7so14491406d6.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 20:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796878275; cv=none;
        d=google.com; s=arc-20260327;
        b=DKSN976fucJcpc/0nSpFdvfyYEpK16AQ94dSZn7+SQOh6LU8I05OSx5+TMhXqVNu8C
         wbslrHfUgvFKyRnh8Uv/IC2+1Wg+dsdARYEla5cx5wvZI3i2R8JnYnUeC6KajuHsRUQW
         LXGviAmtURVsrc3JMwLTWTKJjZx7dSwKQspfl6auBeYhvvnimhqr/GuCu4n8F8wUGRA4
         8gKqyhH1dkGdlTi2s1CUfrfZaak0WDz2cDAwOc2jBFOMODyFh3Vjtfim67RUSD106uSz
         T78RGYk2vx7SG2I6Pn6QM6E6To3rsGRJEPhnebG/3iqdZzGkcrLUR4TShxSZEKF6VNVe
         /NpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1SbNKnQPhSkRUOAgFfA3+0SzXFPC0wilgB7+GVwbit8=;
        fh=Mzq9H9jGPzZcp46ag4x+HcjYaZYyI0rspV+DwJa83oo=;
        b=myB8LYeOP5PZGl9kec9y89o3EkgT1UXCILd7y0xKWiAME98YKomROqfD1LOeGyFRex
         zRoVpWnOsjzIrNF4PxJ0Z6zZIN1peyD35IP7OR3IPFbShdLLA8Tvtk5BPaZ0GPc6Sra3
         nFUSaF/ICRhnS8OEzbP4H9CIYPeN55JDoWTjF2EeaShul5yBVEQwAqfOP7oNY88dkCHF
         EhpPWsxfwXvXKSN6FfpyhvFADM48WnQO5eb61+OCR/83diKpZJXJuWlXjBsbupEkluf1
         JwErRv7Gw8EmE20p7tbv2jigMsH1lRDzEt3fEbexuezdKPSb37/6OqI+qsDR2Wn4Rrkp
         IMSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796878275; x=1797483075; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1SbNKnQPhSkRUOAgFfA3+0SzXFPC0wilgB7+GVwbit8=;
        b=TXPoOGYo4QpFQYyZZSXCrE9ArUF+C73f26yTYA4vZ4qdCx9Lso//FUX1CjSpMTm6lX
         UZ4xCuYu3tDzWWUzGdguyfKa1dyWGEZBPq7dExdlV4+zIJzl66VoopvFOCdxw3G9itRf
         egTFVIShM1Y5/IebjkYPZh5Hx5Ky6FhgGA8KH9FvCzly5qjCZ9jGABukILtnqYQTJsgE
         UXlTx+4C/sBfgQlKRPZu9er8lBM3+rlp2tWfua4PMGTkHutHf+1+hLuP5C8vfRMaJ99A
         vVmSGIxOa2lOT8ipvK8tAKj/0C/Q22svqmlqEIoiHZgG5yH6uJBWlL0eanAkeolRm6yu
         fLPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878275; x=1797483075;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1SbNKnQPhSkRUOAgFfA3+0SzXFPC0wilgB7+GVwbit8=;
        b=Wm+6FAz8vuszMJtT6b4yHlojt/qwnEiNl694LKYvRIYmwDCRBqTgV0HshJdsHRdENg
         dThH75rxeGZxRQhSqhW5JxUy4+fnEV6zidJ9icLoyvQgzIzXnKy6MHnEOmeUYJrr0bjB
         QHSpew8AJWCIZimtVGLlqBkfxLPiM9w7LozLmiDZwDjwPNVxBwDD0gN7JvCGQ0ZQ/DVz
         FMvGNlYFw9TyQwrYZuwRFSZxbTN9ctj7MT63cgE/RXpHOTeZJUUlZfDpzTF+EIIlz0kU
         2OVfq+yGHIP2fYD4vArWLdUoqKUuzSgY0IVGtTknJN4dC0+qQRiS6s66knNJrxEtNFNs
         Yr0g==
X-Forwarded-Encrypted: i=1; AL+hErGchTphshzAjrbsud0cgfwkb3GgeL8fyEdyIz1KcTmhtc7XN26Gl8ACk1Ah6k0VKW45e8KjRpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFft1lu0DB92K/Zffhf3eDH8uZk6OnypXD8aqjMqEc6QOf60GfP
	l1zXcli5xWevQ6VndqReEl8uY6585zasu1CNlVLnYCq9oYed/BUus+g9MVWSMxabXO6Gn5gBPyK
	9PDv1s2R7YGRdbOJCDFcGkJ+QI40viII=
X-Gm-Gg: AZFdTZc9U0tWQWyYb78MVuAll0Zr6JsDvCCgUL4EE3QSypHj9sHsAjJgyJoGqHypOjU
	KROYE18KdH7Ipw5POJIU71C4SGh0NvZr3wESVqARYoTGrC/uS54gEhH0d+Kzhz0CjdT9Pr9Q5FM
	fm47L8PuHmbZIp5LjnOZanHuM8zKc4fzp7OJtxsYft4wwmzGecaV/TZOr055dupsKTj9Yz/+TIC
	0LMIUtjwrgWxHeYFU2xDuQP7aCJOvXNm7Cdi52y/zNAxlHgcbgjmitiuNFhh1UxMc0bYqAg+0GL
	IHfsOK2fWfI62ysBFJ64Slj4DXZE5FV428wVsBxHQfRtseA2jxiDJ2n0PjDw+lzhJClC2oPMbVc
	2ss547PXStm6wm+nWCtLKq7nAsxtrJfcBFNI=
X-Received: by 2002:a05:6214:500f:b0:921:3122:4856 with SMTP id
 6a1803df08f44-923c36d130emr77023176d6.48.1796878274973; Wed, 09 Dec 2026
 20:51:14 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261208051059eucas1p12ed2027e89d98fe69bea42582a902ef3@eucas1p1.samsung.com>
 <20261208051046.18219-1-yigejiang86@gmail.com> <9cb71f10-d7bf-4a12-8258-07990273d3a4@samsung.com>
 <CAAFQd5D-4Qu2m05k99hNuKVuuqPgWjZnf8iWsZByUKYu_H+rtQ@mail.gmail.com>
In-Reply-To: <CAAFQd5D-4Qu2m05k99hNuKVuuqPgWjZnf8iWsZByUKYu_H+rtQ@mail.gmail.com>
From: xuanzheyu6 <xuanzheyu6@gmail.com>
Date: Thu, 10 Dec 2026 12:51:03 +0800
X-Gm-Features: Aa3M54oLv7t8_cXTpHByPQa-ftsfDA1eKN_UHvzmEjVlb5gO6gUgwmAYT6h5g08
Message-ID: <CAKW5h4VAUVFoGT7T3TENerO7GxXVPy1aaAKDE95QNm1dVgEEgw@mail.gmail.com>
Subject: Re: [PATCH] media: videobuf2-core: fix dma-buf leak on
 __prepare_dmabuf() failure
To: Tomasz Figa <tfiga@chromium.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Yige Jiang <yigejiang86@gmail.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, stable@vger.kernel.org, 
	Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Tomasz,

> Isn't this the same as the "media: videobuf2: Fix dma_buf reference
> leak on __prepare_dmabuf() error path" that is supposed to be already
> queued for fixes (together with my other fix)?

Thanks for pointing this out. Could you please share a link to the
queued patch, or the branch containing it? I'd like to compare it
with mine and confirm whether it already covers this issue.

Best regards,
Xuanzhe
