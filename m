Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655249;
	b=TSqUiMlCg4CEY6SChmE/mgqbTHzvTHCPxSbMb0DRr2Cx+vr2attGF3q1onlZWvK3UTwT
	 S7iFq3hGDP3svv9Z1UEF7iUxDgqxBnDrAamwozMvl1sGOmvqE0sLvVXvdyKo0yWe0cgDy
	 s6INIdi8dPKxl7j7h+YusWo+XzkGCElaQT6LVH/FeDXuysgm9f1hSmyYDWiOjKwL5YzPk
	 ORmTnGp6y37afRvwOdnNZIGeIl5g1lsakwGS5ZFVrCjuRZnli9wLJngn9zSzAGYrAFOKp
	 Lm8aP4ljTsynvAyVLfWXWXpxsRED5h+CHSl9KT3PU8/uqVkMPSFmYQo/EFASU7jMmig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MGbkEmV8Me2tWRIjdZhiKKA5t6DT3kXCDuJkjTzul6I=;
	b=wNXWmhJS2a+OocVnsUu5t1B+y4eiEkTWZ3L6c7qm9LJjx1FrfDOSale+U30cn2PA7xXr
	 GktmFl+4yeuKtpa2jJWW+KxwywVpX0/p3Mn8cG3/fHkB0QJIE3KAKkrL74T8HNFPGZkJB
	 VcYyPdZW7046MmNLVo+5gU5CbF9CNehgCzAP1kAE6E9CG5WTh+h143xj36qb53chT2Nvw
	 dkmjhqI98mP01EPl6HBnlTwvo9PMfbIRY36s5pzc6mE6Rh6gYM6pe8pbqVUVnti7g6x2Z
	 dEjsI+B8t6kAzOu48wdPv1mFhW/PoqLpIE+mpr5WwELgY5Bi7f2EjKcodXcuMUJOnsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NV8Nv5oL;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC009606A32D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 14:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC009606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NV8Nv5oL
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f020d0169eso16870545ad.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 06:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655248; x=1797260048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MGbkEmV8Me2tWRIjdZhiKKA5t6DT3kXCDuJkjTzul6I=;
        b=NV8Nv5oLDKxaODRKzm8yO5yXkPXE5NHr/LvUmBj49bL7UplrFI74TPn7Bc2HkOo8Zj
         d/xdM7I+bqtMYWUeCeuZMXS0Prsuw06D9z7f0U9cUeV/YD1yjK2SdpRR/bA/J+N4PisL
         reIa/68Q2nnDPcmD7M+2tE00lmvZf6a2l6V5uZcpin5YE5Tlsp9KWQa08g3WU3/VjW/A
         5LwccxiwvLtnQEBc6rx/g2wxqNi+kogIzdzV+nBWDNRtnCgLBALWoO8KIaMNHQTP27av
         J2lG+GYVroQxEUUwHq3PXH+pHpjyvHJHKo6GooNIDfrg08xDJv1b4WFRuM+r7g17dY3C
         Ziwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655248; x=1797260048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MGbkEmV8Me2tWRIjdZhiKKA5t6DT3kXCDuJkjTzul6I=;
        b=S4FioIEw9a4bFlbrx2W+dzonODfqc0OvrNMY5a/4CyGLoGXgEJ31xFOXxak9zP5Hz9
         O7OVSwVB1zi7W0dZ42t8pqb/1ecD8+AiIWu6+Hb9/j+I1VSvn0F2XPRwFXY4EBcYFUD8
         HdOX5qKUzbMQeICjKjRsosdsQnBox0YOx7sThEL6il96QY/r0/UnQjL+UCQJSedG6r4D
         t0bHdeaWL/3AeCDjOL8Fe9qU2BAwC3vWGvPPALip7MbeTJNjFSMunHakMPp11unqIpiF
         rqHq4LR8KCDooemWTqd9wqNUDoeg2CaLowXM4POxMSjv7maP/cYfveRCtj5yU+OoOICj
         K4cA==
