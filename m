Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692184;
	b=1uR6daX83QL5A/vIREijmxsMYDH2pqgDhVJ1aWPPyGgMQdJzGEqvzSWdEzXGmhSlEf1K
	 AF7YfpOXj7v79O0QdIyzib7gt/NY+BwTh6dOm0ipHTsevl6Q8aq1z8zoWUItkZscI7Yjr
	 irPOshcyie//+qirUm4wy39JimsXWXKLkarVqw961nVusnv556yiIQOATs2ULB1+dp9vd
	 l/8O6SE64XjMoc4iZx59sI1dxUuJuswD4wqeVExqL7CitjFVgYWf/npstj/NF4yHSzyuJ
	 ivwtSY8rZuBZfQhKJXp3mroZyfoyxOO4fVkerM+aPXrmrUWlhCIexbUi8t9kYCIwvpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692184;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=CtBJKgGIbOBWXQ/F1bFS4u8BiW+OxkvIiyNUZUpP9AQ=;
	b=qKau2ONzqQzWv5DLHql5rVOr+P4LuZrvXQT67LHL0L+RXQBXvmYEFI2+ZyojLmBYnhIx
	 6pEek0TMgT+YSfRXxVZoZts2ZUIrhRF3tE1DnlLVwU2su+1uj1BxSkpfQz7gfRxh7WpEs
	 auLMUlrrRALcNH3P55LwSMio4fo9wzErVLiwx3Xu/KweojOp6gqnJVjoLwB+P/jQAmLcZ
	 2QUaGY4RmWTcYT1YrQiEUhX1zR5L/XZZD06ZbpkZWJ2P6Rg3zcaEuCffe73IFPlGdKj5C
	 DpNCrrBkwLw9qXmmNFAK6172RQbFXbbfl4ovjCxeYcstSLblIC/NpsWjpKKOMWMeVrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rempel-privat.de;
	spf=pass smtp.mailfrom=rempel-privat.de;
	dkim=pass header.d=rempel-privat.de header.i=linux@rempel-privat.de header.a=rsa-sha256 header.s=s31663417 header.b=nQHbc6JI;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790CE606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 14:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790CE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rempel-privat.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rempel-privat.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rempel-privat.de header.i=linux@rempel-privat.de header.a=rsa-sha256 header.s=s31663417 header.b=nQHbc6JI
DKIM2-Signature:  i=1; m=1; t=1797692181;
 mf=PGxpbnV4QHJlbXBlbC1wcml2YXQuZGU+;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=rempel-privat.de;
 s=s31663417:rsa-sha256:iHtBmfJ8yzT6eHkDz0kEYtrZ5kBa
   4giaZG2Su72+bMopw7vpg7li+OMfO3/pt/KoNJO8MqXGb0RGgr1C2vbXxzQBQDDXn7s79tKtnx9
   vDls5WpxvyF9wgsSlb6nVmEBGVVo+37qcclesS2VwErypacD5t6GF4vQ4QIgOwrXzdbo9wqBdcI
   iuoDqjlkdzvx57qZ2nd47R+oCIZz33SAfi1YJ8GsB/brWlcuK8r8QTT4Du7dFT0uLoW4QpY9QrG
   UcvulKaGq8DiBW3/QJ9BczOu8URgUP7QIPcJd7D1wdgW2kumzBgFkOwnrxyafCKgPBzaMu4ME4G
   rHrNXYaCoJgmUQ==;
Message-Instance:  m=1;
 h=sha256:
   J/G1kEFDS0bGnW8i2KVgUiq+j0feH2QkHT7A1M8TMsM=:
   3a6j6M33icGrlggkjcZ5DeZaI40o2PGt8a0l7aDGtIo=,
  sha512:
   7kjLmJJ65aATqVDx65Z0DHBzmAu6GMepCYDN8HNT6z3vSlzaSfJjqwTJ6IHWdj6jUsFJN0nLr6OFW1xgzl0dPg==:
   BfPCGVeo3kXtlDnPl4t/613n+iXji3sGLbocS1ev7STJIi8fzkprkW0Ipkw2kP81IzOKVFwsgm0ElwkLwxzmJA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rempel-privat.de;
	s=s31663417; t=1797692162; x=1798296962; i=linux@rempel-privat.de;
	bh=CtBJKgGIbOBWXQ/F1bFS4u8BiW+OxkvIiyNUZUpP9AQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=nQHbc6JIiKdlxND5+jty2D5rg2d9uTtZQyK1qYpSn1Y7kCUqdh6g/u40IXhhDBSR
	 5EYDGymQoSdl4W0t2Dh7QUaNVWMNHOgm8vHWJ6jJ1Gfg8Df8mN6V7Mn+eOHObHvlR
	 a4hK2uCeUZFYkQxYbjTwfi7JXlPBWZ/6Hx887H9f35RO0Lqa5n7R+6Wo+KBocKtz/
	 XSMPWLTKKUfhUGRPb0CPqAiZpyQSuAWQEKCAlt56ASAkrlLvaqgRgIeTmF71MHvN/
	 ngUDNecvFpcvK41MQIsycZfwHdW9Mm6HcknHSXKpI3ArspLjlI8wuhzIQeSQbnEzl
	 L+wcObaccQ765Ip36Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MsHnm-1yXIex44WQ-013R5u; Sat, 19
 Dec 2026 15:56:02 +0100
