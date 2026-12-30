Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663532;
	b=FBMrZuxAJAMiE6ya2mHWglOnXf5oyGqjgxq7s89WIMSJNsQ3t+yOO5edNF/S51tpPW4O
	 zws/AN+Ug9gfq0IbxMp1OxtK8dpdpKZOpaiiTzQrq+Qbx6XsY66R0aLLCSEWwJkineW7G
	 LXAxww5N0l3oKzSc5ZEaMbKi8O9FZg81VYjHZwQZWKmy7eBAYoBc0iaCt80yKasfv82zU
	 jia90urT7hnEwSG/cor7La2hXvCxARl2j3lJSb0evXTJuMxo8xuUjDonjzoFjumjQn3VI
	 HZiil/HQvZQ1m2Wev63MPdik79xp9pOJGsB2B9aRZsiEf4t+8/j474QAcyea2j+j6KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Yze7orm97RhjZtPcLX8vGR1yMeNllBZ/4mKnryrUxvM=;
	b=RhTdmAm2aHRZdm3ZNdktBT1R+NZa1sn3boNyI72pmoqhghotzV28T66PynVLRB/zsHYy
	 9u74fiZiR6DSrhZl4mtjHpOE+O5MAGbpFTDdVWDbuL4tQvFmlia380adMQC7NSjl8IduY
	 ECqxaq7tUUaS6eEsjtpPzkTZn+h9+cVUtfRfKfiw1B6hLikYOleuReMRAyr2UVttMrORG
	 q1DrlMAyHAZjXb+nN+5u/Hlnvy8k1Ti4Yk5+yV80ob2bP2aGk8WPzvujNyxfaJ3uYB+Oy
	 vC2UhIkf8zqx5IvZDGPoqbyV2sHGEhMlN3dtLmLztTNitZTFljukLyy1PK0/QXjRr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNPaOZxe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAD7606A699;
	Wed, 30 Dec 2026 20:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNPaOZxe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 124721F000DB;
	Wed, 30 Dec 2026 20:45:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663531;
	bh=Yze7orm97RhjZtPcLX8vGR1yMeNllBZ/4mKnryrUxvM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BNPaOZxe4tQ6bOq9NH3hWL6t90RjPeYIyi8JLSSosjj771NYKoEp2fABg0gZZWvAd
	 DMkAQjmtSLaHLfSsQ2mYa/vrRawXM+Goqk06cQglzkz4O4h0GnHhHcC0YeyLJKC3jG
	 ASnj+KK6XYQIZLvaSedy2rpsM8COx52AIYxhcZa17BY1vqL0bYpAr26mJui9b/aVhm
	 4YpTAhgtZ2iN/Xg+SxNsssdNW5cMiOx/QLCM96aNplDn2FdJuNwXHUzTImGwMqkShe
	 eb2Nd2Xvb4tDPnjdOcEeJLXCvRelkzAdxoK/S0h77NfBo/Nz3XwEcRYppT+SDclnIS
	 eJlb//nvpI8og==
From: Sasha Levin <sashal@kernel.org>
To: Showta Ishizaki <zakinko@snowrabbit.org>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Erwan MALIK <erwan.malik@dgfip.finances.gouv.fr>,
	netdev@vger.kernel.org
Subject: Re: Please apply 9181d6f8a2bb and 49d14b54a527 to 6.1.y
Date: Wed, 30 Dec 2026 15:44:56 -0500
Message-ID: <2026-12-30-1-daily-reply-0024@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228120507.stable-61.43985@snowrabbit.org>
References: <20261228120507.stable-61.43985@snowrabbit.org>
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

On Mon, Dec 28, 2026 at 09:05:09PM +0900, Showta Ishizaki wrote:
> Could these two commits be applied to 6.1.y, in this order?
>
>   9181d6f8a2bb ("net: add more sanity check in virtio_net_hdr_to_skb()")
>   49d14b54a527 ("net: test for not too small csum_start in
>                  virtio_net_hdr_to_skb()")

Queued both for 6.1, thanks.

> The driver was giving the wrong GSO type, since a7445d69809f,
> and that was fixed by de37faf41ac5. 6.1.y does not have a7445d69809f.

The new check runs in the guest, so what matters for a 6.1 guest is the
kernel of its host, not that 6.1.y lacks that commit. And from reading the
code, bnxt_tpa_start() in 6.6.y and 6.1.y also picks TCPv6 for
hash_type == 3 on every chip. The fix limits that to the oldest ones.

Could you send a backport of
de37faf41ac5 ("bnxt_en: Fix GSO type for HW GRO packets on 5750X chips")
for 6.6.y and 6.1.y? It conflicts on both.

-- 
Thanks,
Sasha
