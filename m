Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113604;
	b=WiSvdYQ3EuQlTopKO6U/Cb89r7nxlfVicV+loSy+DnfdUV8w5z7JQywfUPBNEVKtDzDz
	 EjmVPBnFzn029Y44GoQAit0fzd/gWKsB7ZOjdOAzqzqfbxlEDQIoyV2dv71gFiSds8hGT
	 tgbTeckNDdVFn8C1n03rjG6K/2amPjMiIwZOrF/cieNBozIbm9BR7smgGTN+lVz3yGeAp
	 /c2qRccfsRhiRY++CaqFIa7oWD3esgIU5na7KyppO7jHYHPGxMkVADmJNWNQ5OcJSJeJE
	 Y6r6KPRf8Bqm7MOZje61R0oS+BJK2Z9n1ZnqpQsWsrdoRtJaVXJKlnYvaKdsq0g5iAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mPQyk5uJLcMmsYis5Aq8jEZ14NqUsYuCt19IYkH7twc=;
	b=T8bzahHwdg6PXguzqD3SEFcQttmgc5UFX0stni4wRfbvZuOJHldGgLRV8NVvjy52MZdj
	 ypgbNDGBNacOd24bVncuXidby1FdV9dmflc4j28TBH66tQfA1p+Vi7dtcx/bebQIqXWfA
	 00l5HcXQUoswzgPwXkNSKqf217IfLr2ZiUDKLrpbJP24nsfqYs5T5tWmrWfj+UpKeLq9F
	 K+9RHfU1Nu3cenUPwM6JiqVUm7ckkyklOWyPgQ6VI7+IyIw0uqxzEMvWor/9t/aiEaWjQ
	 Iy11PD947w4pJNMmagItS84jY6ovDNT7GxtntJl6jICrZd14+ZhjAjCOImjSbPYYdIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4GOUFZ5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9107E606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 08:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9107E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4GOUFZ5
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so13102328a12.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 00:26:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796113603; cv=none;
        d=google.com; s=arc-20260327;
        b=cSEQmCMfteSPjM0Mi+ipOV113itdF1gx5gWtC67j6Hykw/4a0qWMB3IZI2DTZWzJYJ
         GeeW5O5Q6cSoWuckPa2qtjEgHkfQITKc0DQrdisya6yhJhXLBO9HNrLgFeE92UrHs1Hf
         GbbNfmFQIhqqRJmHlpsJIU42KpX9uK1jsUgwHw+ju0jPsyvwLH1yC5p4dGEZlt6MYsA2
         jXT0XOhIgPE5PY2h5JOCtElJPWfd5uChTqrcYHBlHktCiAo3vQR2fhcDRFXynTd4iSbu
         nukgF3KZko7ETiNFospSFXlpjQg+pPRnD6liqMzGt1MRfrz/YbXsHIg1x9DeSZlx0U3M
         lVkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=mPQyk5uJLcMmsYis5Aq8jEZ14NqUsYuCt19IYkH7twc=;
        fh=L2AgfC7LejtiEtY8JM3eqcPR1/WB8129unNiQXCLRx4=;
        b=s/xTZoB3a/JKzp9X3Z8K7tIkuzw00SN91WFjF6RSPMto+Bq0xWpm2Yf52WgWdErR6h
         V8hZ3BznTrYI2X5KlMBYfl5wvKdYONK1Uu2R+1Fv1xmuDkVIGb4or9eX4eMAgP5K/2GH
         ChwzP1vSdiYINiD8qYS0EFj3Y0zessEVSVYmgTxy736ce5KSgDXT/+hvpbPp3on8wdCl
         LPbPzTq35YelXtphOXkQG1ftqlT68rKm1OZrHBElAbaNXfZlEYBGHirw11SUc7Qmig/Q
         ZJkLOTgStANU8MuzXwxKpDbTZvmdnOss/05zrMihjj8WKPCu0SVAI2yF/YMMYMdF227V
         cQOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796113603; x=1796718403; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPQyk5uJLcMmsYis5Aq8jEZ14NqUsYuCt19IYkH7twc=;
        b=v4GOUFZ5j+ZUkl456cqtC+Us3oSZ8kXrv+jOzVgtO/tkkJeXV+5gWy6Qyyzv+zSa7P
         J3fJkFMZjS81ubcaMIpY7ofjnxngwxWMdbwmIXht/EkNB8QBOsSHgObLKQ0YtcVs9tns
         KXJXJDECMbdPHT4Vhm7jnUP9BzfiuJF2Vj16j23cBD66hj3CGbMHNKzWWiNRK3dCCpiw
         ynSPpOrQudJCjxEPo/QsBuRiDAfB/2MhYYioTmCoXByYfOc3E7UdHXA6DoqyTLVmXBLl
         LRLt8QTCzbb00wuUKgpxjdfxKh06Ab7MtUiv9njiy+UIW0RkdUe3yLSSN65J2HljU9UM
         ACng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113603; x=1796718403;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mPQyk5uJLcMmsYis5Aq8jEZ14NqUsYuCt19IYkH7twc=;
        b=rWKrygeckNSe6W4GRTguPUIeZ3hEk+idwabeFnoOqH7HGyBD9tDqSaVOFVHmvnkLM/
         1kKlAZ+99CGTFIGttpwJyb21KIaNQH+g9L+F5z8//8/OSh5+mkMVX/lJ05LcN/GkttJ/
         Afta+O6D7DL8QdYRZnux9UZHfoMpZc5kB47/BJpaIJBrDTspjdNANwsQbjfdQEGgl9HE
         DX7AY5xoNMcveUDULLWJYULueWFh9gRAOZgar7GpKvTQ+VqdNUvxzKtjvrAa5jJD+M0k
         K3+e3xlNT80xCZe/nFPJJiauaUk3gRDiIVYQpLmemz1lWy2Jc760ILLjz6pyertaSp80
         jvjg==
