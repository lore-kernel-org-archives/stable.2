Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243826;
	b=zodIdj0f5wVsUgbPwb3CXrpy/r2SJYV5oa7+3AzGXl83j1Y9yBPDaU1gdNAGtUl/Vfzz
	 qdKtZfY1BfEK82gYVmwBPjRR0rqab+zZHGyFxIhXQxSJrFexiHc8zKRV9trxSzVvHoIBQ
	 0KQMsTjb30DeprsJod/sSeY8qiG1XxjoMjmKC3nE5Lb0HIjvPEqmJ9Xc/xKOdu0WuDqvy
	 NrjpJ9lmEagKh2LhIlEU3woVl8WdLpS9PVJSLDzT53+eKpU1vSiLb2jKZfghvUw9oWmDz
	 6fHIY1sXHa4wEPxIZKYAV4zglOiF4sSf/YB8SQHA6fvPIf3i6Mo7ExbBlg+Xa32Q6vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ff60NjfPncsafDA65rUHbSJ63hwbbvqC5F+ilV5DgAE=;
	b=DXCskh6coKESwAAwiK8BkdFO598H74CpYJU9lX44R5rBzw6pAbeQI2ybE9RgF8FYYndM
	 b3R1XW/A+tB4KGkNK6k85Xsk1qxKdk1KHSioyuWe2m4DQQBBCl3BoJ9ll/fz1H53IMQ+/
	 L4RtD/d+z7pqKpzurfVkqvj8KrwQ734kmVGZvGe/X868+WkWYw5tfgSk98QWRIel3A8LI
	 1CnkaaBtrCEXeBUlTB96UJF88EbIlUmeVlr4rgmkN7hTyeOf7JVH3v8JZ57K5YN43EROD
	 OtswlrQ04fdcQIdrMF2xy6rG1grs4jAxRZ7Q8tHAK62INzUfvCt+WurutaB3csHtyaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/2X+AHe";
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F3F606A32D
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 20:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F3F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/2X+AHe
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-70059e4dab6so7226530eaf.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 12:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796243825; x=1796848625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ff60NjfPncsafDA65rUHbSJ63hwbbvqC5F+ilV5DgAE=;
        b=g/2X+AHeE19utqwZKhTGUUQumDZkekk8Hp6jiB+0knhCbk9Ph8l3Ugen8nThQd79xI
         D+hfoOZyMTAneHp11XxavtdJkLl8chpe+xYEQxEUZVGI0qqYm1md6gisbBxNmSGYBsnS
         l2nzaZq6BwoA3xQCnIjBNIVBESvSTBrM6XjitGBzmAZlbHEx7jJL1/yRiskAcMfyJegI
         fyUP9ZGUhwKM+bBvSg85vRABZn9d7ONpzLFaUe6DfK3kSJc2gijRGiO6t/w3UzWSLKta
         rzj7sWPC3HAzXV0V3vVlp2PpTzt+sJMBaVkB5AmJpTkq+D/AReZ2+MZgNYDMhw+cTAFm
         xzpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796243825; x=1796848625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ff60NjfPncsafDA65rUHbSJ63hwbbvqC5F+ilV5DgAE=;
        b=IEj94XvuhaFNTzC5BCHw677dMfOLsu9Q/F7kSkTzRtcPxxxg0HEb2/4f9ydWChqyGc
         B8DbzB1j0hgWUT3PV9tCw6TfRwJLelgbamrm2ZihDxiNjpQ/PMyFmgP1Y2SYkBD1gefy
         2t5jauaBB4qBUzYMYw0U7zdqliQlFB3qFGatGXYlSZeMOWN2UEsGuhKepxTRWm3tgVr2
         CHZmOe4cbL3/l8laQjnfz61PSZ1kDVDqbaZONqevRD+EQq57lH/uCGSYdeF6rGuGJ+ZE
         hPsHB4TgDfvGE5xMIK1Nl03jQxF/7sJde2B23mcLSBcIP64Gw8yFgQfBc7nfPKegkhLk
         LD3A==
X-Forwarded-Encrypted: i=1; AL+hErElrGtJAHvUl6BZoPH1B4a5IZX9H6xnNg0UNdmVl6Mh7ZJx9Jo+f4jkWZVF7jVIDDbLj93DqgQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mirodKGlX/tcHImk24Y1w/u26bja6zTuZjZsVoPt1+fobHu75
	MC0JwebMujkUqbpdwKJ7b+0QayvQiPiwLT6xfbgP0gOCAIXYXM0fkoCfm+XEMV1wfnc=
X-Gm-Gg: AZFdTZdVaqEW46OeY3q17g4mYsZHbh4PIeATUMt2BDZMH/8zpWDVF96ks+eIcDcAHyC
	cavEl8GGKhngTc6JEq93KrcEmxI4aTca54/huHTP8vyk3qwlCfS/sllDBDLLMLHkB6s00L8jWG7
	oEdoCpup47Q2SS/hGluev5tXOe+xqtei3VvysO7EQoqT93LAPqtt2+aM4c1vJjFFrBVk3+cr6d2
	3kNLyPw+/reD2AseEyEyyAhe9+kVEIFhhXGSIenbc8a3wW3iu3HuZFRyq/PPiJw8tunnqG9eoy6
	PAnHhlcP4rn/gjbZOFSnJwtwGc+19P1kROp7a0d67Mxlfgk+Kl/1Fi9IbxmSLcp4XYai/6xxKua
	UHgFghZAobpDW5ShxWkAGHBKYAgjkGIyBpsd0i7hVBTLZVyXX0a65DF7pqf4SkOdqTtjmaPe04B
	fsjKQbbPZqSRtxqq0Hkh6QQaMlwvIvFFh1RuyN6CtveRV/KkdyVxqRjPft2a+mYRBvyzEkFrbzu
	Fqpry0kCtMRDUEsaRVsQNOAtMg+bkhKISQQZ8FXPC5IM/M2SJRrrrx8SHc6eQpkZQUevIFPJFEY
	iG2hNl4y0Gd7WZUFmW97CIk=
X-Received: by 2002:a05:6820:1507:b0:71b:c1a8:d01a with SMTP id 006d021491bc7-71bc1a92909mr10174433eaf.31.1796243825564;
        Wed, 02 Dec 2026 12:37:05 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380bdff9sm29752516eaf.11.2026.12.02.12.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:37:04 -0800 (PST)
From: Vlad Poenaru <vlad.wing@gmail.com>
To: dsterba@suse.com,
	linux-btrfs@vger.kernel.org
Cc: mason@kernel.org,
	osandov@osandov.com,
	josef@toxicpanda.com,
	fdmanana@suse.com,
	boris@bur.io,
	wqu@suse.com,
	quwenruo.btrfs@gmx.com,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] btrfs: fix bytes_may_use underflow after a failed tree block allocation
Date: Wed,  2 Dec 2026 12:36:56 -0800
Message-ID: <20261202203656.3429321-1-vlad.wing@gmail.com>
In-Reply-To: <20261118170332.992625-1-vlad.wing@gmail.com>
References: <20261118170332.992625-1-vlad.wing@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi David,

Gentle ping on this one. It has Reviewed-by tags from Boris and Qu.
Is anything else needed before it can go in?

Thanks,
Vlad
