Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329759;
	b=waYZ7Wtz0khUYozJkuqo1P4bwuIGQwdelRMYVXNIgIBSH8v5BOqeEeSKo725/YZkcfov
	 tuGoV27QAaPEbUjILE0V7JRzooV2ZIDTyLKQA5FiI1yERE34CJyhxEIMB/uRaQKzBjLx9
	 uKMNSoR5LJ7jd+IriOj/F57hJPxmYCG0/5ijvVr1xDxTSdd4DIuEo0u8ZsQM1bT+gh6cx
	 fR5GJPPH85jXACnXpQi8AmUGjSDH2XJ5m7KSHKYPgUBvSMJgZYhaid8k1uc4L4AzafsL7
	 y19FLUW0GfEaK0fFj9b/CTzOQrQRy9sE7RegNfdtY71Wr2ILRM8GTiCuDw7nv2FYPZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
	b=i5TsCEotXTChpQHxCvtmUh4lYMO/BJ2JHtBB7UJvDS6SQ1WZRQ6IDl27PT93epxQI2Nq
	 T0OTnAdPHyDDP0RIJM/e5w5MQgzl2GM4JGVhwKlgfUnVASO1+MGVShv8qF6+oAmgdXcb3
	 84ey8HVNA+Bh7TOTlwJumxHblx76CEWwAcC7sBGf/NcX8RT3Hx0Wxq6ZbjxruohHsCc1+
	 0E6dEOgGwVdQg6IspXCWuQ6kkenQR+B3UpSlo0uklJRkfgfWGtNrkfm+pwRXQCF9uZmw6
	 jyia0QBN1ZVJsZPHBFdvjih0Ytv8Vhs1S8EUgDtowGNqAV4Ksp2YZI80PJXYTMWNCmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qX5oNVZ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A8F606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A8F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qX5oNVZ0
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a456f1491so956083eec.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:15:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329757; cv=none;
        d=google.com; s=arc-20260327;
        b=m0QfpxCwBeG2HfmGoYYbQJfkSUA29UJGt3+rHWawel1bX510a/ZkmUdzN8scOUAT1b
         4y8U4aMtKltv23iYZCUsIJK3QQ5Dxv/vPtuMC96QhC/qZbFQXd5kY7oSvTFsM1kuJzAv
         xmP8CuvSMMtp4AM5R7BXKte0v9uQRljGJ7RL7tr0n+YnIEViAjoU/tkSsrYkJuQDjpzc
         Wzoi9iqdenga58hff41V0jhTLEc6GW2ngbEFN2oNOjUO+7hAWt8Jlw5RUQbc48GElkV7
         XiNqXNLba99HzwMr25nT63rcsEn56uM9WTI1fst96vSQA22icTBgg2BvG96yfyhrAl8l
         rpqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
        fh=V/x0151zgruVQqkWvikS8D6oeSfRf1dkLTofudNdpic=;
        b=WIezTD52/B5cq2cFsoHGb6QUpmXtZaR/lrFFw+KMB8sFBf89NlIHlBuoPpy59VZcz5
         Zs6fsTw1hWw5D+Sjxn5re/x6/vv61Sx5yRiciKOUOgZT6kS2XCUn5epEVgxx7LNo+0wm
         siEUbOE7QBKzcoraxUG7/8ywrr4DVjJrMUu+OHgfsRaRBc5W1w7OT5NmH4QjmbptUUid
         fKOnfnUtaRdCkouHK9dyPZed+hMfGhJhzDLz/eyWhMtaTAQpLv+ViOl4J2pwH+BpB06a
         lxla2WwCeXHjDmJAQAwNR6viIJhjTfhVDGTj/pDTyb2KCGqe2q/aq3fjlEA+rdnTOGRq
         CY4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329757; x=1797934557; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
        b=qX5oNVZ0GJ6nn5c4fruZr92MoVpeCcOMpkxGs8iUVGYdUp/kj/zDjcxtR8dog4+2xT
         LYhSxK2al3dxT4pwDbKn9VjJPwqQcPrDEz9AHhN8j8BRRyDYcZbTsdl6RYn4hJyUzI0Q
         ZWcw2EKgYyq9dRhbZRlb3LFtIlSXwFfsaK4LEZ4gXZqzeAfJLrwcRol2jbei02NFhqFu
         Yxn2vH5g09mX+HuIviQlC611Nicv0AKNhrHjy/WME4iteBUqDIzlMppOjQO3oHH4GSsv
         81+DT+ex2voK1flP87i01GfrFToGW66n7iOYlEm7f/5ZpUFRJaoMUyIMWKuk5jzTG8te
         H4QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329757; x=1797934557;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
        b=KCTSFZf/fYQT4saf89PcIioUz9KjSMR1vteJ1sLFsPUqRT/QFaCSyAsgUIUKCLYwWX
         v15Tpk3qN2PhHX/5fP/M36q1S13Ra5D6a8MWa79W9R2/CqSAILYbcIoYiqwODbcVaXCW
         3wXmb6VJekmxRaeFuOKP947aBZKazyUmUYXcwayeKEu1VqnIEHmD7wgq93+TZRigNnyg
         fY5YX/oUm4bbuZOVCBK+vHRLUWjImMC0BelG9Z5u4A6pkCugKuk/V9rqrJ1E7L2ke9VO
         v23opnnswSyA+bZjRj5O48bXKErYROwQWCGNz5K28VI4LRR+f6FeIcOlY/4WeyFRZ4Dl
         EEvA==
