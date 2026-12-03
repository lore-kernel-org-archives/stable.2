Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305685;
	b=wk0IBdUan/9dw+z5la8AJHkLZjKqSWeTjWD03Tv5drPgPgS7n9eRV+so2DFPpkA6W4Xc
	 7pn8neKQX1V3oweokYy9uW9Iyk2L5OCcXLFTG4FHXvdMJbVQOSn3nJE8cQSJpjiQTn82w
	 2BRQSTGP/qwSFY0ii/qiVhOVXgWjHM+mDAr8OJzhuhb+sTh88VSiStpP+7wOY+BLM2sQC
	 BiWGupdR4fLAA4n6yz1DpnFTz4YQvieEMYNYij5QR1tSwskOkruNoRE7EQXeDtoL6qI65
	 yihP3ysUw9GJMbmKSMsCI+mqIn5YivUN68pZPZlJqWI8SuZELu0Kt5WhIqtgEUYw3wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305685;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=heY5ESmANz9Ay5hHROUevrftEpmVPeK4AlRxosYB4II=;
	b=Q4MAYKjFX6tZzPzVwb4LIpYWZ+K1nvXVY1WiV7M1zKbLeiRkNo8Ij5+gdXy8/wESpZyK
	 /95qcIzA9cGxpHn47sdCjVek2ROQJBv+t10WgSdqSI6qMNdQgZXNXtI4WkZ+IKfxwlann
	 Jx96oOaOEYKf0HqeWnYUG5XyqMsIYrMUQx/rkT4Aq65DFg3jj4+0QJQvkbwP0NL5KrWdw
	 N20o4opDH1nbKDOAWA45DWyNlyxpUiYDfLmIg6nKAG8TG0XFaVcRVVlG/0L8eK/Uxi27f
	 9OJbcxu1BsmIe2rJjksDlGlstO7/iJ33nKQvSeKsdjQB2c4bOwonwdoxu1hTgnS2PIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j/EiAH30";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445F1606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/EiAH30
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 027931F00896;
	Thu,  3 Dec 2026 13:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305684;
	bh=heY5ESmANz9Ay5hHROUevrftEpmVPeK4AlRxosYB4II=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j/EiAH30T5zHQLYYtMqiJCDkYUbb0ef2EcqLS3Jge/kA/hk7n7vzYjHu9iMgCJdkY
	 RGS8t4YYCMWpOSsz7I09BODM58UWHBP0yRM7r0vocgqBCe11hhZbSwHzbkjECXpukj
	 9ISrQ0HbSn5dw6/JizPK5GuQpVPELRud141H0QUf03AlvBzBeQ5F4FM8ST/1H8nXeN
	 jXga+qKmS/Lan4bFddm2AjxdCKrWDcZ4lVnhaqj5t+YXe/mKFWMN6tb27cJV38MBKm
	 YgMkjTFRyvpX9IU+9ivwFgHRhqSI1sbUERezIN5d1qAMEBQVBdyIz11UTsZDzNH/vI
	 rXXjfktFSlWWQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ray Wu <ray.wu@amd.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Hugo Sales <hugo@hsal.es>
Subject: Re: [PATCH 6.18.y] drm/amd/display: Add the AUX backlight minimum once on the custom curve
Date: Thu,  3 Dec 2026 08:47:37 -0500
Message-ID: <2026-12-03-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202114303.2379180-1-hugo@hsal.es>
References: <20261202114303.2379180-1-hugo@hsal.es>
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

> Rescale the curve's output to 0..user_max and leave the offset to the
> caller

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
