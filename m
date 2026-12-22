Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947552;
	b=vV2z0p5kAvaI7RsC0ZGWz86Csntdxkbbl1G1bJPA8dVD+Ridyn0xqR3uQexcsXHHBnUN
	 BLsK44uBIICwj8twmF16NIEtME/R4Kz0PjGBczHcVpnl4QQArrhsSGcKIpuxbYOvBukdg
	 n+ccNqa+vkShroGMuvFrmP0WgxAzT+Ch8VA+LsIgOLoYxDcNXS3mD+/Bnxr1HqYCTjjzg
	 zi9r36LAf822Z23/geOC8WgKksM93/hVVKsT8hx2nmuuvnpPaqsr1I1WYdXFPm6Znh4we
	 MeIOgFho79jW9viecPaMQ4zbrukMqw5fYNQX2DACs/4YIz/NdcUDhST4ApKC/C/9WrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fRlJctcsub9inmLltPoH65Ldyfv6DndJ9LRmQ+LuBls=;
	b=VZZvBmCdgzwUISfcY1kzrvsoFU/3Qj/ZylpCVrqbdv9UzVORNq4Ukl6sG8JBPF6kxxAt
	 35r+v/i3XAmuGFIx2oNaTz0UuxDxImPkOGL3EFoPY7wFdkSR3Fl2C4sXRaz/yTT52ucwS
	 rKwe6bdOdVbYrO/NtEo+TNQmadPOIMVyOji8GYtHzPWnB9A8Qzh4/zI4v5mSkqfUg1JTc
	 pu0fu5UQKsCZim8J/ECkvfyqwmUQvziXAEQ0NTDo5ZXwZ1n8DXQ5vIkmTQsHoRNBizULZ
	 09dcVA1bUahvhSkEpUgfpPPb7KGXrtG4+IdBua8hfukI11bl3Hwnur9/7cwke1aS7Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dXgHzZeb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E76C606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E76C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=dXgHzZeb
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c56ac34384bso145505366b.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 05:52:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947545; cv=none;
        d=google.com; s=arc-20260327;
        b=f7F3aYeCw35oJAmUhOUIjANXp/L3fYNvSLmG3+R+G8vJGdZbYmxc0br8KsMK9VlQqP
         vm4czRysGkU31AwfNTwS+enAbIyHAmpm9tk8J11HYuUAaxYDsfMdAKosIBcst9GbWRmX
         igJe1NO4EdUADomW5zTPaeI5fZIq9KeIRivPdMQiMYxbVUvHhIDHhKaH1JCLJLcv4MNi
         xxEJRHE7iouhZx2gmub7oxQVObalGlqniv/87GaQG4snKEV2+58dqw99h4A8iDefH4cD
         oQdxyuvQEzgwZNgUmsYrKUdA27CBL542zKrhoKItTgxiEoX4OwlNaFBPOsfhjbJqwwsm
         uRNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fRlJctcsub9inmLltPoH65Ldyfv6DndJ9LRmQ+LuBls=;
        fh=NeAWD8K0HvKOdZByCFXci2TqqEvp2gnE7kwlaKWAbUs=;
        b=GOdF84/G9whP51LlIF77LhrSZmUbJlyLPvJBOzH6aY1RAkTBUSjv1WqLV1XZfePd5k
         D/DPedWko2xGApF1D+bMfyMVfLzhY2R+5ktNkNt7KYUfAjqZ+kOJ+OB16CE8VYfzr+LH
         EBwGcM6bfh6RHY4YdcA0455j+vcd5YZ2CNw+36ryJR+uV4+LfiAPbbb77TfVh/3ti/6h
         v+/FboOxTWoeugeIu6M1OMKbElL17Wc+IGmeGuYfSsRqBk/M96Q1rB5WMubRSlibfT4r
         LdlNUmttWb0Ks7iGZXZ8gqwT7KVS5J0QR20wnf7BCj9uvb6n6Jy7bQsW9tJS772igbWp
         grAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797947545; x=1798552345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fRlJctcsub9inmLltPoH65Ldyfv6DndJ9LRmQ+LuBls=;
        b=dXgHzZebiVTxzevEREO4MM8AHW2T7gQMqeXTqsgWE9tB0izAcWd+T+3ByzU8KQ09QX
         x8A1Og3zZjM1nYl6cKdKWKpz2YzPqryT6CIzuL89/bY5xRmAgZanYj+lUHIfyl+6s8xy
         TEaco+9tPekmite461ximo5IDizQUXAFy5OonGc8WsIImDkY6R6NLVWpeiU5KbEP6Bfx
         MWuDISMdmXSYmZmQrpEdyimVAeQnpJ+aXt1esR38F/WhOEbupEuO6izXKtGTCqX26A8d
         H5bcnGSNaZ7zYjOzzXTLmvzrhp6dDe72Z93kddWaSJWCN5bxJDDUTNSdkjZyDzsDtLFa
         p0ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947545; x=1798552345;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fRlJctcsub9inmLltPoH65Ldyfv6DndJ9LRmQ+LuBls=;
        b=oL0e9UYXIC9BZKR5sbYMY98uJutCyqDUMz9tj7gfm4W0VqjowNXb8MBwzn3Bm0fZxt
         Ah4xNmp0MGm2SE3kssso4Kfk1mJcIRsDMQx4IqQMYM/BpnqOynn7sZ793UTLKR7wSXfO
         +XelyL75gR9I0TpW3YcBnERjOKg5sC+acQW99CP0pjbe6rhIXH8aCB4FlJ+C01b6bXtm
         Bq9vUGSNSBlqjYWsNW01Kz5T/sRRVQPp9vkXiGn/hU+6EXd3kYWrvLuluNCk7x9hez27
         cKelCWTE4oBkKZLs2ABMvyg0XIfIm+DuQ3JeyJ+1hWMFSsHmHQPJbE6TrNjAHcj8f+Nr
         CuEQ==