X-Forwarded-Encrypted: i=1; AL+hErGXjDXEKSMlC7L2SpyqzK/gKvpdoxViP50khc/9ZClXPWQE0UB5/NQFsBshsRNCJZAPbQDMGNs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmCF6JvGLc/CG9tdy3Rgdmv77iQL78DS9B9ELkifpmSzfFEqXF
	QqlbCaeXu/w6cUYXoc6TF8capTGHnMwipqbrfqnRPcCm2aBh0TIDa1atvGmNy/ZvEDyEONO3oxh
	k5ZwolMALUFPrM4MLJAGaPyfDXJb1A3Y=
X-Gm-Gg: AZFdTZcDD0PEooU6nJlynbLjYhX4wnw0+PZ8BLSNhRc91GIauaNhnBlmg3I9VI3Vimd
	CiOdGjrrO8vASZuvegTildVZoMNQ0u65BAsCNzLtLUjHTmcpv9icTyvk5uAso2h+/+RYvHMpce2
	KCWu66zNY5AWUIFIlJ2gkC10bOR6aTtFKbd/dTuHRXJfMrjE9iPf20wZk+E8dLKlFP3eL+5YgLs
	DF6fkeZquBoqK+zcxpykUevbFiersWxvL1xj7J+oecmgyxnsF7Cjnh3A+uoB3Wmr2GMUSjsc8oE
	9/iJMeKanFRhFedqP8fDmwtaYPjhLFKJRjr3U5IBB3qWULl2IyaqUSLF/ruK1CtAjGBqEY1/Dgo
	9dIFMp6NuwPRPhnMsX6QS1attGvqbepgJGNMD6rFO2X9bTOIzzhEyeQhKD2CyErwRi4k=
X-Received: by 2002:a05:7300:8182:b0:387:49ca:50e5 with SMTP id
 5a478bee46e88-38a40ad6d11mr2438303eec.20.1797329757332; Tue, 15 Dec 2026
 02:15:57 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com> <003Ve9X5HMqE_QwlbdSQu7CJg4BiNHisQpFIImsuC56JnYdPYm5_dbv3aKjXc6-GFAl1NQwmqyEiUCLSEdjR41R2NWI9CryyEaACcOEqcY8=@protonmail.com>
In-Reply-To: <003Ve9X5HMqE_QwlbdSQu7CJg4BiNHisQpFIImsuC56JnYdPYm5_dbv3aKjXc6-GFAl1NQwmqyEiUCLSEdjR41R2NWI9CryyEaACcOEqcY8=@protonmail.com>
From: karpacho o <karpacho8@gmail.com>
Date: Tue, 15 Dec 2026 13:15:46 +0300
X-Gm-Features: Aa3M54ojI3tOZQCbO8kcfLd26X8XtjlBogGdbHU_qI-xazH5t1St7GSUe0Y6OAI
Message-ID: <CADnuhziUd-xozvJ0tf0nRt4pSoi7SNvUAHxjsmBh7X6B8+Kntw@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/mediatek: Two fixes for the bind order
To: Roman Vivchar <rva333@protonmail.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Rex-BC Chen <rex-bc.chen@mediatek.com>, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 12:45, Roman Vivchar wrote:
> There's an active mt6768 effort [1] for more than a year, with initial
> support already on the list [2], and display support in the fork.
> Before sending any mt6768 patches, please coordinate with us instead
> of duplicating work.
>
> [1] https://github.com/mt6768-mainline
> [2] https://lore.kernel.org/linux-mediatek/20261126-6768-init-v1-0-abc364a2447e@protonmail.com/

Hi Roman,

Thanks for pointing this out. I wasn't aware of your series, and I
should have searched the list before writing "will come as a separate
series". I won't send MT6768 SoC patches on my own.

What I have is a port for one phone, the Samsung Galaxy A13 (SM-A137F),
booted by its stock LK, with the SoC parts written for that phone. I'd
rather build on your work: I'll try your series on the A13, and send
what this phone needs on top of it, after talking to you.

These two patches are about the drm/mediatek core, which is why I sent
them now. I'll answer the review points in the patch threads.

Best regards, Karp Arabachyan
