Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978832;
	b=hbzts96Mtxkw34aiMfBbUJ4gmAjg/m7uGvYV9OlTz3NsDxTnwfMHJQWFL+bmKRdI0QuO
	 3RXLfME8l2jRH3iIlQGC6fXr20DryoJeRjH+v6wsyhKDsXlDFMZilpkGKPVd40uK0IhiL
	 VHYj9vtr3Rj4EYCpA+HIPSN8pcXhuhfhtKTzbVZz/s4W5Y3k8A9US6u4D6d82CbdS/AtI
	 zoQwEIuBR87bl7Iqu+49ZpnKYzVLr19A6grHPOAEBQPhBQ5LbLDarE3lpVOP3iIN7BSg5
	 ZyjHK/Oa3Jo3KMOfM5s/dkGW5fzV7GTYL7U9xCmp/ICnzyA2i4G4hHOTmdUE560QPPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qlPDFkAVDeiWK7prXUP6ILGH7k46Ajx9fLsTO9jqQU0=;
	b=JtgSFbQsMuVzFrhecE07IHisPhf2MB6aNyZkY6wodVFjkX6VGM3nYfRqrNX6C9dgEusj
	 i4CnSBJ0+I3T7yTNu06LcSGZlck5/CcNVsgI2F9H7GHmVGIT3CudYsEFQJxruOop1q2xZ
	 7fZLWtyEL9gDqqktRFRJDKAvkDLHvQ5280NmOPQ649ThcJH67OlWkJwib1WCEwtsJB7zk
	 DdnXhspBFsTUTRbExWFysmTE3/Rz4g0p7djqACN7UOhgxqeCCCcIzxOdcTJpAqz+7sWgH
	 3YVHKaedLdHs3kZYu6oPYvgSNvUd9njPjJgYLE7UyMeq7okgbfSN52reSBUwm4kT5AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXaaXBIp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB2E606A31C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXaaXBIp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67C951F00896;
	Sun, 29 Nov 2026 19:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978832;
	bh=qlPDFkAVDeiWK7prXUP6ILGH7k46Ajx9fLsTO9jqQU0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gXaaXBIpxQWcryirFFrw6EVZCcY3G/t5n/RQZwVEW7kjtPt+qgWi2kTX4SkHdHTG+
	 60z2By7L/GOEhKB0KUeGlyREVLrWD7jdKas6ROJIBNYg1+kkdx07SueqR2RWCMuAOS
	 xVAnHIUWsxLaqoy3EjDE/tMjsEtvkcsMhL9j1vu5tBeSPbDcViEpbWwcLSu4P0q6E3
	 gJ6Sq2VzAkix2TvG115LUKnEnQoUmZ0uwpWSFUG9nSDfBv98U3djKLmkyqtQSaVFCR
	 6iqeyQ3bD7tyB9rBajYJZkOiSS/Yq54Tj2rhjKxkuIuxgKF4v/7M65Exxxxd7oNn9v
	 EokoHKt6iexjw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Boyuan Zhang <boyuan.zhang@amd.com>,
	David Rosca <david.rosca@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	amd-gfx@lists.freedesktop.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] drm/amdgpu/vcn4: avoid rereading IB param length
Date: Sun, 29 Nov 2026 13:59:49 -0500
Message-ID: <2026-11-28-1-daily-reply-0022@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-amdgpu-vcn4-61c-v1-1-0f4b00ae33c2@certik.com>
References: <20261128-amdgpu-vcn4-61c-v1-1-0f4b00ae33c2@certik.com>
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

> commit 3b4082fabc67c9780b06eb959e59dd92fa79c0f0 upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
