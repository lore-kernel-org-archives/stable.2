Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143428;
	b=TmldTyYVgAlSR2mobBsKmZihP343SNkslZuLitwQnyHr2T+ApIRlbD+wFuUjN9IIdddY
	 DOhUUwOWt0CFCLhb6qN9mMfXDKgyCTKaJj32zAFOHUBgG3wexiyMTM5KZWZZ6y+8irMd7
	 4M7S245WiTr/MlTXUbfbe/JmNNem5PRKJYPO7pnxNjOX6hIb4bPhuAyn7jaZq1//HfA4a
	 Yb6feo6gN9tTfKxoXMG8XH5LsU5Yqtu+ULv1byKL+NZapSPSHUEJcboa8s5l0CcUO0sTg
	 1tS08NOfH9ocNtJTfW9jvAXzz6sHYqrmbBM/FKbPH9o7iKQjpZwNVr589reinc+NTIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hyRGjo61IQ1tKfu/JIqx+MEKXNNMBLnE8jWHot03MuY=;
	b=LZyQTUJssoEJdzIQV1y9n9jO6xxQ2Gv6tRaaPrj022THqM5Z0FZb7P6DsuM0NjY06AYA
	 bMsP+jOwGqOQZgWRpNXvniaEfEkYZO8ujGooX1WJwlIf89QaKCRSA8xRmtQviudgKgXQP
	 MSK8EHt7jtSD7V9RdsX/+t4feo79sXwNGcf0gujd6RdGWflt6ZGqvYliQp+iE0gPFIRbZ
	 3ND8din3yj7yhNloH+kACeQixYYcpnANS9xd0zzC4Gz5+a5UWWFmlsM4h4aM6cmyhX/3r
	 xiG8CA8VcYdrrpMsZjp5ifFKH3H32LBhujD/wG30EtEktP/YQ8IFrKeBHvckgfBxGGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEiI5ra2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369BF606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 16:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CEiI5ra2
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ab1bb9666aso8978161fa.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 08:43:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143426; cv=none;
        d=google.com; s=arc-20260327;
        b=PGjQIBUIiVEkSNLOkmT7djGc8D+LuLsVNfwZ9RArhdidinzA4sEH6IwIzXYrMQ1LOS
         Mbtzm5SIaGpdmM3kk8UuFT2QspBCyJ5aMH9uH+M6rtjv6M7lnu6SnFmil+sIA3XFV796
         3JgCIQbag0JSLleiIyR//9aZXFaSqjPRzkK/A+Ss2iq1bYsgFVYr8YxbRxASwtgIW4Yi
         mN27dVqPBSAmV2v+c6DP8tf9T3y8k16/cf8J/NaZ85PxyRCumZZYo/fsNHcnZllqUcQi
         Z45Kcl0Qvzpoe4t00fNo/veX1Yg2VtA4TeKwVuUOBRzX8zUt1ln5SxuGT3DE8ewNCQet
         0e4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hyRGjo61IQ1tKfu/JIqx+MEKXNNMBLnE8jWHot03MuY=;
        fh=GeLaVCCETEl4TTnvbVsHZXugmpyw1VnFINEnTKqihQM=;
        b=RsPCxZUJnDdQmk3jHvavU6xEsHRiPej8woSV0+w9XjOSYAWsRyl32Sf5/BZXWmdoFi
         xkOu0SwXkWbgYdiMTQxBFztfHwhvcuD539WQAyrzDN1UjIoBvTnTjaVMR9VA3Cr0TNve
         qbCP0+ECJyQnH8bcbFOCa489ATD9YCftc9AYYrqcY9voya7vlbU9PzzR4NAJBFYp1Bmz
         BGOSTtOdJLke8IcQ5Hgf77YFpXsXqqCbaz/lzLaVov/dzRWLaSTjFA/yDaT2E4sjqaVF
         +vc7Jsx73lzFslKdFOT534lEySUW/1kqGXlkhwudlXOD1yWolB+RJsY5qWYE0ysrLklQ
         e9Ug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143426; x=1796748226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hyRGjo61IQ1tKfu/JIqx+MEKXNNMBLnE8jWHot03MuY=;
        b=CEiI5ra2g97HyktFi/UsAHAiQps9oD3l3j7kvb6sA11AY32lsiAnvFxUaCr+A0igY9
         g60WY53vL957iPf7BuKMTchF9EzC6HF9JetdiDkOSGK930QWhVQ3MQEKIbK1vzSNvEor
         FgLXBrwblCf7TYrKqklPhXzYBEVDU0IClGqnzm3keEB7fsIzXbQl0vJ5s76vxdl6N669
         /bYM0abCFiUkvI2pGtNznNljMybG1N+Ae/iJWtmZftLLz2q9NixBlwBzy/nEhTHkCA+k
         AF5f3QauVAFPMD9mZ10w0HVpue8jReR0K7TxIQeZIOt7eKhGN0RDTBrXAzl1RsVeFjvl
         9qfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143426; x=1796748226;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hyRGjo61IQ1tKfu/JIqx+MEKXNNMBLnE8jWHot03MuY=;
        b=IwklHPQkP1PMlvrLL7R+9EkqyQ67ZUbksR/3+Im1aTsQhLb+a2ZxozzNVwgjqvCT6A
         WFbwMUckBGrw6atrRBvzsylCLomAn/sVFvY1oNIxNpmoylSTADsB8eirdxcCo2/Xb91n
         9NvH/ty8ScHxiHrmx9cIoXf7s9TAo7BMPAMAMr0uMp/Su5YSCYqKuMvIKs63wFjtUqoD
         PYqjj+Z35b4vAjgsdHqnlPRhNENDsMAacykUjg9DNzwQ+WoaXeK+DnHGFhU+EJb9wfsT
         i0d6iv52rHzhQ2tQoyOV/z6YRV6r6uk8zD8TO/81pCLi0Bwov9AnAlKOUMe921Pr6WSJ
         unIQ==
