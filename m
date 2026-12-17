Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797473789;
	b=CivbQVc3oozQNoA+y4XnIRDu9C8Itf1kEbsgstF/1I4wf/GOqaEWNdHe5uDyoMcCXKRT
	 YWR33PyTPXoyY5lz+vnNsF7env5Y6VYNCUspbC5SVe76Uq1N+7E/pwY6EJX70K98XpLdz
	 +vokpgTE77gaQsW4lCu+PJ1mKiYLv71WN9Ok8X8EgoaAg9mGQZ/41rbP9p3pU0WRebvUS
	 PUWx2B8Y5plo/xFIyamHiF0Dyoki9WiTr2gq3i/MSXwNFLC+ipLQCap4pOHmd3B5hDlcE
	 iI56oUvpekxdSJlPYg2T0fW5eCsAtgnnVy7PV1NzxaLwbUOoU8zdV+5qiYLfCF8fM+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d7Heo1/VnF/TtB8JEmxV0Fpdjb0scT72yCrFgLae3wY=;
	b=udWlToRV/7kggpXfYucVo0gybpvb8wo7hlxLZnk3na+JYlJSrsygMcn7tl7t0Rr0t79N
	 Cxm0EofhPsMngD/a6hL56yIfjT7kIQ8CvW2x2CzYRKQXeNWFyLbCVwUDEtrDKus48c8qf
	 Dp5RxHfAOEwEcldP9tObKvQG4XDjfHvKwVOWj06udgUIMnq0vxfiA3DJyX9D41ceZuu/h
	 LX88ZedNXgVJ77UfKY55WNQazzr7BkmCQOpu0yiZGwU3p+scuqX2H6u62pylzUY3oc1BQ
	 Ul7ps4jUXGGJJRcdlhYBv/rE7d1v63Wkm/ByVGs6avlE1sOK52xZZvasdp8ZLKHtXbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9bxd4BJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBC0606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBC0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9bxd4BJ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so1913075e9.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:16:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797473788; cv=none;
        d=google.com; s=arc-20260327;
        b=WL4zzs0qGZ+qNfJF+0AxTa4cpJm4f7x9Un3T8fv0TE1pVY/h9WjQtffLt/YYmfal0o
         2Ufkf919UmejWQ9R2DeCNQKS/ru5JJnP6ZadZMpGpNsmIVMWy7KKsiW7nRYIpffNTNrG
         WQOY+ZM8KIMaDn1Nj63FQPC0NC8oW3A43bnzIZjcWNlEQbw/OWd+u4Y4/v9MNS/+X61h
         7DfbkDUtRScnqzKLS6qlVWZi9dV1taX6EP6dGyejWzauhdWr4IAWDONEtuIuS35uwuCm
         hG9UaEeuowke1eXqY1wh0fIWAqfx5ZB+2ecWwtYTwvFSJFlrm8dZeTY3jqEpAytcorOw
         sQBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d7Heo1/VnF/TtB8JEmxV0Fpdjb0scT72yCrFgLae3wY=;
        fh=fAjiOQUN05At0bMtwfd5NaII+9g9LUbJP5OZ1tVBlMY=;
        b=aP+bu7hX8UGauerpZMK+3cOjvb7F2fqMYGJST388O1inrlN73hDbGzHviglThmIXOv
         MmZ97rO12PzcsDQYe2BHLmCCqdJNNLtpxQR9xFDEfS/yK5krCBEi7J6xrNpSc84R1z3G
         ZuZTwlYBSMeDr6IAm36hA3QOHLU577COMcJ5mvfd9XG5itYVA5tfY54UTF5eiyQeSUUu
         EPPkDOSOmUZ6gBeuInorKFBhg/6cejQIe6ml+fgTQsslQExiy0BiU4yq6rTblBlK+t2w
         Uxh7AgZfh0nQC5wohjAx4CJaJbHihHu8TAUWUr8+NwW0AA0HoGKeYgLWtzK4chyB25H4
         +w0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797473788; x=1798078588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d7Heo1/VnF/TtB8JEmxV0Fpdjb0scT72yCrFgLae3wY=;
        b=Q9bxd4BJyWNU8mPuonYoDhu1h8KVjohZUf+/uGLvRB8KKHu07w5JF1vPMSPfGDORVm
         rXWVnNTSUTnt36d4ELNOnCtDicV2nX2joOIcb6YnCtxdjgeRP6oe36bQF9WoYasjBBZg
         VNTWckjSBTRJILeRsMBJXa8L8BqabIx4C0HTK0x46cehIThUMtRtRGusQB4ovnsjuiWD
         zbVYwiRLJcKq3rLnKus5QCgYC6WbXR0Y41NnsuQIQROLuvpMwm7q585+88xhwWYTTiju
         IVGSMh/9MkypEj2wKYrq3ZVLkOHQhOB9W6WI7shUlZmU2x15K1JnSeT9n2BxmnzimIKx
         QS4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473788; x=1798078588;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d7Heo1/VnF/TtB8JEmxV0Fpdjb0scT72yCrFgLae3wY=;
        b=uVu1IhviVDZCd7qC+PfHuT2WjsjI16MHOrQhh9yzUO5u6PtpKz2/Q4vqqGuCwvuOIU
         86deA7TBWi0kPtwts+YvVqb6bJFXEafV6YrIAZXFZvBnSAm0kPE6gAfw/lGGid0A523E
         pdVQxajjCX12vPf4t+eyX6Eiiactuihg4B9EaXSg/7to+xwaje6neJTBB/umCLNe0ZoO
         CimrcoUvDtxdywVreszxO02YbRuK2Tl5o0CTWr2J+7lvExGS1qSUVzXvUH/OHnJQA5iY
         FsoDt+QuvUHCp89fx0g2HE4sK6jgrvB2uhqkTg3oCrhH0ILhLQF40D3RlsCcSldK5pOh
         2ECA==
