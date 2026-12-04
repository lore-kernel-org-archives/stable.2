Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379339;
	b=qhin/mXfeZae8tl5hUsNPFvAx6ytxDoj2ZC2PWM5Ckxxki1fvZAtxkXzFmcd5xITtVpJ
	 HAybkioY1wK7kADY9vohJF+JJecPQy4jRSH47GvFpE5iHiM9AbwZgemO0UxtXOhVhRcUg
	 cA0Gkx0azeT9axE1rdyLZ1UQUrf/7B691nzs7zQwXjoyvohDq+t9k2kjXmzgmYARwiaQN
	 MBDVtH4pahnRQzMHJxMcqPOKrRb7X4z0m9N6YilecHk05kvpdpCvTKzfGOSD2zA5Xxn2+
	 1QmC5S9ZyCcAmJW/fwMR9h8W6GsDs4XJWPWXLxzc5dI6AQ4s6J4c7uvOzmdzvicMRKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379339;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=dP6lSN6jdyc0IbYY5WIYjMa9EHtLfJ2rrT5//9UVTIc=;
	b=BIfRNR4l7kF/f7sBS9zgL0U3hpvAJMuUw5/q5fk+LdvPqVg3q5PVAQlWIc4I+h6a1Q/w
	 n60HITKtHpzk2InZYdeWmU3KR1GtqQ/7QAY6gMR8m7AcNUzQDLAP953cDD5YM0onNdhnS
	 zKchkUgiWZjuQLI1hSBf2k5c/MYoTgPkKf++r7ixmQGT8l4uRZ6jUlYtEBxkLOtdzmlPX
	 OvR+WxE9hQHUid/bV10Q+czvohE4dRkktkuPr2ak8pEbQMnyBFENcyN8zq+Ys+QD+GfqE
	 JkEq4kqvpBKQmi+iR5tX3+2p5YzbMTA8xjrwv6JrB8tn3zDGuRAZNTjAP6c5Eod8DXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=iTJP3JBV;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954DD606A32D;
	Fri,  4 Dec 2026 10:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 954DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=iTJP3JBV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=dP6lSN6jdyc0IbYY5WIYjMa9EHtLfJ2rrT5//9UVTIc=; b=iTJP3JBVn00YdoJbEAyzDsM7FZ
	CHy1P+xMexq+8xZH+li4fGAbTDlCH7y/KOUsEZHjTTnxa1rqLzE77RAimAoVTKC4swtEsPz2rOjnA
	rpYQsL0hwYCGIeIjXPyTlHTViDanL8lKtqkKUzHAC+cHLiOdrjNtsd50MJLWX2+HFl4lsDTP0josR
	4zhLlo1mhLaiZWLREO437kG3xLZHDAS3mfBnYB1HVNep+xpaQgc+bLHox8sXoAQLuYuD/i6SJFCtu
	OptOYUa+WS3Yc4IAFWJq5yzkHRIrt3YiscC5Cg4CmcQwwzDExhpQLkaIjVyzzMr40QsMvpegJTPTx
	659NSD8g==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Lee Jones <lee@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Thomas Abraham <thomas.ab@samsung.com>,
 Doug Anderson <dianders@chromium.org>, linux-clk@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Jerome Brunet <jbrunet@baylibre.com>
Subject:
 Re: [PATCH 05/10] clk: rockchip: cpu: Allocate rate_table before registering
 notifier
Date: Fri, 04 Dec 2026 11:15:32 +0100
Message-ID: <1_PSBflJTnmntnWQ9VtHNQ@sntech.de>
In-Reply-To: <010ICbrATgGeRZaQVEZmbA@sntech.de>
References:
 <20261127192620.3443537-1-lee@kernel.org>
 <179623822878.3767986.14190863098513127419.b4-reply@b4>
 <010ICbrATgGeRZaQVEZmbA@sntech.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Freitag, 4. Dezember 2026, 11:14:10 Mitteleurop=C3=A4ische Normalzeit sc=
hrieb Heiko St=C3=BCbner:
> Hi Jerome,
>=20
> Am Mittwoch, 2. Dezember 2026, 20:03:48 Mitteleurop=C3=A4ische Normalzeit=
 schrieb Jerome Brunet:
> > On 2026-11-30 14:51:38+00:00, Lee Jones wrote:
> > > On Sun, 29 Nov 2026, Heiko Stuebner wrote:
> > >=20
> > > > Am Freitag, 27. November 2026, 20:25:29 Mitteleurop=C3=A4ische Norm=
alzeit schrieb Lee Jones:
> > > >=20
> > > > nothing against this patch, but it's interesting that sashiko did n=
ot
> > > > notice that rockchip_clk_register_cpuclk_multi_pll() has a similar
> > > > pattern?
> >=20
> > Those and the other pre-existing issues can addressed with followups.
> > The rockchip changes are the only one that would normally go through a =
subtree.
> >=20
> > Heiko do you prefer to handle these 2 changes yourself ? it might be be=
st if you
> > have other changes for us in this cycle. Otherwise I can pick this up d=
irectly.
>=20
> Yeah, I agree with that (follow up patches) and do plan to apply this
> patch myself, as there are more clock changes pending too.

too late it seems :-)
(just saw the applied message)

But I guess this going directly through should also be fine, as there
shouldn't be conflicts with other changes.


Heiko


