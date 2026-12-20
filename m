Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751406;
	b=VXaA7CcoxgzwdPW3Hd70WlNVQN3/MZbzwhYS4oPJnWS3WAq9RM/cdbUqUgdXyt3N+eg2
	 lLbFze0jW5OvrACxaasRix0e9/nfS9+ZMjp2XwJY5Lken7UyJ+/nEjLiXuP417DKCA0Ue
	 MbMPxD1ujRCAuLjnlvOfuFWiQmk2p6SyTqJsAOMPrd4z6EbnX6aujrtxbkTEJegljPh3P
	 fD4Cww/XBry75IpSH3RPadmpXd15IuC6htbNllVb81OgY0Y656H40IM5VtBBKf9yagU+2
	 66SmWsAhT0URwf3ZsKu55+QM00HeJNYQJhRLOz05ofs62hfUbwG7NAHNzpTp4GXaUhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
	b=eje1eimuUNdWPY6kh0FpY943IPL1B4Ub/BfYyhLVjAuQANauuR1iX5lsSosp5wC3cY12
	 +F7Np6yNB8xAfflvqGhYiv2gIpcYDCFuZyFCa+qpEMmTuoXopjmXpZxgUF7cP0vefzQMg
	 qXTKqLpNJUD5vajbBdFmXl+yl5vQW2GcGZ9rthFoaZAy84NAKaOjefBEVSSlImiAnO6xw
	 nMQ8S3Tn17fN+gorantJ7wnsoo8g6ynbz+S6kNbDmCVJCdtQwYCFr8Ix41j8otxORaOr+
	 6HyRYFMxQSrnngVIwUV5gIzvuZbqHXjb0SmJbr8CNSfRPSYKOtmCUicOrTMzvfuqwTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fIxnKqO/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9EA606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C9EA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fIxnKqO/
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b4d009162bso7780037b3.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:23:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751405; cv=none;
        d=google.com; s=arc-20260327;
        b=QfVRAEBncu03gvtktrmQApIGRm2K/1tGC7xQCg/0sBJVjjPC1yhzmnVQ8LbHsq780A
         +H1ZHZ47QD1/g3joHXuO9eKezhEWvR67W7RD5q8zc+PbV9e2F6gBhiVeHcarxZWep+Jw
         26MeeC1RrMAaHlBsLmNLyGvJ4Uhrlro5MVD35HsV120HUfsDcOO5TJtPa7caabOyf6Yf
         yd43p29f1yeGMZT3TWAmOsZNjwSb9+4/oRtT62ZkfD+h3AnDh5xAf2KBHJpoBWXUqBFm
         WAaEtNGQksRAh9SlNQ2wT4P5BCapuB1c84YcbiG/nc/6CVu6eSIfK7b647pSM5/txgSF
         DDqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
        fh=4EQlGpTXG1TK/eBTFr1mdaGZ9PrKFlvM6D+YVvLZVzc=;
        b=iF0yMKiyUVzRvQGmyPvsnsZ4mrilG4pIpvlqyuRckhios7tTRo8Ah4KeDXYKLLgows
         PVOEbFY8bMho9XoMgWxukyS36TeGcnhj+xVXLjHklsXmLSmvt8QrzrxACkY37Bn6FUm6
         ngrgc1Vztli5COp7M/+MLDmPB/iSvs+0JwQxWtytCYU7q1N+purIFJ1G1ikJ00aOt3hS
         ERyFnD5mUaFrJZ3gpbFAZfFKX0a/xamNr6LPuSlLv7hmb6hxrbpv4c2lWYE013aUEa5M
         5Jh7rTJq+rr/ggLx1c+YXYimC8Ft1Inz6s+csGfpPKo2tJ7xMa8jnkX1d1mNRfRYgOgi
         Fj2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751405; x=1798356205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
        b=fIxnKqO/TddLy2mFCpm8AFYoYN2k60o9u91O0+MMviRTNTEv7U/SrDA5P9kD6LZWex
         kcmtXWPgzIAn2wigg3h6AEjtcEvUh8j6vHNAg4WXgJ4+jSmW68cxiptCaO0GzixpQGmZ
         CJk+X+n2wa1/+tR2spuNgEinciaKoGBP1KTbc4NkcXPeS71VHD2NXXSZDRpEAe7wbDgA
         AadBJD66VnPe93uZauBwCosZARztAOg3p69x5N06F6TD+Ld/jfYPsejU7l6FGtR5i0hX
         +5tswlrJSlNCk5/t+M4SBkqTZjp5Z/n3uU0OSUohaxmgWbqkCqdUryKjJtlfcqc7bvoF
         EA4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751405; x=1798356205;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3XS8eAg2CncLdtUN1A4DR6+RsG4VpvbZJef2LI+LEw=;
        b=Ypjj1LLzOmCzSKQb6CY5HTfZEZ9EGr1qY70J/KKl6CRcpM8gkueHiiphmsLzJGwLnl
         tw3Je+ApsM369vfQ+O/b2mkn2bOYV02Aop02OkF3CaRibWry2tBEQc0UWTeGVUIXmI99
         IVWubsI74OjnmnyZLwH/yBiLBVU6Fm1pWXUDTZ09+qG81U8xnuqJ6kK538AxZF8NnQB0
         jziO4RENCuSX6WtniXHNz+pjS8WbwdsTaqxy2FEo4e2QmTIXy3tjZfOj75xYesualWfn
         63qiT0j3NgMsavhxaf4XNzTH8TOEXy2/QODzSf+5m1sVmlNEpIKq59M0J0bWEOVe/93q
         JgcA==
