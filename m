Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598392;
	b=oxKV3N3kD29vS1vdTDM8MZ+5iSFXdBVbjQkvZ0xPGNgvxQT7x8B/qb3zUEtaNp8wAONs
	 uPqTukf0kDqgjQfAhAtVapoOnxE8PHg3bquRrNtDcVg1aiOzancGb5BG4BpLPyNMUf2DI
	 gpV4ZOZ6HpGMlep0J0/mirHWFyaVFckMgRUoEivhQ+52jK6t5/eOUPGRFYH4wyHks/X3g
	 jdcXnPEc4kk26xELN575PlJHONWZvLAnP3hSdBXTQAtxNBuqdQEFdvqf0bC9qFp54SfWo
	 TfwlmBEiMHpug8h2bivs+cfTVcVUnjoUIx9K+winLhPxesFne4RoLxrr4A6odSbjo8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598392;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fkYPtrh8/s0psWJZO8dwSrkpXiWcbWMZYHSUEgNAS48=;
	b=O9qRlL0mKc0o3X8x5StEga9WnbRMDTro5AwffdKCcYBR6Vm5r2GfFM2H4+3ZO0tMGeBV
	 g4d3OH6+i0Pb8Gfws53WcbcPi0kD+XWnguUrVC0Mxo3ExNGOT8UR4ZC8Lx2LxDEHGvr4t
	 bheZofGYan+9IqSGg2NZrrcCQ2G1vvhZMZq2Uz1gaaa2BucrTXgwZsc2rXa44w5Sfx/JX
	 Xx9+43yZuLW37eQ4QEck3wbQLNiEex2JT5qazIypDR4Dc/FCKEWEiNFTr2LSglVPmA5yy
	 /YxFoSZUxzD3Wa3cPCbZ1GKo2cJBfn2C7stdE5/9CCTVEhTRHAJ4EoFWeWRnYEbxAwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHeao6Sw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AF8606A68E;
	Fri, 18 Dec 2026 12:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHeao6Sw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3238D1F000E7;
	Fri, 18 Dec 2026 12:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598392;
	bh=fkYPtrh8/s0psWJZO8dwSrkpXiWcbWMZYHSUEgNAS48=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hHeao6SwMUk2UVuYEHTRfGOlGL9lD+7sxHOjvtG5hTHxx4TFEH01jn1ugGKxLNiiq
	 UkCR10wbp7lik51mC07FbM6aFSITo8HGws24eH+FzDZ2haA8oN/GQufYvb9hAwuCBX
	 JReRtxJeMPRRv+WZv06NELsTQQiHonYYCrNzbZ/ytW01uhnDaYdU85uj5y95k4ma3B
	 Ka5x8KXjdEt4Uh9G/WVUURLX8AfppTi5c4dXsdmoxT0aKW5VFEeQFsQhYLbVkM0qLr
	 tIzLRZc9EkAtOlG0iR14y3iAH9UZVa9weUVt1bH64qkxG8/CeboaSjAszCocmTtDG7
	 23BRkIQ6XbVFQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH stable 6.12 0/3] tcp: fix __reqsk_free link failure with CONFIG_INET=n
Date: Fri, 18 Dec 2026 07:52:27 -0500
Message-ID: <2026-12-17-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
References: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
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

> [PATCH stable 6.12 0/3] tcp: fix __reqsk_free link failure with CONFIG_INET=n

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
