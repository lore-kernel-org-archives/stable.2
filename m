Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796420780;
	b=MBMGekjju5K6JfPsNuOvvj4dBUycMc5VO5RemGjplwTFndHDXX+f02j/vT9xW4y/7+84
	 /3Vlbz+TCkESIbd+zuA5ROFGdVu5nae7wwj0s/KRUQMyxwBFtXYK2M+l/D2ycIk5q7HKo
	 VGojeCD7+Bz5mWls+BUF7JzMtZi+RDREGQXzArexlnn9hnp+J5QIVPWrn6Zzby3/lru1G
	 iDWl+FPe++ilfNEY/qk6yLILvcVfjyl+YfpPDsQGgogKRh9GUlesEZ2YSfqqWGDEYuEQ/
	 vWV5PXXRB/EzlMAt8GWxQ2MRcxpruKZNKPTzcoZEMaJwpxQAMMv13iTDeUkCIPOffjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Im7ej45rTAk774ZNK+lXv97uLXQHH1xTs+bFTgN1QWY=;
	b=Da3dv50+gC7X3zUGADVYrpVV+2WA4LFO+oLOCadJUTJ2zrER+pXygZKeZHsnF9v/axWG
	 3bgk5H94Sz5A6NHvGja9k1C0bCbzETGXY1ish0QiE1LqAWvb4JIoDejwDmrrW338DnlJN
	 URkWnFKqK2GfR7y8BIOj3zzpmcB2c6OFmd4CmFJTuVF4s7sQQGqAmomZnPPa+/6vtEcgw
	 VVuVwmLzXavu0QmLPOtRBweHB2VoCrv5WDpnKN89IoTctg8US0+LshMWtvhMQ1r69oRXu
	 +XcKp1nfaZ89iCSpjN4fZDfl/miMk2t9nAZQnAiKpzD91LVacn9WOHSgvR1djjZOYhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fAz/GfHG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB43C606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 21:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB43C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAz/GfHG
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-55650fe1f0dso859559b6e.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 13:46:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796420779; cv=none;
        d=google.com; s=arc-20260327;
        b=MblzCNnl1y5l0AyPhRznPU2JBfAp2mVfjhlLbFV1FT5oaKR+C763pGxmx0dYl8mSvc
         KTs3Sj4gB6Yl0i1QDHKDgd6SETTdTz1G4pAP8uNvQYe4UL57Swsdjapj6mHbkd4wBaOn
         hhcHsioz7K7bVdTzvckpYKWbHr8pBWHXjPPm+PrSkGCyVvQLWAGIkKJTvX8gBFNo+mLD
         SyKLR7tLZbBaHgnOnG25gHhl2peDtHe3/tD7QW9zyBfmhmCfnSTUItI2Bls7UMvNWdWl
         MM61pALCmUJbvwm7bg1Kz46Da6MDwACKC3N7wBeDBHv/lTOg5StRldSIVqS5mHZ/Luf5
         gcXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Im7ej45rTAk774ZNK+lXv97uLXQHH1xTs+bFTgN1QWY=;
        fh=fyXsfs2y9PHdZOVbx6YOEhCMbydH2HJA1pfwJz6Y7c8=;
        b=DDDfLF58I9DkgkLjd5UyxW4YA4teuDPNJewHe0i7om3RPwRg26toKtX8Nbz6ygQ744
         QfKi6bTGQ6iNi3sHN/r2fIWkiYORXDHwxeWbKRMB6bhEMxpCFp0QUUSjqBpLvJQNkUje
         2EDH9b2p3D7kYfp3n7x4Tx/0WEvxMRgAigiroiEnPKMJVqsNu/VXRMHEnRRSxnhiJ1id
         vF0XjQ0k/2ZE6QjgpK30kiAeQc8HGq4inYh+VU2SDSV5VeFs7/iBNMUR13e3Gv7lnvK1
         XB7dJlPp/eCNQNPymWPgy9ou85V3h+8QYRbApTtcvh7smJ4654eiupQp1LIPLUw21/wv
         DRhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796420779; x=1797025579; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Im7ej45rTAk774ZNK+lXv97uLXQHH1xTs+bFTgN1QWY=;
        b=fAz/GfHG/ejDxAXKFwE47TXSuntPBNr+VfftyNlVmMIHv2+89QZR0uNzKW7sVbMxC+
         h/JbsKRlWKl/uGJYrTNPmlLRTN88z2VIUDnHNlTMw34xrBbw85apbebQLIpDmnpWKHyL
         4KufWmDCfTVcCzkkUhZALckjyhgmMtTwfdVboCm5X2arwGyqsoCkW2EAXudJo1HPdAx0
         TxUb0AyUiR5Tc8t53j5qT7f4Zq98JPj9L+CJ6OcdHfXoHKYI7RU6g/QfSF+KEbXVknz7
         TjFmtnxuQ/xr5cfh+e9BgBd6cly8zr+G9+W/+P+1aJatIJbffBcJHohAemllHlgNCnCv
         69Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796420779; x=1797025579;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Im7ej45rTAk774ZNK+lXv97uLXQHH1xTs+bFTgN1QWY=;
        b=BNIGDbYv3GA4V8jzt88nX2NDUWE7iF6p5qUvvLK/K4c941p+gr11Zpec4visD8JyPp
         Ql2j1pDOAaE9u7mqQ5luH2Prk7ODrVU/GvMOpo7VuCnvxh5DG5BFCN/7K1Dtx62EUCoR
         JA5c1DlMMPWZgmDC8b8r5c5LC2paJcALpDVk/8+vZklD4YlMLi2fsgxrqK/isP9DEJYA
         iZVme6+hV2t0VnInSj21AsDWjnCgqGyhJUIz4GJPqVTnNLCDOXctEMR93T2h4URTGHER
         pTLU2q7htzgkFYHdvUmOJb7uaSEhcV/Sv+09mixNZs7SPjuad4j90LDoYGqftDZx1KYI
         GvSA==
