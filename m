Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797170522;
	b=NCuLy/Wp9Dp4+t1zmFTxk+r0qWoiF9sfrqCS5P24LqXcRDzhBxlerCI9TTJ4B7cNfd/g
	 RrKg5FO20k3ZnNM60jsfkt6vUCcz4ZWxoddkkJVzTkFZa7aRLFeTayggqsyGKP162wpco
	 eFlwebYDKNkjEuC4hEyAOjWm/ld9JJIB9HnBoY8stSETulhU9+kDgBRNY4XvpKk+xp0/h
	 Rd9EmUf/Wv69UMI2VjRzPbUAA2GfEza3PqehClmo1dKLLUKB7pZNHbtkH3729j4MShxSR
	 dYu6AGSqaHzFx6/GuKEIa3gzbC4+O2ZQYfaP5DmAHelxo9ZhlI7aX2XlfYCvTRfugag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
	b=xOx4csOGM3n1po+od38g2QGJrD01bEZQU3uVLEXOGvCdp142F/uHLtKW2mLFmTD/fYW2
	 gxIPMgiKPaTYqYntWZ//jFWr9gKk7zZIk8g/BfxklGT6gfQN7qwj9i0rFncao2zGavrtj
	 tFPE0TZjifTIVRWohgQy+orXMJscSaF2N4FfQ/LFU9vpmYPy3q9JarII1L5fjozN4kkN+
	 mkUyRCn4rqN2+rmbayTYg3m3IFMottNN5ZFbkZ/uu2a3LjepxVD7C8XY7EFEZQ6SUWBNJ
	 Zg58PAhJo3xOch0rY0Y+s9wMSFNLcCxNzPl9WuZfBMq2z7JczmHXn2CTUg7V9zdu8FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTSuHnUF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C78606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTSuHnUF
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5198302d38so351845766b.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 06:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797170521; cv=none;
        d=google.com; s=arc-20260327;
        b=OSqWJFL1BXS3ueU9TgYQInVadJMQG6C/+ZGEGSUq+5RwOvQXwhxaFjIqivTIUPojw/
         1pGm1Q0SJTs1q95lO9B+w9csDiJpecBcgVd4WNA7VTY19m7Zn2XNrlmCghHfX7B4C+qo
         KUQHPEolBR2RYhfUthud7KAIIydhOGzuZ1wF/RKPOvxkPfky7onXXmsQN34tdKGa9R9M
         Rh+19+UD3w1ZiN7rXaQckB16rwxwydtJDeHGC/Puh8uDjzTrPWbnKp9772l9XkSdh8Sn
         5ZSHxeoMnwbt03scq1Es7nJggH0OL+c6wbqFSS0/Ff7Du5lvawet+bBAiVdmJuxfGILn
         LTaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        fh=aVGoqvtIkPmSLGGQRhFcLe+qiGnz5yzCHxCKoQiK3LQ=;
        b=sonhcENZWA1f2A4ncpoxyT/F5M0lsieeIcd7QTdjNSVbcOpAXQ7fMAM9r2klcgnBGO
         cbbmRimSTvzpYLTfzRMW/TJKM9r6kKxZH/vFmlnib1eanL5PY/FKZylO13Q3nx6K7LFy
         4NiRJx6YD57yr+D6cGNkiepgaV/zwBpVCNgBelWWPjI7GoYHzx/O8lNtc9WDhe8o/4dt
         s1uqq5rSLCN9HrAR0hUxhOfiJNFmqXs1QfIPa7SY8TFj6SB/yxM5EsqmxAWCfT/n0Xcd
         IEI6OKfLE8wJTRq2gnppbz/Kbk98ZhpHsSE5WoiukrdRIWtP+ZbQFi04E5TOw/9Rcpgj
         BxzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170521; x=1797775321; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        b=bTSuHnUFL2Y8Np1BlB2i6940YZZl/Q+VzRRfbxlDXrx5djfB5Rm/0VwVM27745rCe4
         90Qq0TwCnjt/2P8zL2FsY5cuPFddEk2cckdfQ4cv2cyNlI8YeqxqUIynj9niPh+QnYnu
         PZFV+Tb95+C+k3DyvUn7oQwTd150/4Hr0d69QrJWvRhC2NhNs2kZ7DogY/ONbFStj13N
         E+DiiOmGo/88N1Ng+x6Ru8wXyPMjWurcfZ34DdZlIKWvBFu4geC7nd2ydPfPt9xiIJaq
         Ump/P+/HGF6kseE+lGw4knOX9QhFpMWIgdoxt7nUZUF7r74CZkLC5eAclaYD7XTNT2zK
         a3Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170521; x=1797775321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        b=fErOCKFAlqU8LClEbUcoadvVEwY4oPQgKCsXjeSDNTTIVRpBaYVhRw1DmQHRqiMKq0
         y4lYsoglO4HQ7DFEglV/fFT0SsIYs/cbtU4VvGnSCPcT6kGbgEpABv1qxspK0I+/zgJo
         bora4W1+k27z7GXj8mObctx8JQWGEi4Q0a5eF4UC6moWwHqPfiIO3iZuiCN9IfoGrbVn
         anMqBi0R2Lr5FDGdq9N5gACi9+bk5sI9uzJkjD4z7RuKPbifre20g9ZIhIKQMuyH3AFY
         UqNNDlgO4g0Hxbr/Jzg2JSnvoi37LGyypTFA4HiRG0S9SGlp2mZDUSuiJ0HquuTL+pHW
         IyVA==
