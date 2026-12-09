Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851279;
	b=VTqWI7zRVfLnFhsY+3pN4FUAR4OvvcEsXYgF456zCCjzKNy62IlSiETAN5UNAcq+6pZj
	 LrFIxJcUxSpAy0uE4PDiesFoXzdTHKAtVbPBSoKNO7QBOtW+3R2L8++A79Ujqz1z/cuyp
	 mDsGAaE+tpOfX53JwnpS+Y2lQz3w30WSRYyb8jEXaRIZUVe2GKvUQmqP0KyXtQQSw937I
	 l6M+VyWyajRShIzMfcGzN6KqXeb4JdVgZ22bQ8Y5jrO/Ed5yfrYlfNwMGrtN7Cni1RbXk
	 rXas4n98nezqGXo+0oU2qAnGdgx1v+DeQsR6IkBoouhFe+eux+AzH09gFFwg4Id0OFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zm5gblZ0EQDj6D5vFzULE+R6mS/J+lqhlfetYmMtsh8=;
	b=uVciJoWkwe8LYY1UFL1BoHAvzoINzy2ilLrnCCI2PMXwcVHC6umxn0doTxHO76pAhj1R
	 z0zQvIGeLyAdi46KCIZQZccMu11pn8+aiHXlUtOE/8bJ/JGFc/z0+HFV/dan7/mRcLRN4
	 YoqMs8LP2Y/B3RWJWwZPkc6o7CVm14MdN9fRZ2O5Q2fiFCL5jDid9GFDqxrWLtyu+k2z0
	 JAG6pEiz+CPWrFGTYdtD1UKaBSxSAxjqF8tHlJwiddWia8LSuAsFVFrurCCecUxVJHUlO
	 F6WZ37Qc8MhDjo1EwISSUeZi+yfKg4NWwSknJd6ApGEGKxN55PeV/W/NDP3viIeUw+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmjnvQsJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0F9606A31D;
	Wed,  9 Dec 2026 21:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmjnvQsJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F361F00A04;
	Wed,  9 Dec 2026 21:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851279;
	bh=Zm5gblZ0EQDj6D5vFzULE+R6mS/J+lqhlfetYmMtsh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CmjnvQsJypdsaEzaQv1oCUK6zyhZ02ENVYv2lyRjChtV4EajQn5hNSCAiS+qxKDjH
	 9dA/RN5MB4cJ+4bqkR5xgmgQVbvlvVX4rHVEu9nalv9++AQDJqlavUtGbAfHCNOeM+
	 O003uu+hyQXxBMxfU2Yl3OSzgdNMfP8Q9TqeXn4ALgRefVa673ZRtCCUfXuSlMl6a4
	 isPeM9FouOMv1z6p54YAT30Rwd1/gHdtDu4LeWPl62MJdXSjuIebtTPUNXV6cq+1KQ
	 3PM+rhryESkzd0ARNe5OR7XOh7iag87B30VXvNmDm2ReoKoKdT2/bAQLcyFH9+M/pq
	 pVnm5R9CuEwuQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Mark Brown <broonie@kernel.org>,
	linux-samsung-soc@vger.kernel.org,
	Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Subject: Re: [PATCH 6.18.y] regulator: s2mps11: fix use-after-free in devm_of_regulator_put_matches()
Date: Wed,  9 Dec 2026 16:21:01 -0500
Message-ID: <2026-12-09-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208173114.589411-1-jbt24@mails.tsinghua.edu.cn>
References: <20261208173114.589411-1-jbt24@mails.tsinghua.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In mainline (v7.0+), commit 5b3c95739d67 ("regulator: s2mps11: update node
> parsing (allow -supply properties)") refactored s2mps11 to let the
> regulator core handle DT parsing, dropping rdata and of_regulator_match().
> Because that refactoring is a large feature change unsuitable for stable
> backporting, this is a minimal stable-only fix for 6.18.y.

Mark, André, could one of you ack this stable-only fix? There is no
upstream commit to take instead, since mainline removed this code in the
refactor above.

The same fix was posted for the older trees:

  6.12.y: https://lore.kernel.org/all/20261208173114.589411-2-jbt24@mails.tsinghua.edu.cn/
  6.6.y:  https://lore.kernel.org/all/20261208173114.589411-3-jbt24@mails.tsinghua.edu.cn/
  6.1.y:  https://lore.kernel.org/all/20261208173114.589411-4-jbt24@mails.tsinghua.edu.cn/

I'll queue all four once there's an ack.

-- 
Thanks,
Sasha
