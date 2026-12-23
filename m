Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017020;
	b=tkMwuU8SjkBKIxuT1rbRbZHMHbK9U2CxsBJ9P373iqIzXVLJ+ZM1DT8y9DAdfpAGgUNm
	 abDsoJFL74FtqeDlNyBj2UaOMYS0uDzvnv71EkZyqse3rxdZOqdjCdwHGTNC42zEikxqM
	 RQH0cMZTLxB3wWQ9zCRYxV3pg+u+BlM2QSBy6t6s/WO+fGSLSzcFmH12rSLTghd/S39Kv
	 t+038+IxoyLiUtrH1KRkRwumeydZywiI0zKiLH71QMGCT73gLdUGtB1IEIXuRdGDPrVYZ
	 UcNaSQh+eym1545s4ZwI96tZ/CQEacvItwdovVJbl1nFiY9D+FOLsThjzoh9o4f0Oaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xTrIMjgUKmASyyRyIbFGn8cEGFpFVy02DIBJGM4FFBw=;
	b=oNSTYywE6eiqTyTNdJwXV4S5U/A1F8osnuQ+kHRgG/GSFBSVBQJh7s4LluNXPMJG8utS
	 q88CD0ILpl4w1fvPkzX8ExfQntxS1A/EWSLO/oBZu3brDDdoloxRmi/oojIw9zW81tD78
	 /37lC2UuT4l2k541Yxylxehfq1qt0eXiJllz1N1te/rpA8OgcfMJFzkCH8hcObYMjHUBx
	 2iy59dZ+t9L5FlmDoHlZAZt9pXPRWjTy3VXYZezbwG5Nv8SrcDoJYuH8mAgYdkOcbwbrS
	 7bGEAXh2ovmFjsYu/2iQHRmLqR9y3AS1rLgPZdWrBYPT5p8lYhqRhQ986HVoBfXghXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZQr1mN0;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2961D606A33D
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 09:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2961D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZQr1mN0
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so3903565e9.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 01:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798017018; x=1798621818; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xTrIMjgUKmASyyRyIbFGn8cEGFpFVy02DIBJGM4FFBw=;
        b=oZQr1mN0Z2ZaWxd1SqoBXyvObd/sLqArQlqDnSzrxswDPJ219S4fXNdYyxWvCgi4nk
         XIl6b9KAtFsHU6sqR/K3IyQZJcSzkvhbPvX3L3ORUMYgWNYYo3kw13KRyNuk8kxuTAuz
         uesOYYo4BGtLknRbiHiXj0euiCxnDhOOlTIH51eQCAzOQrZSTNUTMkrOaYVK7+p+T4D0
         m+npPhV/RBrrFPngEgm0IC2knqeBhKn0YqbZJLg3yeubsBGam6RVSCDKyEoEvVbQ0Kb9
         ue22K6fT/8wBL1bGGqr5UeLPS4PEo0aeaPj6Ra5IsKtKphEeBWJOyAYLGIJR5nLmwkzo
         Us/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017018; x=1798621818;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xTrIMjgUKmASyyRyIbFGn8cEGFpFVy02DIBJGM4FFBw=;
        b=LDX/vltqy2Dp6aQz6eVZfvAOOEKVUocpoB9m/Qf/yg0UF6og34gqL6KgQjbudi1GuU
         DNENwVR/ESHbyNqhK/nGQAk5S9/YJ3MH/nzWJ/ZQVmVuYmZzJr2zdEfc42LRPl23Tv1M
         2OTU+QGREU9ZajLXBNLBQdg+o4sg3p1eYAzCBu2ZxjjLP0wd4jel65jx+DTyVb96A1il
         6s1bYBbD2f6+Z36Ht6KF4BEjaFr8pt4ynppyZgOqwL1Tj/AkUNEFSVH+IfPam1K6w/XO
         HyfjAC86HKPZ90VjquLCC6IdUxEZRuHQAdd6PS381zPEJ4/YPQ5b+aKsaIeKdN86OW0L
         UPQg==