X-Forwarded-Encrypted: i=1; AL+hErHxPmYLp7ck1s2ijwKWjPCh9F3tuTbn3NHEbwhwV3khgCh/nYEymst8YKKM5otmep3gwO0AGjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRAUZNl8nhxKMKb6bb4OC+73LZOWVWEds5rc79Lyc4mTNbX0/X
	hCxL1d4u8O5niM2z9D3AL0P7TyH/8yJjHsIrDQcOYvd16nWKLJIwoGNM
X-Gm-Gg: AZFdTZcFTtEpmgl9n6LB9DMXxZ8AzEJScH0cTa0/fYvSM/K9eUHf+vXA2+lbZaVVHyN
	D34Jco2YElOFO3/AGg/Mt1rbpfCCyuxLxAx3JFkP5vF3XTXBw+H34/LE0W1bXBLi9Vpz3Pbmz0P
	ynGxVjBqYp1SisM6OIna5Q/mlNIFi9MKHHu2Ew0q9geukJcGK4KxcxSkXzarkaZ/7aZwwRGQqGK
	J7FUkjDc+WQTJwvqopLwFj5jwuxdgugB7eDnJwr3dxOYiiYKGXrYgyJfExZEEl9Jrry1/pVp796
	8IXvIFpkjEUPlwBBs7LWceHC7WdrCS+eHoXgxpPT2ark9l2edVR2GgzWD7ImTk7td+lutgIKwEb
	XbXoVfitmitIo9cXP4ye3r4fp/tyFe0tG60MTWoUsJRiS5Zx7Ze/9zQEqrZcHN/DWKQ0Dkew9lm
	mWWhmxEpjN2+sgACVbQOVHkH5W7qWs50A7JD9p9BBT+EOjMwSC8uQD6y2ZaRkzWTGnA7ZI0bUvN
	NtrCTC1R+m5vT38a1e8OKVpA/7vD7r0euBvW8hIHENpRocpXlfvGgLBkJ/nRNKzz/NlCRX9zCtE
	S29mfDeuri9AQZA=
X-Received: by 2002:a17:90b:4a8b:b0:3a8:7096:9b48 with SMTP id 98e67ed59e1d1-3b5e054f18cmr9454526a91.1.1796655248140;
        Mon, 07 Dec 2026 06:54:08 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm17191353a91.11.2026.12.07.06.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:54:07 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Biju Das <biju.das.jz@bp.renesas.com>,
	Jacopo Mondi <jacopo@jmondi.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: renesas: ceu: fix IRQ use-after-free in ceu_probe() and ceu_remove()
Date: Mon,  7 Dec 2026 22:53:48 +0800
Message-ID: <20261207145348.3562640-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <TYYPR01MB6603F6A201A4A5311F26A77986572@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <TYYPR01MB6603F6A201A4A5311F26A77986572@TYYPR01MB6603.jpnprd01.prod.outlook.com>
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

Hi Biju,

On Mon, 7 Dec 2026 09:19:24 +0000, Biju Das wrote:
> The issue you reported is on probe failure. Is it possible to trigger
> an IRQ in probe() unless the bootloader is configured for enabling ceu.
>
> Is it possible for you detect this in probe() bootloader is configured
> for enabling ceu and adjust the code accordingly?

You're right that on a normal cold boot, CEU won't raise an IRQ during
ceu_probe() unless the bootloader left it enabled (or a spurious IRQ
occurs).

Checking CEU registers in ceu_probe() doesn't look safe here because the
CEU clock/power domain isn't enabled during probe (ceu_runtime_resume()
also dereferences ceudev->sd, which is NULL until ceu_notify_complete()),
and I don't have CEU hardware to test register access in probe.

The underlying bug is the lifetime mismatch between devm_request_irq()
and manually freed ceudev, which also affects ceu_remove() regardless of
the bootloader: video_unregister_device() can free ceudev via
ceu_vdev_release() before devres_release_all() frees the IRQ. Using
request_irq()/free_irq() fixes both paths without touching hardware in
probe.

Also, moving request_irq() after "ceudev->irq_mask = ceu_data->irq_mask;"
(right before v4l2_async_nf_register()) would avoid requesting the IRQ on
most probe error paths and ensure irq_mask is initialized first. Would
you prefer a v2 with that?

Regards,
Yuansheng
