Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553760;
	b=TXOg1FVLnK/b6IWUGr/WmmAxWzy+roRickSBsdmuNOM5Y9hrDNrYqSPkQNIOhzvzyXNd
	 zHn0wzG/uY1pOrTu1NiuQ3FBn9vs6v+LLnphdqyNUW4rijQmC9lJKWD42iHH4MYTq6i0u
	 NEDemgNkEzap68faTfJJFvHJECuT/jxG33Xn/KqC66OzqPFd3J/I3FKJwqwVf++AsOPdM
	 sEta8KoALh+EzfUX2L5UXLVrjeCaOSZNSZjisJCBd0N+plIb4HK6jUm1AFyQnkZcvfOQI
	 34New3YkXWeclQksKfHBO5ybOdbM1/f9wR9bYMaliU3NZ2bUh9V8O9+jCzmtWDa7PXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553760;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=zHZHGZGzZq6tanjT57k/tS+Orn5X9pYaVcMz0ruGv2Q=;
	b=2I6Yz8900lgGbww3UbZYSBOYz0ltdVSc5woNGRcspyH2QQgCJ9CeGaME/SFuwIlN1VMd
	 jjEsY70VjfK3vXNuAjILpMCk8cBqHPbzh0NwqdeLR4cYvvT6wr4fTZfTlF4NTcwR71NFN
	 3Hn8feZ0VUzjUszXk45Tl9Qxvpg0Hl4wRN163U2fWjuXeIQJWJGqLPvllTzJjUkASu/AK
	 5WCsI9ReLG8IuDBtMIhmOnK4rDUKM/5Yz00rbkILxfOE4OPDPegnCdNAdBrHHud/GfBtH
	 0H8bv3bHu4sVHzKuquAzhiMjKzZGkrS9bbTqU1QMZJXH1XJe/simhcDgJfWivHQ323A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BirzQhKZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="o/r/HGeF";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811A2606A335;
	Tue, 29 Dec 2026 14:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811A2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BirzQhKZ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=o/r/HGeF
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798553751;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zHZHGZGzZq6tanjT57k/tS+Orn5X9pYaVcMz0ruGv2Q=;
	b=BirzQhKZELsJwH+1HuTJ1g8giXOpDt7LD8Q6xPUjlrJ5/huTTlWlJ419eZxFnbABDwizxd
	6vCQND1DE1wzV9MkEPMYl4idU3QLRRvBbi+4T/HSuWj90t0ZzKWtmKF1RAxOUpfbeZgVOm
	akDhu9/LGf8YVzXCOaeP0RYEUXzYFwAdijxUPf5+K6chrIFMnJi2k3/7jG4AKhrYRzICYa
	CqsuTMj0Tjv8OpmlSv9X77RKawxqO/UZ5OEgKhzSQeYzVRAxZaD4cbspr+Tf48GdHKLC+O
	pp7OYLtIH3lLL2CUwSJApykT/V7TYvEGklkaA5lT+QWCDAjiYirwr78sNLiQmQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798553751;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zHZHGZGzZq6tanjT57k/tS+Orn5X9pYaVcMz0ruGv2Q=;
	b=o/r/HGeFcRurR4NmqcEmeH6g7Re7HF+GyUoWMEETENzMYir+X7nJOEnJ6NK5A9U9v13jAp
	isNGiTSrIG33q1Bw==
To: Imre Kaloz <kaloz@kernel.org>, Petr Mladek <pmladek@suse.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Sergey Senozhatsky
 <senozhatsky@chromium.org>, printk@lists.linux.dev,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] printk: Don't warn about the flush type on !PRINTK
In-Reply-To: <20261229124709.22503-1-kaloz@kernel.org>
References: <20261229124709.22503-1-kaloz@kernel.org>
Date: Tue, 29 Dec 2026 15:21:50 +0106
Message-ID: <87o6a4p3zd.fsf@jogness.linutronix.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 2026-12-29, Imre Kaloz <kaloz@kernel.org> wrote:
> With CONFIG_PRINTK=n, nbcon_get_default_prio() always returns
> NBCON_PRIO_NONE, so every console_unlock() ends up in the WARN_ON_ONCE()
> of the default case in printk_get_console_flush_type(). With CONFIG_BUG=y
> the kernel is then tainted after boot, or panics with panic_on_warn=1,
> without any text in either case.
>
> Return early from the helper and leave all flush methods unset, as the
> default case does. Returning NBCON_PRIO_NORMAL from the stub would
> silence the warning too, but would send console_unlock() through a flush
> loop which has nothing to print.
>
> Fixes: 6690d6b52726 ("printk: Add helper for flush type logic")
> Cc: stable@vger.kernel.org
> Signed-off-by: Imre Kaloz <kaloz@kernel.org>

Reviewed-by: John Ogness <john.ogness@linutronix.de>
