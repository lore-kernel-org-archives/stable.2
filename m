Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498420;
	b=hz+CKG8X0L3D6opkPfwUBYOW9kcKnW6RAodKcMDipYu93KlA2fAvUfflFg6p1SsSD5Bh
	 bU8NqZST4LVhDTpT7bCUNyLKgSLsu6DOt0TFVJfRUWtim55u9eSJpgk4oD+TjDe3r1KyF
	 B7KWpp1vRp++GCbiEq8phb7cUxArS5c1L9Z5awRUxjcgpAUSvj0cWWrlo1y7mBVqaTp82
	 ZkpITgIAp2FnNX59RhTDaJ4WyW/I7mCXiN7aw84ovhoK5kfloKA7ZOK15hnHdDIGnovb/
	 8pO5y9Kd6YCWSqWGHk8pjvRcZ9ibMnf2Z5CwRrcfd1Og4pUfltdMHKbNrkeSfFX+cEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
	b=osqGdg0R1Q8g5HCmVinnnLNeKPDKKyJC6hk6rbbWCwncEjmeKLb/L28XWv5rXJQbtH4U
	 wvxgcNWimLSuwsf0D65i95QS1QBYNSx/k4R4m/1IIhRt82N4A93iaYwfYYYiy0nqzrC4Y
	 8INayPEE7Y/5a1mqwcqQcvUdTv0eudnRxSKilsmG0lqGHyohwoEG5cFksepsjxfuFecmt
	 TOMa7B57SrDB7xq5TyEZ6zoGOiAwgYTMFu4XAiaBQPNgbDnJw8Pfb1QkCR8O+RoBokcMR
	 twZgMWMunI1kkmGTioWmwitkAcnOZd41UjYmFSF99ScucacNk9j5xFC91zmz7/KXtOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXemoKz3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9AA606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9AA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXemoKz3
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso310788e0c.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498419; cv=none;
        d=google.com; s=arc-20260327;
        b=s2Rt2yqsd02aPyemu4dNk310dRuLSAJR+YGAm77iUCOKBFZilJy6dNY987DJjM4LgM
         CGCav8FIhosjuU5YBDs9QXdGdYrXxGf6XJQ/EwSgq5s1ZZI8i8Ubqg4Q0Bfcwt2lH0cb
         9eoITxspIuLmYByr+ryATU/Q1JeMTBDRfMQic+ya6uRNtaLiXS7U0+Cpy25job588JsC
         KDGu6h+idNwBSlIGmdVhB/4d4u5fpmuhvgz9tD5Dw6v8bFH1QHjdLjriNt7ChA/TjN6y
         sFJPty+nVJhaePVwlFiBJhIwLPiW7b1dhDJ+VbSZ7208ySefK454R4qBioAaFb/Jqtll
         uD8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        fh=iBHJDT0fgvZnMr+pWkfj6X3vGW4KNSeP3s7qVstANwQ=;
        b=loo8NUGbWNbGeeDUn+f6XU+OG4ffDOAwDlI6hI6WPPRpCnO3wswCbJuniQoFVH4WFR
         2fP1ezVZP1XJQDj0AW2J5NInsuevxWwTX0FYSRRzQHLuz45TVROi3tmuUh3jj6BwZYCK
         6U6g9Kn1OlFrPID1yJoE1eLEAMMXjiCyQRNlDgknaxiRUVod8jRlFll5ZGRxcQDONYnr
         NpbXvNAzlnnWrNLXrSoyJSfvaX7pPgZLrdq/9uL/ifxxNmePEewDhRs0ZQpK4V/Jt7Jb
         wzZWCva1sfFND+zExxWdJjmKH+237euRV9VEa2szB/xOmQupr1AuPxMoJJHVm2GTkOdO
         1vDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498419; x=1798103219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        b=IXemoKz36P8iqcAQNL4vG944hpctLlCwbCqNXUFCFdo9Tj4jMMfQRr8uNt9oiZN5Nk
         WRRxNF0lt8B+Z4QzOIL0mNmCKwhNAJ3KMl+u9xld36nqXZRMHDi6nKIJcKv5wKSUA5d6
         ols0+/bLCSDr508zBxb6/hKDl6bwkKoG5xqWY7Bo/sNZzgZrJ08gGssalGx8/m2goNP2
         f2N98IkaJfZbugchniW2wbiRY73bmXfqpig/tEOHhU3hwAE8Z3E6uKBg7XdgQQ0MmXUq
         dhcuH/+LGlcVXLYkt7FKj9ElviQh7vL4feMW7d4Lhjgdtjabr0AjlPwlULsurHlyb99P
         2cSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498419; x=1798103219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        b=bVdxvS4GQWBDJAS6oWLC7RoKK2VzCkqi88K8cGDfily/F1Z7VvXUZhwUdxuRBG6vul
         EhudE8Mxkh4kzYNOJluwrOKVp0vm6/faitmYY3ZeDhbSsJUW0Rgharo3al3l7KJNuLuG
         ZiIA+CLtGkEPkD3+g5lW3b79ZR7d7D20hXUdzoPjFyipw4JvHngqo6f5+wcuyjv6Gccc
         WAez2ZUGlHdb6P223OFS4rtEADLg1uO6+wevMHlBgyTRLkIds5ZD3rTbTWytr9ejcIwq
         tV0PmZbvwOaK3fLnyAd+yy6JMG9EcUaCKILc9rPd6Ho0+vqBm/UV3OF1vkv+hk2A/+kA
         1Mrw==
