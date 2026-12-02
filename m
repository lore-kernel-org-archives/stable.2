Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177274;
	b=x3K/9MMsFs0pEfDJ5ijGMLzYmE12f4NttbIY9r7poRwHiveKGqMi7bwE7oZSgcfriczN
	 aC6kTdnJnndSnfw5oM8AFHADXismJVyy/5MlaIZKHuU/xPzsGs8GzFvMWYKRCo3IBn0FX
	 VZWX2D1t3QH+gxmED+iPIDByBgTA4G3/kvWuBUNMfldVkAKenSt3xA8kWZISr5Y98c5QI
	 KOrSNH4RiqTfPetdNe6nqJEpvoHGOojbooerFNPgmCDouPK+oEXFf/wJlRIWGHfPFITJt
	 jXiG+C9EV6C23x0VLOp+wUNI+dLZXLt1cThjq0QlFyXpH98rNVDIK78SnA0RQWYHaMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177274;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BFsJTO8V0jV8hD0VWzk5g0a1d34OgXzjLgccwhQ/ylc=;
	b=EaxMvY/bbHaKzxpmB3Soa1ef9zZnY2Hngh4UnJ1dfuR+04tQtMpXqckQgnNqKp277TB5
	 hvFPXa6tNDG9VWVodqecAbl4klLscpQKZl5us0fJvmdQa8/xgmJV90/XRyRoa/cNbwShc
	 Zp2gNieDFtzMLHQ687vJQvt8aB01OKkeNne0oMJUsy6c7hA8pkL7Mne9hsDGgpb9J9vrK
	 FIKTymRDmZPSHtshManLFBIqBD/iLWd32V3PdX681Fv1n1Smgt1iJyfoj6JqLWwWJFsnz
	 V6JCbPqtJHO+UwinLr7bGlpRrE3kuRhAICbsCdzAYmyZZgXakLTNsM18P+rMLGnh4oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQZMi6et;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488E5606A31A;
	Wed,  2 Dec 2026 02:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQZMi6et
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601A51F000C1;
	Wed,  2 Dec 2026 02:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796177274;
	bh=BFsJTO8V0jV8hD0VWzk5g0a1d34OgXzjLgccwhQ/ylc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FQZMi6etMzRDbO6xD0Y9a7WiZzy1MwWWITlQ3cb6dxw9JR1cz0RRhCAX4oqT8OIe0
	 aRaUZ/AdLjHnocsN53tTN+kBU5iTEE9cbniYA75xB69rRZuae6gny4mGuFlQTv/nJI
	 nfn5ZqZiq9o071shDxkJRch7EYq51mDXM9rPzHnXbRhMS019GQ8PB4E0lU/T6jxQCG
	 6N8n0jNw07pR+M3Mk8fpPFzcE5OOveRRhGqBWdHWOf+uwjgr2F5GA1YfwlSFTd7qk7
	 TIja978MErE72ngQWMF/9A6FG0U7hyhruGODpf8KSN9FMvm+geHZBz9O/BwjE2KUde
	 cpH+EnwfO+Uhg==
Subject: Re: [PATCH can-next v3 1/6] can: bittiming: can_calc_bittiming(): fix
 potential divide-by-zero
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, socketcan@hartkopp.net, wg@grandegger.com,
 davem@davemloft.net, kernel@pengutronix.de, linux-can@vger.kernel.org,
 25031212351@stu.xidian.edu.cn, stable@vger.kernel.org, byu@xidian.edu.cn,
 wencheng@xidian.edu.cn, kuba@kernel.org
Date: Wed, 02 Dec 2026 02:07:52 +0000
Message-ID: <179617727289.3142.10542530065267570578@kernel.org>
In-Reply-To: <20261130-bittiming-fix-conversion-v3-1-e61f92dc76d0@pengutronix.de>
References: <20261130-bittiming-fix-conversion-v3-1-e61f92dc76d0@pengutronix.de>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message is inaccurate about where priv->bitrate_max
  comes from.

--

can: bittiming: can_calc_bittiming(): fix potential divide-by-zero

This patch fixes a divide-by-zero in can_calc_bittiming(). The 32-bit
product tsegall * bt->bitrate can wrap to zero for a bitrate supplied by
userspace. It now uses check_mul_overflow() and skips any tseg value
whose divisor would overflow an unsigned int.

Closes: https://sashiko.dev/#/bug/linux-880c95de-8fd9-4e53-8531-985d9b140f44

> priv->bitrate_max cannot guard against this: it is populated from the
> optional "max-bitrate" device tree property, so it is zero for most
> drivers, and can_changelink() only consults it after can_get_bittiming()
> has already returned.

[Severity: Low]

Is the description of where bitrate_max comes from accurate?

of_can_transceiver() in drivers/net/can/dev/dev.c does read the
"max-bitrate" property. Several drivers also set the field in other ways.

dummy_can, the driver used for the reproducer, hard-codes it:

drivers/net/can/dummy_can.c:dummy_can_init() {
    ...
	priv->can.bitrate_max = 20 * MEGA /* BPS */;
    ...
}

at91_can, flexcan, m_can_platform and rcar_canfd copy it from the PHY
transceiver:

	priv->can.bitrate_max = transceiver->attrs.max_link_rate;

etas_es58x sets it from static values (1 * MEGA in es581_4.c, 8 * MEGA in
es58x_fd.c).

The ordering argument still holds. can_changelink() checks bitrate_max
only after can_get_bittiming() has returned:

drivers/net/can/dev/netlink.c:can_changelink() {
    ...
		err = can_get_bittiming(dev, &bt,
					priv->bittiming_const,
					priv->bitrate_const,
					priv->bitrate_const_cnt,
					extack);
		if (err)
			return err;

		if (priv->bitrate_max && bt.bitrate > priv->bitrate_max) {
    ...
}

Could the paragraph keep just the ordering argument, or describe the other
places where bitrate_max is set?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0%40pengutronix.de
