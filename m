Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598391;
	b=xJjewG+zpMuA2mW1c8s98XPxwZ5iY2umR9fYFfepIVocVTMeD/sZMfwcKUcZjKUuxtoq
	 5sMXYFrx16z3T3aGG8K+LxMwLuhqlEZJQ6+zHlqX2skjzffuAlRIgtF0vUL0DeZZ3pcho
	 XToANbOwwkeTyz9AV5MkamhawAefawNdqnPyts37AlUbiUzaWBdK+RRHZmFuzHYJP1IT7
	 XuFk1Xjg96GTo6zGSO1POLlpa4zaW7GnAVTZf9Ha97YnHIbXmytsQB4HUsaQsTGbvwt2e
	 gFCvLee5mDTeehgPMgcEacqi2rSCrk/Kbrt9eJdWNZtovQ0xSsM9i5DSpWgS+DSbO1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598391;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PjqZqy9SccDYiXHmcOPori61NilhVkw1k1NwCG6tzH4=;
	b=jlZKa/UsrlEr4DAPNNpxGKH2Nx8McwgROWQfomg6MgPXnA8iXMqz/tha5axxlmVTOPa/
	 9IB6/hS8C1JxJnUhbpaQ9OCGpumn+VOin7UZWA1f0hy7Qit29lsx2h46Z6tw+Ih7kkV6T
	 JGw/LW+0DiiTXQgwA2v+uKZWGGZWNHQtJtF0iF5tkaUB1Gfvst4eGCuvKvMY6GVf1yvzE
	 E+qbM1BAurU8KJ6AR67Y6q/6H4bJLBCzIIJueoyKKa5tCsiscL3LwbOvJuvt7l6nZjZil
	 chW0AxtJ7amyGv1nHpudBnq20szNguXapnyrribSCHu0NrBbbumK0oNSU3Jky2sQSDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgcAAgd+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E66B606A687
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgcAAgd+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33D251F000DA;
	Fri, 18 Dec 2026 12:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598390;
	bh=PjqZqy9SccDYiXHmcOPori61NilhVkw1k1NwCG6tzH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mgcAAgd+dAeW5BarSVkEH24DCwf0MWdekw/C+a7hlPKiFKa4o7BiaH0s4esSnmLIb
	 nDXdRA8diNJAtbdDPiUMii56F4fduwfPErlHx9Jggjf7QFa1rUJFeC19siX5T+YHeJ
	 QxgnPeHHWV4oDP/6G7nqZMR3SUY9VDv/l2vtoAIFD7a0/h4iLyHTplV/XUSs922spo
	 5GvcZnCPYqr67e8YhVbqLqSai08j8fzVE4PnV7HvAS57zZx1sL215H6obFnnbTw8Tq
	 htlJBFUscDAHrHrzOvanmuyDi9YpCwSzrXVObwhiIxNhIDz8jsfT97Cqkkg/Oee0Sx
	 xnK9H22dVbPdw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Yuan Chen <chenyuan@kylinos.cn>,
	Alexei Starovoitov <ast@kernel.org>,
	Mark Bundschuh <mkbund@amazon.com>
Subject: Re: [PATCH 6.12.y] bpf: Hold map BTF for the memory allocator destructor record
Date: Fri, 18 Dec 2026 07:52:26 -0500
Message-ID: <2026-12-17-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216231257.665790-1-mkbund@amazon.com>
References: <20261216231257.665790-1-mkbund@amazon.com>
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

> [PATCH 6.12.y] bpf: Hold map BTF for the memory allocator destructor record

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
