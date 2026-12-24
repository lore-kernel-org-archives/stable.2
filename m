Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149071;
	b=si9Nn3829l/iRqzjLuJgEVlMK0ofHV0w/RG/5tAxd0SuPdbklyfWOyM9xgleH79K+IPr
	 COAFUNc3NRaouA3JhDz6+Y1XBFiyZum5PjFVM4mV2l2OQLZLv47n5NOVSgo1NPVRP5wJV
	 6E0LyWIBk6IjzPzfp6VcSkQkwAW/0oTorpep9E8Yo1VdOdtUQX7DPdvm83irCqBMD9CU0
	 RuIV8qXPw8mYXv3QWQONyJIZ4OWQOVZy8w1oLaGriNf0OE5mu7sgxUfmVqoca3OTnnuRI
	 NeArOHsC/or9+5ka5Q9onhsyy0iOrD2B6R6iePPx5Fr88t48tdLFBFRopEiAWeKIG+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ac/vnSKCxnRvS/DU9UFGv+S7VoerlFXyXLp+ZKuYq1E=;
	b=buShRZozhx2nCG8eh9jRcg09jRPhFlwea4Ybfr1qJSs1FBwnURFkgNfTzpvIvhUobACY
	 q6EeCsAresgKCiruZz2TM8UbO6s5yAf4LL1YI6b3O/vYIFVkbCYAan8d2eVvvb1IOxgGz
	 guzV1ug7VF3gnF61sdukM9bk9JgOLrLQWMWvksuE6gk++k5wez04qmRhVc09fCldP1UcJ
	 h+vrxUDIG2WKrA7XsSDaKVs8Q+bQCgqLfRcy38oSsJWsN8MWKBpw/SluynN42YjMC1f+g
	 v5vNyRPrxn9M/ABCsMr8ofAmRW6RTgotOQKEnzYK3gcLgO7haCjsQVHBtMy9+nhL7Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFZLaof1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5258A606A31A;
	Thu, 24 Dec 2026 21:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFZLaof1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9EC71F000D9;
	Thu, 24 Dec 2026 21:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798149070;
	bh=ac/vnSKCxnRvS/DU9UFGv+S7VoerlFXyXLp+ZKuYq1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nFZLaof1jEXhAbiwaCpFOziTnEqsgxw7Fz+zxNE+Y3ioNWl6+JxWDvNK5lfpQwnyu
	 TwRoGFfgLchFHgW+SZ1Qc62uS0K1u1Gli9H0Tnc4KgdOImdhAeNL+uIVlDum3cEv1t
	 P1tznqBr+eGxxa/ipSzvwFz6h1jXP7/38hso4Vt1e1Cc8U4Osjia5uq0xZ14yVMJUy
	 bej2JYFQ/POxCgFOkQsOJmJ0RS3e/olDzBUysCqsE861CU+9coOl97PurDC3CBv+9O
	 aP9347vEQTK46QMWT7LoZJHQK2NnfIGFyrkF4oJ2x+nzZcsp5tdQ7jLa4ezAmIHJZT
	 s5SM14vbr9gGQ==
From: Sasha Levin <sashal@kernel.org>
To: silverducks@altlinux.org,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	netdev@vger.kernel.org,
	Heiner Kallweit <hkallweit1@gmail.com>,
	nic_swsd@realtek.com,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Subject: Re: Request backport of commit 3dc2a17efc5f to 6.12.x and 6.18.x
Date: Thu, 24 Dec 2026 16:51:01 -0500
Message-ID: <2026-12-24-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223132456.331290-2-silverducks@altlinux.org>
References: <20261223132456.331290-2-silverducks@altlinux.org>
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

On Wed, Dec 23, 2026 at 04:24:57PM +0300, silverducks@altlinux.org wrote:
> Please consider backporting the following mainline commit to the 6.12.x
> and 6.18.x stable trees:
> "r8169: reconfigure rx unconditionally before chip reset when resuming"
> Upstream commit hash: 3dc2a17efc5f9d0a51caa9f63600e6f02e0feba4

Queued for 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
