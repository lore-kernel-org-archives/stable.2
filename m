Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798598245;
	b=wQaaFkQcTCBtCSRhIxt5PO0bLyBj+i+qggVTPghxLuxz6ddCjpqryj/loCRt5SrPU+d3
	 6jSYqpk9cKmSWRexUI1Jea1Z60NjLx373g2soIbwBrhZm7xm9cy2GfQXNN0kqPFDXCvO/
	 pn5Ph41D4/bNJvsonWXPerWIQrUqQD66E6VqkBbZN7TrKuFC5CE5z9IijCFZIUmtMsvRA
	 o+9ax8TVH5S80rNQwQf9zfvFwV8j0XwIrI9F7f1ERKnqCVrJr3R4r5iTLkxvYJ+an9ILW
	 ZJiZs5LE69xX5AeAl4q6QxBxFBix65e5a+FvzA+doRqJi2yRrf7V9vjoFE3oxqROX/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
	b=Naxs5iiSTFbb+fuIB+ve9vAV11aak6Y4sJ+LLZ1H4/kl1yEVFJ/Whzqm+OSgTrIk0lGd
	 +80z92hYtil/IQJ85lczL1HFCovPQPgKyIpTSZ7CqFaD9OKQv7eaWGR5E+ZRwMc2IBkGH
	 jaWjsbO6L7N7S7Szho9kz58UZgFlqkgWpqp/jBijlLcOemL7DPOm4pDTK/huET9OzyEi2
	 zsw/do9qjEysd9Ug+7FeVdFy9QxOuXjYUkyslXE82fzSvg5NhkdZCQ4HomYt0aLvO1Sqd
	 8ybjjxBKiIh/FyyAlHQi4ck7tqYXsogJdMI0lWH3NK1tQX1I0TB/7PZQPxavkiROQFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwitDaZl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8390606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 02:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8390606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uwitDaZl
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso3696207f8f.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 18:37:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798598243; cv=none;
        d=google.com; s=arc-20260327;
        b=ScKv8Du2g4/Yr4SPood61uBPMos8s/OicCdnWtp5G5dIL8hwUPTXNZkGU+ZId8hHv9
         ZbQeS26VpDGCyFQc/QieNXfq6IezVAPvmjyC3To8Ueu37qTMwZbde4E5D+zTvcZr/w01
         er2rKG9WbhcnfiDeDWYNQX9YVhIWa5VtOalWVDlbDdpmf7Y6AymYgH5unbcxGmI9+hlb
         IBJKr5djpdGfTdwmzK81+0J2m47CiUVtcnfj/LI15gYPn76NrNKUPl8OpxKgJZCpu0Ny
         gPjYHx6CTbzHTPpH1WcOjRTYvZHhT0qXfXKlihDIXuE7J7/kmfdQtBl95y3n1eAiVWqN
         Y5MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
        fh=cSqkhQ5Ieke++Ukp/07AVaWoPs5wmxISVKpva5G4dfM=;
        b=DUAN05bN+o2NMvDBfio82uoiUlG3JLHPepyUtxWtZFafNnujQRFay/WrTHeac4O8f5
         B3dXXloA/47kOgqRrT+rpdyoLg/j0dP2SVMS3cmLDip5udCpY5nQkWfO5XhAfjqRjJeq
         NojDXZsOsJm7Yfy+mGqka/hFQgCDyOgTY7GVD8FHq084PEsn5JygC/YfCLLt7/QmHOBo
         zw2hLCZ1rZ4B00KLIchKxxIcpRZvCHV6a9U61dJ2U2vBwDnYSd3ubf6+kolbPz/WSbCi
         u1AVpUuJyh2Dr/XfaPpk588aay5Z+7l80inxmAQLsiOpt2yMLmOilFKyYymUfH6P85in
         WF+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798598243; x=1799203043; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
        b=uwitDaZlnfizxqroGUoKYPftMeJYOZD7uWpJ6PfkEhVt3iPeTqAlBYW/Dc6yjhNewg
         rgvS5djYUIjb7OndFdnUiS8IfUouJHbrGsSSYrSoEb7HVUneMCxCeFunay/A3W8hnpo7
         tvZamoCisgucn+ajPl+d/OXS9V/VlUZIBS+n6nMVxT2bQ8jDmPHAG+AoOW6942eXcQ7Z
         Ck+KKV9Vx18vH9vPtkiU8C0OSTLjMFlELlaEomqT8dRaUoJEz7dLd6JBaXFtlcCWV8db
         VarCIoDL1UigjZ8dRE8IdSPx7NmY2iSDoextZtvAhFS+Xejhnk1Be2YYYsuK2NInXK1V
         Smiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598243; x=1799203043;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=00Yad6UyC+L2EoAL+3RF/Tqi80Q4v9Bt3Q0CCWuk7P4=;
        b=0itD3GRcSiCYvzMOZjLKFHzvVTrSQbTcqOKcPSeewNkW7D0UDMnPxaBOvMyYha9JfJ
         n7Ca3jojthh9nVog2IdRi0C5n4wJla7B0PeyaWrnch4oYiTVuvR/ByWl7pYOfQCAMMFa
         k2wGeP5DV/IgxQ4XJmuQxcx68Jxt2e+Qb6BWYCrdpGQi7xx8fmGK+0aGAaCKC0palQTk
         IhNQeD5oLbkvGVuQf57DIP+uqby8+LXKvlPGu4kUE1qi3oxBeRHUJRVJkun3rQBJCH9M
         yisDQGuIpkNbpddcBcwyVH3TfRbT+Q6tsvI17Y+d3Cl+4p03pXbPmjZ6+3jtpNBIAwlB
         Fi0w==
