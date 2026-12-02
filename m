Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219348;
	b=rpy56McvLH42mmCVZkl3l//LAs7iZwIeMuyIqP6LgSqegmauLcKb5otYPvOHSfnV30ad
	 I1sJ1IpoEx53CO4oLAhkZnnMlzM09yqfa//8jbsyL3AU9DxjklpV6rakXo7pf+5Ya4utI
	 QQfcBr+nxGu3PowZosFRpSOJcG+5BBKI28CswtJc5lDv7j6rDnxeX4jQrie/MxiidJy1a
	 O1d2yQll7QyZ4hqU/SRi4dUTX7gP5t9OfFb3C96SssyGRFtmi0H50AlW4KnCZINQVVT5k
	 86VVZIZvDlkwRWlZ027s5/WUqnEUZPw96/mtvSGBzAU7fqH1eczWv/fXg8Ab/01knfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RxD5jDS6gPOEEk6U3vjnz2ow1ueSJDnnQvuK2IZo6+8=;
	b=tv8AzdydTPmliPnhbBGCA7b2WskSr+jvRcomvZgH0lAsWaV4kOh9c6fLN1tnDKSUayEE
	 h4M+TSgE9DYxXDUxiPcVKd20KiZGzW2OL7ury9WXqbO+YzrlfeakSqOqSxPBhwI01Yb4a
	 WV+lBZmWr5fjhJjG7G7X4P//aStZbiZ8fqWpvA4dYriF2b0tIF4h59ch8umJNeifxqyYM
	 rliUztb+N2zbkXt0F80wwl1GHPNAxTq6oeT9Q9zRHYePcMxNYwB+6Sv9IjbM/y8xX4MwO
	 9Ax5QEEEJT8EoL0OEmKRmHjouvVBSh5PlpPZFLbkDnYirEvlu6r/hlJjZxZ9LrhytxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQJnUm+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2304606A33B
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQJnUm+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90B6E1F00896;
	Wed,  2 Dec 2026 13:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219348;
	bh=RxD5jDS6gPOEEk6U3vjnz2ow1ueSJDnnQvuK2IZo6+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KQJnUm+KSpSv5A5sbv4JWshJ4DxgRd+evP4K06G1j1ismfR8GzJ9Ui/9awulCM4fn
	 XNr2fC4d54VkG70efAUk2xK1cKcZ2yH6IClYd04ltNLIULeSyMvkU32sYkecE8mYKG
	 zj6tv7FFmP2HXh58GdRBVQY8x/8gu4O2KgRGmX8Ga4gLzumilY1fpcsJQPRnTvojoh
	 t0Q5W+D+F7uxjss48nk5JbNlKX9Re0hsvU25FSfVDJda238Hs/TxlA1ug9Wb7+NwpH
	 xYqcWawTaKYgNVGXiq4dcDQo5SNcTymWM2scxGuFdagAhjsOOLckPIzLkv5fNC/N8o
	 qJSEe65q157Tg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	david@kernel.org,
	Pedro Falcato <pfalcato@suse.de>
Subject: Re: [PATCH 6.12.y 0/6] Backport of "mm: limit pagecache folio refcount"
Date: Wed,  2 Dec 2026 08:48:26 -0500
Message-ID: <2026-12-01-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130132456.391567-1-pfalcato@suse.de>
References: <20261130132456.391567-1-pfalcato@suse.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> This includes two patches which are dependencies (not present in the v6.18
> series).

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
