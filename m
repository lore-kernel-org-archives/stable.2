Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733133;
	b=x7lkhOf3LZzUHAK/m+dtgRdrJ8SQ8fKrIsQqq/BsaRUMssL+1A3zGn5xMhnZFuu9fNVH
	 0OCAJ84B4nKy+r3B7w6zVJAZk0Rwg6QwNEf660sLMQNuoS8vYz7VyEYh/AIQkeb1CUPFy
	 yEqKiAnSSsD2YiwuOrLWyp8Bd3P4tC+5HQQhpUPYauWvPeg5FElOQAjewUpCMCQwwa/xb
	 Cv5WtPOcXYFhDzZfs5HAvFZ6mkM4ng6tyxwzrFAPJJKUtkB/jCiXFMe6wO3JTuPRjywAk
	 u5fHxe3tmoifbTvg6y+Lf8xJ675ImKb8IHDdKP0yS5zAg5VPPE2/JjLWcvZ+WAWPy6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733133;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7f4YnnT96EtdzwJC74MVCjJLUlh4gnXYVaLi9pacxeM=;
	b=wD1ZoWHI6gX6cNfpFoZMuJUzrqKA9IDpo2/ikKyCgQ32zYO1i5mbK3E9XGwY/H8WHp02
	 9KKsZ2zVO98MCDGhYh1LZGMJKU84YHtCbdxo6VMgtHwj2tfcDHNUHq3nO2QWkryIT2PmE
	 bz6p61Cy26KeG/OvW95rQiPJVuE2J7wmc0RT3OPEgnxzQCpvtUTEVRNvUiugbAUvWpjJW
	 EsptSbXmm/Yr9fvhMztndNoRxHstJRQ5lLcytIykfxZdMTm5rQdTZLdPR8vEbdlbOD055
	 wnKpnixGb1W0ZXH8/NyO5XWyZpbo2seD0vi1e3MKGGZb54JutZczzrVBtwSyDDhTDTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBs61RMN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDFC606A332;
	Sun, 20 Dec 2026 02:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBs61RMN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 952111F000DA;
	Sun, 20 Dec 2026 02:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733132;
	bh=7f4YnnT96EtdzwJC74MVCjJLUlh4gnXYVaLi9pacxeM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PBs61RMNlv0rF3aIqCTOpXmbs74moIcFfVa1GqB5Dr7jfwEy0cII8xYKpyoNsQ14E
	 q0SbHRzfYcrAgyX5uj0yqwu0I0JfWgDKFMY1s+Six5Q49mH8ufPjqMnSB01d1QMC2X
	 pP31Nfd7Y0lggOdQyVd2pxi4JJb7NS2gv1K3erJT6UxcFObVloYXHYEajCCqGVValF
	 fjC4d6rxUFrKh7Rrn2b3J3ZgUJUk9eaJO23VhthjmwAm8I2AV0vYLtJdIaNg8gKEab
	 jLyA2OoYjfj+HBGN3MusqlLzMWHWw1rnjcPMY/G/vinIg2wqw/e7RSt4CWo98ZZPj/
	 G1O1yuxNKF3kQ==
From: Sasha Levin <sashal@kernel.org>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Sasha Levin <sashal@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	James Sawyer <jamessawyer@outlook.com>
Subject: Re: [PATCH v1 net] tcp: Don't queue skb to listener's backlog.
Date: Sat, 19 Dec 2026 21:18:19 -0500
Message-ID: <2026-12-19-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DU4P194MB29711C194F8159B8FFC39508A75C2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <DU4P194MB29711C194F8159B8FFC39508A75C2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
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

On Fri, Dec 18, 2026 at 07:56:47PM +0000, James Sawyer wrote:
> Stable team: once 5fa1d7b4f529 reaches Linus' tree, please consider it
> for the trees that contain ade9628ed049 ("tcp: drop dst in
> tcp_add_backlog()").

Queued for 6.18, 6.12, 6.6 and 6.1, thanks. 7.3 already had it queued.

tcp_add_backlog() returns bool on those four trees, so the backport sets
*reason and returns true there instead of returning the drop reason.

-- 
Thanks,
Sasha
