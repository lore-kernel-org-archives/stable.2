Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015422;
	b=LOE1OS397e8BF46r9YVViERM580/Wrw4Ey9H72npHOjGKO+n+3E+U6WBZVVBYGKtSFTZ
	 1AOP+Lxi+be53ktBRlErnghxPzqgzVBumTc1MYc4me1WRzxZVsRTdG9e1EOVIvv5MST8i
	 wZZ247RGfJXS8c4zdoH7NzLNmeYl0hqftCn8rFr111KyUVtoesT8w1dFNbXwQB3Kj8sGN
	 Bujfpp8/jaG9t2zNxJkqZI5GqrjTrnErRg3pm/RqjjS008FZ8eA0EYDEojFZFKBW4MYgl
	 yT4htl5YO9+wl1Kn6bKKVcCiYzGCnggEPpeASWBk6wdJZA5woifqmqPEKwjP+CkmhpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fekWM2jPTF8i27sFCJ6fHe5yJvs2dyebfs1GexwPhsI=;
	b=RKX4kMGdIN3ipZunXg2CbxL/Pcnt8Y5WCOcd6x4GmDVb9DEiuqi1NDPTXKudRz9swUax
	 3BtWPC010BaJSpTpMwsjbvkRRiG08N0BeLjdn2PvhqMhOaRQLob2nSiN7zHfUhRqUONT6
	 +fHEkk5BDMnVpc09dYdJq+fMI3Blc8UorMbFuj5pepohOPSUz7/teWUTxQ9DhVlu7i6X2
	 D7lLXGkKkhhEB9EumuwJO+5qCEU0468i5d1CMEVg7DApq6crhfX7dJ11GvTHpqcblpkIG
	 xdNehrm2INFHlutpzmdVR2uwZLSlIDpZdi3waA5hU4IRPNSx83jKmi/mDR+4iwvyK6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th3bUj7E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEE9606A31A;
	Fri, 11 Dec 2026 18:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th3bUj7E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E0411F01563;
	Fri, 11 Dec 2026 18:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015422;
	bh=fekWM2jPTF8i27sFCJ6fHe5yJvs2dyebfs1GexwPhsI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Th3bUj7ELRkB91eS8x6/eBSKN233c1OkQLYRxS1WOIFFIQJI3jUsKit8qXdkEQUFS
	 HmhFxF425JrKZ12RSnm2cn8PxkWlYn6Yr/ur/PNvuvblKZsByZvwPNYgcKKsmfqyon
	 GHoQ1/YZlYiK2rgyUI2LStldyLHNDDEwzHkHYQNgeiqvrfatI/NHdnhCH9uGWKMvg7
	 sXWJ2zpO/jsxGzIW+E190ZtiLjJc794NK1n3uKjJNtkJ1LqESuL5zdhDnySNWj/V7m
	 dMNNr7uOWu+BIOhbCF41iBT5XUmQiMzWujHAu1tjbElQ0Wsl1BN2tU/OTchCOX+X7T
	 uQ/WxSiC8obWQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	linux-wireless@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] wifi: iwlwifi: mvm: validate sta_id in BA window status notif
Date: Fri, 11 Dec 2026 13:56:32 -0500
Message-ID: <2026-12-11-1-daily-reply-0018@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-iwlwifi-61-v1-1-5b8aac2490fd@certik.com>
References: <20261211-iwlwifi-61-v1-1-5b8aac2490fd@certik.com>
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

> [PATCH 6.1.y] wifi: iwlwifi: mvm: validate sta_id in BA window status notif
>
> commit 6aa77efaea9efea92e3090c35ad348fd759a3cf3 upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
