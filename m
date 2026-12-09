Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851282;
	b=pXBS4gr2u+H5EQg/tter5HjZvNozI/HJTUCrEvAKd0Xl7nAt/N/wMW2/NOzBRGO52qt9
	 +OHNFlpGPC3/3UMHM2+rBC+VHMXkpb3EHkKSeRqypcBv6zcX02R1Xep9whTS2rDh38iKL
	 qd+T4NVLMNPQaacH8REW6pnczP14d3PpTp6Kz3YdxSnByyAioYl8KbLK7JGmpYhWrXaMx
	 EdBKTHFv3QUCZMZoydaExLkUti43LjhSA6Kou0Jdl2a+xVr9YD79nUBBy4TdueaS3wcdL
	 iafEuHCxugLm1Oi8/FnlXKxn/3EeA5JT3B9rH/bnZz1Taxao7I/G3dM4l6ZowzpYgPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GvoopB1naCNdHFMcNVh9A0c6Fkx/eSPyypM/i7FEzfY=;
	b=Z4wqUcTsf2qnlQ4Sc809F1ypCSPd+d8CEQWi5wo1oXFlVru+8LqZ2i2a0/5lPuMqdXBi
	 0lq4ziEkhskO7OrFziXYhQy0Xo6LOa67rgv81UVNi9yalXaLnuvlEqqZ2F+6gmMuz2iir
	 Eq4VQZCmQ9b3mEI6Mluat/XMYMibltlC8v1WxqNA4Y1s+dw0AIpkC50G5vFNfgdUMKul2
	 XTujQnVqXvZacZVNY2Fc372M7Gq5MIRf5pa+xku+IuP7HQVbfpuQi6L5jqrn+146rPyU4
	 rf1KW1dTQVLQqyJHNBakH937nv+WrQuad5kP5wcc6sZXJcr1OUzpZYP1z+JlrxyZ5FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYwxXixj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56A6606A31A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYwxXixj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F2C1F00936;
	Wed,  9 Dec 2026 21:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851282;
	bh=GvoopB1naCNdHFMcNVh9A0c6Fkx/eSPyypM/i7FEzfY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LYwxXixjd66f6FmSN/QoXStedLsRcZfRF9UjXB71cmvZZowdynZ9sGsycZIq3KCu8
	 7Kw0Hiw45hcFYRinXtBvMBa/UMuz0vMLbvmcN5ZrdSIn4qgk3E8enIfv0E+rPOzvSM
	 2y3ZnxiOTJ889GdOaYKlsHoFzmO68AhqAxs70uYk/Kge8n73FwAj40lqb0cbZkRGDW
	 rz8zEzL6uzKQ14CJXvsd2OpdKEpJBWGRkRTPruzm6tRIt7aXM4i91jMFWUA27e4ZEA
	 oGneytetDjTney2iHeJnj9wIoN6wU4L5qFpm8H4FyYktdmrc73sE5NC2AmtL6jFBNg
	 JAj1pq+gedI3w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	kuba@kernel.org,
	hramamurthy@google.com,
	joshwash@google.com,
	Pin-yen Lin <treapking@google.com>
Subject: Re: [PATCH 7.3.y] gve: Fix link flap after ethtool ops
Date: Wed,  9 Dec 2026 16:21:04 -0500
Message-ID: <2026-12-09-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208200233.1459239-1-treapking@google.com>
References: <20261208200233.1459239-1-treapking@google.com>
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

> [ Pin-yen: no ctrl_ops; read device_status directly and hold netdev_lock()
>   for the service task's link update ]

Queued for 7.3, thanks.

-- 
Thanks,
Sasha
