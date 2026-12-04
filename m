Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413804;
	b=cCnGtarfEi9wPBebalugdi9p/sriz1m2IlWYnOL6DPwhjKwB2PD1rfiOhtgY/EbuQMJH
	 wSQ+nfoV5fHKts3XCUyrFyhUVZVK+Wdkzs/J77c8fSIkzePe25pfJ32JoI8sZDoTh8Xsg
	 WR5sQXsFgnFDbFfGZq2/gDiAGBRvUiAc3aJjLmsNOAankctqK6YSgsAtMbnuh21rmnJp+
	 4KgHgsSAKMjsIgZBXNGgTzu8n4VJZ1I+/43EarZ4cD1o6+xLhP0aRQEm1o8kd8mVyx/mm
	 7I9HLpxAMBE0MWkDqTnQ5sHEYqYpmYiZZcHdAULICf8e9K6m3rxzTGSgEJDkdqa7GdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=r2x7YO5iwOhnHqc2K/GNQL07EUCaCCfi/T0qU6rXF+Y=;
	b=xbeDjKFVMk3DB/aj1JQfSOZ321yU3EuyR6hQFh9jcDTjaEbjuVfgKfvaelEvALtotglm
	 dOJp8BX22J//Pn/uBP1o+npBzzM+xwt0qNriq0LGixtwUrxx9Rs2fRb6XZCjeSoevw1HF
	 dXHACAUsmVYCatSx5cLs47R4B9AVzai3Q6WmuCberaPd6K8aZnsEaWUxmKzbpsuRuD8xA
	 enbifjSCRD/E5icuclJbaE0fYCKszyrsjjPAEAhxknt88WKzbkJ3IBVA0Yk/VLPojc/rs
	 yIcbz6xWU2pbOKfIWehFcce66ldIE3Rqj03O7PAfciUoebiTFWdaKW9OCYiyeun9aAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6nOhvjM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E8D606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6nOhvjM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5312B1F00A13;
	Fri,  4 Dec 2026 19:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413804;
	bh=r2x7YO5iwOhnHqc2K/GNQL07EUCaCCfi/T0qU6rXF+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B6nOhvjMbXLwWDpO52w0wA0HqB1wnRv6qLzzrkjM+kY2ZIunuVlcwENLIwu9rC4Ra
	 9zMNmZivxHqGi8FNrXbayRnDCB+2aKYYMs+CB0W++jV8GxU+hHPzg+0Utg+T/5WsFP
	 rID9llcxszB3wWg645h/8QqJifP52L/vokTs4c1RzfDXt328kjN4zgSQUmvj1Mpk10
	 B5tduE2Z4wdedNxreByiveFdeNsa+5cm2Sy8hr/KeImLv9Zh57MHxSN4xwKsLbg0Fj
	 QLjmXVVqdDAks2/iyQvsQzE1JCuDGvoDXdKMStgTuVpfswcXTuYloFXvQp9+FHdD2W
	 y1w3nGaROR8EA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Amaan Cheval <amaan.cheval@gmail.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: Re: [PATCH 6.12.y] gve: fix RX page refcount overflow from INT_MAX pagecnt_bias
Date: Fri,  4 Dec 2026 14:49:45 -0500
Message-ID: <2026-12-04-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203135514.636896-1-amaan.cheval@gmail.com>
References: <20261203135514.636896-1-amaan.cheval@gmail.com>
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

> commit 3946899dbeac2397fdd1727d74a3547d2b13caf3 upstream.
>
> gve's GQI and DQO-QPL RX paths set every RX page's refcount to INT_MAX and
> hand references to the stack by decrementing page_info->pagecnt_bias, to
> avoid an atomic op per packet.

Queued for 6.12, and your 6.6 and 6.1 backports for 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
