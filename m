Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358960;
	b=lWCU6oHfq4fpH1TWJNLUVNGLzIzkWW5Ol2PjpGe8+IKdSxwnmJp/CUvsNxZvyP/R5ez+
	 C3J/Fy1P0EtiBuAQm0O/8kUx2dX345D43f8JlJ8S9M1qx75boUZ7eW7xkjxrwyNc0CnHK
	 c0R51TvHykr/TbzzCrxH7t0E05skGbEHR91yNkyWRNLeJ2B2pstP2hkvHRLwwjCLYMAYT
	 YZZRgKPb5W2YvcOtTSQPPiw3jS00WSWGyb8XxyniNpiQieweNl7bC4X9Uqm3M652rECSe
	 4oh5eFkfBeBOV8t9Cr9/rEWYNvZyTdypSIg8qcu/LpShPVs4FUhAlEiMUTMA0DxAICg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=++pOdyNK6o6PkUXlKvUY+VLhTE+ReDdcyeHR5b213WM=;
	b=lVlbMC53Y60jF1aTDPr5wVx2rAqqa2DOp+80ZQ6iAkyiN9VKjGFwpuwnoIK0qAmt2TtU
	 i4OAbO6zMOW+kYUay23vHyodV/fHmNGR+lJwSNM5txJOfTpXEtwfYbXMDSuxdvRJ98Jos
	 MaaaA4LUYzo/EF9YHcL4y5hQmtgj3bYxFIXcEQMmN131h31Mf65/b+JoT0xnbTA3L6YcX
	 eu676+mD8MBFn7ODSGeDKUgzBR2ZhDxz6b2FNzt+mg5B0QQ758hfPPcTxu9YkomhCTUxh
	 yF41Lik7qDFROlfQpanNBoBtaLlnHutaFftdb8HwXZgHauXgkYOexBfY9Y90PtTIRrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YmBZQ7xk;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEFF606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FEFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YmBZQ7xk
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-843b6f8e2c7so733146a34.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797358958; x=1797963758; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++pOdyNK6o6PkUXlKvUY+VLhTE+ReDdcyeHR5b213WM=;
        b=YmBZQ7xkPCSh6lxelWloQ1iwUGz+CVMrdNZ8XuZ7DYyfIabHU+s5YRNEjJoLvY+Qcp
         jt/AAu1cvibODg6KRALX/DUFqt7HEqJEmueV2/xCnoHo9vxE0mbfNoZwObNhnkTgjIX0
         ENxRQ8AruwogdozEmY/7WvaPGL1Xwdr42oXXpeCspfkSQ+fDlruAeJl2rgjzgB9GXkW6
         PB0k9B8yXQhyOA5oBHFfKLdKHfjTjVW3D9+nGBBNoWyaIAmtsU9wwC527x/g54NHUpDo
         NN0yNH9E49xLl2Zjd8ngTLmlruMpFLQJKUlV8i6G10nDamND61cCDIWI9+GsJLiGDNRV
         UAYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358958; x=1797963758;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++pOdyNK6o6PkUXlKvUY+VLhTE+ReDdcyeHR5b213WM=;
        b=JIy3UnBsmwekYIBmm7HNgiLqXGfGtkzeDFkjPDsxKziH6nzWE9wf9BoqMZ89lerPFH
         ZluY4XiO9ajICC+oBT1Ay8rRLaZg4dRMlam01PHyI4HpLZjJIsUB10+M3vwMsKH9nFT0
         qdyjfZC1JEoJ49J0C7Ob7YrDz6qZuyJycIuUD2/0io2mBhlxE5/x2XLPwGczAynCm1l6
         y/IMSzN296rTCr1d6rmFbK9IG+DvecGw7WoIfry9qjNqQSD7Q20iu4Z4jI4IvcSMe9y9
         lIYmgLLMoezGnX7c+FTm3RUxukQfn8Rp/VhPLn43S+jj7GN/Vs4NheWK9krkdv4iwGcV
         hsQw==
X-Forwarded-Encrypted: i=1; AL+hErFkecnDLf+qDDvNGNieeNghr+DIBEOOeZEw9Cz2n4yU2y97O1AfOa3kT7h3vEhvEh2GlxGiBXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNqZ4OF4J3ez3lrF4opqyD76ftIeit7WJLlgbFjGecbMPfIgRy
	XayBrqDSzsnfrujN9C/Hcpfue2CDgM+YGIyc9fKnVU5IunLk6DpyMy29OREp6x8rpblETasjv4O
	iccwx+sk=
X-Gm-Gg: AZFdTZf02HjH1yZxMkZkxCWZ+IfbfTfnzwtWmQvgZ6VtVrZ9/yF/W4EbByw0pl/4so8
	u5Nll9kRSqst75THQrr79hYDhkrFEHWhMAdJRvckPgMqMjsTWtJ96hzJZtGSXa8P0ZNmpWMFEro
	Y5xxnlyfmvi14IvGQVu4Hxg4E6w+cCArBnBtv1qav6ERHgU4QfGxAOX3hFZcb73nUz0rbLpO1KA
	aNXXbsNMh8Fl3/Xnwpkh7lG7of/6275aNVE89g64h4hfhZnmOlPg7cqy+ndZFAm262kpH2dwXRv
	dM3+TMfzziK7rZMjzzoT9tmEhxsv+2XlWRCj0zGPXJw5PtUIzHBSNvCiY31oOkOkQwOgzlgnKYm
	98+WKlUOG1A6Pkr738ZD+0lOdbQyuYs978i8fGZgUWBfTQc+IC45zjsWsaMzDIvFZFoTvD6q0EN
	SU546pI6AZRj6zh8vRaYUQSQx9uxYhBnY/dpGvtvQ8UEMc7KbUj/YVBxylIF4eQz2EFr8hZRh7q
	TojJITifyQ8er5o1ktaGpT33KbsJMCx5MzqhWV//4ZeZgA0jBth5mO8ViJzoj2aLjaVFvfWTVis
	xECzoj4VnIbSYs+jtDXVeLY1WpM1DW2ZARkuCM0R113A6Qe/jPxtr5+WpN1lCQZN6Pwp0bgdQXD
	CE+dajoAPuRc/UtVCykbmaahhPVsoKLodZVYPHOTs6ADpyBs=
X-Received: by 2002:a05:6820:994:b0:71b:d03a:10c5 with SMTP id 006d021491bc7-71c623f5850mr10537289eaf.56.1797358958510;
        Tue, 15 Dec 2026 10:22:38 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2694094a34.24.2026.12.15.10.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:22:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261207063659.2460527-1-hang.zhengyang1010@gmail.com>
References: <20261207063659.2460527-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/net: cap a non-bundle multishot recv per
 invocation
Message-Id: <179735895736.100950.10263337455274209007.b4-ty@b4>
Date: Tue, 15 Dec 2026 11:22:37 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Mon, 07 Dec 2026 06:36:59 +0000, Hang Zhengyang wrote:
> A non-zero sqe->len caps how much a multishot IORING_OP_RECV receives
> per invocation, but only the bundle path sets IORING_RECV_MSHOT_CAP to
> requeue the request once the cap is reached. Without bundles, the
> request keeps retrying while the socket has data, up to
> MULTISHOT_MAX_RETRY times. With sqe->len 1024, 4096-byte buffers and
> four TCP sockets with data queued, each socket gets 33792 bytes in a
> row before the next one gets any.
> 
> [...]

Applied, thanks!

[1/1] io_uring/net: cap a non-bundle multishot recv per invocation
      commit: 0e4a3a67f86447fe52836c36ed3f5917f81a1780

Best regards,
-- 
Jens Axboe



