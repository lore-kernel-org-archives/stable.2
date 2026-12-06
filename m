Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592253;
	b=EFW/FHsO8mGuP6ZxET5/rfPChV5f7s9ks5+TpIlneHxttmxMV8QJolWW6B8d02x0VFsj
	 cBz4o8Gd0vuS3g9Rgn3g+yulvOGinL7aNHOTLStAZ7mlYu6dlyuJp3sUVR1uh+vjMrCON
	 L4B3/eavz3mzlh2mibhgo8rhuYHrdlSfF0kGuySN5rcUYsE0SWLEQgTq1bTCZDQ7W3V0T
	 OBAo4Euj0hX1PCkeq7YEMbFGAAbkoiuR9QT3oXJcv2JeaV8ebM8tMpaM5rC26bGy9Knk+
	 QCgY0ExxxCrEppYQREgYT7iUdJAoMrxuKbmyNVzXiugGxJ2YhZrbtP8hmYRSayQ9j1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ult+G3vt9M3+5zIBnFUjvxLed07Ikpo7RcxiVnRQHrg=;
	b=nyiwpa6qfP5zA2FdFMSFEvIYB83cP0mZ5oRhiS+qfA4ftujYzmxLJ8wozQyKQBYdGADp
	 bPk1z27cUNDfcrJunhMMfOtgmxW5mN7GzWmbEVTVXg1YHSVOE54pO28Fktb6u6vsX/+Ns
	 S+h02YBryMTs/w8FcuNzT4Z9qxvbUL+WSDd74sqzIEplcX9+V/4ahLongU5Vyi9dXeak9
	 o6JpznM3a9/D6Kz/zZ8FmTIPIDmlat+WundAKe4BGnURufuAO+n8FEiiKX4lZhLSahGX9
	 5uo18ywhzZz8+qZQLqdgZlabIC4YGlE7HfFszH1dipmQ8QlIXz866/4+IZ/CzIPfpQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRqpwPxm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31183606A321;
	Sun,  6 Dec 2026 21:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRqpwPxm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AFD41F00A10;
	Sun,  6 Dec 2026 21:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592252;
	bh=Ult+G3vt9M3+5zIBnFUjvxLed07Ikpo7RcxiVnRQHrg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oRqpwPxm2jptlJcJyUwDfu2lnZi0FoahMEdMW0juDVhiOsRweyelF70v7Vj4c7+4j
	 s33vmVOixuXRGhzx2Z0M7vjSYDYm6Wp8f3gd1EuTkpXDLFBPlw16p+ESYPJZgKtx/6
	 S9y3y6Pxdhi7sJNJiLjSHyKMzrdR8hVMk6ba6JuelOM/06iEKF8XZ/i7eV6UU5Dd5Z
	 p7R2A+LWa6f1HOXigAvA9uU6MdpTc4WLy9jd2AcRbqI2VH7G2J+hsXeGGYSJZ3SBNM
	 ftTc/t5asIG58NOmxjQPEttME46gEmU5yoFU6UgbZyIhpt33LlrmN7+kWbF+IlgrDj
	 uBHRu9iH6p0sw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org,
	Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH 6.18.y 00/14] io_uring fixes for 6.18-stable
Date: Sun,  6 Dec 2026 16:23:52 -0500
Message-ID: <2026-12-06-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205231147.4095031-1-axboe@kernel.dk>
References: <20261205231147.4095031-1-axboe@kernel.dk>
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

> Here are 14 io_uring patches for 6.18-stable.

Queued the series for 6.18, thanks.

-- 
Thanks,
Sasha
