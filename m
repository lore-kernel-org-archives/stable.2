Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962396;
	b=oOdv2nZGpWmHz1KueapCDx1nBYtDJ/4si919IPUIR0MxgzG2DRZQSI3//6k4t2Ag/ySD
	 AHhv7cNBCDzmJDwI546J16D/h7lytXYw+ZKouvgJrSJw/39DtuNCddnz6WUbV6VK0GmB8
	 HwBRxUt3LAD7qXY8DFL2zZhFm9XA8mJItCUP144AxY3VYuwvnsvplk1IHbGOpme4J8bck
	 EGc0alk3cpiE0qmfkBbc7CDSJoepWytOQROveXRJ0dEqiVB3kv9hzma05HgxD44VeAvpK
	 nVMmF4uGfHmZY2rzOng8N5YMpkZR9/O4PU4PGnL40Tjhi/BpHDUuWLJpFkZryV7ehew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962396;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XdqcZ7nYQvgWy1VQ0ilV5NSNlri84sprjXDJR939SrQ=;
	b=1Nolj3URseh3Z2xxc2D0rIyPaLekhSFjbrfKk19N3tZXHc8oyRw9++iIP8Yp0yt+i9SS
	 7YJPbgWbaBGWE6UiJfhAyT4fZkpz1HPpJkukPFEBoa7QnmGghfM6FJTJxL6VUjxeCeO57
	 tVD6FV2RomtD/sk2g6CC5b5t2e07cRGmcAxrWR7Pd3bSA3qfzXSB95vVMYlHga4Ia7y/w
	 dpyK5BdPdi0Wi5QQLV/QnxhDL32Gpk5VgLYIjl7uKN0OmYWLk6fB6J0gzxAZXc86vkqXb
	 b0rSbNKcffoyViu7ba4qCbKjwy4+FQgsKUGFNx0oAvMziCeJ5w8N0lNWAmlLmx17fJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeaxLMnO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F30606A337
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 17:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeaxLMnO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0808F1F000D9;
	Tue, 22 Dec 2026 17:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962396;
	bh=XdqcZ7nYQvgWy1VQ0ilV5NSNlri84sprjXDJR939SrQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GeaxLMnOuVXeKTCf9D8FAlgpuEeNIl4QxSYkdI0jSHLJ17USmPXdWYoyJOkbhif9V
	 VNgiETAPhH+glR3hew6o6T6A1Bh+KEk9XCmwVxmsfj/kdkJUkmL1SyT0aP0X3jeTFp
	 5+XKEBBHwzr5oWYi12blRi3kgUR1kEvPC+DeKwZ8BBOk/IH2cvfwPoBIoQ0u4yXaFn
	 LCKXUV68eDPW2M7npErn92ki7hszuWGwpdy5mC3qPYQ8ESSsCCUKT/4HeRHbauN739
	 cOE3L0ZSJhIes8DRe+MpP0ItTa3HL47s2HkLYHg64fPI1effxKk6Xn7THqv7eo7aBH
	 qepHB2SLaMtQQ==
From: Sasha Levin <sashal@kernel.org>
To: Mark Bundschuh <mkbund@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 6.18.y 0/2] smb: client: fix out-of-bounds reads in CIFSSMBRead()
Date: Tue, 22 Dec 2026 12:59:40 -0500
Message-ID: <2026-12-22-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221154118.463639-1-mkbund@amazon.com>
References: <20261221154118.463639-1-mkbund@amazon.com>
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

On Mon, Dec 21, 2026 at 03:48:11PM +0000, Mark Bundschuh wrote:
> The fixes of the upstream series https://lore.kernel.org/all/20260902104207.1820332-1-diego@bynar.io/,
> in its order.

Queued the series for 6.18, thanks.

-- 
Thanks,
Sasha
