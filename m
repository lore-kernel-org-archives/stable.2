Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843847;
	b=FIdhI76hBauPaxs2kCv5zfxkGXIFwhM6KFvjrwrrwLkHMzXYxPeeHeIbwt75vJNmVI20
	 1sQfpjpkgLr170FZXGIHle633tcqBPDfN3JN9Qn4zI5XbGWwDixvBfMvyOdBs6H6ziotE
	 Q8mNBffjU9e3vW1ukwdCj5oxWYqWmrlzerx9B/GFn32ji/AbVkfayy15ZpEUxUHfYMOv6
	 p0iPGKSrk9YP1D7B0HZVHer7A4GvoF8xGUggf3EGCXm+xh21Mlkjx3Tt4f3Fi7DcJ1Gav
	 YuGXbk9W2k5foXcnLUmBYnbuu2rpEqSV6wQ8e+q5Q79CktclEP+GOLlpnp6JXUR3wOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=C0wMCf4CBAyiDbb9RMM5etDdaOU3OOHaAtgYz7hQb+aVD4oauQtgNFOR6xLGdVybhD12
	 ZlUardY9yiWMW34HL/+BHGJ3BxWoZdY+ZDyMzgi7+SJKOjj/EZB34blKNgkJDZTznZty6
	 pAh0xBBN2Zcg4eRN4ArBoeO6oOTB2s9EZ2U0vgybejSllVTMpUzWYs9o6bfZsA4wA//cQ
	 dIHKx7n72/hdJS9IxB/j5gszBhXjWG1O5PmYJPJlNPmzTEFhW3h1wdwWg7q2Y3jI6skX2
	 vwF1vJi04UNUb6z34OYnHxQqSwJIzvJ7PG9cA3jZQdPFSwJ5VGzMZKmDF3knWelPtzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4a9iG82;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB3D606A31A;
	Mon, 21 Dec 2026 09:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4a9iG82
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E01731F000D9;
	Mon, 21 Dec 2026 09:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843847;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K4a9iG82W3I1tgcEdo4D475XmhrFCNdFDe86jJOKhKBLX22n1sda2UoSzfZtXwA+U
	 7WAUCBbHQsjexqFY072um3AX6dR0qq4OH5lEuHplQV8sjZ5dVUebNYQ5U2Mxe8EIfF
	 p3IeTXQzNnuavQDlgqZZEOSO/NpGgQh6fnnmeFhnlMHJfVQQok/91KF3btJLtldTA4
	 4dmP8IP7h40nWe5AMSnpGrwstX9YyWrh5+3+RhDTBeJ071lsFjVacYaMP8y4jeB3uc
	 I1U6AIeOWqcFRsw2YBKXOPo6b+ok71GHSPQtyj3VXunGNaDd5aKHdbQQGGtQ8dqdJy
	 yfBbplNrpddfw==
From: netdev-bot+sinfo@kernel.org
To: Wentao Luo <luowentao077@gmail.com>
Cc: netdev@vger.kernel.org, Jiri Benc <jbenc@redhat.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>,
 Wen Gu <guwen@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Hangbin Liu <hangbin.liu@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 Ido Schimmel <idosch@nvidia.com>, Nikolay Aleksandrov <razor@blackwall.org>,
 Roopa Prabhu <roopa@nvidia.com>, Andy Roulin <aroulin@nvidia.com>,
 Petr Machata <petrm@nvidia.com>, Antonio Quartulli <antonio@openvpn.net>,
 Edward Cree <ecree.xilinx@gmail.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 0/4] vxlan: fix NULL socket deref and IPv6
 multicast group handling
Date: Mon, 21 Dec 2026 09:04:05 +0000
Message-ID: <179784384544.382735.7631526002105332815@kernel.org>
In-Reply-To: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
References: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
