Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797012202;
	b=Xohc8EAneHGYtVnLNAkUo26mwtoX4j7ahJaR14WxjOsEQfal7R+pEwCJGa57PWxDrgXO
	 02gDgAZcHKXU825AHuRJ04NHert6wM8joDkZIjqKoDlO4G9a70uyS9rwN/V4kx/XYiMvj
	 vyHBCp2rQnPoqy9OuBk1cOG1XBA4S4lpwgcFX5pPtBOILeS5bL1yXElwIBJZFWR9cW3TI
	 /AFw+CIePM8FDgkBGMnevIE2WbEvrAgWQffQsUeCGSpRK01mFuLuhpthk1HnAJK4gNOEb
	 y/a+Xhg55xv+CFAKpHkyJlND4E9PX9tWIyEWyTBOsu8oa7GZZe9CyUkhPSDP7Hirtfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
	b=x0hwNN+fDCNTG6PVU3iepvz9dLh8RCycS761N8tjB6EKgJCymnGnLrAyrA5HhFtLp6Xz
	 ZTCHQwuNzbV2Lp9yQEJE99snEwaF8flxEUQtTdHVVYeU7xr77q1rvmIGC+NLe449zRvnv
	 ZUZ4xWIYU8naF3KuJU7QJ0G3dGABA0fs2YpnKtSN4FV5v00YhpWgXed/vKFydMIC7Egfn
	 8GjMTuw1p/0jVXnc07hyNjDC/oEBA559QFlf2Iw7HMYq+DLfwoUGEsYyrWwTeQsnDcQc5
	 yoY/5mBsA3DrZvYG9R66qLu6T3+QAf+ryt/xfbRY+EMMHALS7Cc82VjpSAv/0DFIIdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2CNZSRX;
	arc=fail smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B0D606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 18:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2CNZSRX
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso8559355e9.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:03:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797012200; cv=none;
        d=google.com; s=arc-20260327;
        b=mkq/XRvVqHEhkaXenRO4iTCzSL/uPaCYAi1ZMcYJ9snlutwKxe54e/kXwWEJJXoRJ7
         DwuYeI6qWMucn3JsnD2NFnKEgyzIHJ6vsFNWGaGROi/xichzS7wSZ2LFADSk9/gPf1mV
         S3EHHP9vTTjNWe7RCm7DX5T9Ki2ipaKSLrsdGr+x4o+rvT+c95Pgi75irpi7Ss/AifJm
         RqzfLUPB3YVzIrTbuHXEvAp/3gP2SzeTmt451ByeeenSgoOg6nSq8WqroyUa1JssA+Mo
         DUX2d4VUsjjRrbluaft+eOLNFJ04bxFuJoDseAGUEeP+vcnuT9ns3QNqiKJOHYl6XA3b
         Dd8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
        fh=un9Iq79tTYhX7FBjLO7CVh+EWdDhtrTs+bu3cf6FnvQ=;
        b=nFsy+2L/BMgvVf/WC54XhqfVK7zjNWHqB3O1i/dBQ+RMPi3bGMGmVX0G7+KuUuorAW
         hUqVRAE8GjR7XUCAqEYHmh96wYUBS4ZAYHjowptiX+AiJ5oaNN+qyzU+fCs1jKFTHPm/
         1PZmd+/vDm7TJYCHSNJ6cFMVOuZZy38DtAcaLdB6J3VNFT4/XbZ79DUqn89erKF+3SOM
         ou+5CZAAOlVUX7n8zEQBgPCkObxv54S+4sNMzzLsmIVdDefCAATqaj6v1ofGCz6n7fa4
         IOnmPNuEo/79Pi+qU3G7xFiHhLtYwAsjo5YXMa04rUrnyQJk49LbsBbUduKWBeXy97M1
         1EUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012200; x=1797617000; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
        b=g2CNZSRX1Ca/0i4qxYG/+EoapfFTt/gchSY/lT3l3rmY0uzgPl+9ruo8mk9Q8takKS
         E5RM7ziJtrebBxSIq69bPo45hqOBZGI1tRc469nzo5Qrc9zqwNO3ARXJZqu3Wjp3desx
         WDxTxooFP3ARJ+5BjN8GeVtdkZ8Bo5TAy9dd4UT3pocTNzmi4Gl1ZANdyIe9u5dcPzna
         XK8Cm8RMIsU2rkuRgt4T2nAD1JIEebyDOTl2AQQ6GDQK4Qn6IFLSTfYhsgZfB4pmI5D3
         wyB5QrFbq+wjfqK6tqs/QnOgFxnqMOqWhXwxy6q+e7AGzpmUmbzY/4t1ptjvSkQ/EziL
         mawg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012200; x=1797617000;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z+r+9jInnZm94yuVUcSgaK0Kweczyf4BBLQPvdQgQCo=;
        b=iUfboSUIhBv7Lz9L4f0QdaVTBpkCCeSIfUTqBQB3XOKemL7vXgsRpNqE3qjAisaqFN
         8u+RVupBWiEM3YkYZfBCIYrpPJsx1WgWcLKohVtdmU+oV/1a5AzuL2a3MjuJyvvND2lH
         YYNduOsi5roRP+3DeBxpyTpNtTuHLdUgnzkjbIQX1EGkgy8d8sU43W8f1+GJHqZwS69N
         3VHo4h+FV9IQMXyaF1aZONwux0Q59t/9QalyPC3dygkt/PS/yUcMEzVcKDSrYDUuSdRv
         Q3+tkTck0wrUHeQmdjJ7iJcdH6FozNcB7magFFLL1TPGzA8SWxH86wTdddzHpgs/t/V/
         0LrQ==