Message-ID: <762c2cff-4ea6-4ee9-81d7-a5c5ca172827@rempel-privat.de>
Date: Sat, 19 Dec 2026 14:56:00 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH ath-next 0/7] wifi: ath9k_htc: fix a timer use-after-free
 and cut WMI round trips
To: =?UTF-8?Q?Nerijus_Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>,
 =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
 "John W . Linville" <linville@tuxdriver.com>,
 Simon Wunderlich <sw@simonwunderlich.de>, Kalle Valo <kvalo@kernel.org>,
 Felix Fietkau <nbd@nbd.name>, =?UTF-8?Q?Miko=C5=82aj_Pisula?=
 <mikolaj@pisu.la>, stable@vger.kernel.org
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
From: Oleksij Rempel <linux@rempel-privat.de>
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:bpkNdT5uLFpXAKjIKL5/xieraUAp+2P5jTT2HVTStPMfupDnYrd
 he8D4sFfMDCr5CqVrwX4imi0vLFv99Nqd+W1sEJXWif3OP+5S0IM659r/u2Hr3zKN3Clrsf
 K05LwtVxE84dTz9IcS5/44iHC7nvXCzdb1TgWwZS5bdyqnb2zvXddvBKgcRhdkMYyK0TDY8
 5P0JfWle15PFoISWXffyA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:BEsqUBFqNTM=;HptbIzcaAyRQuTo8y1V9TirREEN
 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

Hi Nerijus,

Am 19.12.26 um 13:21 schrieb Nerijus Bend=C5=BEi=C5=ABnas:
> One fix, two debugfs counters and four patches that remove register
> round trips from a channel change on the USB devices. This is the
> follow-up named in the cover of the previous series. The three groups
> do not depend on each other.
>=20
> Patch 1 is a fix and stands alone. A fatal work that waits for
> priv->mutex while ath9k_htc_stop() runs arms the tx cleanup timer again
> after stop has deleted it, and the device is later freed with the timer
> pending. It is a second way to the report fixed by commit 176a947f3d98
> ("wifi: ath9k_htc: fix use-after-free of tx cleanup timer after failed
> start") and is still there with that commit applied. The fatal work can
> also be queued after stop has returned, so the timer is shut down at
> teardown instead of reordering stop.
>=20
> Patches 2 and 3 add counters: WMI commands issued and timed out, and
> frames dropped for their length.
>=20
> Patches 4 to 7 cut WMI round trips on a channel change. 5 needs 4. 7 is
> limited to AR9271, where the skipped reading cannot change the reported
> noise; on the AR7010 devices it can, so they keep it.
>=20
> Testing, all on AR9271; ath9k (PCI) is build-tested only. The
> measurements ran on the series backported to 7.3, the debug objects
> test on this base.
>=20
>    1: with the fatal work queued inside stop by a test-only debugfs
>       flag, the timer keeps firing on the stopped interface. On a
>       kernel with CONFIG_DEBUG_OBJECTS_TIMERS, unbinding the device
>       then gives the report quoted in the patch; with the patch, or
>       without the flag, there is no report.
>    2: the numbers below are read from this counter.
>    3: with wrong-length frames injected by a test-only flag the counter
>       rose by the injected count (same patch on an earlier base).
>    4-7, patches 1-3 against all seven, two alternated runs each:
>       110 monitor retunes: 187 -> 182 WMI commands per retune, time
>       unchanged. 10 passive scans: 1473 -> 1119 WMI commands per scan
>       (-24 %), 2.16 -> 2.05 s per scan.
>       171,243 WMI commands across the four runs, none timed out.
>    All seven: 20 interface up/down cycles per run and 10 minutes of
>       continuous spectral scanning, 199,680 samples, no kernel message.
>=20
> The patches were written with the help of an LLM coding assistant
> (Claude).
>=20
> Nerijus Bend=C5=BEi=C5=ABnas (7):
>    wifi: ath9k_htc: shut the tx cleanup timer down before the device is
>      freed
>    wifi: ath9k_htc: count WMI commands and timeouts in debugfs
>    wifi: ath9k_htc: count length-discarded frames in the RX stats
>    wifi: ath9k: name the register multi-read limit
>    wifi: ath9k: check all tx queues with two multi-reads
>    wifi: ath9k: batch the read-modify-writes of a channel change
>    wifi: ath9k: skip the old channel's noise floor on AR9271 fast change=
s
LGTM, Thx!

Reviewed-by: Oleksij Rempel <linux@rempel-privat.de>