X-Forwarded-Encrypted: i=1; AL+hErEZoj9czDy2VdDiBHMtft874oXI5QUfAMRFmkgN3zG+da4ZmNq+GS4Foz2Pwg962TT1I/ZVHtg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8S0LjCqoH66oP8532PgrCTNhnRrza7tngbtNRcMz0qQwbxeCjk
	KkPSajkw3wJXvoidcPLfi9GHuKD9Wi1iK0IvqtKy+eY0oHYv1s53bcvP/GW4p+tWx3hEedT4UE8
	7/h4CCKeFBmZnzTjD2vAi/C7hLppKCug=
X-Gm-Gg: AZFdTZe/ksj6gIrRr/DkW6+m1ovoqYwXOkR8hCmoMCSnCg3yt2FkoNcwHMJC0Zo5Iq6
	n4M6W7w4tF4cKin8Qxaf+G+vddb1XCsgZYVYjE0ZaiUfCH7Vxl1XBhsTsg+Po4KDI5PZQH30LkI
	wg6ElVH3Z52sGLPKUuEC6yIeKNDA8Jn2595LEqTmifAaI7UNdPaGwU3Z4gVyMufuAKR6SH1vEaz
	SlVI51vP0/6Q1Zxuu8yNSLfWsjtd+Rx0YX65KMpqsnbT/9JUXAXLh2KRnSQuLCRe6Ofs2t7XKRi
	nE0Z1+KS/77m7YVNmq6GjZq4BEpicVzWp+uKdM0fvlus6mWChXD/qIGIPXrEsAT+SCmPw2owbza
	SKrl4J9U4iIgQKawj1ZD7sEKZitUhETR54cbP
X-Received: by 2002:a05:6808:6508:b0:567:dc3a:c63e with SMTP id
 5614622812f47-57f20751812mr3198545b6e.10.1796420778955; Fri, 04 Dec 2026
 13:46:18 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125151108.423-1-akshatrawat095@gmail.com> <20261202100759.2f329920e2a76ed312baad7e@hugovil.com>
