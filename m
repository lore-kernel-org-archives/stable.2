Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962411;
	b=ElS6y7edKjrQ1N1TdXDi4exQdEJKwGpGEqco6F+CoD1VfVzqijGLp3DIyupyRzDzZGyT
	 ZOYoJKzUAdBVJowV5O25vXFH6d8cufbLumlXugeXwDIV1F61mmfXiL7UCYzfzyFScyZ5U
	 oIMj6BDNqF2qpUt6xrRzPOhary9auweLhEvWsmhR117X/2m1PEYC98D9bU7te4WJTDXG5
	 vU5TX8JXPfYtyIaW2dlV7q6nAUa5WsMheiR/xfrLeL9lBVXDxbaUGG/MFKklaiRk6l50R
	 F2s39F7CZNzJuDnhVkwuRmyNgDG1gP9kbi6R4/kPTIyKaT/yrPeiC9w/5m3U6G+1VFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=21Yvqigxh+D6KViMfF4jdik6Y6YHz7bdamrUq/nx2aA=;
	b=lHsaJ9pDV8gUZXVDMxC+Eg18CWPLQnQCDO9UwnrMPFmczW7gBblzD7XngXbldXHJc2Sv
	 qYlcKwbYB+D5zoEFw0uvYp2CeSTSEcahjXcR9M3rgDhm32eBqvzI8rTRJsq6qxqCiGEDX
	 wLwtx5z/y3f9XamIoWAQUvmbDvQkpmqQlcqUMZ4wuiuXhYMQUB8pM3xAKoJHxgIwDNsw2
	 LgeqkzpL2ZIuS25VqVciQ7tz+EHICGrjw5UJj0lwiBJwSdxSczCzuKBht6Y+zPYFqL/Hl
	 BeLj79mr+67KhF1A1XPjjFd3Sv9XTdNf316/DHzSVe+JdDzN5b0PjQG4+8de5w7/EAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdTHQUh6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D443E606A33C;
	Tue, 22 Dec 2026 18:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdTHQUh6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698741F00AE9;
	Tue, 22 Dec 2026 18:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962411;
	bh=21Yvqigxh+D6KViMfF4jdik6Y6YHz7bdamrUq/nx2aA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GdTHQUh6T7tMi4wj/0bgWfmOigyXmfl7aY2wggpHho9Ld3seGdVL3QD5S5+TyDL65
	 WLE5C+Bm3nVKknhI/wfN6ZrDrjXgH5Q8zzA38ZkyzJIqM8pm9Y+hlp6p1xXuH6YdEZ
	 Kr9N496kjXVVAdYn6kuYm7A5tdqjvUOXljKMsDNgoMTdQW8LMFNXWBvJyB8uRQkWuf
	 m9bqcO5bI/zr80x5pVpNf1rMji6G/2cFWDZOtr7wagAlSacEshZalOs6vM+tWA1Omp
	 X/NHXnZ9E7CnXo4hOUamqDvAT/ad/86Hlr9vVHOe/65xlqrPPK/QWGH0i4H5D+Pind
	 /RnRVOyFyufeQ==
From: Sasha Levin <sashal@kernel.org>
To: James Sawyer <jamessawyer@outlook.com>
Cc: Sasha Levin <sashal@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH v1 net] tcp: Don't queue skb to listener's backlog.
Date: Tue, 22 Dec 2026 12:59:52 -0500
Message-ID: <2026-12-22-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DU4P194MB29710A8A79BF1334E5C887FFA7592@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <DU4P194MB29710A8A79BF1334E5C887FFA7592@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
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

On Mon, Dec 21, 2026 at 10:12:01AM +0000, James Sawyer wrote:
> Thanks. Could 5.15 and 5.10 take it too? Both have the bool
> tcp_add_backlog() with the same skb_dst_drop(), so the same adjusted
> backport should apply.

5.15 and 5.10 are end of life, so nothing is queued for them anymore.

-- 
Thanks,
Sasha