X-Forwarded-Encrypted: i=1; AL+hErFit9NFoMm6PPJ456d90IYAodWPK19+V8L1cXjYHEl8X6SPLRudG81h3J49f8Kh9AfQKyMTcC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkDLUIuIAa7jyQwXAOG+uhSZCBeSNcA6h0L5q18Dr23Vehnc+x
	e4G1OPF2B3RcaGbaXLuoQAAzkVyv4PcD316CofEM/BxFYBFkYP01d/IOsAYojLT3/vWZaar/7L5
	T2Gip8R/aYWlziYzoBeys48q6I3pxzv1CwoGQnsUBHw==
X-Gm-Gg: AZFdTZenxwHfN+GD/g2Bz7T3Rg7R9LqpVSMi6hlKnT5zQ6ODy8N2RqXCZhpGV7ZdD58
	FIshbfCwAIX67zz2NYgW+oyMvEUxAlELv1Gp8CXh2+prtEC7svFHv57BUBGvckd3I4A4dk0Gc1L
	PO8+Ylg7v9DgenawwvR2Vrnswuks0zwB7wT0DTG4/dPcn9Bh40WRKoGuz+TlZGcgKJDSNF4pxII
	+hEm7hEkz4AdWuRMgEsDJFoC9xM1XOAOQ2pGXKOrBG9QMOpm2zRJnYN8lhOS8bGGZcO/b9Q75nh
	8dWAHeN5THSzI5vLkjlTaEXoOG17EOr6uMUYCQIhlqjPhnswaOmHhimGlarB3NAbz83O6YnW8LP
	lqsuq3AeZjJPGM7BmFN4WYz43rs5zijVX3sAKYC43NDMedlgx1fZkSfiaAd5xdCtFmxp0BtkQPK
	I/cpJkgy1qQSrbJqFJ2b7eu47Pqn6RFTCi
X-Received: by 2002:a17:907:c1e:b0:c59:890d:92cb with SMTP id
 a640c23a62f3a-c59ea828400mr138034166b.37.1797947544916; Tue, 22 Dec 2026
 05:52:24 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221075220.308494-1-max.kellermann@ionos.com>
 <20261221075220.308494-36-max.kellermann@ionos.com> <edb17913-b28e-4efa-b456-8f643662ff9a@clyso.com>
In-Reply-To: <edb17913-b28e-4efa-b456-8f643662ff9a@clyso.com>
From: Max Kellermann <max.kellermann@ionos.com>
Date: Tue, 22 Dec 2026 14:52:13 +0100
X-Gm-Features: Aa3M54oEPwizmplqRdhEU7dxMkOkrzQhJ2TYtuDiTYSn5BvNvibR85QlT9vvbRg
Message-ID: <CAKPOu+9MYp+TAw8EwszYXMe3GvpfQ9mud8P5-oDoxebUxbmE3A@mail.gmail.com>
Subject: Re: [PATCH v6 35/64] ceph: shut an inode down if its dirty auth cap
 can't be exported
To: Xiubo Li <xiubo.li@clyso.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 11:39=E2=80=AFAM Xiubo Li <xiubo.li@clyso.com> wrot=
e:
> v6 loses the data in the same way when allocating the target session
> fails for all five tries and the IMPORT arrives about 4 s later; the
> base keeps it there, too.  When only the first two tries fail, the
> retry works and no data is lost.

What do you want the code to do when no reply from any MDS can be
obtained for any reason?  Wait forever for the situation to resolve,
in order to avoid losing data?

--=20
Max Kellermann
Principal Architect
Hosting Technology

cm4all | Im Mediapark 6a | 50670 K=C3=B6ln | Germany
General information about the company can be found here:
https://www.cm4all.com/impressum
A member of the IONOS Group
