Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796513811;
	b=NrEDyy4aBtu5yUUzpALJAHGv/e71FeUlNi8LYDbhFxgNIqwfi7cUWrSrSyBV7UW+x7Kv
	 s7ZTvxHmXn1MAFF47OPDFiwHvI6WyKx+xw/nKyHoeoE8BJuqdfjHEF1RbBg6D/tkcVPR8
	 32BZ1FRxvmcUwfreW1vVj0UfVGxKjccMNxqOdgV+3LdCuLBb5Bi9F9yAIcw9duxAgq0Kq
	 kesY/Es1NWWNBOT0uudWlWKml07y5hCyUpYWL6Cu3z/AjUsm1mHmHRL9M2JH/Fbsq9mEx
	 yB62ShsGnNEtEA57p2zzIv2Ku1x/aXixT/ujjXXZppUxgY2OL4RpEXjLPuPCRKPObUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tnj+dh7QOpTQdwo4ftri+Dlo2YTsD9yqTB645Af8wk4=;
	b=eH/b0wIGmzW0WbbBqYv08QdVc7aPBOVRzBy3VO3gua9thoiwILniStR6b5tkadzbegUK
	 WeuRUhsAeu5mmqCN4Lx0mxQZDz6+SsFXpye33gmCAvjPAkX3DTaZ/HNUUgLE3XiD7ZDY9
	 eaCVQOO6qnm3LzlbIdhoxvuOqwvmtSY/AbkycRAD8Fx1D+NSDuSBspQ+3r2OyoMwPwPm+
	 re4XoAqUkLrvtAJ4IqljXj64STqH955YjcJZ7SaN6fEWAjtSlQHtJ/nzdeNbdmQyW7l9l
	 BPUi1HhvHXMPiNbWlAUYjNqh0YDInk2u9G9MvRCqdHoqAHvmxMdi1AHZXjll0KFckGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+QKvD71;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.137