X-Forwarded-Encrypted: i=1; AL+hErEf+VyaeovTLhKi+FPb28ZdzUbq57czgDuBm0CU9CXFIj2jo+pJgY24YDM8wNoPP6D02RIWw2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtYKP733HRlzLeMZ2F/AY1yOele03kZc62AT5pP0ojGN71jWLU
	59LxCQBhfTslUkgFMgjqZkbtSP09zKDzjhRNcbbNEiZReJ0u8qNhJtuuDpWHDFqTgqbMPeg03BG
	SmTzMBOiyBXnlyAXwb0l7c0FUmmvyt01NYtd939M=
X-Gm-Gg: AZFdTZcbS6u+SvVWs6achbq3wPi77Qr+lwYivHRy2CVW7UP2dw4Mkx8e8HmAIDBkMiE
	Ul9Is+yx5cYyOXEjuA43GUMBmXo/05gGDVpHqoZpWZmE/tHYQwBBL02LIAYNJbzcmevrxK+Sc2y
	e/zjTsoCfMj1woGRsevARCr63Xpjjwb4+boaxCt1fw38gz3Efjag16O68zXVttDa7zkWSUdMxXS
	mgHZlD+LsLWr/wJTDZPtKqqkc3FAcEcBbv65CU1DUbgOtM191j+1OTvPPHq6s7lIP2ye5iluST0
	AwHIh1X/DG/Ht+VKJnzKvmGVXQuBcvnmV74wXbgfga54srxC0KSi7dCvsskNl8SL5OcJw9dLe2J
	T/ZeDmurbpaIkFykrKOwpyTqGjTY4CIHPcZR+tBK6omcma6qIa0zjdZb4VKsArc2LgiN78vRyzz
	3xKpEpbWVyvnKqGcvF7561KfXo0C3a8w2iSRWxH7kAzLwY9oEgQQCpAcp+V5hFp3VVLtFafe2ay
	9sA2xCFDTb3SysMTGnR5zDGOg74BI5cvIpPMjy0wDfe2szvv8MN
X-Received: by 2002:a05:6122:ec6:b0:5f0:145a:1b5d with SMTP id
 71dfb90a1353d-5f1bfb7ff9cmr282994e0c.8.1797498419401; Thu, 17 Dec 2026
 01:06:59 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh> <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
 <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
 <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com> <2026121720-blitz-tipoff-3424@gregkh>
In-Reply-To: <2026121720-blitz-tipoff-3424@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 02:06:48 -0700
X-Gm-Features: Aa3M54pnlQuRTpFObbtB6gahHjPFi6aaKkwO3GxHO-c58XB0_LehhZtJmXS3EGs
Message-ID: <CADvTj4p5+dZs77-145BczZiqF+Wx1_2omsn_mPC-wMeGFncFWg@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fei Shao <fshao@chromium.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jisheng Zhang <jszhang@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:50=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Thu, Dec 17, 2026 at 01:37:22AM -0700, James Hilliard wrote:
> > I'm just really confused why isolating independent fixes isn't the easi=
est
> > to review for maintainers. It kind of sounds to me like there's a patch
> > management tooling limitation for some maintainers that I'm maybe not
> > aware of that makes handling isolated patches more difficult?
>
> The "limitation" is you throwing tens of patches at reviewers without
> giving anyone a chance to actually review them.  And not helping out in
> reducing the load of the other patches being sent us.  Again, slow down,
> there is no rush here, we are all overworked and this constant churn
> just makes it worse.

I'm just confused why you want some of the independent patches put
in a series since doing that creates a lot more churn which I was trying
to minimize.

>
> greg k-h
