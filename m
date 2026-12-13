Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182780;
	b=A9gkRZGP3hnRNuuXzr0SAJKdvtwOLcre3LoAymPLqMS1nJ92GCzV4HDC38yyHOxi2RSg
	 kInfusEYQFZ4eM+k1K0nXrH6+MCh9reEIAbRIzPpooOZT8nk58roy2wwifE9SORufdxoa
	 pn9N+1fHPYlVvGXCodhKvRfQTC3qUDK0c9K3ZjOQPubQyzdJvLK4fiRiyla8zzgdL1w23
	 2LMYMfxHvgq3cnd99iM6GFgmcuzApeHHE6ySEoqbC6tmvLJE7xK9/6x5mPE0k4PjVDBkH
	 8gYZQy7MOy6pVwnC6xtfaKUR1dHDdEXWWdL86EIiWdaLqlOesIAzSiq1zlNURhsnsdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TWqe9e6k4SLb7DtjIZ8l0uxSSRzO0Zhd0qQ/votGzR4=;
	b=MoL/AdC/mZovZi0s2mH5tCpRtMGmBJbY9OGg76hT0K3ikCMwBwYPV5i6nNAyZNNiOKYA
	 dhdMYDHt+9Dh6LHA7/EbX09TdL3xlaG714pREQlvZd9WlO4nbIigyM0sMs6Vmqsat3J8T
	 K6VF8qhnMOhR6KZE/oXi7Q5Fb0d2eWJYgaquuF1AH4NTKLv14oVNMnayt+lbc6hyg2E2n
	 OPqnnzY0shMjgL5BzcZvJLqzYa5O3NfMPVq9FQ4FBIQKSk9KLXROSjIk+vbaUET/SDrPC
	 MSd4AhcCIiF/rvqDoqBGVNq++BCFGTx0ypOdd+AZuPIRK3nbjGJAtWcgqlpCS7O7cIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9IOEfRB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAE4606A32C;
	Sun, 13 Dec 2026 17:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9IOEfRB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70A931F00936;
	Sun, 13 Dec 2026 17:26:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182779;
	bh=TWqe9e6k4SLb7DtjIZ8l0uxSSRzO0Zhd0qQ/votGzR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C9IOEfRBpr6CXuyovSrtnLE1iobjNTLT8n709E1GNfyon4cr4rqk0/3JwEF9Ptjn6
	 IoEhJEOe3M3IWZeZfNNwiSbcBWAUHZUR3TwQ0jjwNtHRWscQwlaJdC9hxcz5zO6zMt
	 tOwIG59cXxAZBmZwTbK7gJ1B9Oi9c/lY0rTNtrxkW6g+duvcrMY4UuL82YCaX18C6y
	 kSQQfQW+WjiB0f/kwL02haKPToWfBFJ0B0pG+WAKqI11idXIZdwwvrYO23IJllgKjP
	 orTm5btrCpsJd+VTMMeRxggS7ZUp1G2AN5EqxKlGd1fszK88TnVX8Oefb96ySjkWs3
	 EIByXdXebACbw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	Damiano Melotti <melotti@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: Re: [PATCH 6.12.y] ipv6: fix potential UAF caused by ip6_forward_proxy_check()
Date: Sun, 13 Dec 2026 12:25:55 -0500
Message-ID: <2026-12-13-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212181907.59414-1-ihopenre@gmail.com>
References: <20261212181907.59414-1-ihopenre@gmail.com>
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

> commit 7aaa8f5e45a92678256c1e17f1fa2c2f45c61dd1 upstream.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
