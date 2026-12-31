Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760800;
	b=U2HK9A3LMl1wII9PMmiM6raml+aU0hBWmD2sGRRzFC+9nq60FppUapyIzBk6vB4B9Jp4
	 WN1lk48LJE+1pUKh7OBaeQ0z6gnqXPsErnHsvgcNTEYloJ0OfA2GAuMWzXsWwYj/0SXVh
	 1RFUIvjw5CHK5CBWQWPafuO+yVYCaCy0hqAFf2aUdkTPEW/ZWb5M8ykXZ5YaFQy8VjJF1
	 cXqre4P9XUCzDmWPLlJgMckIldJ6cnRDKAS7tstUUW0P7eD20TRk7oWYU6V0vPCvxrnm7
	 4nqDhsrRF7B1jTahBMsP6+M5TrejeFRRIooN6HaTykHttB1C5wGzFpwO117QaEqUcxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=n6HvQp8JZWgagt3Z8zXu7jZvPWe0nBYGuooso1nStEs=;
	b=gwgecBF37nvykqiYkAAREX6p3BrpiFZy8BVPrIoo0vnivhKnheIh74KqNRbVtsiFYyc6
	 XA6H9hUKz006clmNZsML05khGGQaW9Pl3p5K63IRONK9Ia6KczkubTcpHxLpM/idWrGX2
	 kdRpVmCyNPTgSAqTSviORFX/fl8tk8P8JCYl1KgNu+l3Mqakw1nakyPOJr0VVdeGD8Aj3
	 4zhalskYr9FqqT/RIVJSUlLrOT5V1EW3OqVG/AFs+eI2oC7Eo9aqrsGSpl3wTWS9mCTJY
	 +/3V1qAnUKMJHb/JZ61CR41Vykk/PvRz20iewQU7A2rWMuox8MDTTIimk5Z56ITCkKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ToE9mgAq;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF50606A6AF
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 23:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF50606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ToE9mgAq
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so1761340385a.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 15:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798760799; x=1799365599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n6HvQp8JZWgagt3Z8zXu7jZvPWe0nBYGuooso1nStEs=;
        b=ToE9mgAqRPbGiBl53WJD/NV2vLFQCVuVsFNtno8+qQY2/DWW/HqM3S34Urqkiy7R+N
         WcNyHgfupsE5L+FVvPRCbJpr5NbAtP7lVomgNOOo6P5CWQZao7otx/2Dm4FxQdeKPaOF
         TBLHb4BrZC9Laoa8paXmddOlZN4Z3kwMF0u6iMO0CebRb2kdtEM75Rs0w1qpIJmUqfQH
         wSErSR7Z/RtpU5hhJMqKIrlYbzRJaMr0sEz3kbwB2QKrPeKGOkWjVSW7W6hd12/HwlYT
         OSJjwyvTdP9tTgDPLb6iokqz95AiQT5X3BKTA16s8uhTOlA2tAODhLfcOrDg5LcZHGSQ
         7T1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760799; x=1799365599;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n6HvQp8JZWgagt3Z8zXu7jZvPWe0nBYGuooso1nStEs=;
        b=Mn/NsU4dQYEJY/y+LOWHZQ98WRQYei7y10CXxRYj964/d2Arfz2XWr7ZPVkYHEpyZp
         qs81ExBXxTBZpHIMOAvxR3KTPliw6rHvH9x11mNUQRAF/xFpSZHpFAjK91h0gk5ANpV+
         svThxwvJOAr/bMTyHHpMpADEf6Y5jZkFaQpD3dISPtXyMVrsoe+dYEDWSKdIMk3fHgkK
         pAeYsbqu/9847RqLoa1HNip9PxaQGqLVPDwLbRnLw8z+zvb5HYdGjZ9Yi1Jb2tyklskk
         PO0Ygr/Z6FOMIUq1emiofFi/QIGYC8/rxUqFV7IE6B3s6pbOusIAeS0CQlry/rNS7/Hu
         qMww==
X-Forwarded-Encrypted: i=1; AL+hErHnLZMUGK5YxdOdnjSqXRGcHLtXGf7mhttjkr2aldMpJIyY2agPwEHwc3oMarZfEls5kKkl5HI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIeYY8j0po1aNCWJequExUp0vLnXJIFcBHQqT2Eync627iCwJr
	QdteRq/JpfC0iiQkfwCN+V3QfiJ1WhdyDWCzJ2Utc9LfRUr1uD1BDmbgziOi5dY+I9amtr4AmO5
	CCbcaBQ02bg==
X-Received: from qkip3.prod.google.com ([2002:a05:620a:22e3:b0:949:ddfd:6292])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3193:b0:94e:2bab:2f15
 with SMTP id af79cd13be357-9562c6c76a2mr5721799985a.34.1798760799094; Thu, 31
 Dec 2026 15:46:39 -0800 (PST)
Date: Thu, 31 Dec 2026 18:46:38 -0500
In-Reply-To: <179841851127.179043.14660182369014960443@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224002314.3266624-1-xmei5@asu.edu> <179841851127.179043.14660182369014960443@kernel.org>
Message-ID: <willemb.208cc248b91ff@google.com>
Subject: Re: [PATCH net] net: gso: fall back to skb_segment for a misplaced csum_start
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, xmei5@asu.edu
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, nbd@nbd.name, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	co+827bbd373380a2af@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 3 =C2=B7 Medium: 0 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The fix is incomplete because the new test in
>   skb_gso_fraglist_ok() (include/net/gso.h:72-74) validates only=E2=80=A6
> - [High] The new false return in skb_gso_fraglist_ok()
>   (include/net/gso.h:72-74) treats every CHECKSUM_PARTIAL head whose=E2=
=80=A6
> - [High] The new test checks csum_start against the transport header on
>   the head skb only, but skb_segment_list() can make the two diverge on=
=E2=80=A6
> - [Low] net: gso: inaccurate Fixes trailer citing 89add40066f9

The findings look correct.

In general falling back from skb_segment_list to skb_segment is the
correct response for weird frag_list packets, as the latter is a more
robust superset of the first.

But in this case this fallback path does not preserve a pending inner
CHECKSUM_PARTIAL.

pw-bot: cr
