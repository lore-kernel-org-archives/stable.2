Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015420;
	b=jHLrPKt5B2mTueMkGEZmK/DyevZYmnzr3gC+ofyT/e4hzegIn3NSkkxdBU8LRqg9T78U
	 gH8tEg1Ivj6VCytdyH/Ohb5W2CtpHtYybO1ceSrSjkIT06qBIxwGXDLdu+zEi+kM3zStV
	 UoFWFCIw+mQbCy7i/p6hGelzH0rGIZT4qabCrY0kPdISNYYvRiPlJPyIHw91gHkIakn/2
	 aoVTtgpjsfqMzdALlTLNcBg89FFvX6wFR2SOY1t4nVqbIPggbnOBxLgTml4SXbbftViPE
	 7ATsZoRBJn4ic77vR3Po3XZ8PZRAL5+04uH2KyN+3rsYX93ZUfqNLVLay6gVBrQ5tnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bdpyP3MQZibySCMMDGJ40VG7N5pz946PkzW/PTnDAUo=;
	b=wwTuvo6sDnKSn+zxN37ibwrjtgYbo50OZKzu7HdmBHKRF9eG3mZrI4YvvlMhkzn4avAl
	 l2St/DRWsHYaqBwCwleaf6t9sd8emQ3BOYbisGt3iE+ytTB0GncdnRKvrlTPnETZKJ79v
	 RjQFEDm8dpDHYAxaKiJUWFt2yPYjcIwzIKnPAyEaGHolHdhoV27NnglnUOHmfgzoNyzZG
	 mshjFy7GaIkUMNaPrabJ14QBRND0w573vPXIHLQBtxPFfTdCHd17jVYQDhDxXxf1GeZVc
	 rwubErecc2MfZIyoZ00uIv9pL1zmr5zww18Hag11WMkKh2GOa3bvcI1KWSU3xhUvTAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/zPiABu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6017E606A32F;
	Fri, 11 Dec 2026 18:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/zPiABu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 749D11F01564;
	Fri, 11 Dec 2026 18:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015420;
	bh=bdpyP3MQZibySCMMDGJ40VG7N5pz946PkzW/PTnDAUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i/zPiABuvJr9S2QzfPi5IS/kfpWATjEL0IathCkyFywwyH96z5BA4WZOuytBpmhUA
	 yM2CSMbnbtVh02qRy5bv5vmrlxFu0tlpQ4fwyPDpdNNHkpQaqYhPmsmNJmCD1QUQK/
	 ob2DMHYhq9qqgcfGj7WToagU6qV17bemS6dkytr2GZxOVtKbrW82Lg/gr0ztxHxM6Z
	 x1H38aTLDHVDYfzZTWZDMeAaYZ7P2x9nnWW+Ds+WlpaWIY91hcGw1nyOZ/8V/kqn76
	 8jUCUteXW4HAXCLhtJRzbjB7+640MYAdnAo8BLo/zzt465BGG44HWPR6k2WjdDs9sq
	 bD9S62ZpMKDiw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Johannes Berg <johannes.berg@intel.com>,
	linux-wireless@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.18.y] wifi: mac80211: only operate on TDLS peers in the TDLS code
Date: Fri, 11 Dec 2026 13:56:30 -0500
Message-ID: <2026-12-11-1-daily-reply-0016@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-tdls-618-v1-1-5706459a27c7@certik.com>
References: <20261211-tdls-618-v1-1-5706459a27c7@certik.com>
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

> [PATCH 6.18.y] wifi: mac80211: only operate on TDLS peers in the TDLS code
>
> commit 6f0a100df8539ce90f37c14e1945f396ca2410bc upstream.

Queued for 6.18 and 6.12, thanks.

-- 
Thanks,
Sasha
