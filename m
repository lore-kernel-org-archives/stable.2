Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842158;
	b=NSOizo1MfLveQ1ZgreRTEGKuzO8YUIM28iET+vp5Cep5tCn+OSHGcbNd5mr3CY0myzUi
	 485/olUE3YqKsyoTADkxAsWC84w4GeHa56qVcCQoauCqgtViMWXQgaKVK4A+zIohBUcXK
	 KU8CLvTUVypdbZ/3YKgi0xBwLv07X3LqyML+r2oHMH9ted9Ikpr3IAgoywhzZav0//js0
	 yNTXzGfXc5rkAehTpqr4uIQa5Ak3wJn9qggXq5pXxlEENaiq6VncBbwoDKfQYewWnb/5k
	 VCmWnaI7Emyro0+6C1i9KdKcDypK280qhKIyEO0EfakUXTOJ4eII/SdsAIed+3zO/hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842158;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=veOr8eSS2GHraQp+8UV1uTT0auIu6x9lrnYOJnoSkhg=;
	b=H5qp4qPFdnm2EAv9+8T/xqAH1jjUs5SFojuMteXGeqMQpnLHCPfsABlIvANNYMxp2Gk3
	 xS7xdWNi0Y0PG3dw6rHiu0Yr4NZO5+olE8ycereubJcYqO5ykIrBmVTJsLmTi0oi6UiZu
	 +vbrm4iBxi0LRAC8QbtG8cXxKRFiKXi+Dn1kcN3ESeyqGdjMzD/k7oAi5UwU3LQg+sbLV
	 M2kR/GftPAeg9NAeIRbkLbvKm9V8PWGisbW0D/W5+eqhZ1er3QQAREQwXPNpzwrLc9gK7
	 mhfphKnmcX44SM6pXmG+QqpT9yK/LYYyMXAtU4G8ikqJLI8NIE1V4kQJGJ3cCV2If6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTKxOkHg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCD9606A33E;
	Mon, 21 Dec 2026 08:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JTKxOkHg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6251F000DA;
	Mon, 21 Dec 2026 08:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842158;
	bh=veOr8eSS2GHraQp+8UV1uTT0auIu6x9lrnYOJnoSkhg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JTKxOkHg5JWIwelEoBVn4dd+ankZL/F/zDCxK2j09JVZ+Cv7PguEad0YNqZOyS+kL
	 U+/PphVCha6WJV/j9Jy2vLb3ZWzykEGznnKPfhjj3/HAYh5jFw2GJWdPvlMH18aSgm
	 wZsbpeDMHsPn/ckTRRVBCo1+dMp/vYj7CEAO5FKjwuFN94OX5//VMuZU7G69kkRuNy
	 9/LnpxqNYASj81yn/HvOl2aXj+yqIAM/RVZAaoldtLvJKUbhsTVSqLc7PsnWr0VrxP
	 UrgaUnn2HcJnjXrJgms9PcWNyrWvd7MGl5X6gzUUDWIIp8i9pC/yLNqhesrgc/m/St
	 y/n/8723g21IQ==
Subject: Re: [PATCH net 1/2] net: dsa: let a longer ageing time take effect
From: netdev-bot+sashiko@kernel.org
To: ms@dev.tdt.de
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, jiri@resnulli.us, f.fainelli@gmail.com, linusw@kernel.org,
 vivien.didelot@gmail.com, john@phrozen.org, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Mon, 21 Dec 2026 08:35:56 +0000
Message-ID: <179784215684.3147.13958373515770006068@kernel.org>
In-Reply-To: <20261217-dsa-ageing-v1-1-d6f460b1b42f@dev.tdt.de>
References: <20261217-dsa-ageing-v1-1-d6f460b1b42f@dev.tdt.de>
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

- [Low] The driver-impact paragraph of the commit message is incomplete.

--

net: dsa: let a longer ageing time take effect

This patch makes dsa_port_ageing_time() store the new ageing time in
dp->ageing_time before it sends DSA_NOTIFIER_AGEING_TIME, and restores the
old value if the notifier fails. dsa_switch_fastest_ageing_time() then sees
the new value of the port being changed, so a raised ageing time takes
effect right away.

> Drivers get raised ageing times right away again. sja1105 reloads its
> static config on every change of the ageing time, so it reloads again
> when a topology change ends. ksz9477 refuses ageing times above 1785 s,
> so a raise beyond that is now logged as an error, where the shorter time
> used to stay in place silently.

[Severity: Low]
Is this list of driver effects complete?

Several drivers leave ds->ageing_time_max unset. For them, the core range
check in dsa_switch_ageing_time() is skipped:

net/dsa/switch.c:dsa_switch_ageing_time() {
    ...
	if (ds->ageing_time_max && ageing_time > ds->ageing_time_max)
		return -ERANGE;
    ...
}

With this patch, the port's old value no longer masks a raised value. The
raised value now goes straight to each driver's own handling.

For sja1105, sja1105_set_ageing_time() has no range check before it writes
the value into the 15-bit MAXAGE field:

drivers/net/dsa/sja1105/sja1105_main.c:sja1105_set_ageing_time() {
    ...
	maxage = SJA1105_AGEING_TIME_MS(ageing_time);
    ...
}

SJA1105_AGEING_TIME_MS() divides by 10, so the field holds at most
327.67 s. Take a raise above that, for example to 600 s. Before this patch,
the old value of the port clamped it. Now it reaches the driver directly.

Wouldn't __pack() then trigger its "Cannot store 0x%llx inside bits
%zu-%zu - will truncate" WARN and program a truncated MAXAGE?

The root cause predates this patch: a first bridge join with a large
ageing time can already hit it. But this patch makes an ordinary raise
trigger it too.

Two more drivers have their own -EINVAL limits and now see raised values:

  lan937x_set_ageing_time() rejects secs > 7 * MAX_TIMER_VAL. For values
  that are not whole seconds, secs is in ms, so the limit is about 7340 s.

  a5psw_set_ageing_time() rejects msecs > max, where max comes from the
  clock rate and is days at typical rates.

These limits are high, but a raise past them would now also be logged as
an error.

Since this is a stable-tagged fix that lists its driver impact, could the
paragraph also cover these cases, in particular sja1105?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-dsa-ageing-v1-0-d6f460b1b42f%40dev.tdt.de
