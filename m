Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278971;
	b=aXeld7Y8SbvZZxcSnN9dT9v8jGTmaRObreYChSjfYgyW/I6CMsMRepgZbaVyFmXg0PZr
	 kRRhFuDqKDLFADy9bz9oF7mc2SP0/r2uFc0fQxwD/Zf+qJY6NnmXyorI3BQh4g6sSpJki
	 ARnugTUxGaSWVcP9CE6miYdarO3R0r4shXX4gqAvrV8m2K3znUalvtCw6ZoyI7IKwuy5Z
	 IsqS1pF4Uj9WeAcIXnB5gqKHZzI1n5AsY51RqkKSIMPCgTTJ+2k8kBhIgqHkSsc5YqbO/
	 BST+HRZl16EAADuSJSkKZuO7VrnGQXn4el/DIYEVJuMg0D6dAuYMW+2uK0jBHMYzKOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278971;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nWDil8yCaVatx/s1pvVk4AdzQ7ZjhvjDhebNRbiCwHE=;
	b=2NvQwZa5BFLlz5genZmahYBK5rDh6BzSVw+4YKei2rAqAFcMsrHKyoHSY6BHmdL4WvrV
	 deTm4TgGV8rsC0+ZLCQ/qhrVuZz5ziLQbpACQn6l5evspxyLAtEhICAueoJ7r5Soygb4a
	 uRBSNAwyh9uPoC12Yy/wLtqv8n4Mw7DU4x29F3LT+urjBRhtyud7XPZyr4jvHdakAYvzl
	 1kL7wk7Vg1hJqLg6fSjjoyF08/HNFqSdan0XlVWzVpj+X87lf1fx9OOaKSsIIOSa+oPr6
	 t531AsAK6seXT2rAho5chjsYNGb/ls+b+FOQXTBkqqqS7kLBVWpcDN/5Pp8JTIHRpRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K7IInx/5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBA1606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 20:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7IInx/5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D7991F01566;
	Mon, 14 Dec 2026 20:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278971;
	bh=nWDil8yCaVatx/s1pvVk4AdzQ7ZjhvjDhebNRbiCwHE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K7IInx/5as8N5cfVHn8v/p+PKcFXeijwFEIyTjUsraVAagHVyWwNaftLcYeNTJnOo
	 DJfTi22F02WCdYJ2r/HFglCnU0C/sERIrHzVNNPia2fS+HGQhBpzbSKSWo2q/Hniyh
	 nruZyOHLj6wFWk+YDmtThlXsWkNVkax3Fiy7ViRvVGR1bm18xg9Y2WVSBPcaAj4YP9
	 cfv5CI9+PgniAytCcWClO4kxIaK1+/zZv9PYkrYEIq8ESlbo73xT3kL1W1Hi4aOxLp
	 G7zJtiw9BeT+vmohUn6cQvTssCaANpSI+p7fXcA/eZJzrbYu44iLUBLm2oreFt23UH
	 oQEs6dZucCq8Q==
From: Sasha Levin <sashal@kernel.org>
To: Gyokhan Kochmarla <gyokhan@amazon.de>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org,
	Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH 7.3.y 0/2] mm/execmem: keep the ROX cache huge-page only
Date: Mon, 14 Dec 2026 15:09:12 -0500
Message-ID: <2026-12-14-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayAQSUMuGCka6DRn@kernel.org>
References: <ayAQSUMuGCka6DRn@kernel.org>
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

> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

With Mike's ack, queued for 7.3, thanks.

-- 
Thanks,
Sasha
