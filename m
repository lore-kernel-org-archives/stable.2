Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219361;
	b=QRlgzKdXcyLJK5tZDSUTjZAV6i7JvbLD5BBZfDFHoj39q0GJAcXMYmhhqk/i0VSpWCNR
	 5nZZgimirQm5WTc9xgzL5oQbSDkgw2Hbv5iW+byEKLFRUZQV+ivau5WRBY2kDdSFAU4+o
	 WacXg4Kb6ApOn2Jb1Dc+0CMMBuXUluHLhARAKaIB6bUgQEOAm2HyShBIsg/opoWvXDA9+
	 ONopx4Rq6tbZ4InfXxJtJ6rATYztqYDhk4uRoWWmriPHInJXm17rx0uUQ7HBwL1jtQMqo
	 KO0QDJ+wNbkBPaycD8BXPJp70LHkkt+WSxJET7aoOlT4LkWRqiNIqwnn22ts1n2ROjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4CMTPQGH5rjKkVC7EJKzfQzUbqPXgoPvzez4h3Aot7w=;
	b=JcGvUQmhaESjRfB/engRIF571QFjsDN7cCT1XnmCEdwtE9PIr2D0NYUvJfja5A95vCoQ
	 WNRvT951lYLoYkOn6o0vt5rrAobYQp4efWj+t4ppxmsftsnS9zjHNhIHeY2Ch3k/bDcKM
	 oY5KHnyVAqnM/mhMqAwAG99Tiiv5fcTsayftTo/j7XXeJsFVKbGmKj9xh9OitmTnjX97r
	 MtvOcw1sv7OC8ngsCKnO/Hxv+ukFssRssUDscndeSx+lQqPaYOV8QCefRl+e4pYSU2iUH
	 tfwEiFbVLEls+dA5qcd8uHe/h9UFSKB2DWLYwlEt5rlbqPmNtIgpFa+d/EwLH8S74aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhFCKv04;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C09606A32E;
	Wed,  2 Dec 2026 13:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhFCKv04
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51A071F0089B;
	Wed,  2 Dec 2026 13:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219361;
	bh=4CMTPQGH5rjKkVC7EJKzfQzUbqPXgoPvzez4h3Aot7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dhFCKv04wgHER4Cyo8Hh8C1rhrwA/X1tX78i4W9wjKMpd8pm2scWeYKL2cFyieSfO
	 p09Jx0FFC3ijNK4x1glYNjoXeZp7WGDhfqGlLKi99meMO+jACKwEjrkx4EJY6F2ZkJ
	 6moH5njWYnY3iqzNqbCLFANXu0ljyUS85rh+4GobBDRU83eEbg/7fisJZsK/45Gv8Z
	 X7HMvwM3KY6rYg3Bz4oPyUSSjT7K6WgcfyaVxSVc4EEjKj6mHN0RleqNYuOav/1RSr
	 yRyhEf7YMDijMY/E5r9lP+1zhJebilrt2v2sQZLFliklgtLkhTSN8KwC2fkv4CsLnb
	 17+U65mDqOA1A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org,
	kai.vehmanen@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	broonie@kernel.org,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>
Subject: Re: [PATCH stable 6.18.y backport v2] ASoC: SOF: Intel: lnl: Enable offload for UAOL link
Date: Wed,  2 Dec 2026 08:48:33 -0500
Message-ID: <2026-12-01-1-daily-reply-0020@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130071808.405-1-peter.ujfalusi@linux.intel.com>
References: <20261130071808.405-1-peter.ujfalusi@linux.intel.com>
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

> [ Peter: Adjusted to the int returning hdac_bus_eml_enable_offload() as
>   commit 978152b2cab5 ("ASoC: SOF: Intel: hda-mlink/lnl: Convert offload
>   enable functions to void") is not backported.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
