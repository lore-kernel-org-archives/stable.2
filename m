Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598420;
	b=u2rwvkh/zfwWnszywuMvxfIqJFTPTThZaw/LABTjq3RyHdp/NZPj4z6fcKfTL88s8lgn
	 vvsN5mZLIsCXBVh1EBURJOsxhFYLzuoJUrsOSTssH7dREgIuMBXYYREnVfbbsnyR+K8I8
	 GzXFSnO1ypyYZUNOASpJQHOGMIgNSknLFmjHKn3ygTnC/wQbV2t4ds2r2OMhxKh8qo9jM
	 Gk1RQjJcqVz3aI/hxto088CXHfO/hvRhmSu3VrKrklP99FhjVuHMvvfpFQ1kR3h9MH7Bt
	 ak6S5CAC8MmLOLQuCMTRKYKlt1smQX+9j/pSdu99ng3ZUcXOsZcLFtYNEoBYusHnr4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9H9bab/P9NZ/WAY067Ijw6kIamDBViK5ak+hnOOg1gI=;
	b=aB0QbmThzudmE7xCcSEnyCZoC4EbuaTa/t7P6ZjCNLnWIiMrKVG4rFYcbrixtKccNxjh
	 TVtN75Q4X1V0rqD0tDBLU5J4dLO8ZJO4x35TAN/gwVhsjre24hfOY0gYAjPo1+krdtbXb
	 6hrx3iotpN1RdAEOt0svpd05h0mL0z+uCkuLbqDxURY/WMEiS7Aoe2VZR+7sZgK506MPl
	 3IeIhNhps+xatXj7smuIR18zZ7ww/4fKgh6U/KJ5WYSl9AxQKPPpnDJeIdJOyjNgbhiiS
	 tEtLyel0NbL7PYz70qK4sZkAtlKUuxBBgdQNdGQxoesuMLGCFNf2HrP/Oo/wOK/5f7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhQV54E2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4F960A2606
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KhQV54E2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66DC01F000E8;
	Fri, 18 Dec 2026 12:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598419;
	bh=9H9bab/P9NZ/WAY067Ijw6kIamDBViK5ak+hnOOg1gI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KhQV54E2b+63R/r7pKBMp3GlPVEQVLp+eTwUb8FA6MpLN6dQ2540oQYhS0tmFr9zo
	 vdnqFwHkkIjmE/Goj547ixbA2RR4PhWXPxjuheYwnZkaz1oLaa7WnAxR4BBU/3CtHP
	 g73mQpK6POkmLnpcBdh9S9iFmhPDqijHMGTVUAeXw+MOiGAUPR1bkaHKhbfD9yjYf6
	 kMDFapdTHT/MyWkKrzGxJs+ttDWGMnxpdMfuC/jB4RHUgODHN7hQxT9XNhF0qa/EUS
	 RZySecmpYye69wwPyqjNQTBcDqUAaJ3eZWQOPjYSNuS5ryeK5WEcDU4d2khnNrve5K
	 WuES2XHA5WwUQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Mahdi Yari <m.yary16@gmail.com>
Subject: Re: [PATCH 6.1.y] usbnet: don't lose rx mode updates that arrive during set_rx_mode()
Date: Fri, 18 Dec 2026 07:52:54 -0500
Message-ID: <2026-12-17-1-daily-reply-0036@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215183549.1389501-1-m.yary16@gmail.com>
References: <20261215183549.1389501-1-m.yary16@gmail.com>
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

> [PATCH 6.1.y] usbnet: don't lose rx mode updates that arrive during set_rx_mode()

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