In-Reply-To: <20261202100759.2f329920e2a76ed312baad7e@hugovil.com>
From: Bruno Thomsen <bruno.thomsen@gmail.com>
Date: Fri, 4 Dec 2026 22:46:03 +0100
X-Gm-Features: Aa3M54pq0Si2dUtW3xt_z6vRkzhweq4E-J20D_0aPfEfJy7VF9nrPl-UStU6Vyw
Message-ID: <CAH+2xPDWN7S1i3HzxONvYMUSKk7F8NXE3hRot1s=4P-p+LMJww@mail.gmail.com>
Subject: Re: [PATCH v2] rtc: pcf2127: fix regmap_config corruption across probes
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: Akshat Rawat <akshatrawat095@gmail.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Elena Popa <elena.popa@nxp.com>, 
	linux-rtc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Den ons. 2. dec. 2026 kl. 16.09 skrev Hugo Villeneuve <hugo@hugovil.com>:
>
> On Wed, 25 Nov 2026 15:11:08 +0000
> Akshat Rawat <akshatrawat095@gmail.com> wrote:
>
> > Both pcf2127_i2c_probe() and pcf2127_spi_probe() declare config as a
> > static struct regmap_config and update it in place based on the chip
> > variant.
> >
> > In pcf2127_spi_probe(), if a PCF2131 probes first, read_flag_mask and
> > write_flag_mask are overwritten to 0 and never restored. Any PCF2127 or
> > PCF2129 probed later reuses those zeroed masks instead of 0xa0/0x20,
> > breaking SPI register access. Modifying static max_register and flag
> > masks also races if multiple instances probe concurrently.
> >
> > Remove the static qualifier from config in both probe functions so each
> > device gets its own initialized copy on the stack.
> >
> > Fixes: fd28ceb4603f ("rtc: pcf2127: add variant-specific configuration structure")
> > Fixes: fa78e9b606a4 ("rtc: pcf2127: fix SPI command byte for PCF2131")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Akshat Rawat <akshatrawat095@gmail.com>
>
> Reviewed-by: Hugo Villeneuve <hugo@hugovil.com>
>

Reviewed-by: Bruno Thomsen <bruno.thomsen@gmail.com>

>
> > ---
> > Changes in v2:
> > - Reword commit title to state the bug fixed rather than the implementation
> > - Simplify to dropping static from config in pcf2127_i2c_probe() and
> >   pcf2127_spi_probe(), as suggested by Hugo Villeneuve (note: checkpatch.pl
> >   warns that struct regmap_config should normally be const)
>
> Not a problem since regmap copies the struct.
>
>
> >
> > Compile-tested (x86_64 gcc 15.2.0, W=1, CONFIG_WERROR=y) with
> > I2C+SPI, I2C-only, and SPI-only configs; not tested on hardware.
> >
> >  drivers/rtc/rtc-pcf2127.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/rtc/rtc-pcf2127.c b/drivers/rtc/rtc-pcf2127.c
> > index 27c5fb9b2aaa..d9ac2dbb4023 100644
> > --- a/drivers/rtc/rtc-pcf2127.c
> > +++ b/drivers/rtc/rtc-pcf2127.c
> > @@ -1455,7 +1455,7 @@ MODULE_DEVICE_TABLE(i2c, pcf2127_i2c_id);
> >  static int pcf2127_i2c_probe(struct i2c_client *client)
> >  {
> >       struct regmap *regmap;
> > -     static struct regmap_config config = {
> > +     struct regmap_config config = {
> >               .reg_bits = 8,
> >               .val_bits = 8,
> >       };
> > @@ -1520,7 +1520,7 @@ static const struct spi_device_id pcf2127_spi_id[];
> >
> >  static int pcf2127_spi_probe(struct spi_device *spi)
> >  {
> > -     static struct regmap_config config = {
> > +     struct regmap_config config = {
> >               .reg_bits = 8,
> >               .val_bits = 8,
> >               .read_flag_mask = 0xa0,
> > --
> > 2.56.1.windows.1
> >
> >
>
>
> --
> Hugo Villeneuve
>