X-Forwarded-Encrypted: i=1; AL+hErG/s2jdKvQHBCRafRechYEbM/HsJfQIWYWR4x9STtjGCA2zvdGYJFE+0fDvofMfXkcGMfHzx38=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mEZCiw0IOqcD7YuR7HzN3+wpLIsSPaTk3Nf+qC8z/khhWDapv
	c1JcyR45j02Y0xXUPPUzBIoDqVpMAVSqKqWcbuKZ/tGhSu8kncgJTGUG1eyTntXa4zuPqKwcWgq
	KiTDeiKQotCQc+xFrAipRHk5bDalJVKs=
X-Gm-Gg: AZFdTZdck7iuh0Cggmuzw1dwh7jwMo7XDTHGByM2mg1I0Y6nYAdc4+pk61USCrPETOU
	a/XlVZrUgIyx8JEW48Eln5TVyD8CZVaKZZZCIfNTDHh7qBIbHHJAZrKtT1ntiTF81fcvQaKHi47
	jnvfyh3jM3gjiBc8zZIK84rBJEPJLPzXQUrXV/fmfOAKFlvFoy9vID7+IfziBklwwcVEI0rzCEL
	Djgnsbk1PO8QA4uQKJZhliz7ob/Yv+nXp7DHLS2Xrm4hF0LVMXIMWMZzK7YIWINkRXypz2wHLb8
	b9NyoViXHoSJBtmdflZUCR2RVW28j1Lxtx5cts4LcqBEtr5nt69m8HeHyWdJWATGWOKmd0ShNqd
	jrAFlimhyn23Xhd7XrvesRzWq4fdQZCQCIbgI53mLxOZ99WWuZiCQ/GYmOHSw4AJLNV0FO9RL1x
	jxVXS0vqqCcSVnis4=
X-Received: by 2002:a17:907:96a7:b0:c40:231:6eab with SMTP id
 a640c23a62f3a-c55ed9e576cmr225699066b.16.1797170520389; Sun, 13 Dec 2026
 06:02:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213133433.19460-1-dracen1111@gmail.com> <IaRGx4JbHFzzc-YZXGghiUhxxDQRcHKL-l3be51AZ8JQFEM59WAOoF0tmFKodGvYwPRxzd7kRlNPM-vybm8Lz_TdEdfI6HwFkbm1HQAJ9cg=@protonmail.com>
In-Reply-To: <IaRGx4JbHFzzc-YZXGghiUhxxDQRcHKL-l3be51AZ8JQFEM59WAOoF0tmFKodGvYwPRxzd7kRlNPM-vybm8Lz_TdEdfI6HwFkbm1HQAJ9cg=@protonmail.com>
From: Dracen <dracen1111@gmail.com>
Date: Sun, 13 Dec 2026 22:01:47 +0800
X-Gm-Features: Aa3M54o22Ruaf6SP-HV8wEPCabKnTkdU48UqV5KB_mCF2FM1b5_yv7wZ9MhLMqA
Message-ID: <CABZ_COkLx73YuRe0hqfkbGxj4vGSA2VEZZ6C5HN-QRdV0+a+1g@mail.gmail.com>
Subject: Re: [PATCH] Input: mtk-pmic-keys - fix MT6358 TOP_RST_MISC bit definitions
To: Roman Vivchar <rva333@protonmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Mattijs Korpershoek <mkorpershoek@baylibre.com>, linux-input@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Roman,

On Sun, Dec 13, 2026 at 9:39 PM, Roman Vivchar wrote:
> The same patch already exists [1] (correct me if I'm wrong). Please
> make sure to check mailing list before sending patches.
>
> [1] https://lore.kernel.org/linux-input/20261126000706.15649-2-iasnezhkov=
@gmail.com/

Good catch=E2=80=94sorry for the duplicate, I'll make sure to check lore.ke=
rnel.org
more carefully next time. Dropping this patch and I'll add my Tested-by on
the earlier thread instead.

Best regards,
Dracen


On Sun, Dec 13, 2026 at 9:39=E2=80=AFPM Roman Vivchar <rva333@protonmail.co=
m> wrote:
>
> Hi,
>
> On Sunday, December 13th, 2026 at 3:34 PM, Dracen W <dracen1111@gmail.com=
> wrote:
>
> > On MT6358, the long-press reset control bits in MT6358_TOP_RST_MISC (0x=
14c)
> > differ from MT6397:
> >   - RG_HOMEKEY_RST_EN is BIT(8)
> >   - RG_PWRKEY_RST_EN  is BIT(9)
> >   - RG_PWRKEY_RST_TD  is GENMASK(13, 12)
> >
> > mt6358_regs mistakenly reused the MT6397 bit definitions (BIT(5), BIT(6=
),
> > GENMASK(9, 8)). As a result, programming the default timeout (0) into
> > GENMASK(9, 8) inadvertently cleared the real RG_PWRKEY_RST_EN (BIT(9))
> > and RG_HOMEKEY_RST_EN (BIT(8)) bits on every boot, disabling hardware
> > long-press reset even when mediatek,long-press-mode was enabled.
> >
> > Define and use the proper MT6358 TOP_RST_MISC bitmasks in mt6358_regs.
> >
> > Fixes: 994673dc6657 ("Input: mtk-pmic-keys - add support for MT6358")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Dracen W <dracen1111@gmail.com>
>
> The same patch already exists [1] (correct me if I'm wrong). Please
> make sure to check mailing list before sending patches.
>
> [1] https://lore.kernel.org/linux-input/20261126000706.15649-2-iasnezhkov=
@gmail.com/
>
> Best regards,
> Roman
