Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332523;
	b=kZWQBDZl0UGmi7tA4uaVAlITRuykh6xeTmvtz+8JzK9PQcRaRQ9Ssrc1GpRW6Jfojbir
	 G2YhP7G4Hktfxd7ObWdh3xgvbUiV4OxsPW+GuddP9CsWJdIuO9L+/Ll4hCZ1H5C6tmpQU
	 ALNdx55L022HTDBKJJHmk48lc+85OE2IwB0TkeqO8NarlsXLrO9DlcbX4AsXaJCen0hU/
	 gRjfyRMIB0KX2IX8w+SERlh1JVEMaZICLV84W25d/FxttBkq9Z/1uKjim2V9M/0cEjqH4
	 vQyLkxzLC+gIuFXip2Bn2bg2bT1irOPvDKm9yXlDN1XxNazrdNRzIF5JdFkJCo2D5lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+TbOBNO8jHgRfooX/UZi5bJMXiQ1napMR0G/nnvNT84=;
	b=irMOMDGHrmQI5GJDL4jQjLq9uOiTL1gT+QDpQAzjpqg1IWpinm+p8ODgTuzroQJui6AD
	 6IK59SCjzfh26Vo3x0DnwEag5DlF1U638oQvlZzBrBMCBDU3nGREjpyqCEosFHcOvlPUL
	 46VfR5P2BgirAqGFn3vdCT9LfJE+dLBRuZSHBKNmbs+LiAZjk4wfAo5P4SGC0hiJXf0wI
	 UJkUiG4R20u1Z4Pfmvu5gQepBRKYp7UkFm6wjUVZlB5DejHWY93kfqxkQgns5sZngfN/K
	 HYCoaassX+dKrNYjEKD5FxMvJBmNijR3wNW0PUXviohC/6FhwRlfsbMsvwnCKArSshQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtXnrW6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3FD606A324;
	Sun, 27 Dec 2026 00:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtXnrW6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1228D1F000DC;
	Sun, 27 Dec 2026 00:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332522;
	bh=+TbOBNO8jHgRfooX/UZi5bJMXiQ1napMR0G/nnvNT84=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HtXnrW6FfrVE6cQZi85E+uKMlFkLS3DTxeHFDPQlQmWXxDGP0jxV4UacVcZ+mNKnD
	 TybRo1KWke8ZfsIYRrUH4Z7/lLN+wZhJ7kLjTzG3+1IPvQmwiSTW2/2YzKb1ByR8E+
	 tId5ds0rClyA2OsR9bqphqBaGwNxZDIs7253DBQ6KKL2yKTGRRJCbHDKI79p9tm+e3
	 nByYsOt2/Xp1RJtCwMU7STG9fHqGpDVSTUXiw8afg7DtytztWW7Opiv/Xv4JXLhjMw
	 2jfkFOqv2hdZst/p3S5pssSGmGzSay/QU5KO0LNLCYW+XjSnBS6gPAGw8EORNMec6C
	 1DckiIr1KAp2Q==
From: Sasha Levin <sashal@kernel.org>
To: Jens Axboe <axboe@kernel.dk>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH 6.12.y 00/13] io_uring fixes for 6.12-stable
Date: Sat, 26 Dec 2026 19:48:29 -0500
Message-ID: <2026-12-26-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

On Sat, Dec 26, 2026 at 03:15:56AM +0000, Jens Axboe wrote:
> Here are 13 io_uring patches for 6.12-stable.

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
