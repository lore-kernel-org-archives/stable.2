Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278965;
	b=CHWYyXmXP4w+AViNneTRBslaeZ+cXhaEtf9/ClFCTF0JyVASOTw3XOEpLNLN7ZS7F8Sz
	 h6f6S7U848dPl1EWP1y3ooru5Um+1zIPB+gpJUJzy5SsMAltrOlYInku3jzBZRFSNpZbT
	 kAA6O7zENsj2iXsvxpGAP0DMWqxTA3Pu4JS4ZEjqy+Q9Z7u4mnv2eRKWBsF/iQFDaaIA7
	 jimopM5Pe5FSRoD1uXfJnSuxURrkF/2OYYHd4C9pQTD0YkmyIxQ4wS7jfM9OVWu3Mqti9
	 h6BmRvu/qBJ11/tVZo61I07O5m+HkwcjJSeLryI41XPGriovvd29G+waM6EZcgXoWSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278965;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AfeHvKx0saiTLXkaX8GuY02f2JgH1t+oK96N+9UeQjU=;
	b=PrUCNuuHhsZ13l2EKpH/mFGGjAa8GNHwbOAEAdAat1uueefzkMCqdhvbW1UwTerZQ5aT
	 pHtt8AlgTdAcUZRIL9/GTZ3uYjlLBiHENiEfRB8mH4OHX3bjOieVfyN3NVnd8VZHJRbyf
	 gyAMdPlkw89ixyqne9Kke3y98ZVjzzECaAqeKQKlxqNnKmB1HwzcEFyRg/Hf7HQ9LBt9W
	 ECKeUf+JblnzvZWqjrBGlI82EL64y01fcBgedPMEO5rn1bi0J8LkZNCtvvrjnrM1GVfr4
	 0pFH8x7dATEDSLKSf4RMEKbrTPNCo0YE14TOAfs7dISMGgerab5cyOZRRG1EupLsvYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDWmvEyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7CD606A322
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 20:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDWmvEyp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0041F01565;
	Mon, 14 Dec 2026 20:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278965;
	bh=AfeHvKx0saiTLXkaX8GuY02f2JgH1t+oK96N+9UeQjU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KDWmvEypcorhdRxnKV3t4Y271Go6x7TMClc79E6d/RJ0Z2JsMAfNygsAAd6QVVu45
	 vjYhO06D53Le3WdnCiiR4cQebjfNJVp4qiyLII7mkd5QDRqhAJCz8AWfwcfPy//GaK
	 oJ8gwczWmT4sLorujHuIpE8WlrvnPq3Na3u+EhlnDGnIQdDcPlzDhxwNQbGzMA/vG9
	 Sp44LDmpgdKe2WPd5WTJ9eBjnCZ6FCyH0TNXKEb7EGdNqhkv1x5tYQntvekKo8doUM
	 YQAFJNKyJ/VCw9igas7+AxlsYfJD3fs3lb/EZKoR2YBaSi4bmiN1Dym5qh34rCwrjl
	 lOBX2Z+0PyCGg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	maple-tree@lists.infradead.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: Re: [PATCH 6.1.y 0/3] maple_tree: backport of the rcu reader fix for 7.3
Date: Mon, 14 Dec 2026 15:09:07 -0500
Message-ID: <2026-12-14-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214151710.1765458-1-liam@infradead.org>
References: <20261214151710.1765458-1-liam@infradead.org>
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

> This is a backport of the rcu reader fix and its test from the maple
> tree fixes for 7.3 [1].

Queued the series for 6.1, thanks. In 1/3 I moved the upstream commit
line to the top of the message.

-- 
Thanks,
Sasha
