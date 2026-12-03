Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289639;
	b=XxuQ1PvEr0cHLygC4bKP8J8XQpSPzESA0yRnaaQ6J0hxTO954RJmr4B1h2fQltagmyDd
	 CcVVe2zgan6B9TZaRxTkQO6GaGDEXNr5iBX499gtEzi0t1hTAmfWAa+tdpKqliRTbwC5p
	 gX3NSEnk4IzTM9esqaZSdXLYmRMDghSZkWvIPWlHftw3PLocchq0+vkyirALVoNK7ud45
	 +OeIBjsjKoA+Lx6Ajc8jKzV8IirGc4zSdiHoE7PS+Xo5Qbomo/fjr1mYqQSTsRZ5dig/M
	 fBDJWr8H0J3/TJIdRsUfSt0MnRPH7rdefzJ1YDgXkBuuh3nTZP8JbsrW0DiW6HEIiuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=69bdi/WyCMyU9EuczwoiHWMQ1IMS8hIjGhsp5Zi2sWQ=;
	b=UGgV2XaOU8zaKERK1pdh/nKgbXHJAsivJMeXtHMHsat+IrAeh0rGeUA9xSXjyy9Ookw/
	 K+o8PeFjyEeSuYq7uIVSrE+5LIUzUX+fp9JbAlIOJ4zGderrJvJXEzZ7yXWtoVum0la05
	 sM8u5r+UqkKoypwvqRRYdS3AsNxK97yZd1Zq+PmSeMUrh2ano+FmWIg1Gpfptn/XPq6PU
	 YNLRopJVkzkhqdy2i1X95xn5TcXbR8wniRVX09Fuh7I1I+DfZUh9LSBsjkVuDILi7SWcD
	 CdLD/0wJR09e4DAXpi71+UgSjLucNzSaJ67bv2i8wvbS4Q6CSWhljv4LP4/66n/cBLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNJPw9OU;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55046606A68B
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 09:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55046606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNJPw9OU
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b413997581so9579560a91.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 01:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796289638; x=1796894438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=69bdi/WyCMyU9EuczwoiHWMQ1IMS8hIjGhsp5Zi2sWQ=;
        b=mNJPw9OUCkj4rj5cuF6fbSMNaNQSoD6jPTvuRaq3xlZcaqzVckPJLKAcA/hZ6v6cl3
         j0UiziNIojH+A7ddNUhiivdp9ZA2IjNU6pjZxuqx+000+zWKpidYVqnwtT2yu9jRzmSh
         Pqni+jfbPZqyRlgFBDgxftS+Box4buD08vwa/AI620rsLuk12aOgI/PUdToK83+powDr
         jVGgtZAqReVLSr3p51VeenEWr/8HdTSPRhHXg2FqDXVNTnnSBJJ9adEW6KvRUhuhN9ag
         f1m4EBCe2rlWVkcXJ1qCstxGcVhbpopL0ihD4IFDeKgj8mizlyhd0oMta7R6G/1uiDsM
         kOrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289638; x=1796894438;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69bdi/WyCMyU9EuczwoiHWMQ1IMS8hIjGhsp5Zi2sWQ=;
        b=AkN8pWeLDDpJOLeUpiznsuHXQJopHi6FHInsSVj1qM18wXfi4htIaNdS8dOCnQCO5C
         87bh+Mbmb5LZh3g4x4LPf6hME1yYeP2BceijF5PNu1Rlt21305+2f0tI1XTB9QJ1WkIo
         gHhsXT7DZzCzy+2iTOQ/N6lUiBwyCw0YxuZxp0t5ep7dufGViQDMu4IDGinsUgjM+jhN
         sacGgJanH4mDBtGcACo+2kpZf+0aI7TGdGG9Zgc59iZZRgVCnw8GpEaraxqHJs9VeISX
         +BlVNLgHc8kVGM0Uvm3yU1lQTSXq0psbmnJXSkzHCZ1jHanQg/eKb5Y7+l462L5WgdRa
         SuxA==
