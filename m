Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631391;
	b=mD50dgAvFxUsDi0GW8ORRWoTvB/60220RWvO7XbcGqxNG78BLLcGbOxvtcotsgndyapH
	 dS24JTl31lAoS1zxvpRQfPB2G4Klg7aO143fRYN3MjFtrxi7OhBBBpomaG/Oh/jzmzA6g
	 fZi+9w3vjvUcEotRmv2iOHbAJSK9ag6fam0SjxHPvQ4nVL0LC6bANpe+Gtq5Dd+wAzVgQ
	 sYUZmqBcJ+qsPLiUsPSAHQoutsIKa6YaDGXKOhTTkKme66iQHDS3LDYmz1FeiVNgjKp05
	 nVOAS87mynpDkUkWfwOXCD69ETNpF5NgMB35NwfL3kxqt/3/yowS+76aDfiH9W7mnmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631391;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=P8fSC5qWJpxBdwPW+KDEoHHFy+XCRwTVNIzeTiEHmTY=;
	b=JbTRomHGzOc4kU8D781ukGpx2VoZUy7xrvbvy0t2GvzzKLZmlp1wPOI32Y4XCi6fVGGJ
	 aebfslhfSKzIfzbXhVeKh7+tpKvaCBTXt3pEaxuEOIEfzooQQUofyhIELUYJEvgTl4Mxf
	 qYDI/OzC0sKtUQ2X0/4Ddk4lCSNWNczJ+0lQkDYQWizjt3bxn8qocbYAh7kwQHZQEm4xv
	 zWz6aAJrAHm5bFql46C4FXzILf34FyOiUnXzS0XEdhTJfT2w8XSqtPHscky99Q4C2l4Mz
	 nRlG2IV0SqKyI3byaQ/epXyBM6yAzggP0g6zxPKrHHUqzwA7pcvzItCd4iQxoUJkQSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cNYqysgU;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D352606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 11:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D352606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cNYqysgU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798631383; x=1798890583;
	bh=P8fSC5qWJpxBdwPW+KDEoHHFy+XCRwTVNIzeTiEHmTY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cNYqysgUNnbkGiL3BRoVPrGA3eGv1yyYvhxvGJw2kRnlZOwkmNC+pLtirGkqeV3ts
	 YCg5w3mo090e6GaazxmYOuGlg+qKKaux+A3UFyg6yVTJ2ZbD0gQ0Xeahgvk4UueMEm
	 ngVpwDn6Zmq/hCQC5WbRHwqqfBAHbLC2nKG59tAObvwrEXJ2x4aZaoAWmoCNdeVGty
	 2YJcxXwqZdHjn9QktpIrTfEbsNjWLz0mTzC6BijVwc5PV2J77WJhErgflb82EGNIF5
	 2Xpo8RenlOtcNZ5djEl+ISKRViHCJ8bFI3Fdc18o7hqQG5NTIjyFNkIxx09pugh+3m
	 E2+gSmEDp5liA==
Date: Wed, 30 Dec 2026 11:49:39 +0000
To: Luka Gejak <luka.gejak@linux.dev>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH rtw-next 5/5] wifi: rtw88: keep receiving all beacons in monitor mode after a scan
Message-ID: <3LZ75vcPnhNvIqu4DR2SAfKE9QRilJrOqXnXeEmwhqNmVXemQhcpzqfpoh27l9lSrhusnYui0EAkLQOJ1AcPhUBC1ewIeJbP-0_bZ-tK9gA=@protonmail.com>
In-Reply-To: <8CB143FD-86D6-4E1C-9945-9869FE538086@linux.dev>
References: <20261229-rtw88-hw-scan-fixes-v1-0-d74a1b17213c@protonmail.com> <20261229-rtw88-hw-scan-fixes-v1-5-d74a1b17213c@protonmail.com> <8CB143FD-86D6-4E1C-9945-9869FE538086@linux.dev>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: d3c89e395cb88beed870d23ed80a1bc22d8b3a77
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Wed, 30 Dec 2026 10:50 UTC, Luka Gejak wrote:
> rtw_ops_configure_filter() already gets FIF_BCN_PRBRESP_PROMISC from
> mac80211. Would it make sense to keep track of that flag there and use
> it here as well?

Yes, that's better. mac80211 sets it when there is a monitor interface,
so it covers this case, and hw->conf.flags is no longer needed here. I'll
change it in v2.

Thanks a lot,
Eren

