Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366950;
	b=Krxaw4GaZVBMIP08goyc65F6bHIX4MKmYkrnqwYuLVagm986VYdKWk2k0Jk8eBZuTDNG
	 NuJUUn+KFgOS0oIypdRFJcYS32kpYm1eQZgwWcYfJGYhLkeFuK8h8TFFA4SMwxQp56vAa
	 S5O7SSZaBI6aBl9+HW+jI16BLjn54DK3QQLK5VuagmNDGUyU7XELO79oRi6ePU+WSa7Qx
	 0aN0KlFfVrNpUCvzE6Hyq71POqjZPsh/tH71PNAPPy+4bRurGo2OhT6fMBNPJI7/XRFz7
	 1HX1Ce9ZMTgZBaGMBqpApsy5KSfOKbX4CsMVKZcSuAPLsh0LvvG2kB4jDCiIqhHYxuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JUH+w8qTKgQ2cIm4y1zKPrQ98vkvcqAmQxXPIzBqKho=;
	b=3BsXHZda6Mz3cdjUg2/zPoJmYIxIuqyDt4yWgxXZLWUQnFfPztWLoFT9/BontM0Q+GBq
	 12/V/uoAq3jl2kkW8W/RmV544ezduUJNJbevyaa1IMJdLH5RUjgoTSWYE78pm5uc+to6u
	 SwvhDg4SwvFttVmhLdHygcNEXN6FxGKkEKFDt5+QkZMpayT5MgMHHmnp5prmi/BP/vEfo
	 Na1zB0qTd4b3V4yk3J64E2dHB9bME+0PamrU064ufCwmaS6uo9I5BjwoOi7C2iJl2U22k
	 CD3B6Abptv5hztpdeL3sIQWfBkisoY6X5h/meKxXLtnYr2kUujRxU3IJhD4NgGPXSeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEn1QVtq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8E2606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEn1QVtq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53E4A1F01568;
	Tue, 15 Dec 2026 20:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366949;
	bh=JUH+w8qTKgQ2cIm4y1zKPrQ98vkvcqAmQxXPIzBqKho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SEn1QVtqIdGBA3kd+i0sS5LeBLCPe/uNq7wwr2mYsH49XnGK1dEUiE5NtQRpOnn/r
	 wDiv3X8qsqEbMF37Rwc1cYXSdKOoNIPhge3kw9xSbAMu12UlwcJo0d/yWKq7uSd7rF
	 q5zADhjwzMa+NYTY/9KB077WCHoFe2T5LITqJpa/Tj8vfa2n9Al1XpmiyZ6OGyJGmV
	 /pnpy1h/kufaWF5ebEtFea16dQ7C6JuZYM0x0HmQJ+3bkSTB7xNwKZj8eDtBlkVzNV
	 tgMZfjZS1nBe/igYQJH3i5f8t2/NFkWdLlVjuhk0+nRCinlnjWrmTAbhKncIsSt9oI
	 25rsXavWmjWFw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH 6.18.y] rust_binder: clamp write_read buffer sizes to usize::MAX
Date: Tue, 15 Dec 2026 15:35:27 -0500
Message-ID: <2026-12-15-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215142525.3132515-1-aliceryhl@google.com>
References: <20261215142525.3132515-1-aliceryhl@google.com>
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

> [PATCH 6.18.y] rust_binder: clamp write_read buffer sizes to usize::MAX

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