Received: from mail-qv2-f9.google.com (mail-qv2-f9.google.com [74.125.230.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5671F606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5671F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+QKvD71
Received: by mail-qv2-f9.google.com with SMTP id 6a1803df08f44-92116014bf5so23859956d6.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:36:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796513810; cv=none;
        d=google.com; s=arc-20260327;
        b=lHnY8A6WhUEILmOptHt+lJ8GeL3IrT1jXT7Fdm1tt3FkQBR4HYx6StJxJYtxhAiabT
         ivrXn/f3VyWEcFpCnTburU6dAwrwh5yoILSHM0qJJuWqOs2xXYHs4OvlPsuRImhftlRS
         mfQ0BX9shJUnofvF4FUFnnwAa6yOqDM8pCOfB/gHTQNgNbdFiQmFVCwPU45rI+j0AD2f
         9UWbqqATgCc6vUMhrtcVuoZRyFRy8KwWWF0A3tNgFwEjwlFaGrRamcISCc612JalShx5
         FJj0dA8+2H4wAt21IBLGkMEz8Ka1Zu3Mmnyga4hOrbThhuTdNzJbbqQGUo0Y8+9jgsNN
         MarA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tnj+dh7QOpTQdwo4ftri+Dlo2YTsD9yqTB645Af8wk4=;
        fh=RyJVzX5lBWKpL+KNP7qhSVdV+1Ak7evsHKf8sebyPyc=;
        b=jrCCacCtMQC/eEFJp1Patmr1xKvpjpipuhoIMq2T93YTny6ZGvKd5KhJXbEDFm6Ktv
         OnzJHsKEm47nhGnzuBIRoua5+ByABh88gYN4Pmp3aGSvks6AArPGkA0I1VBSCBNsmzj+
         rLfADwvm7tB62YEWs9MDiNsZNv06Ma6Cnu4RZkV8hfXVIhnuTghpSDJ5X/+H77RwhVlP
         1fd1c0FA2CYfgNhXhBjdQ7R6b8QaulRCwrdtV/QZ4nAVAE04w9uwgpXDGMGaxeDexrUY
         JOShhKv18lpScBdLYuKzz5ZuxB+uAcyCRQBK61TL6mCCipEtCSyiCaWSXUKMRCITqdGh
         85VA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513810; x=1797118610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tnj+dh7QOpTQdwo4ftri+Dlo2YTsD9yqTB645Af8wk4=;
        b=S+QKvD71GFn6Vddyd5cmTMpPnrI6JLvLEXhjP7MkL+NUUjPMNs+fYn9aptX3etFuMi
         YJeruryxBYnafScvE4Aeah2C3etZVVuanQQcgMCNvecAq05YA0OYMxmUU2lIXu0SZBDO
         oRsRgwGQYe2DUh2wWuZepKLc+g6Ztw1g1BJf4rZ9p+ihlja0lKuofJnMM2ZRo8uhRgIW
         aa0rEay+pBwI14WnTz5Atm0kiCbH8ZQDcteQOJWxYKjeJd/6WW///+V9c7jbbcng6+Dy
         BC824cMeAUUbvX3pEZZ6SfqbDqc4iHpKd8OaJIbbTymffCa8u2gVe/62aFnAkI11gQdx
         O9aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513810; x=1797118610;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tnj+dh7QOpTQdwo4ftri+Dlo2YTsD9yqTB645Af8wk4=;
        b=QElNR2d0pxmdvz4hpS0tEl0Dm04LqWEpXsu/lYQALtTKm9rerTw5P4Vpv0Og6HEBaq
         xKY6WZB96O2bqs8VqfD3uev9AD1cJxB6UaxqJdUc75MH1pcwvSJbcluDX471qcOPJHfa
         FIAcIdzmrvc/6o1pWksg3JLQdYMUvK5Xl/pFN3fYadMXs8Iuh5Vzfe+oIysi28SHIxGe
         8i5Vam+Sz4b7RE1/1TIFhXu9qLdcbuMk9iOIBrCvEdOd9MD66XyAxvz/3rgHA+5XwMmV
         QfHa2IVGQeY+2nj5We1iEd+39L3p3pzaChnb5olzinjr5LO7uZg7y4UiLEwMVqJWL+kU
         reoA==
X-Forwarded-Encrypted: i=1; AL+hErGptRi0tiSPgqYsok3LOEGB+X2XrytxSDfXnlVHfdkw6QR1ATqLRQZMt42nAMBrB4bCh4RwjTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEStt601aMq/kDCF+tgBLEn3zyfsyfBM60CEpUpIGJx8QlSaVhS
	wmNhWHW1SZnca5vOkmPY4w2tnJKVo1ZIvXQ/U69EZlf4KaZGddyITL6S7QHrzcloZTIEJOwD+m4
	tqOefLNhKqaC4Nc6+Lao/GqCBEePXPeE=
X-Gm-Gg: AZFdTZcTH/Z+lTh6h/Ru5gQt6b1b56lwWSYHBAc+9m1Nzei3f5Ww8Qz72jgnWw4f6uK
	nO1od7WvAYnGbWFqAszelQ7XtEWB/QO+I4Cxyixgx6tvW4yce7WNW9dLVV2hGUujTXJxjEOkhRw
	UFSJwZmMCzL8WKLQLd5CN3Zu9TNr3KiAg8R/tkW4lRxhS/mH8wUnjYeYc2hoTYhZncL+CDZJtPw
	fLDqu3rE2cHU/I5vMZGQgQq79kTtu+1iEYdmQxUvR6EYE+5oCZJ5cm/ZnmSauPpeqWjzcg117MR
	lci+7Ch8rtxMbBS0lSxvik/qwTagwq90khZlELNDTleYP9RSOwVNUPH90Fu5HJ9aQvEoMiTDwPI
	16rzFmgnE1l4n3jlZ768/SYSnjNJ0HbDxoaMBETR/R7URV4JHw8q/6mSa8SoHlWIh8k9v1PuBOX
	ZY/FKpHDwGdA9k6mPKvm6rUg==
X-Received: by 2002:a05:6214:5094:b0:921:d069:4ee7 with SMTP id
 6a1803df08f44-921e2676b3emr99206886d6.45.1796513810311; Sat, 05 Dec 2026
 15:36:50 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205220304.399676-1-enelsonmoore@gmail.com> <179650849788.3307.7597125778374170796@kernel.org>
In-Reply-To: <179650849788.3307.7597125778374170796@kernel.org>
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Date: Sat, 5 Dec 2026 15:36:39 -0800
X-Gm-Features: Aa3M54oxidh2qco3OagA5pi9e9TxvZbf1DH2rrZBw88Byg742PB85djqDwT4d7g
Message-ID: <CADkSEUh47q6Vsq5P+o-jWz2JUfwsDM-R8ow05S0rzedPLYQM_A@mail.gmail.com>
Subject: Re: [PATCH] net: arcnet: fix packet length calculations in capmode/rfc1051/rfc1201
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, stable@vger.kernel.org, 
	Michael Grzeschik <mgr@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

[resend of message accidentally sent as HTML]

This issue was found by (human) inspection while comparing related
code across ARCnet protocol drivers as part of refactoring. I do not
have the hardware necessary to confirm it, but the original fix was
clearly based on real-world testing, and it was simply never applied
to these protocol drivers.

On Sat, Dec 5, 2026 at 2:08=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.



--=20

Ethan
