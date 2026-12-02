Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219346;
	b=oJfzhBaP2pfM+0RJQdOegaIev7QRtEV4O8+yBDKqGrPwF1OmhdmSUQOiylpzq7Xc6JLB
	 dj8aknBkBIYiHWgGt8nKKYKgEV3e25i4XVVfRhRpmiXNOxtPYYHKKzNKbLCcuL7n+fQ3c
	 GPydClF5VZyPNXEV/MCo5R/W65bWM2noE+4XBvP0MJS4nScHUvXbQ0rmWNFwJyskfAjdK
	 YYGgAJxrv93bzZ2GruLgf2hn41Ge075oUqNubZp3kXPzjluUykiHYWLj59uOI3w0xNm/m
	 fi5pG+DZN4isyL7SE3ns1f0xF/PYkuSQhOHOWhF+Uqe23pNm+32Z0qYQHDLqOeJ8HoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vDW6Yii/iYRkWoISz2HU8048lnYoiS+MNQWwJAKoCYs=;
	b=qzmhqhYqplvmme07wXxFrSUkB/V9mphutGwKqcUza85McaYK1/sAPRUE7OPM2UkhFqvY
	 eB65f7HXg06egBMMivPbUmh5a96S6I/NS813oJRPgRq4pU8exhcQRbOGW0KSa5PIWy5lk
	 oGob61c8VKw5kv4qhWjgIXtmx3d15hX1hpnX3Yn/v1OwUNvB5UifBe3uxWE1jVAKC9Fqb
	 WFlIONefxhFfHbQxrzW+5NgeTXGF+3uBg7Eh/yBVB9ii279Cc91bylg3kmHrp5g+fLnAy
	 i6sARR10j5g1Q4kMPktr+aZ7x3zPUubFP+2u0ydLNzjBYJ5DVPm7NFB3UCXkZiuDRzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGxn3j5W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32108606A32E
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGxn3j5W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 446991F000C1;
	Wed,  2 Dec 2026 13:49:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219345;
	bh=vDW6Yii/iYRkWoISz2HU8048lnYoiS+MNQWwJAKoCYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mGxn3j5WLTYEZzPEfj2dTl7F0y8tqrh4wmqnY01nGsUtHqkuJzo+AjEW4/0ASEhdd
	 6h3lTWvf3vKlN8kp3zuVbv2+fbT+HYexIpqaNcCF6D3tS5juvlaO+Dw3lUImNZ1S1C
	 cijAKkPhVavgKqZphJpJnv+1QryXW7nAT5sMp62E43teyGoNiS+oFceCRkIwP4MJxw
	 ppaFN2lgiD/SoNzzPTAL+PO0LGMVvVtWaBIQxMKQ8V4KCfLq1WfKXiHWRfu5uiexOR
	 q3y5KmoUQC5t5uazBy85z62L0kN7VYp33OSLoaQLLxgNT5/lpVACr6EK3BwKiGlTSz
	 150sUrMgTlArQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>
Subject: Re: [PATCH 7.3 0/5] Backport of "mm: limit pagecache folio refcount"
Date: Wed,  2 Dec 2026 08:48:24 -0500
Message-ID: <2026-12-01-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130130150.389514-1-pfalcato@suse.de>
References: <20261130130150.389514-1-pfalcato@suse.de>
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

> here's the backport of the "mm: limit pagecache folio refcount" (or part of
> it) to v7.3.

Queued the series for 7.3, thanks.

-- 
Thanks,
Sasha
