Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818391;
	b=JMNy0Kh9lgiNZpauegBMAll33ZWiLz7r1L7SQeA2IA5Hb+vKT1IK0UcI8fbiq8ZFbvbS
	 lyVV1pUtOUxlgtwONjJbud3EXdR1834BarkMSZFrngJX30X43HMJObJn1SpGi+eP+M3q+
	 yBOsHTyMQnBIzV7H50Je4zU20dgBydxX/MdghGYa7j06/bRxONqjRvABAE1BhnfW6ZGcJ
	 n7IOA1Ohj+oriqmGtZh0F3UVnZnXE1zSm2CAgQevNGX8fFwhh9DoFOVDGGUIyAcgClnDX
	 wwfDpydE34ZW2SG/f1AWTlZQ5UNpufd0aVdwiVsHOqhYR5wXhHIDwTOoTIi5DTpmT/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ddVmlcYz40TxpdIhi5ac3uFi0r13hLb5dh60+23K4ls=;
	b=d8Qiq41pizRupJwhF3FcwALFk6IDaBXR1faAP+cGaQOx8d1QB8ngNTN9pKOGGZCYmpHf
	 nq5EhJiI/+4mwcDVfJO7wOpj/zzDf/SK85dWgdIG2Xi0qaE0/xOv9HfO6nmgj9y5yN/jE
	 vekQ9WwvJihTM0vldycPB6HwNqXFLeIJyMKJXeUPCESOY3q3h3ZnIOwdg2lKm3JbpnbKP
	 MZlz7YMRLN2cDoqH5p75vse4zpa4igr8vrwol0sZ5LXaAdzzEwTREXvjiMVLuxc08Vr9a
	 7rRzMMeWKkrjI1eEMwmoan7lFBnYAT+x1M2WuAA4jaIjd30UgXlAg+jF6D+TEgyxmDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QgVkR0uA;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F7BD606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 12:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F7BD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QgVkR0uA
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so7179195e9.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 04:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796818390; x=1797423190; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ddVmlcYz40TxpdIhi5ac3uFi0r13hLb5dh60+23K4ls=;
        b=QgVkR0uAFRnEeJjA4GOs+lf9163xSB4v6hrErZa316lu3QaMy1sV3tOAuR1CsIUJ+a
         FlRU520zDNw7AswlAnwaDEFKHfEVHdrGnSmblMuoR6pznZIMIC2BrU+P9XYPf8otGSZj
         3jKLZbPOh1OMIHcxlTlulClPxRBQmBM7WFx1OPVvPhp54+vqyAXEE3SX1Rrx3b6DgNhF
         tKu3YS4wZjTbHocK5fzR954FinehIhqIdH4Kqs/EwH+oD9R9c4hn9OkRWppU2KdDAO/j
         KMBJ6w8Dqj4sTnKPEkahJ5cTIKa8/CMl89wIk/XeTmd3TArGFykCkI0ConC5z6XlRuLZ
         aDBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818390; x=1797423190;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ddVmlcYz40TxpdIhi5ac3uFi0r13hLb5dh60+23K4ls=;
        b=ZfRFLF+onlJXtABS8+/mdb6fRmGDrkGocfSqtERIapmtlvPi4xWXi9AYpFtD9A8GzA
         Rgx+cuZwaVvfYOYWbzLRWooDAAs+QHIu9NCu0M+VTpZ9s7xEAM44/f5IBJwueBOJKeA8
         SUhaKSRCVNSuFaL/juWDQFMeXBEuRqFDSfv2+lhIGdMWaRwJITtYN4Waf1r6dMhd1UHS
         qzVG+ozjDnVrIg+y4P9qaOSv0GMIeePt27rjzHNgDRZsUAwiq4CsRDKtLOk/ifJ4fNVB
         5syQZS+IMJxkuPuYVh5EwiQtNHWpElo4wyAzOORsXyGjnH2hsq9/NKEjgQ8zb7RT0Xap
         WYrA==
X-Forwarded-Encrypted: i=1; AL+hErH4dww/+9Tc7PA+c1eQkCUxL8b5TgAR68Xn1nBOIvOhmIKIF+Zprwv8Ih/wrIXFup53qV1ZulI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LbWQ2waHUrwKDJQ1Ql+ALh+L1ycyqPpTCJ3D5B4wG7AYHoYkY
	jacTttWkzL6WnoE+S/r75zn8wytrWnigGtrn1JxHIkc4kmU0T13CThhJwtdfsvfVAJs=
