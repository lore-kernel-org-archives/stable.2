Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663522;
	b=FnnrXnZcBxgA9WDHbm5rTM0cID8u14P0SsJRXEFW1k7JYUIYpqmBUME5gAbRRvFOMZ2r
	 J8ylN0t5stI0C2t3oQlW34x3JrMxMxwTEAqHK0znThPTBUWS3s5wrIC2IWChprqXMFEiQ
	 xu5LvbAxTht6UBGWJSBptW53PXbO6+i9xmeiURvh6R85pLUd408LS3B3LgXy6o0Fj6cUh
	 pae5sHZmE6Ut5+nahicXGC3SOAqPC5sioitNrJ+vt23Iho4rW9p8maomlEvZhIuZxUPr2
	 3oEduvYmRD5zZeqAnrF1pF/O96fy+hZvZ1zw70hlYybpOYzZ1c1PQsjLicG4+Ha4bKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CKJPVRywpP7+937+6RU0jQ0TY2AUHhXtx1k8QDZ8CsQ=;
	b=iyyoclniQ3WluG5J8azxrx+WZjxMgGrvQyErmRwVHFIiOghKy6wFRLDH9olocCU71gMK
	 IwtfFTuAPnyjfvIQVC1UNSSP4PFcbkZOJYTZkgUBbe95CzhlfGm8CaWDts8DlJotuf/rq
	 HgknKUVsSbZ4iKJWfZ14mWyvbIdgFQbdGvJHv4KNpMhfjxYvlSEoVaL8PWYmmpPYe4DoX
	 eDoimj58mQ773qWm0nUNdMNJFj8ShNnVoWIxECLj0OoNdYXOa/31CgPAatlaRNvbM7Tyn
	 dF7mVjKFjIN+vw+j4ZZk0MMHNAxXMS21F7OQSe95uyFK/JopPFwLSeEGJ7yyPS0MpAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPERUsY4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680A5606A683;
	Wed, 30 Dec 2026 20:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPERUsY4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C2FA1F000DE;
	Wed, 30 Dec 2026 20:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663522;
	bh=CKJPVRywpP7+937+6RU0jQ0TY2AUHhXtx1k8QDZ8CsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RPERUsY4RuDNQ0HtvqaDXcrJruNNCnjZiXQFs/ckHL5aJrah2hpyc84tj1uu5SIVr
	 L4/4l5dw33DFmU0QJHVOVqeRRaMUOXev+MghU62BQdMwVIjY4tS4v/+ZEKVD2z8UDh
	 4RRDytRK6SQkNPppcpDJ1ICyGXiogiOkCh309y4NY/gvLz9U3OE0S9eL6w86k3Z9Yj
	 9VlT36C7WHEW7eOtk+e3RZI67DWa6ZiO2hhb5P2JaYfEbAusdAEHVISOfb45JI9cdG
	 bO/cpIIyNi4Gr/BX64B9tOyJMNtPFxWIeqi69OJ1VUjgsewv/hA6qlLPTrakdS1hjw
	 TpuktnbsY+TLA==
From: Sasha Levin <sashal@kernel.org>
To: Augusto Cesar Perin <augustocesarperin@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org,
	regressions@lists.linux.dev,
	walt@mckelvie.org
Subject: Re: [PATCH 6.6.y] Revert "wifi: mac80211: chan: chandef is non-NULL for reserved"
Date: Wed, 30 Dec 2026 15:44:49 -0500
Message-ID: <2026-12-30-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229024424.981-1-augustocesarperin@gmail.com>
References: <20261229024424.981-1-augustocesarperin@gmail.com>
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

On Mon, Dec 28, 2026 at 11:44:24PM -0300, Augusto Cesar Perin wrote:
> The reverted commit relies on commit 0a44dfc07074 ("wifi: mac80211:
> simplify non-chanctx drivers"), which removed the last caller passing
> NULL. That one isn't in 6.6.y, where ieee80211_chsw_switch_hwconf()
> still passes NULL and has been failing with -EINVAL since 6.6.97.

That matches the 6.6 code. With the NULL still passed, a channel switch on
a driver without channel contexts fails with -EINVAL.

Johannes, this is a stable-only revert for 6.6.y of
32d0b58079ed ("wifi: mac80211: chan: chandef is non-NULL for reserved").
Could you ack it? I'll queue it once you do.

-- 
Thanks,
Sasha
