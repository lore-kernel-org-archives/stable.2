Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798765183;
	b=E5xCuSoUDEy4NyhpzEPEFVmw3neMYK/bNbXBiO/Y5yysO42OK77lSuZzaXX9CWsD2x/h
	 7LsU4+ti+s7Dfk4BldRpfb+IcgpFeVyKn+GUbGClupZI+ufWQbsuxk8vl8xVVu9t1ZJ/G
	 SLY0fnWLFjSIERwuQGLh2fheNFYkpX063Io3rm+Iu9HB32sXX01EJ8/G7ZUX22OAVLp14
	 BGrufxoE5TjMIHidSko9nMTthiUFEp4G0+yZETH97ogmH5xtl2rt+a8/gkPdKEBmfEKCO
	 DoO+AGSlP9pBXMiK5IIy7jo8ehPyplNYbnyrKSFxLUojgmLQj1ngzx7tJ24amoxyK1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
	b=LfmLZwhIERTjTF9XcdLJ3n/cgFZ8DoLm7tji6+xAzPTIVvX36/hxG/N8ArEXfDK92jeA
	 dtXOCX6viJ4/PNQ8eMYiXQveFmehYM6ppypXmb6pcnZ+oo9oH36hltEL2mSy3/CC7QzfC
	 JEOlv1yUbG0Y02ibyDbOvc2jxwSXx3VBWfGQGhTOiGU44BkatIjoiQMGW/pmr70kD9xRi
	 1Ln1Q7mEBYn+Tu90o3UqXM+P8kiMKtxTSQhjUGSms0mQN/ALJV8oeCEbPy1x1sr8YqUdq
	 GgzEwuf5Lo19np6bgk7KvGuHwEwNIuMMxPMMS72V9YtqDaOGERxbPziDgNx9aiVmdGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoXw5tkP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CFB606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CFB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoXw5tkP
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8686f509cc1so1592348a34.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:59:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798765182; cv=none;
        d=google.com; s=arc-20260327;
        b=nUdq1YQgWbLZpD5gnBQrHJPAWcshsHEFBn83xmAuE3MQ4bb2AhtIx7Np1KDuPoA8nI
         Db2rm9bISTTU38XQWhtJ1ldocVZeyqpdrtOZAEYC1OQ3SggySHHbMn7Yph+iilHkJnc3
         qHJIYLH+diQEyWIFDiiQBDU099bceJUuFB2wLHjQl2xxkHMtftOE2SmLooSc4nWuFSXi
         Bg8M7CBqPRkUxMRe5GozBYGXJzWjKgXjUiDjoA+i8996jNAJA8V2s5OJxHJTSkdr9EXh
         M0RZcQFad6MUnlGSuGDvLi4i1Bnn+R8KSZzo7VZRzWu2wUxxQixdIwHeBDq3YPCOS7F2
         V46A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
        fh=+OeWkmpHHGXUvbnjMXLTaRkr2iANuqO7FHKnqG7Kzuw=;
        b=CwlWcK6zSo2su8LmEvH9S/kF16WS2HqXhE29gyL5ZYpDjQIRs5GDcPoF0AsTlK6a2g
         HBmMMsQ6o8OB+vVqhiLr2qWeOJRvPQBusH/ptWoVyTpNwAfd1SpBwa7LAnKPQjpXmK4V
         3nRVf4Y+J2Tnw0mhCV/FAySJmuBEnvzFZjcCd9Y3OHkxuJnlyLq12RmjOQeEgqnCMP8s
         C3iACevu2aacAtWWudSp8mzCCrZJwxl1/2bTM7LNQQGGPfA7lW/4X1u82ydDh0en0oqP
         C1Z0RbtMod+6SGVCNCH2wVlz4VAOQv+VKRQiXRfTqlGA3KhSF8ysgSfrMZYbpoJ2m++N
         JgtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798765182; x=1799369982; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
        b=XoXw5tkPn6WXuF4ebckB+xecZGuuYPE63q2YWYzI25B5Lj7/Y/gkVpaUe4G8r0NYCy
         y+SPrMCQP7qi+N6GsMP24iag5dYqcSL9GxyI1QFj5Oy2ITgcIQWuwjQD79OcF4edqYtT
         cBApEHJyZLnugGLgXWN8ZE2WAo5eoU9AErUY/ua/jUzRwlKYOzo1eLSMRdBxlxUnpRIM
         2I5Fjj8UEBfMHSTfn55a5vRYkGXhDrO8SCV0qsB6tXKCOJHdPd4fSJanc/yrKOVP+Smv
         F0zUYkcBLghD63ozc38xa/WjPS6tomQOe+c48dMbUlvsyKSHZUfDbOIrS5/YPH5XCLbT
         XtYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798765182; x=1799369982;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
        b=lrhzvCx+zIQfdQvQkWFQPNye/29rAbM2od+54IWOpaZwEqtPoEii40NMTy2I/0LM4P
         f09pt0SlHfV7IjrImNtcpkdccm+9NhssayRfsrmh8HlWX7sGVibelzjCsVJLbo8NioOS
         NfecCX4ouKgqVajkTJlsXAvyVnOgG7FjnDa6OHQA4wGCmJd4lFKAh9Zve+2JxdvNgy0i
         zUiN0g3y61Ut3ce6QUhfVfoVeNiuRo/2Vip4Cyug27rrgMN8Vltoj1hqGov95nrRU/aL
         l38KSXs9Bgxn3kzDNgLQhR0Gfueh3dIZoUtOduAAxym0kZQDKRJYw1h7cQeCVHLEq0hD
         7gtQ==
