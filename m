Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121683;
	b=4synG2ggzH1aXvqzRJrIL9AxThUyexhEm4Ngnz+70ePp5G/jcyC/vzYY5A3Qt8MsUl3R
	 WoKdOa/MG0lmMdQctgI8Y5wk3OTurRA+r35I/e1Ws9syGEvKkDy0s92s9Tl1zEY71dB+q
	 O4ethWkoFgnTA/Hqu9LFR4r29+P4Krq+JsxLMQPMIugBR11iMcdyBkuh/HbCJ5+RSkmM7
	 TPJnuioH93SNCyWT/TC8u3q/9Wv8Cy61mGrJl4CNGasrtaEjavqCBgnbsKdgYt8ek4krp
	 acp574pveaHjjYoR5/hooAvqkWD8FMsl/Mr7BI3wsufb1zwWuvAnOK5g9Zf7+R9Le8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121683;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8gBclBiM0huaVIia5OJqcYvLIy3LuJDP43jmxsYFmtE=;
	b=rewARsgezXQm964WvQokFXyz+JwMVVGlU0YK/8VVtHxRbvozYWfv5E0bWD2pXv6ls7nt
	 TH+hvucXn0DHYtdDp+tDvb3udHRZNP1LbsKv1zb+9N+KhIvaf4pr8YHPOpsSNehrv4dPa
	 4v6HKIk64voky5x7DcYp8H+oioz2uWe+pAkq5clJV/wMvFvxIONmFvRAfLcUfEkQqiejD
	 Xg+6yQceslsFilxVONg9v5jUVHc+8C82Vb7sjF1QW8aNiE7szUfc5miZiNPmwhM+P1BoC
	 yxUphqhxQWuPMAets8ZJfSz/F2WlhyeI2IEpslWHV2ZX6kxswxUpLgT5h03dZ/Wb5tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf9Qmsn9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6AB5606A32A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 10:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jf9Qmsn9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F6CD1F00899
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 10:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121683;
	bh=8gBclBiM0huaVIia5OJqcYvLIy3LuJDP43jmxsYFmtE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Jf9Qmsn9JKS6j1vJEXeHYp901EMJuAr4kurqdih8ngG8yXxTVhlG4UNl2c6OMImC2
	 ETXfTlFAFdL+38qP5T2VNcfsoj8tX1N2TNgk/Uf+CzSLoooYVpHLyMgq41+2pdILz2
	 JMPGFluZ0MkmUdl8iDgfibWsY9+s8YDbB8MZc6lAtBpzXIQ3L0fWz911NIBlT0VLUw
	 wo84qtc3jeM5r8INeLj+3AB6fI4tpSSj+BaYCzy1mgXdEu2sfAl0FebSWb74CX/38U
	 SrnyRM+E2D5aawmi9AUYX20sLm/Yia0U/AjzNrfT9zv2tVd1WxeJGrNnnxWP4ENq2i
	 mR2OyCmBuziew==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c126fa1e3aso672082e87.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 02:41:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGPCzCeU+dRsC5SoAsbpSQUodS7vGc/eZ8l8dPoh0xB6BsR6Du0XuzAaRWTJmz1rxtdaGncWJ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8if3ATmOY4z8yKgMTH8IxK388XU+mUgbTkdWJ3AKO25/QLeWzI
	gGnr3KJH4cgvkroP+FD+dc9WeRTSybeJtu+5QfheX6q/qRn332ad3KWE+A7L44qpTm8g0YXIT/m
	SeaPTzdjILps0yCcJz3cuckfJuyFj+q4=
X-Received: by 2002:a05:6512:33cb:b0:5bf:d60a:5c60 with SMTP id
 2adb3069b0e04-5c1bc872b01mr12121265e87.55.1796121682059; Tue, 01 Dec 2026
 02:41:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120173530.3924083-1-liguangshuo@mail.sdu.edu.cn>
In-Reply-To: <20261120173530.3924083-1-liguangshuo@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 11:41:09 +0100
X-Gmail-Original-Message-ID: <CAD++jL=u_s5pKhK1doYS_0KAnoTYRNXm7PqTgk2aEeZPC5J8yA@mail.gmail.com>
X-Gm-Features: Aa3M54o6lrvMLoVA3TsiKgIMiz5w1M7of1lbisH9z8NMVT7m5i51oLgNs8KseIU
Message-ID: <CAD++jL=u_s5pKhK1doYS_0KAnoTYRNXm7PqTgk2aEeZPC5J8yA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: at91: Fix potential use-after-free on manual unbind
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Ludovic Desroches <ludovic.desroches@microchip.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 6:35=E2=80=AFPM Guangshuo Li
<liguangshuo@mail.sdu.edu.cn> wrote:

> The built-in GPIO and pinctrl drivers share GPIO ranges and global bank
> pointers but provide no teardown for those relationships. Manually
> unbinding a GPIO bank frees its private data while pinctrl still holds
> its embedded range, which is accessed during pinctrl cleanup.
>
> Suppress the bind attributes for these non-removable SoC controllers
> so userspace cannot trigger this unsupported teardown.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 6732ae5cb47c ("ARM: at91: add pinctrl support")
> Cc: stable@vger.kernel.org

No way. It's not that serious. I'm dropping this tag.

> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Patch applied as Nicolas confirms no sane person would
unbind this driver and that is what is being suppressed.

Yours,
Linus Walleij
