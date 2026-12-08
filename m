Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749302;
	b=hsiVYujU8kxxFbk4kIpACvuhl7JPH7BLrKh2whnf77YkNeADiSV7EAxNgtTWcLYGVRNK
	 a6lxmjQLy3ZLaxZCzli670tGJ3qskNhhXd3fD2LPFmc6XxygTAPcFurJ6N1ly4ubIhudW
	 gQoq2sL3Skr1/9zarK2VwypDcgBfNqSkpn1TjrRi7MZO3r6fLI5p9MS4R35A81ORNV1my
	 O7NyC2MlF/YYykwGti+MfBJDsDwixa/5bte45DytRRL8jXSCNrjCunAt4/8bbGCHWo3Wv
	 SgdTaTGb5Lt28j5VUa+tt8G6x8+Hc9J9gpRds4QhCZzRMBTU5KgbDGOFg3wTjPrqOEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AnJ/aNveWfYKn4W1QM519lIHsJldIbZznWrRA3XUGQg=;
	b=aKdV+OZ7Ukfttynzfb0Y5/LwQac0HvG1Pca1WObW0ocVThcKSntJNfwax+bxg1kpqZJc
	 Cy8ni3sb5dPh6QOEeLf4Bfta+zki8F+BTa4piNS4fSQX4fzGIc3ShW5XukQHQhJccIeUv
	 VgH8eeHuEh6pH8bsFg1UgvB1puSekM6OWV+0t2+GETHmkNAV7dBZ64uukzPr0pTjYYxUY
	 OJXlbtanEaIDyzLYpN1g8yTzeNLZjzkPznlLf/rsrSsXLk7m0vWMt+TtND9qDseG6svj3
	 NJenkNWHBrfEk32dqAJ3ydbCubJhSBb0KDHRVkAY1zuRIG2Vwc9oS2iRI0baT3cUJ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbOhMjfo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C8D606A33C
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbOhMjfo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6697C1F00936;
	Tue,  8 Dec 2026 17:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749302;
	bh=AnJ/aNveWfYKn4W1QM519lIHsJldIbZznWrRA3XUGQg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gbOhMjfoAah1xSTqKjOuSkpWlWiQ8+mVnq8GvIzT5Qrtf8DnWQTl6WI4v+KiV2zRK
	 N+2gjNRk9VYn51hRgUomBZyfwaTziecnfihDGswbjU61DfwcsCNqhQNyeD5xBkO+RU
	 D6s6huiB1lrJ3BovFKrvNIvlK1jTApjuOG90upjTgN2wDWvD/m9ol+OAVHi71Iy2sP
	 77/IHrIXNoeunLbmEk/mmnorpdHoZ4pCJZf9P/W+lDVtZ2BFF/ONhDKyvJwwkv+6BT
	 GvYUX3457kqmMLKR+j8MafjMr2vao82v61/dlyEDYwDZTDOBqCrEV8qOJ3hecV/C2N
	 SIrLJmESofmGw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	azpijr@gmail.com,
	Vlastimil Babka <vbabka@kernel.org>,
	linux-mm@kvack.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: Re: [PATCH 6.6.y] mm/slab: sample slab_state once in kmem_cache_destroy()
Date: Tue,  8 Dec 2026 12:01:13 -0500
Message-ID: <2026-12-08-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-slab-66c-v1-1-2eb068a9f5c6@certik.com>
References: <20261206-slab-66c-v1-1-2eb068a9f5c6@certik.com>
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

> [ adapted to 6.6.y: guard sysfs teardown with kobject state bits ]

This doesn't do what 088bfdc0d794 ("mm/slab: sample slab_state once in
kmem_cache_destroy()") does: it makes sysfs_slab_unlink() and
sysfs_slab_release() test s->kobj.state_in_sysfs and s->kobj.state_initialized,
under the upstream commit message.

Harry, Vlastimil, could one of you ack this approach for 6.6?

-- 
Thanks,
Sasha
