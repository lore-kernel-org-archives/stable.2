Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598421;
	b=5mOmPc5gmAs/E6snxD4QbBGf1LpdLEFWfYhHv5Drz6yHYWer5Ji2kh+Mfb7HFIY7fa6X
	 tJzFCgriQ2DJjhemqKhrqe4MT2SDnnkkuu5ICyTnuOhuwHsW+FW8PMUo7CxRAEaiTK9dn
	 SM6uCXDo44x0qUPUhYj69uGlghrau1mDWgmGEe7Tl9bEYaJp3h/HUrgnF9DSvDwkJIqt/
	 m3k1H0E/Ttz6a+oYKG6v3pQVcKiqJv2OGvLzXAVDqYdRUdJINWrLZwbqVQyXpDfGBRt5N
	 rvCpjjTki86jN13hRGc2YO5adANVQhUCFUe0uJTkH+k5tO5WPRWDuA5UHWoMnHfF1Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=K+S9u3/JeyREsNvfbmaTm3Uwjm+bOtmpRMBvmr56Tqo=;
	b=noPXINSLyHC5MVdDzandZVIES8fDQYw9c5BeSbgqK9kQBEEf3z55pBhl4+qit8F9gIQv
	 LIkmOmzPMcI1yguxw4+oAig7pMU5nTMcpC6gTOV7Q/syrsf5hb+nVrujFqqqRnoB8Ul0o
	 xcYhScn16bpshv8dQNWxjD0a9sgW1GDJ6U5uKLVi3KBorN5S4F9jutYEZ7eWrF3WwCQo5
	 k3jOWCczWDkPYVE9MZRYmr4V3sbQ13vy8OKQjwE5g9zuJZf2qh4lsUQYBJ1S/OPaU06pg
	 uEAlvpdwJke+k3GzNxyKWXCf5s8w1Q3o2NOsHWZK1WXtQniZfh9E/ox3GnZtu764HCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZKtIT+w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60E1606A6AB
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZKtIT+w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD171F000E4;
	Fri, 18 Dec 2026 12:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598421;
	bh=K+S9u3/JeyREsNvfbmaTm3Uwjm+bOtmpRMBvmr56Tqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HZKtIT+wdMIAXOAYFSLxaZbPU+aMg7FmkVxSiSLnbPz4gnTFilBoqVNbaduyYq1rU
	 NklkSxDbZ8qaMnZdBEOtPLDi4bMygeb8iISLrBTu3k6dGG89PIHDnY5C2e9JqjzAg5
	 8+gJQfVYHx/GhyWz/IleGJuBw/Xey0GXn6wd49QmP2L1qoXanRX1mDFvmTShR/BtFv
	 15IxDbfnz1M9dZpQPXy4DVU/K+tRvAxFFZjmP5zx7JACZY9h1TLFvQAL5Emq7PtEN5
	 FqHjjaQtC0pqW7OAk7fe7o9To9I5Z5kx6HDh6j6Y21McZZGywREkvO9NoSq8idyPZq
	 su0vmMCkGqtbw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	dmitry.torokhov@gmail.com,
	meatuni001@gmail.com,
	Pooyan Azad <pooyan.azadparvar@gmail.com>
Subject: Re: [PATCH 6.1.y] Input: raydium_i2c_ts - validate report parameters
Date: Fri, 18 Dec 2026 07:52:56 -0500
Message-ID: <2026-12-17-1-daily-reply-0038@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216173528.29900-1-pooyan.azadparvar@gmail.com>
References: <20261216173528.29900-1-pooyan.azadparvar@gmail.com>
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

> [PATCH 6.1.y] Input: raydium_i2c_ts - validate report parameters

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
