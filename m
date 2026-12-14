Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278975;
	b=xl26CdF3fefHDqYtLxnZikfRYHz8h4mNZ9hrNVl0SrykJ0fgebIIbuBTQVNjySnaa63f
	 ak9zePei1cNXb01HXez7zQNRBgBgvsK8Y30YQw1GjyTLLnBlBas7dcgEG7ax6q5qeiCdv
	 3mhKdqlxLJU8etOXDttHMigvJo7IYWWqhu5pQVJmtWnBRPsJyn3JGsTROKqHQtdrleRmL
	 +4bOT/hjoxkoj2A4DA6KHwUhL+COuFQ/9v0wzRiYg4PeC9DFFwt3Q6AvszA1GjlN8Rlb1
	 lSXZ3TP9FllhgX0ks1f2wriyIom+YjfWEb7RpAzEgpUrPgX3V9mCaUZ5PGz5j5eWh/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MaNAwQLye0xl4EHEJQtFyMRVyJX1zjWSNbpF/Gkwt2M=;
	b=xnhWSqI3F4NSPpLgYZP3qcRZcCmma8sUGVEVwtMJ05SVlQtIwQMrtoIPERrtYKgEMgIG
	 RkxzkGTsTt/bmomjGWCZoUqDUqkFNxNbJFz7GH6yHYnVf8gnHd4dZm3AmuCJNh2xubN6c
	 0zb5pjMOQ4jGd0qNDhCtoDsLBoC9BvGMhSDL+TWqqYEv+zlEDwiFZnW66GIqu5LPKmFAX
	 99tVaRPKbBDejUcWEzbF8UxpRsCw9TCQ5nwBH4lqUegvQOGlirGLmx3bZL94zi+JghA2M
	 hPIheWNPzXBc8TsqyYn9gZo1/et1vuH9BnGveqcZJg8ThVwTG8ZokB7shBQA2d70CXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPpOh1ie;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0547F606A331
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 20:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPpOh1ie
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C230B1F01565;
	Mon, 14 Dec 2026 20:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278974;
	bh=MaNAwQLye0xl4EHEJQtFyMRVyJX1zjWSNbpF/Gkwt2M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hPpOh1iepDJ7mBKaouQljV7+CfsreVYDaK+BzqKacd9xJYhS6ii+I1ncU2RJhOnxo
	 LKvUNhKEwf5s6XD/1mv/OPQgD9yASbVk3lgGh4VAE3kalK1oAvoTuLOaoJ2qA7Wwyw
	 +8U5YMYZBmxLVnOEoODvxUQIofF6i462vLdF5cplJmxRAJYW9hbRQ6Sf2j0AGZ5DhD
	 cRy3qY/4aCmRU48AplGBUs9kQh6gVcc62ZPIsTQ4u9J7CrK26XOHVFLToY4ZpC+dYm
	 0Ax51linL6At9oB/I8d1zXLgadZxTaXS3l+CVh75Vmb9NkSyd5Bbi2BZM0VrLyJfEP
	 Qb0qsR5vARlLg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	maple-tree@lists.infradead.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: Re: [PATCH 6.6.y] maple_tree: test emptying tree while RCU reading
Date: Mon, 14 Dec 2026 15:09:15 -0500
Message-ID: <2026-12-14-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214151723.1766201-1-liam@infradead.org>
References: <20261214151723.1766201-1-liam@infradead.org>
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

> Add a test case for the rcu reader being restarted by emptying the tree.
> A reverse walk from index 0 must not return the new root entry.

Queued for 7.3, 6.18, 6.12 and 6.6, thanks.

-- 
Thanks,
Sasha