X-Forwarded-Encrypted: i=1; AL+hErH1nM8VpL5IE2EoN8QmmR/KGFwRmXPHgYL2gqmmdn7PDms5WJN2MFDovY9IizUnRE2bejjGpOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlwzSzfoQBs0ZPV/l4QzBXu1q698UPBs5ctAUSLYRa9nbMWBpo
	4giYwOLlvZIQl9GUOc1mkKKVQdcpZxF2Sm1fG4HoMjLW3pCOZjzWrEJp
X-Gm-Gg: AZFdTZfjpwm3W9SJnWLxvLRcewWrnhrDYBtxb+jdKOy0Xomq9CdyPvhc9wV9iL1NJo1
	NBPQ1qQbb6epxSNJ+cqDKpMGLSe3PdjOiBSIVZeDXKnBV/XgxFFi5abmH3GpFalYcecXoJis6Im
	9SKX67Va9eB6VSkKEQ3b0KEQz/alb+4L9BEi0gHcf/MaFb0cHfBYSI15FnE8sEBn4L3q2Za+JMo
	iTW7YexlNDJvW9pt04QLtWY8XvUM7PkJGLE8MJzcJxmck3AFL2TKYziDutm4ljkOiM1yxZaEbAA
	YYPyic19gScsyuFtdz6liGnke6E8jytzV475T7lPsXZCAIFwtcSyDGNBhAcb9WGfvWdk85yuS9R
	KUPDAtTtsIo4FuGuLCK2hUhgpFbZENzWvz4ru6M9/eFdQstQjtAOaWR86f/68gLPjg/FjOkPfRf
	IDaE7f1CVK19ON/NDOiUdgRknPNoIrJZwYbPjJ4efX3L9nh1wa531qcqvIcDVlFxHMMX3JNs//f
	xq4PdpPqUDD3BXDyXYjVQMZw85Htq2rnKBoURTXVCp98O8lqRlR44x1e/8U536Zl4lPBO8AxPyb
	hC0Q/WBuV63rNsvUIPudgMzNzZ1NMoHayyDYvAXeUYkddSo=
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdcf8aaeb5mr89478285e9.12.1798017017999;
        Wed, 23 Dec 2026 01:10:17 -0800 (PST)
Received: from legfed1 ([2a00:79c0:ad3:c00:22ea:3d6a:5919:85f8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm249853695e9.0.2026.12.23.01.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:10:17 -0800 (PST)
Date: Wed, 23 Dec 2026 10:10:16 +0100
From: Dimitri Fedrau <dima.fedrau@gmail.com>
To: david@ixit.cz
Cc: Sebastian Reichel <sre@kernel.org>,
	Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
	Thomas Antoine <t.antoine@uclouvain.be>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-pm@vger.kernel.org, stable@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 0/5] MAX17201 fixes for stable
Message-ID: <20261223091016.GF101903@legfed1>
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>

Am Tue, Dec 08, 2026 at 05:35:45PM +0100 schrieb David Heidelberg via B4 Relay:
> Various issues uncovered while testing Pixel 3.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
> David Heidelberg (5):
>       power: supply: core: report simple-battery temperatures in 0.1 deg C
>       power: supply: max1720x: fix clearing health alert flags
>       power: supply: max1720x: return -ENODATA when TTE or TTF is unavailable
>       power: supply: max1720x: fix current overflow and capacity truncation
>       power: supply: max1720x: use FullCapRep register for CHARGE_FULL
> 
>  drivers/power/supply/max1720x_battery.c  | 55 ++++++++++++++++++++------------
>  drivers/power/supply/power_supply_core.c | 12 +++----
>  2 files changed, 40 insertions(+), 27 deletions(-)
> ---
> base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
> change-id: 20261208-max1720x-fixes-c2dd3204e66f
> 
> Best regards,
> --  
> David Heidelberg <david@ixit.cz>
> 
>

Hi David,
thanks for fixing this issues.

Best regards,
Dimitri Fedrau