X-Forwarded-Encrypted: i=1; AL+hErEmjdRYZP16oM3ygyektGlm5U8yISgZEijauATBGcKmg7a0zHUPLnGsSfnQWo0Skzvy46iYjXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+BKhAm15LUyT8alItHTiWS3jogFsnXX2UmZInIWtR9QH6oWC4
	csYfivyyQ2QEuIPdfdHu/jw8GO+m7Dn8SOUYuTRjyAhG2SJoZC7OJAsSucsFrMleSZcmZq3Q4ua
	ZHnfP0sa7gt9BCpek8n28cW/m0HixXuc=
X-Gm-Gg: AZFdTZc6W36i/bL6zFyj93AMCoRg9J5A9sYTGk5F2JyjBTAbzbD+qRHT52Mfl4vfpbc
	qD1TFP5m9l5kE8hFUnmKG8ROaCUfrOcprLlqS2SHz078wyb4Xn3a1xGATZ0onpDi9SC9uDXzCZW
	b7cD2R8avQmCmaJZjFwKcFVIcgdcIiSF/0gVM2AfKHaa2nr+zUNqPNfqQNDlI5en6JHMc2cADYg
	IatpKJ1SivXm1Apq/8DPljJlIzn+adAgI0xUxi5LNXlZQuFDQeNc9vyj6lT68ujFQEtyax7TMiD
	Ar5GH1r9L1zInbzXyuDyD7NImzQU7PVAd0nui6UhRRjAT8cfh+XZwfkdE2X2zMHIkgbcs8kknQu
	bad+UHs9y77SmSnB0jiv+L40EV9noVfcOPKSPyCmizrcPUBts+S9GoAGN+s+KIagBZ7C4sibKwM
	G6vUkrQm+I9R1EfO/Xm5Q=
X-Received: by 2002:a05:6000:40de:b0:4ef:c287:d032 with SMTP id
 ffacd0b85a97d-4effe7bd73cmr37883684f8f.28.1798598242894; Tue, 29 Dec 2026
 18:37:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-batch4-work-v1-1-c79d6dcf4262@gmail.com> <20261228165453.1e4c3a61@kernel.org>
In-Reply-To: <20261228165453.1e4c3a61@kernel.org>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Wed, 30 Dec 2026 10:37:10 +0800
X-Gm-Features: Aa3M54q1Aa9Dg8CW20NQiOWM_FTOSX2xsLxl97PvKL13_KGnepw_BaEPaqrQZPw
Message-ID: <CAGdLfDc0LkayUpfe33QyCfzL2eGb-z7EOMWshXH4hQNxiL8BzA@mail.gmail.com>
Subject: Re: [PATCH] net: phy: qt2025: request firmware before starting the MCU
To: Jakub Kicinski <kuba@kernel.org>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>, Trevor Gross <tmgross@umich.edu>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, netdev@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, llvm@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jakub,

> Presumably it was running (boot code) already before we started
> try to load the prod FW. Entirely unclear to me what you are fixing
> exactly.

My concern is that the MCU is explicitly released from reset
during probe(), but is not put back into reset if the firmware
request fails.

For example, when the firmware is missing:

    phy_probe()
      -> qt2025::probe()
        -> Assert MCU reset
        -> Configure registers
        -> Release MCU reset
        -> Request firmware (-ENOENT)
      -> phy_device_reset(phydev, 1)
        -> mdio_device_reset()
          -> No reset GPIO or reset controller
          -> Return without resetting the PHY

The TN40xx driver does not appear to provide either reset
resource for the QT2025. Therefore, the PHY core's error path
does not appear to reset the MCU in this configuration.

Moving the firmware request before the first register write
avoids this situation regardless of the initial MCU state.

> and you even CC stable so you apparently think this is a major
> user-impacting bug? Please explain in the commit message.

I haven't verified whether leaving the MCU in this state causes
any user-visible issues. I shouldn't have included the stable
tag without confirming that.

Thanks for your feedback.

Best regards,
Shengqiang