X-Forwarded-Encrypted: i=1; AL+hErGgjbE5l7riXSC20uBEGLg+vGE42jo+1vOOgfb3XSzPA8UrL/JDrVogv5UDKQKXS7zo7LGlGjs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kdEzmdgsS6FgWwAR36ejfe1lBROb1u20NlqfaFCiUROtuZdjL
	FOG6f4qaohN/9SS4p4NNT4i96a9zOm++OzqhZnGgkbvqMyVue2iE51Qtd7eXkZUU
X-Gm-Gg: AZFdTZfptwS6qfFClR2OBUgOzGCdQjmE95k4uPxaLkQOnjFOvfy+UeEvoenaASYyT5j
	n+d5fPMjYg/S0a2eldWPncHqniMVBDIuT5iUZ8xF9NWFXX0Sj79JkT2vYG/XoZJSBp1K3WdJcnw
	/TnKXsnZWMc3ixd/FlwQ6Lbs5qmzUbw12GJSniXGBtVuJoELo+XX5WAv+CS3Z67CfCifPMS1+wO
	zwUv7DwZaD0Z1BbvWZY30CMGnVP36B6Q10Oo7KPfEIECX9pjk9Vv+T766uX7TuAlgP99HSo7FiM
	es65d2Uj8XWvD1Sk88Q9VARH2qo5S71ek4xY3KbsdhXv6YDP/b97P9uErYV0oPxogmLk2Pk8xkh
	NqOgUhHpIMIFNQzNaN1UTOMIBvKlHrtgWdd2TqR2P5oiRZqnTc2KiiYBdUpKqIptnY+2Jgx8eP9
	VKsTuQTajsQbiC4LeYknb+3y4TTJQKvhFtc5aOoPc1lAMOhlm1w1vgSrr+1u2qAp1ozSxJRGe1N
	7lNPe0YeG7py/k4Z8nF2mgV07TaWDaGYXJ9oT3H2/kpdP8JCRSdhE7FAz6GT7HvxSSV5fb/qXWV
	gxQFVt91C5Bathjl9ugg5kiawvndIsNTf+L5ug==
X-Received: by 2002:a17:90b:4b05:b0:3a0:516d:9f88 with SMTP id 98e67ed59e1d1-3b41c911c9emr40079045a91.26.1796289638271;
        Thu, 03 Dec 2026 01:20:38 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm3575201a91.3.2026.12.03.01.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:20:37 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
To: FUJITA Tomonori <tomo@flapping.org>
Cc: Andreas Hindborg <a.hindborg@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	FUJITA Tomonori <fujita.tomonori@gmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	rust-for-linux@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	stable@vger.kernel.org,
	Franklin-Qi <yusq77@gmail.com>
Subject: Re: [PATCH v2] rust: time: keep Instant invariant when adding/subtracting Delta
Date: Thu,  3 Dec 2026 17:20:11 +0800
Message-ID: <20261203092011.63792-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202.202702.1454196968303324239.tomo@flapping.org>
References: <20261202080227.898512-1-yusq77@gmail.com> <20261202.202702.1454196968303324239.tomo@flapping.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Tomonori,

Thanks for the review.

> The doc says a warning is printed when the result is clamped, but
> saturating_add() and saturating_sub() saturate to KTIME_MAX without a
> warning. Only a negative result prints the warning.
>
> With overflow checks, both cases panic. So without overflow checks, I
> think both cases should print the warning.

Agreed. In v3, without CONFIG_RUST_OVERFLOW_CHECKS, both a negative result
and a saturation at KTIME_MAX print the warning once (by comparing the
saturating and wrapping results before clamping into 0..=KTIME_MAX).

> This conflicts with timekeeping-next. Instant has changed there.

v3 is rebased onto timekeeping-next and updated for Instant<C, Nsec>.

I am also sending a second patch with KUnit tests for the clamping paths,
as Andreas and Miguel suggested. I verified rust_kernel_time with
CONFIG_RUST_OVERFLOW_CHECKS=n; all Instant clamp tests passed.

Best regards,
Franklin
