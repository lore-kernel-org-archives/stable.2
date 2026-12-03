Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305690;
	b=T0pLf91I3oQCO7ut0qag4bo/E/4MWDTexhT7R9EqecK1frW+xbXt0UVxJ0LZm3CMXAP/
	 bTiln22ds2He7AbNY6t+JjlPym21WIk7H0j6XlWhXUXua0wJLqrYMKPPiGs1r1LmCzL2N
	 m56IyApOuTXN2i55pr0YOpyFoD0KhT5oOaa0D05hmfB6kvd9YtGL2XIXCzd6Fk4tZWXIY
	 WjRhAbpvpFj2+zqTyYq+Y27WAUdhzuEWp5N/K+JCl5ZBln69dd/AoMtvNeecUIXUqF2OH
	 J/8NMqmAKX2olVBgmU6ArFCR/YppF9V+bEK+6uu8w6xSJVq+mVrfaOeRSpBIWjL3h3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7vMIm8t/fvFh7qgygBmxsKH/AcxACk1jAAcybxJK6Js=;
	b=mscPfM1ljbht0oVlsIRDcFQ9yigqYLJhWnOCrcstzI8jz5e5MwTZgMD7fPjNmsbj6RsV
	 Ls0QA0qv+VoQnoNdTaRB+pbKf9L5aTy/EmlleRDDG0pFkD/ZQFXoQvrAXkH+2MT/gBsy3
	 DaG4N+g9KhhVhtW2bpqWMPIcBS0wWpzXzLHgLbfR4YfcF1DY+KDu7fnBWDNr2oS8Rnekh
	 dq8xq3UHvY1looSqRnq1VRoAfwcsCQw7d9Okl62uZ5xcgaZaKADkaBE0dj441anzWl1+O
	 AyQBCm8LlHDbfVDvnonOtziYoXMO6eiEAGWqFTcVlDWKrn5qjfb+ybvHQkPZlG+ZR2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbQNGsGI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E16606A33E
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbQNGsGI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90541F0089A;
	Thu,  3 Dec 2026 13:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305690;
	bh=7vMIm8t/fvFh7qgygBmxsKH/AcxACk1jAAcybxJK6Js=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jbQNGsGII85mMc+/Hu0OpRb5Ez8uAovf2/sb7dROi6vzeYevIUF7okqBOGtdgWglu
	 MzU1eTWJ6rV2mAEOcRL3APwFeDHKirRMVVK6neOenAzZtT+PboIVZOnShbd3GQJjR4
	 eQxMPaYl79iUnHIo3ya7Qpo+q6qTvoBg13sVDqZe6OYOmLG3Owa5kovXcqtLFsZ+t+
	 jOpcHxmxNSlkWWpHN0XQSuQzzDqsEUcJ+mTM/VBphdY/a++TJYv10egbKlTnAQhG+Z
	 K2YLGlK1ndH+YMNq9ETD8/hUby/1cM15jNr5wdvku+u2wBRbcx5eDwJwvq4CrIuory
	 jTIKspobkWXYQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	kbusch@kernel.org,
	sagi@grimberg.me,
	hch@lst.de,
	martin.nvme.dev@gmail.com,
	hare@kernel.org,
	linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org>
Subject: Re: [PATCH 7.3.y 0/3] nvme-tcp: consume TLS records without application data on a live queue
Date: Thu,  3 Dec 2026 08:47:41 -0500
Message-ID: <2026-12-03-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202-live-stable-7-3-v1-0-a1c81558f118@gmail.com>
References: <20261202-live-stable-7-3-v1-0-a1c81558f118@gmail.com>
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

> Backport of the three patches that failed to apply to 7.3-stable
> (FAILED mails of 2026-12-02).

Queued the series for 7.3, and your 6.18 and 6.12 series for 6.18 and
6.12, thanks.

-- 
Thanks,
Sasha