X-Forwarded-Encrypted: i=1; AL+hErFHI9X4JbpZOFZnAXt6nuDvb8j+y/vypMJqdhzho+NG9rc1sgaSniSEM4uGBBPaYKWjgysaiZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6YU7KVH4WTA3ZknGaZJ9NIppEEr3ebXoXPxZ/5a5J8Cm9j52a
	Z2vVTd/fVxnAG5hAlR6zHgTTm3kQ4EzGfb4Z2NbRgYwXvD/c3t/jx/lrLZ+m/zjNLLivKgF5y80
	SsEnX6VkPCeolrWI1ghNC5OmMi5Jg98w=
X-Gm-Gg: AZFdTZfPhDL1Ee6t9m4tiATpySajwx7sxb2/Ezq8/H24FFtYYMyYKeTMn1hGPokQoG6
	PGawXISt3TZ5UKEJEDnc8QtsDfzWfUKAjXl4wufXXwrEGwv48YEnrm5ktT+grlWgKkGNqoB7L0G
	LbbfqoaZdodTpgIjN97AlUKZAC+QV5/VmEgPGxolJMti3QFD/XQexIsLfEdwN5RVJlqfeNaHZEj
	rCBYgXcoBURMX3oEi2z6q/eqbo6EvopdPkjm3GQwxxsi5e5vAVw/ONe21YJjE7+aAF6N/WC4OtX
	cCk80lBfM0FHZp5YnAStCq7gdxFvbdhfb5brpAoZeWaQxUwybJPH4xZThyYX3ueWf+mVq7tz4ZV
	ORZVMxHdfDBWf7cfqkHFJAjJiowIl0y+pKFuL5wE7ZOOHGSMg7ZS5UEWlhcA=
X-Received: by 2002:a05:690c:fcc:b0:8b1:f47:9c07 with SMTP id
 00721157ae682-8b8e3364c73mr13275877b3.25.1797751405294; Sat, 19 Dec 2026
 23:23:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218160328.3859305-1-l1za0.sec@gmail.com>
In-Reply-To: <20261218160328.3859305-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:23:13 +0800
X-Gm-Features: Aa3M54prHYZhbgAlwsXjIsg9iVygIpQDOJ7wL7FRp_9sxg9dZFstg4mY-ygPee0
Message-ID: <CAAwbnpcwVvdAt5xfYPSN9ux9yYeqyz6sWJjaaTb_WmoPvd_S4Q@mail.gmail.com>
Subject: Re: [PATCH] tty: vcc: release machine description on allocation failure
To: davem@davemloft.net, gregkh@linuxfoundation.org, jirislaby@kernel.org
Cc: yiyang13@huawei.com, sparclinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:03=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> vcc_probe() holds a machine description reference while looking up the
> port's domain name. If kstrdup() fails, the error path unregisters the
> TTY but never releases that reference. As a result, the old machine
> description can remain allocated after an update.
>
> Release the reference before jumping to the cleanup path, as the other
> error paths after mdesc_grab() already do.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: d81ffb87aaa7 ("tty: vcc: Add check for kstrdup() in vcc_probe()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  drivers/tty/vcc.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/tty/vcc.c b/drivers/tty/vcc.c
> index 9adb533..49c03ae 100644
> --- a/drivers/tty/vcc.c
> +++ b/drivers/tty/vcc.c
> @@ -630,6 +630,7 @@ static int vcc_probe(struct vio_dev *vdev, const stru=
ct vio_device_id *id)
>         port->domain =3D kstrdup(domain, GFP_KERNEL);
>         if (!port->domain) {
>                 rv =3D -ENOMEM;
> +               mdesc_release(hp);
>                 goto unreg_tty;
>         }
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
