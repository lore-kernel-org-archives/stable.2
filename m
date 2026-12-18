Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560920;
	b=zl1ozp/ymWqmN06q1Y1NZeWhMJDe+joM5n3RptekaJQH8W15yvss30YJGCXBk5Hgs3gj
	 rH5EZfhkTLEFLOfKzMOt6GjtHiOLxMzq6phUXVipuR81vbdcS//D0RPmurLOxzCtZmVSF
	 SvplQWFM7+SarNZ812FEi1pOiiylMf7sWloJ/04qJZc/8EWpCfi7F+P7RzcR2o3NwcTBY
	 whZetttImwfio9wFzY/FNoYTJhpAj1ydpEgqNCvu40mM8v/QscF9pNUg3gWe9p2XynqIo
	 vmkKN7axlMyW58XZP0VyZVjio5mp8FD5vw3CzHzgg/MNWUQiD58QjBUJrboO+ZBQzeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560920;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=SJ+KhpFcliRrk+XXOVqU4oLreneGUjJioXMpK4r9x3T+kI21ny+mWrX5xm1j11Uu7zZ0
	 b5X6gYEj7EqYEYZUTeqUhumfaXzXEQWkiVxd9zVmX3KPq7Ndnl290vFb1C0jqCt0r3fGV
	 lNTQYrRfQQNnktT+0BiBV4Ji/1ZZeElu0f6OoahniT1lpwIiDra0asTJIjL9m9ZsL9WcL
	 zgOM0XxQHo8tr4IW4UsJ+9Lc/jNtoTkPLkaLZodogLu5Ku7XkYEZG4OCF946cOOlS1zlS
	 TNxSR93IWoPlZyK8ahjqLMsDlhSalsJZN9vNQwnEB+SYWYYacshB8vXdA2Q8kSEau5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lC3xLPmC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F339E606A31D;
	Fri, 18 Dec 2026 02:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lC3xLPmC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5581F000D9;
	Fri, 18 Dec 2026 02:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560919;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lC3xLPmClu1RYXbNpTIDajheFFhJ8VUoSrZDpXSz0iEzmCRZJLppncedDamr1U6PB
	 KwKlPz3GyAZIAOfKqFM2tftQgtvK7hOGxtQXq7iQzkkW3zfpSvBPsEic0EWkEsld5z
	 ++Y+C9TFx1uFwuzKKbGE0sKzH3ulxNb4fj2KdXQL3pqtPaPf9Kyvma8ZiQqs8+2P7U
	 YF60PPDyBfUEqa+dRlza0iPqVr64VNJoBYvsFi8qaXdCqGCN42Zv+sEOv0nd7WhKP0
	 +2TQpIRBz0rAqST6F7GazMc4rxT9ur2S2e/XNQ9Rw0mvC37qPnGh/YeLwimvLcMK1e
	 18owVdU40hiIQ==
From: netdev-bot+sinfo@kernel.org
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Andreas Larsson <andreas@gaisler.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: 
 Re: [PATCH net] net: greth: keep the TX rollback inside the descriptor ring
Date: Fri, 18 Dec 2026 02:28:38 +0000
Message-ID: <179756091866.3303.11547664594152174813@kernel.org>
In-Reply-To: <20261218022403.136060-1-guozh23@xiaopeng.com>
References: <20261218022403.136060-1-guozh23@xiaopeng.com>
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

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
