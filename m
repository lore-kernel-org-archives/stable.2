Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962398;
	b=aax+CBhf9rHaNcLdJCBiruHG0t8LqXw0y+Xcy+xAoRfaWmKuJ8BXatLJUpS4HhuAgBHw
	 0aBb3/Hzg/lBBce8+XfPRKyd0dN5nYTvVnvm8MKp49mAObUj/shKgzkuste31Kd3lcKTb
	 jufLVIt7PP2NEiZtq4+50FSG2NkyU8BakhuoD6Shk/XiOE91+VW5rhJ6C+3kxwEYBOxJi
	 KyE84kJHSGI3gHCNyakzlmzuAhxX6rYH2wB3FAFQ6jb8dxuL+6smIIoyKFm8KKtiNhPKF
	 7Gtv0nGkAMCiOfRfviRcyNRv8gBnC1VIj6mj8wx2YIjuOaHi18avladywV85qdHmj/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962398;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=37wDi9vcUzlbgfOhpRg8JA7tBLwarOBtHIiJ6sBajH4=;
	b=FJ/MxXQYLJ0QLp3crCOsULK4ANjzJTShFq3QLP6CUWay3EICcSYiFGS0405r6tW6jxF5
	 4kcnxpTsGLCWTX4ghD/CwPl5yek8cnHzeNsP5OcnPPoeabK+0+M0wiYl21jR5xsm0d9q7
	 iuTIijJjvfkxe8SbWZm5JkPXu+k0O2R3dCDLbfo8QAnD8AtUJ9f/L8GasNAJsL3Zt1a3U
	 NtqF+5eve0astG5FfTQwNhVVVUHFXYZPl1WgF5nGEUBtY2VeZFVgdRcKsPhMkpO9Pdr2d
	 TNOe6Oh9Fg49y1DTrbp6RbVpijvQ5mX3BBlCR1PfH4rQNspGXWXSL7g/mhMmS6Yb1zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diXajnC0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F69606A338
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 17:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diXajnC0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 391A01F000DB;
	Tue, 22 Dec 2026 17:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962398;
	bh=37wDi9vcUzlbgfOhpRg8JA7tBLwarOBtHIiJ6sBajH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=diXajnC0ZndecK5DnfsomfEEL/wWMgfmAjr4jaUBkeFr/Ib+l2+NkXChBspErWMTr
	 T0GmoNrP9yRBlQn/XZn0Rw/CUOKqPcd5RaoxbJwfhiF1wnXRmVt23GZWhtvfqZat5f
	 JzqKAi4JxEbt2m51scs1OQiZUuEZ9+ZhU6kHU/DnOZ1C5Fa2nmgrgJ7QJWe6bhSBkI
	 sMEbGHh7MyNbU5dPDQvJy+5a8NSvCxYo+pmyL7ea617sq5uIUax5/RUn+n8Ad0kqf2
	 NzVNC8+lq+CTT9MNj03Rzz9nVEuN11NMqOqZ4DlWc1n8EsoDZGwaGtSLZ7PbxZ4gaS
	 tlnPzJB2alH+A==
From: Sasha Levin <sashal@kernel.org>
To: Mark Bundschuh <mkbund@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 6.1.y 0/3] smb: client: fix out-of-bounds reads in CIFSSMBRead()
Date: Tue, 22 Dec 2026 12:59:43 -0500
Message-ID: <2026-12-22-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221160045.412190-1-mkbund@amazon.com>
References: <20261221160045.412190-1-mkbund@amazon.com>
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

On Mon, Dec 21, 2026 at 04:01:56PM +0000, Mark Bundschuh wrote:
> The fixes of the upstream series https://lore.kernel.org/all/20260902104207.1820332-1-diego@bynar.io/,
> in its order.

Queued the series for 6.1, thanks.

-- 
Thanks,
Sasha
