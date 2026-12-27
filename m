Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332523;
	b=DbgHan2bSsEKFbAZxPGtmYnUvdYbUiZG7ZW8rFMU/UZ7Ru0fsmM2PBDPbzhWZgSSqT7P
	 2ffBc7rHG7SyNO38p/+nud3x68O+ceISnBkQe+oOk1IckakdX66rKLeNNxiriTTd2SQts
	 RFMIDgN07ylUNv1Bt1y90RFldRDpPseWaOZ+qNC9jFXhYSDPO+m6Gk3HLk8jIvTqQdmeZ
	 mXimGhxQMMQzOgmvKRohUXKO1xoFwzljPINiN7oZjIf6bDeeZDduwLGFD5HaLZN2gAF+b
	 nwbz1MKbVAhuiz4rmSK5tQ1Gk4jCdXgDVKoX6deRAkEjdI78eWgLGUnBYrXy+pjnR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KBXpSCYvvtoUZNV2vfIzEAdRwvgfuCeJ83U1Y7iorD4=;
	b=ifqJHG3GBleorngRCsj2VrpDE0FQEtfMQFYeRBoyXG9+wu5jrcNHaqoCPycIOkwBxlx1
	 wJLg6UJuUu0KKVAGXU+41XJQ4KU8f1vZMQgUMs2HK7FEE0yIaqEI0b0CluUQegQfFKsyF
	 11N3vDdqaDyQgHKmtJmJ/DJaUG/BtxfssnvglfR6zwybYHEHyhcHrYHuorOZ5vl2d+tDe
	 JSjkI3eQF4jklUcTJcpo551gT2DOO8rWfo9Bhmqy/CClym4XTRh8F5liOYSEoF+UqN+4o
	 KO4iR0edOHklkH0jthzsuWv88/RgVcgCAaSg8p4ChfkVtaSQjmLwqb0z6gTJNv84s5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keau7n9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CCD606A322;
	Sun, 27 Dec 2026 00:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keau7n9h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED50A1F000DD;
	Sun, 27 Dec 2026 00:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332523;
	bh=KBXpSCYvvtoUZNV2vfIzEAdRwvgfuCeJ83U1Y7iorD4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=keau7n9hyhSKiTCAv49T7pxevMFPMrOtf50kEuibzHpdxVQQ1Vmq1rBI8GwiYXfbh
	 fbAghvEuHssh6l/JSpdEYlJ9W7eFR+FrCVtr/POFlJsOtin9eLEND5zCtWm53RaKrW
	 pErNjpSSDMtmpiAHbnezBLOgbTNv96RUju0Z5rqpGqXpCMrCuZx6gBwDu8ZhhExHX4
	 UMHA3y1cFLxZuzlE06A4mIHIWJzDVhN6sIGpWdFQsOyBwvkH3ihP/rM6jUnIKjXBJ9
	 xYAb9tgxaCX7JMB5DMDI4y1H6HbsgscF+xOo6Ke4aoB3HqtWatd4kttoK2wX/emytO
	 A1CVNSrfA1ZOg==
From: Sasha Levin <sashal@kernel.org>
To: Jens Axboe <axboe@kernel.dk>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH 7.4.y 00/24] io_uring fixes for 7.4-stable
Date: Sat, 26 Dec 2026 19:48:30 -0500
Message-ID: <2026-12-26-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

On Sat, Dec 26, 2026 at 03:42:07AM +0000, Jens Axboe wrote:
> Here are 24 io_uring patches for 7.4-stable.

Queued the series for 7.4, thanks.

-- 
Thanks,
Sasha
