Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919400;
	b=q0LHSRdb8Aj3JEAmM3MJhdjWOxW/N+vFRIerVO53U8UzJtifWXrBvQMnijO04xoLDwi0
	 pjUAA88sVrxpPxUVzj/KjTRGnhtWtJKInCuPmMiJYFGJu9pUHGWcDM9AHRkRVC+yKJTpH
	 2haaJqxrNzfvRcIB47V96ez7jGwuZVBDuRSjdKc5wfnA0hPDHrl2wM1Q0Xl5ZePX4Slxt
	 rhotwzLLx7VUNwq3kL5+m9k+N8DbzXEJceB3UG/sDjgHkf8rcKxIUUQdepIyu9Hqd1leq
	 fySZxjXKmtGLAoOgP4eHxJKx081v84ZTcJmdaFvGObS6ERTIYD4mxMzsjNmcv0gS7oQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RCDadvfYGvbHvsn+Ef1baqLY4EbqffYw9MxHJqHYd78=;
	b=yxg+diFF639Tn03/ouvw/runPhRasFwVvO5HLPT2nQbIMUpH0io+yCiCDbP8uGEpsruI
	 DJZb8Nf9n7SPcXlS+ZojLQh4Ch5da3Vuxp2BCdh/7/UGkCWknGI08OjjuVipcHt2a2fOB
	 9md9IEi355OBBbU/l8z6lAVcHTQGPpY8aNZO+BSMQTHhfgMvMllwFAOKEt4LMDdbN46Ey
	 ygLrxJryutR+IKQAN0mnIM4VXc+r1D2/RHLV3atRPvfOhqdwDZMV9/LnG+Iyzq8whE2Ig
	 ko9RIWM+H2jOkweLJEseHUVx9GtPSeX4K5jenEGroftKa1CTusq46DkPP/15koujhuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8XBrn9z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D47606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D47606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8XBrn9z
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so567425b3a.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:16:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796919400; cv=none;
        d=google.com; s=arc-20260327;
        b=iTlmcZa0R4NfcOzQknFQo+EzdYUO9S9+iQTAS5+fAC43RNXgXjAd30xw2/UaSA4b3+
         DylKDOjBXpwZ0+NnZxcVGBcG8ajCOb07eR9fH8wAC374E0Gndi3RXrLXDuKdShoSmgYf
         z4KnIi0ladzBFasdqakP+gHbsQo4mz+uT6rbzhL2K7H1zI6oTjgpstlhOn7plnXa3R7j
         +LenhLICLZH6uRXavPuUhBCYBOK/1oMnCa3XbK8d++LdpdDhfNBAxG3weLzH80st3i6G
         66tpzfOqTJZ7TumEUceo6vuARpn1Q9I0dsM7p7hewxAU+8vL8Vl36vttCMT6wwRzzT9g
         v/ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RCDadvfYGvbHvsn+Ef1baqLY4EbqffYw9MxHJqHYd78=;
        fh=s/OIiweWHdKcF2kHuW+7SKRSTFMqnJw/wtzp7qT8Xsg=;
        b=T4w3qVueE8ZQ38Ae4vNjJpurPDD8PixYKDdHobUhgfNHGb4q4Q6Y8MXnSH84G30WbA
         TOLeiqNEPZX+0WDzeRIPWYXCQ9HLnafL10UJMkSuEulags9u4r7JUp6d5eLTz50uJbRX
         FSfhbmkjdx5eQqhvGWuv8u60ahrn2s+bBwZN+nuHgRB2i53F0FqyxR+EKN8Y66dqA3uz
         V1elklZ5sWRjEEe4OHH/Jl6mVy3D57I2uRNOpgcsgEAElBFUbLKNjFTapLCEajmOz4K0
         7feUFJF2Kelubua8dNMqdQCmsMiPp3uK3MsDIYzmPQepFL4kQhZrPcrEg3i/tuh9/iek
         9p7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919400; x=1797524200; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCDadvfYGvbHvsn+Ef1baqLY4EbqffYw9MxHJqHYd78=;
        b=p8XBrn9zBpfEjkTV9kPuob6sDGA29/lpjzucwPh1XHajl2ZtL+ali3Mu7ZSWj4ndF0
         byWM2XdsPL1FIxC/NV17bA2ntHcYN9CGeeVy+0QDFZiHfV7E5cUG/cpq54Gmb7WZbtze
         FQV48EU403nZYqindT39HemiaFLeoxpBdMRs4PVQpa8ZKQb2pMxn0BBdDC/HW8sPJZxy
         2OQfGxIEvwmgumzjPgMtetYRXl0BPA8kImGvug3RQe2gZVOYda980wsPymLuUwpgEVdr
         buwwUUbTUx1pzNYNm6mwFGhaEi+T1YFGb/R46eXjsT7AtYsV/YBBPtGtd8hJVxet+ZcS
         D72w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919400; x=1797524200;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RCDadvfYGvbHvsn+Ef1baqLY4EbqffYw9MxHJqHYd78=;
        b=L6oOobEaniNGqw4OgdtvWtl5SaTpfNTS0haji0ya7fiwMiVJ6N4Bj4nPK+ztXXEbrt
         ovVO70ePN6hR4tFn8w2d/z7WYnAV6pxN0BhqIIfIHzXNkC91XGwLzqgdOxzBS8Ucc02n
         jPSUV5G0EUHYgYik0V/i734776lF86VeifkAVyolivI8UjWGU12oUhXNV8aHImfwze3H
         GbALrAfcltAVWUTlxNecFC3ezCmMBzCcjNIdrFHaTeQgDmLP3mvl818M/1qDq4opMRP/
         5se+CWpZE08Fv0EDhjjjftFHN+YEWARvnRP1Vo7sEh/wbY5DnB77VvgZxDENHedSkaan
         HDIg==
