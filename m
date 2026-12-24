Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083697;
	b=oqm0HjjjmjZGOivlmDEWr8wR5cWuWWB3orLgKfh2nq2BP3yxxYnRL+ZCg1V9+JMMevNt
	 8Qko/DQ2BLzXqLJ9IsLUpB4m2Fur4LnXnYjnSVh2o8LH5IxT5ld5NJhApvEJrC78kBBR6
	 Te4ne2huCVp5B/+orZHINvw2wwuTZd3XPMU/IAxREMVEUNaRVAWyIKg1G8yl2PLUAoSNB
	 b1R7g3AJxver0HZUWJJJIofL/VFScWRYwOHqBHU+jM/AQ4wHTFgl0IOdzZZIZnwU5asMu
	 ucNsWmfovp8fVlt+3r9PvpJacyh07GyNuL/zlo2B5QDOhz+JMmhuDadxGf73LqsPPJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gjzKvLa+iCKkcj3xc5dqIY8rJ2nsraD2BPwSKRVGnpA=;
	b=n3bEectvkTIt7XDBFJR6ZgVzpzn6NaNbNasRN78QmffnZd0thlXgZ93d9DPm5jU0NWLn
	 zgrEtKEMXZo1XHjRYpwKR9xx2YLhTu99xjBSrFtc1Q0YaoaGxyKI/wGTgu8++iXbvXmus
	 macdbteVqnb9H4ZBt/YLq5EP6OwVAlHEiaNRtmotJV2WY5+mAkuqyRsCJJyti2o8D2Mqp
	 YrQAR7ok09qLhpawEy/GYoc7ebbucpkh7ZIfUXmskFVXk9dspHcoAH+5tkTCa82ZLiRZC
	 FaIwQRQSXi6PKo3A2f4QBThjuiaPE5UZxx6dbGCbno4+R9fBTxhP6l4HSOhGII2wVQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXhc1Ive;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568AF606A33D;
	Thu, 24 Dec 2026 03:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dXhc1Ive
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E02E1F000D9;
	Thu, 24 Dec 2026 03:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083697;
	bh=gjzKvLa+iCKkcj3xc5dqIY8rJ2nsraD2BPwSKRVGnpA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dXhc1IveEfeKJOI8kSrkkSPt/jcY7XnVOnVltddQfLG5WaG9toBWL/0WzBMiBy5Wm
	 4/H4F8Ttbql9ULRlWq5dR/UE7Mbk9dQIX1JMMmfwDguV3of14i+9rFOI6KXix8cng6
	 Y8LnBmRfBhejmJ8A/oYlLbAh3uBROxBPg9FE2KCxHKtxolCF1o62ZfOvW64jCPeVb/
	 CKJQOfdpRvfrdosbNGCD79v3Thvt8NakRM732cKqdguuSejpbjcJo8ZI8IvQe1IaTM
	 Nhq8tHnMoG32UrsSvEB0V12yK0DBx9/hhPGX3F3I1vGgdiM1dFBL+PN/khBVLnhNxQ
	 eb89hv/CxtoJA==
From: Sasha Levin <sashal@kernel.org>
To: Bjoern Doebel <doebel@amazon.de>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	netdev@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	gregkh@linuxfoundation.org,
	Pedro Falcato <pfalcato@suse.de>
Subject: Re: [PATCH 6.12 2/3] net: skbuff: limit folio refcount when rearranging skb frags
Date: Wed, 23 Dec 2026 22:41:25 -0500
Message-ID: <2026-12-23-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216153755.893605-1-doebel@amazon.de>
References: <20261216153755.893605-1-doebel@amazon.de>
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

On Wed, Dec 16, 2026 at 03:37:54PM +0000, Bjoern Doebel wrote:
> commit c4c0e59c6b75b upstream.

Queued for 6.12, thanks. I spelled out the full upstream commit id in
this line.

-- 
Thanks,
Sasha