X-Forwarded-Encrypted: i=1; AL+hErHW6jk3kXBEON0BXDnoA2RQOG8j5JXtZ7RbjNEksQGE0vNzDaEoI4H5HAR71W79+ITHhbAf5V0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/t9sEU+3nczQdP/nn4scxaFAlbuiifeFa8TYmD1n5wSyVRtHj
	nWqKO3iYWDKffSllbS2sGkS4ZOjhlJlKc8d0HCICoxW+Xoq1sduhJSXcCao/YiC2duSprzXUnpd
	ZP6qxtlQr6TuYQvam1fs8jZSqjRFptT4=
X-Gm-Gg: AZFdTZd2AoYTyWGZPKwKeOYvjI9OGzBLW6/e44UJaT0DxQx28+bv/sC31zSg49UEiel
	nhhoc+qA1ktWHUTyFJWBA78axJfi0ymwDsG60iLnuLfznk/YG5WtCJ8TCz7RwtWjh/VAKs5989n
	MZmaqnaxwMb1ZBMFs12bc7FoVZC9z+EBxGKkxqNRCt2Ej762MiUmwNFcB2xupUtrah0BbVbynun
	Wi6aIWaKkWa9Zs8Up2JtoUzyTn92jZIpLZr+CukC7ZSZlOPAX1GTyGwaYsT20GpHdDCucIHn//j
	Uf3ylTc5ZQaFl6dg+QeP4kF7ziFW6lmwuje+sxgxGJK3r+6KbMF9vravjvHJxS6Zr2B1tp3Ahbp
	q+x5SJXiLzTjcs3EwUlsZmEhfUxHJQCnXhR2iabrC/YW231s3qpAm343zyc1+xKphCDVC3gcEex
	n9mtDHu/Ot9cvInvPG
X-Received: by 2002:a7b:c056:0:b0:4bb:5f12:336a with SMTP id
 5b1f17b1804b1-4bd99002b67mr28664515e9.10.1797473787718; Wed, 16 Dec 2026
 18:16:27 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
 <20261212-binder-batch3-1-functional-v1-20261212-v1-1-4b0c320f9aec@gmail.com> <ayLaSM4JYrTLNTqY@google.com>
In-Reply-To: <ayLaSM4JYrTLNTqY@google.com>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Thu, 17 Dec 2026 10:16:16 +0800
X-Gm-Features: Aa3M54rLXp1F3TtHdzlB96un2HzHvqFzpwDDv8KTSqogF1v2Imlw0e4JwVq0PmY
Message-ID: <CAGdLfDdWTCafqU4r9KSXci_za7Nwh-CASu1a05cKn5GU7DoxJw@mail.gmail.com>
Subject: Re: [PATCH 1/3] rust_binder: report death notification allocation
 failure via BR_ERROR
To: Carlos Llamas <cmllamas@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	Matt Gilbride <mattgilbride@google.com>, Paul Moore <paul@paul-moore.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 06:36:56PM +0000, Carlos Llamas wrote:
> nit: please drop this emtpy line between tags.
>
> The change itself LGTM, so feel free to add for v2:
>
> Acked-by: Carlos Llamas <cmllamas@google.com>

Thanks for reviewing all three patches, Carlos! In v2 I'll drop the
blank line after Fixes: and add your Acked-by to each patch.

Shengqiang Zeng

Carlos Llamas <cmllamas@google.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8817=E6=
=97=A5=E5=91=A8=E5=9B=9B 02:37=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sat, Dec 12, 2026 at 10:42:45PM +0800, Shengqiang Zeng wrote:
> > request_death() queues BR_ERROR if allocating the death notification
> > fails, then propagates the allocation error to BINDER_WRITE_READ. This
> > reports the same failure through both the Binder protocol and the ioctl
> > return value, and prevents the read phase from delivering the queued
> > error in that call.
> >
> > Return success after queuing BR_ERROR so the error is delivered through
> > the Binder protocol, matching the C driver's command handling. Failures
> > to read the command arguments still return their user access error.
> >
> > Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> >
>
> nit: please drop this emtpy line between tags.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> > ---
>
> The change itself LGTM, so feel free to add for v2:
>
> Acked-by: Carlos Llamas <cmllamas@google.com>