X-Forwarded-Encrypted: i=1; AL+hErGjHgd+Q8iPI3sO3JvNY7BbKczlkirVi0lK7+khZYjUj9L7FVVkh43SsyVKaJ1oqhDSvK4gZ+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/jT/X65G8YvDtJkuVP10FvnkISLKGrZMTJ31p0/AocFbz62yl8
	liIoxbvxft5tJ1C5JJjQIdtevvvXRNALZ3s7ZBmhUwc2hFL7HDSJPmEeQXeMb6LHh0/KI1KTyBh
	yRwZW0oYB2U9R3CfBjnLrS/5DhbRLjtE=
X-Gm-Gg: AZFdTZfLHE+RJuo2qnIybxQR09cEUdajqDY/A0Y4IcbmZeZfbVPPOsdyyA5RvFoKfV1
	768bVCaH0n7N3kcNU1lbqxgXWIhYZx+pnfMIbPhMp1XDkb1HOebJxtnNKKkIB3MqM8Rtj9EVdPO
	+Gkpm38AswoR4WEDdx1zEmRV0Pejw6D9GpzVGGBfboWqrSfwnpRPmji+89pnIIf0YykoABGSazq
	S2T7idhDIAg0JSQOJmLpeb91bAixqesc6msslaieKfPyb3I4xKMpf+zc18JbmeC7FgMEcdtj9tj
	L7R8pknsRnHhK5VLF7hsy6o5Hnyx4fpVDP/hg9TUqGiDHTlp0NBElWrq8vxgJDz0l3XStlGzMuL
	1vnkhs87WG94a8u3go08P3EObgRs3k7KraiMvXRnB4noyGknTwZ3XbrnvKVHCMLHxfz2f6qWTXf
	B7izooKvPBx1D2VwnAdaQEXawxhca6bLSy2woV1R/UYizk0vYkV6deGNBk2g==
X-Received: by 2002:a05:6402:400f:b0:6b8:f674:e099 with SMTP id
 4fb4d7f45d1cf-6ba37eb3c34mr24785127a12.34.1796113602665; Tue, 01 Dec 2026
 00:26:42 -0800 (PST)
Received: from 889391355065 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 00:26:40 -0800
Received: from 889391355065 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 00:24:00 -0800
From: Mateo Amado Ares <mateoamadoares@gmail.com>
In-Reply-To: <20261028-isp4-start-stream-deadlock-v1-1-babd80273148@proton.me>
References: <20261028-isp4-start-stream-deadlock-v1-1-babd80273148@proton.me>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 00:26:40 -0800
X-Gm-Features: Aa3M54qscOfS25QA4VzHnCYw8cYEymcagKws0cdULbgIcdbeOIHM3SBrKtvLSaM
Message-ID: <CAKpj6=gDLXqEKAwBXuW2PkXhLCgk+QMA_zNnMz798sbAJ4UGNw@mail.gmail.com>
Subject: Re: [PATCH] media: amd: isp4: fix self-deadlock in
 isp4sd_start_stream() error path
To: Caspar Adriani <caspar.adriani@proton.me>
Cc: Bin Du <bin.du@amd.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Benjamin Chan <Benjamin.Chan@amd.com>, King Li <King.Li@amd.com>, 
	Sultan Alsawaf <sultan@kerneltoast.com>, Mario Limonciello <superm1@kernel.org>, 
	Seifelden Abdelmonem <saif.elden.hatim@gmail.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hit this on an HP ZBook Ultra G1a (v7.3.6) during Chrome video calls.
With this patch, STREAMON returns -EINVAL instead of hanging.

Tested-by: Mateo Amado Ares <mateoamadoares@gmail.com>