X-Gm-Gg: AZFdTZfP5b9s+8i4rzYLrkForJR8aY9tIR24sa8jT1BcOzJT/rIy33Yin4uS/1KkOrI
	ojdNivgggbdJnl2Z48v9l+WGxjwhj/4yxozIcWJHo8GC+jmRae2M14mNWHdjEKJPM7e6LBmGHaK
	eg9SWEI6/ajQCNRYhhceDGfEnKHsrZZmEb7cWEDyt0FFM5JAlHcVzuA7peevhXLkoOL7juI3lOf
	mN9bhsj+u9gPBHUlnHUL7HJi5OwxtFXybe6qWkDJd2ZtXRPrHCFVfgmJAVceMUYIQ2S8WrzkAGc
	adYvlDh8IrMrvfmOMSyaqR9wMzTZSLM12gkRRoNvCLI6dqWsv7uEOfUu0xaHmc/AIMJBv7mOaGP
	gL+nE0hDM/ityGVezhjSuqtAWydGhb0RxELZkMDoYpHnPHjTyB1k9kq76TsoxxxTyd71AtvBfjF
	dDmTnpba79/MNqKSKEmDVZI5UiHLocrUmpO2zddEagQULgmF5lq5cj83HYGpTXS58ugYmnK8DIw
	No2jmIYNOno+XH+FJdDHqs0UEj8+bo22tTuynnDSD5FaHzEEFt13FjbjJxMYRWRB3QyqzR4GoQT
	+Kx8emwxvlvfDuMjLgY5QfXk7N5dbH/grw==
X-Received: by 2002:a05:600c:c093:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bc0ed24dbfmr38375935e9.16.1796818389507;
        Wed, 09 Dec 2026 04:13:09 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed58c05sm44617165e9.1.2026.12.09.04.13.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:13:09 -0800 (PST)
Message-ID: <8a843401b9a82b69990192ba722256db1f9af0f6.camel@linaro.org>
Subject: Re: [PATCH] iio: inkern: check info in iio_read_channel_label()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>,  Nuno =?ISO-8859-1?Q?S=E1?=	 <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Sean Anderson	
 <sean.anderson@linux.dev>, linux-iio@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 09 Dec 2026 12:13:34 +0000
In-Reply-To: <axk5ZUPeSLpiCXFW@ashevche-desk.local>
References: <20261209-iio-inkern-label-v1-1-3058d0c51728@linaro.org>
	 <axk5ZUPeSLpiCXFW@ashevche-desk.local>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Andy,

Thank you for the review.

On Wed, 2026-12-09 at 13:20 +0200, Andy Shevchenko wrote:
> On Wed, Dec 09, 2026 at 06:33:02AM +0000, Andr=C3=A9 Draszik wrote:
> > When a provider is unbound while a consumer driver such as iio-hwmon
> > still holds an iio_channel, a subsequent label read through
> > iio_read_channel_label() triggers a NULL pointer dereference:
> >=20
> > =C2=A0=C2=A0=C2=A0 Unable to handle kernel NULL pointer dereference at =
virtual address
> > =C2=A0=C2=A0=C2=A0 0000000000000030
> > =C2=A0=C2=A0=C2=A0 pc : do_iio_read_channel_label+0x18/0x70
> > =C2=A0=C2=A0=C2=A0 lr : iio_read_channel_label+0x2c/0x60
> > =C2=A0=C2=A0=C2=A0 Call trace:
> > =C2=A0=C2=A0=C2=A0=C2=A0 do_iio_read_channel_label+0x18/0x70 (P)
> > =C2=A0=C2=A0=C2=A0=C2=A0 iio_read_channel_label+0x2c/0x60
> > =C2=A0=C2=A0=C2=A0=C2=A0 iio_hwmon_read_label+0x30/0x48 [iio_hwmon]
> > =C2=A0=C2=A0=C2=A0=C2=A0 dev_attr_show+0x28/0x80
> > =C2=A0=C2=A0=C2=A0=C2=A0 sysfs_kf_seq_show+0x90/0x128
> > =C2=A0=C2=A0=C2=A0=C2=A0 kernfs_seq_show+0x4c/0x68
> > =C2=A0=C2=A0=C2=A0=C2=A0 seq_read_iter+0x10c/0x490
> > =C2=A0=C2=A0=C2=A0=C2=A0 kernfs_fop_read_iter+0x40/0x60
> > =C2=A0=C2=A0=C2=A0=C2=A0 new_sync_read+0xa8/0x1a0
> > =C2=A0=C2=A0=C2=A0=C2=A0 vfs_read+0x1b0/0x208
>=20
> Submitting Patches documentation has a subsection to advice how to handle
> backtraces in the commit messages. Please read and act accordingly.

Sure, will fix.

>=20
> > =C2=A0ssize_t iio_read_channel_label(struct iio_channel *chan, char *bu=
f)
> > =C2=A0{
> > +	struct iio_dev_opaque *iio_dev_opaque =3D to_iio_dev_opaque(chan->ind=
io_dev);
> > +
> > =C2=A0	if (!buf || offset_in_page(buf)) {
> > =C2=A0		pr_err("iio: invalid label read buffer\n");
> > =C2=A0		return -EINVAL;
> > =C2=A0	}
> > =C2=A0
> > +	guard(mutex)(&iio_dev_opaque->info_exist_lock);
>=20
> + blank line, so we see at a glance that guard()() is used.
>=20
> > +	if (!chan->indio_dev->info)
> > +		return -ENODEV;
> > +

All existing guard(mutex)() sites in this file (including 10 similar
info_exist_lock + !chan->indio_dev->info checks) have no blank line
after guard(), so I omitted it here to stay consistent with the rest of
inkern.c.

I'll change it in v2.


Cheers,
Andre'
