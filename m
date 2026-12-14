Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278964;
	b=pgvYNmXJKtQSHma2iGkUjKRgFfLYOtzeDDJ4szRLnd7M5w5B5uuSGGJO95QCR0wHxBM5
	 6aRTqzvkljc4ZkNocgx/d2dJgW4KH8XnQVcHWPB8Gf6Jy9WFuC+BNOX4s1QSbW8qO5oN5
	 qr2UXxQgkwWqQZXwhCidjInkripe0CPglx0u2Wox+fD9xNXj5GIsuHP2iGXEBBVATliFH
	 qHxcBc9QzWQ8lEUVkP79trSFlT3P41QSGNYlRJSh5BjaAqayy5WtJIFJYdi3rfNiw/d74
	 hRG4FrALQ9H+4Jjh/hPZM3NzHDxUENOr9mE8Sc7o7KcCkKEPvSBJR/GC8TSYwMPJKAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278964;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=85jhZkRYia9frF54N3u7Fif33R/CKNII+VZ71TvbH8g=;
	b=bNrrEid+boCIfvhJ1iCp4TWGxHUzSSW6Yk/+lyhf/M+Nw7UU6k+xa+KVyi4AFcMRn1+q
	 6fXXiYdMmNNeojuii8iQBzUymX3X+p+5zCqjnJ36eT+Rn1JWq+1T6I6A+o7huq3/6RVLE
	 7W8P/ljyxTP7Du6aYpqMHVkCGeRd/pOavZteQCgbKC8ZXyG0fwyGlkspI0FIoxk3x5PuA
	 CvBMvwXL8KwmG4QAtK+vVzz6jvso2Aw4yOadKo7HLsRZ5ICXRNw2G/Dne/7xdsaS1/8UH
	 BJG+ESFzHKF48vb7gPPGFTF0L9LwDmr8gmoDf9gfomiUckLo/31jF0DBF6r7jKof7Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bi3PN5bj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB563606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 20:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bi3PN5bj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90381F01564;
	Mon, 14 Dec 2026 20:09:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278964;
	bh=85jhZkRYia9frF54N3u7Fif33R/CKNII+VZ71TvbH8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bi3PN5bjfVk2uMxXrrhjb7MiBA2rdKf4T2J6Vxte98+V3buClgkWvibSd+zmAqHTM
	 8RNEnAzOwA97Fb5JmgVweoG5C/A/LoMlA1r77uNssFI2QprLzmJSPAlot8pHlppBGn
	 lzzJC7bcSDd62LjHvLIx9jV3pIl95/OCe62G7+ZmoI5RsaiIFkbi0z1PT/IfUZs/vq
	 hO1y2EnW4HlX6749PGcD8HrNMCkauJfhWldSJdbqzBYKVhZBdNsiriU2Uyr7dqBnYV
	 zkxxCfwdOzzbNuytfPIAlifaK559LvyyqmLcypmRiWm08lfCUPbUimbqmrBicWen4D
	 FkKKPHtFxMkiw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Bjoern Doebel <doebel@amazon.de>
Subject: Re: [PATCH 6.12.y] fs/ntfs3: disable readahead for compressed files
Date: Mon, 14 Dec 2026 15:09:06 -0500
Message-ID: <2026-12-14-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214104257.2787442-1-doebel@amazon.de>
References: <20261214104257.2787442-1-doebel@amazon.de>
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

> [ Backport: the companion rework f35590ee26f5 ("fs/ntfs3: remove
>   ntfs_bio_pages and use page cache for compressed I/O") was backported
>   to 6.12.y in 6.12.119 (b4feb75e4c28) without this commit; reads of
>   compressed ntfs3 files then deadlock in unkillable D state

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