X-Forwarded-Encrypted: i=1; AL+hErEiG9lgt0iXB5SOTCk9Beymnl5Os/pdOjBVT5EADDAa4kErjZmLUayXiBs1GBEZngvbZSIWSdQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FjzqvSxacFrdjToBBa0UW7NrNvytP88/j66FTJKXayhg6Ys9R
	opYcU2/WH3htHRydzQgfmaGQ4oNqUrHTWroupbCHieeL4/LT+snrqsKDWgK632BY1Vg21IKjO64
	UYemNeYz443/2t0V2GaN54uDnn456wpc=
X-Gm-Gg: AZFdTZdaeAkppcTMX1S/TK2FNDOVP5/xfbN2EWqpWZeqFm/TMBNm+5cU8mAJFwZy9kU
	A+0xFwgfh992nNCoRZSVIsQ1zpbU6klAAmU98Og7yTqIVmZB0SKPE6X+hxtXp+/Ia/XnT5a8XDY
	ObFkMWOpJ7c/eS483AkQbb/jm7tXE75kbUuknzXuyqjqiDi8olG2WBxGu3WOROgef7uWdJxEFEk
	itFXlHu06cwSrFRZQ6BVdmKpWGRT9ml/PTXUFK/QTivngRyDAMS0E0wNXoiVRtJBE9WTflU+0Cf
	8scmpOGfG5SlH3yckhXrPBl+YTZx0geKKo1xiiKlpdmvDdUZzO3Hq7jSXHkmejqfNahsuNtHwLb
	fDyH4YNEX6LkB2xpF+YqRs6UdUbhsLuhvQhlacTm2moB7am+tCcD5KTfc0A4ooWqtNm3omaM=
X-Received: by 2002:a05:600c:614:b0:4bb:60b3:7ea9 with SMTP id
 5b1f17b1804b1-4bc31841591mr3984765e9.0.1797012200194; Fri, 11 Dec 2026
 10:03:20 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-binder-review-13-v1-1-46874d536171@gmail.com>
 <2026121152-glamour-hunger-82ae@gregkh> <CAGdLfDcP8H4T=RYLyHWfJHCyLccAPrT5G2=0Tp8iKduvkE=PEw@mail.gmail.com>
 <2026121102-deserve-employer-210f@gregkh>
In-Reply-To: <2026121102-deserve-employer-210f@gregkh>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Sat, 12 Dec 2026 02:03:08 +0800
X-Gm-Features: Aa3M54oabI74gExVFkwI6KsVVAXFiyv_k-d1uoNH0-FkccIiNDyL2nBVHSLSNiA
Message-ID: <CAGdLfDc72F3YbxM+MNtncfw6zO8JNaHKX42Q7z=b_r3hpUcijw@mail.gmail.com>
Subject: Re: [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, Alice Ryhl <aliceryhl@google.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Matt Gilbride <mattgilbride@google.com>, Wedson Almeida Filho <wedsonaf@gmail.com>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Please take the time to read our documentation and get some experience
> submitting "simple" patches before attempting to do real stuff with lots
> of different commits.

Understood. I'll first organize and submit the smaller changes from
this batch and get more familiar with the submission process before
working on the more complex parts.

thanks,
ShengQiang "StupidQ" Zeng