X-Forwarded-Encrypted: i=1; AL+hErG3KqCCLRaE+/LvL2PG8RAmB5WgCdiE8q8xWgSJ4xXRL84/8NzNfboFoheEBQ+noPWaxMc01o4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/stWCxzIK85IoF15iFhZ2+a9cmi82XgQteqfeLBudO9GCxvvVq
	JaierKZdhDj5fWAYZJLvBzwS3bNx5moi2KQ0rXRSl2CDrONhfK1Rejyv2zaWK2O+O0cXQlkY3Cw
	TuF6VEMbLOZFvMOv1P5H0efWssO9NNyE=
X-Gm-Gg: AZFdTZcl7EKfF+AqLDEN8gBa2nGNi7lExlpoXYjt+1iSkkFZDnuAcVsLBUBtKcpDo/5
	akGP5rTp/WGELcEyQptrldOKdhofV886hmYsclApesKPnO/Q2zVsNBzawUxKXZeHSJfskl5BtPl
	0ovfX7HMM3VXRbjYqNO1h3+RfPQJZzRVTjrdrQ3HZe5FQ5iRfiOUs1rPlNhwP/S+5cJJmWyAcyU
	gceXmvZ5i4VWLED5lKxxo1BqxSBKRhIypFCRmBYgfkfZ52cdVFXj8EnkM7Aduxm9EQBxjwCgB4g
	uSws74kujODioN2JAvCZADhatCfrWNwRsVocFL3FZ2MCI8OXja4Ny3pH5iLeQizzBOHoqDpsRxh
	rCsFBtFnDwkDTfYkgzuJJDJd41XFlYWM6xLFAoM4nMyU/UCqntOFQCZLGqqvzuvkO59HuxALHQZ
	V8Sa/owbWHbcl/sOu+CeB3yvYrM+ZYAgt7qPVfRBnrJT6nHSPsALE/3UycsX+ajigVa31OZKlzP
	HdhUPIWyan2BzddVF+9oVzAEuz3wAWoDkwuVAv9WUFVh4zxfqkFQyVTGxGVU25bScB9l4uS
X-Received: by 2002:a05:6512:6313:b0:5c1:ac32:9904 with SMTP id
 2adb3069b0e04-5c1bc80e619mr12073298e87.3.1796143426121; Tue, 01 Dec 2026
 08:43:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-formatter-lifetime-v2-0-e216d86ffb57@gmail.com>
In-Reply-To: <20261117-formatter-lifetime-v2-0-e216d86ffb57@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 17:43:34 +0100
X-Gm-Features: Aa3M54oWmQYdxUN8rcwJzl8mDoV8qQ-WQq4DChS4wHujPdIMWgxkT_K8SjP1-5E
Message-ID: <CANiq72mDkBkPAabVt3pO4vgzC7gemAva-ptxFSaqDXUFFyHfdA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] rust: str: tie Formatter to its backing buffer
To: peder.bergan@gmail.com
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Georgios Androutsopoulos <georgeandrout13@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 6:57=E2=80=AFPM Peder Bergan via B4 Relay
<devnull+peder.bergan.gmail.com@kernel.org> wrote:
>
>       rust: str: add an example for Formatter::new

And now applied (just the second one) to `rust-next` instead -- thanks ever=
yone!

Cheers,
Miguel