X-Forwarded-Encrypted: i=1; AL+hErH3Zl3A2LU4nZArad7bmCrhuhy8mR1roDJFsn9cctZV98M0Lvo+3TX//dxcIOl8AgvEruwrUtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZB/eGWIrkxmcEw4xRP17B2T51kYYdgKKGVZEouHonDvLPBaGh
	HqDQ/nSmAjYVWgAP0f/6NThd/NCHlgJkWyM0PEuiOU5k+tXxE2HBu+F6L4XVAPcIjiSWSdDG9mJ
	dx3Jt1g18F8wFsKiW7XuuZWHL5+HjtGg=
X-Gm-Gg: AZFdTZdRnmfh9qhdkpzq1x6zeG2IStFN+jVsDNE5nbN+hRFZh4pLuMTVJeB74SXhaGg
	mE4bSN/3inLvc2s/vRpKgFLEEVxYvRz/59zomBpXq+aqgbMrZwkQ9izKVZool8nJkoADqqkKntP
	iXGDI3ipj+F9OUIvv/xfGy6YIi2tgb0n5OCUSwPzCyUpebxqm3LGAyS/KRg7cYqIBNZHFi6afz6
	zfvkpl4QDI3HKI+QHeFQg+3Rors/OW67kBTedemzt9WJWuJMyw1Jcxvtbwr/BQ9lhZH9Qb14b6k
	4jLuioy94xRS639LvXqU/0L6eOLUc0kf2fcI5Tz9heaQIoPC7yHoBCl/Z9mmRLE7ifo9H9bXEbP
	F/5sUZFMKAJ/69y5CObNaVrdAgqYFS7x7vkXvO27XUiTvoYt+7NlAwgYg
X-Received: by 2002:a05:6830:4129:b0:866:5cc3:3b96 with SMTP id
 46e09a7af769-86683ee540emr25939749a34.2.1798765182072; Thu, 31 Dec 2026
 16:59:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226014629.440806-1-leow149@lucidmail.xyz>
 <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com>
 <20261228171740.1393396-1-leow149@lucidmail.xyz> <CAKNLDZPhj6h8vH6oqH-nEwGpks41_wvxLBP2o7AE_=GZsA-i0w@mail.gmail.com>
 <20270101005104.2984094-1-leow149@lucidmail.xyz>
In-Reply-To: <20270101005104.2984094-1-leow149@lucidmail.xyz>
From: Marc Taylor <marctaylor700@gmail.com>
Date: Thu, 31 Dec 2026 17:59:07 -0700
X-Gm-Features: Aa3M54qPSupoUKpMHzj514_4mq0pFsn1CcrGZ_L2axrGMnA8OxTPC5dijkfaO_Y
Message-ID: <CAKNLDZO8ZdOCGAeWzRGE5xF4HNuCE=WKGWNGPOR7ga7wi6bk8A@mail.gmail.com>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset
 controller can be made
To: Leonard Widler <leow149@lucidmail.xyz>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Leonard,

Glad to help!

Happy New Year!