X-Forwarded-Encrypted: i=1; AL+hErE0FCIJA/f7eVv2plnlSd9Dkx0kR8NuvLXhcnQ4O0xV0ggyhZ+yqkBjRyP2v1+lHJx8RqO1Z/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQjga7g2IS527kIQvjKOO+PtcrvSTu+XE1K7nSwJrk0mx5jNDT
	/AclTOk+I2gQBzHuOkQmbdh1KzNu74o/+u96Fsr2sj+D5gVuu79gMyfkoDW0OlFR0Md8+6phIWH
	erxbO3beTe1bmw+3gnEhX7F4crhati8s=
X-Gm-Gg: AZFdTZdUfVcffIleDZbe/52ob6mamuDM6THgffh9jbdfrHxHXI+T8tRo/XBpsC/KR8D
	Of43QOY0Bq+lQ7bNN9B3QeGd8NX0X4VdAk3bG716XdnO7B/cSoL+big6x+3+nmbTQ8ZGCIY20jW
	LsqaeYOneUekBaR34X+dgpfrnyGTKN4yGDU6yVC1cLDC7aqi+rhwRLZX0HzpcSAnxB/Vyx0QQBK
	T++3L7CTIPgOTTRPERh5PZ702GxfsHs040Cxz7RwsopuOTofL+55JIFB7sFyota9wvoiRv6qBzl
	WJCoOTDqZs82Jg2DwwHDCFnWjkDRQe/AjeuijtZJ4DcH2UuztGfO1dgXZi3XFQObcMVSk2QQAuS
	yVnooOrHPIKngSomkKCytbXgA1yViU1k3h/of
X-Received: by 2002:a17:90b:1c05:b0:3b3:cde6:d8c8 with SMTP id
 98e67ed59e1d1-3b86f3cb146mr7294529a91.46.1796919399795; Thu, 10 Dec 2026
 08:16:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com> <179691860529.3307.1018969601873805501@kernel.org>
In-Reply-To: <179691860529.3307.1018969601873805501@kernel.org>
From: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
Date: Thu, 10 Dec 2026 17:16:28 +0100
X-Gm-Features: Aa3M54pGjjn_AHdia_9tX2-B4VtpdS2G_m2getCJaxDSSGT0PVHMvaIdBc_RFz8
Message-ID: <CAMUy8CQ+rewE5EY_wevTjChzy-8jmaXRRwP6EYp2+F9ntt6vDg@mail.gmail.com>
Subject: Re: [PATCH net] octeontx2-pf: Do not add headroom to XSK buffers in
 the CN9K refill
To: netdev-bot+sinfo@kernel.org
Cc: Sunil Goutham <sgoutham@marvell.com>, Geetha sowjanya <gakula@marvell.com>, 
	Ratheesh Kannoth <rkannoth@marvell.com>, Subbaraya Sundeep <sbhatta@marvell.com>, 
	Bharat Bhushan <bbhushan2@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	Suman Ghosh <sumang@marvell.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

This issue was found through manual code inspection while auditing
AF_XDP zero-copy buffer handling across drivers (assisted by an LLM to
cross-check the refill paths), and then verified with a userspace test
harness running the extracted refill functions against a model of the
NPA aura.

Thanks,
Pierpaolo


Il giorno gio 10 dic 2026 alle ore 17:03 <netdev-bot+sinfo@kernel.org>
ha scritto:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
