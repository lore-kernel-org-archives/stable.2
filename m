Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425487;
	b=5PaP7f58QgITlnPJKHvzGoKRZ/Zikp+J4NpX89awTPCp9nUCTDlWNHW/DAZL1xZJyxCR
	 +w2cf5QB/K6Mupuu3XoRbtbd+/TeaZ2i+PiwhgfeGLPV9nr4JFCwIt2BLkY0ltFm41cMS
	 5eoV4fxFRbUVzIrDpuRNjWCOan2C2xmc9osuetFV590/s5vapUPcaOEsSVjlzUBZSYYUc
	 arICb3IEyY3tRHBvlaKumv6QK3S5gJupOXu4J34PdH5gPzTcydRfk5G+oqoDEpMJk4ncN
	 nnA/xZC5r/yfbng0Cbw/dyEoCXfmTQkrcz1jn9DTYWRdmEszKPwvoDyZYeqNZp5hfiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
	b=VCRrwYxG2mGmygpsZT2+mcRlqe7vWKvgajQlYox6DUFz0+z2I6z3UvPjor7wdiqZ9b21
	 tY2Bpr/jIs8MuyqbEjM3syxdTy4nOuPmCVIjTKwVpUc20HgDTrOHwKuvRx19nlAPpH04r
	 YnHzxbBvFRSYzaaRy0PxUHzqK6MbGxLQY5d0JiMEXVk7zQwv/oTfxNav3fm3pGrd0oSZh
	 Zwp0KmnGofdJi0P3JC9ZAn1xSK4iA+wAvDKhdAA3cv/9DouU4rPdTWXKL4SsJ7GRXo1ND
	 pQWF/RaJpk1ja2SycMA5dJ6QLU3iQGFIKUvIfAOX4YXTkavHXW+uKsIyPsrMH0/fhnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNLw3SHB;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D25606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 23:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D25606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNLw3SHB
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso16531375e9.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 15:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796425485; x=1797030285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
        b=pNLw3SHB+Zcd0Hl3cPGM0IRwG1nlZfsb49U5U+b8ELFhhxJSCP5O7lOLDTahciBZJN
         mA0uU16Ow4YPEAUDA3UiJTgxJD1WH27uI9o6S152VICUSc7hzthJsBJZd8MR+tkwqH3y
         bMLgjuO0NcGoTRWAllgzHm4SWXjgEwEo37jk2o53rVLZ0HT9Ng3vCq6uJ43VGjCI4n3P
         iTRNILGfmPARtozEgfLXkztHLLLdOPyAHc+AxCX4k7d2/01v/sEFDnUXPXGmPzl2Ykkj
         hMteUBZCIpgO6NHwao60aRLtYR2xgxW9FDT71GQCcr0N0Me1TLRfM9PJRHTKS+iNKeah
         soWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425485; x=1797030285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tmSnG7JNHDDrSXkklRZWdpioC/KwRtizRt022vPA/MQ=;
        b=hDmO/wWdSlCGWg+5e+HRPp8DK4egEHBAdFBNuNbfy0JCVh1VdprurfvKFfmxLFsQFf
         M48B920ArJSTaDgPuHcNXj2xvqE+pqV9WSbWU2yZRKBDfO4rjkeodG0a+y77FgGtBKhX
         s9EAo7UKKcyb6DXVcfh8lmQo4RWsDz5lh6JXxh7C6bqU0LJ+AGCvZ8mfmiAQQKuKsjju
         O7ZHKQzGdWWjICKEtuBx1dobCVCqR23OKgqF3uQZ3TD8gXRThQYCAHPm6N5QMtxYzhP3
         8NC60FV9vR1Tntxj8IkdmcEhFupR91m9KmcJWo4+hPNtQQ5/PLCZNuE0UhfiSlW53o3m
         0Wwg==
X-Forwarded-Encrypted: i=1; AL+hErG/6dhI5XdfzO/vC+Quz9V5698zd4qsjxIzICmIyEYb+Q6SaLIcWLz6X7826o0UR7TDKnKpp9g=@vger.kernel.org
X-Gm-Message-State: APuU4Z8P9fKT3gHceJVRJ/sj1wxyrl0ozwvKxs4dxDa4JUx5ejjvr0t6
	DnB+wFdzCyMDhnMlXMeIVcy0VvxHGALHcPhnpsdQkC1wjFplL+heT1Xw
X-Gm-Gg: AZFdTZckkqNfFYKHuz22RhHZuezziktg3yZDBBMGtw3JEt1KIx0Bl7dmljWnbrUDmlF
	jRbz9rxE/WKCrUjA8LydInv15vm8MIT6YnYoPQbKtnl9G8fzT0T/s4eDyxTM07NkXIGq+Vt1hUl
	L7CsugbHhrUZVg/Cgb1tkAeEyfW2C+Orw67MH9m92JAupin5V/OL25H3clKoqSVpqPnolshEFRv
	ajQUihI7gHzoZdmv6AWhMIeTMHgf4EY0GBR9mNuG/rOZSJ9j5rleS7ZRPk4AtGBM5Z9pR6yISbf
	3KSUyadCb2gfjADK1bJK5zsdV97Z9ivbZXhFOjRKVLllRtaxcmtMBQiycJQyRJiX4W3veY6gQlW
	IH6zFOpLqxLenB/F2WNUpu1oeMkWw+11cOGkxi4Zf8mLhkc9ko5L3D6us63nKfA0VGjiHRFk71h
	4J3ZtEOEM3n2b9ErLUFD7y8e8qe+t4/N3nvPwZhap9qanNUroaL3ooRuJkJA/47ml7rQY5IIiID
	iBZb3NI/e1yhdIu2Y/fRZ6otpJQVki4FlbMk/LwaN1sqWCnLyiv8MjiNP3u+mOH6uVxzfoJ9CB1
	8VioN4FvLpzbxQNYG4MjwPQZMnEOqtQ2O9s=
X-Received: by 2002:a05:600c:354f:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bbeb8d0d7fmr63828695e9.34.1796425485014;
        Fri, 04 Dec 2026 15:04:45 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm85355575e9.5.2026.12.04.15.04.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:04:44 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v2 0/3] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sat,  5 Dec 2026 00:04:38 +0100
Message-ID: <20261204230439.3287121-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261119134225.265242-1-mehmet.fide@gmail.com>
References: 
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

Hi Andi, Oleksij,

Gentle ping on this series. It still applies to current mainline and
i2c/i2c-next.

Frank, would you have time to review it?

Thanks,
Mehmet
