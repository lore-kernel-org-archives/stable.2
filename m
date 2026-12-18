Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598420;
	b=P5qB/tiG96qPuCjDGRMCsl4p5VE9vfHS2RHzO89D6Gb+BgxatLZf6ZhinImJkYluS2ZW
	 Rur3QF5mG6zuAu3zrRbRjoN2pVmXouA+N3M2D4P3eW2Pv+bDSy7+QxJpMM/WxentYivOv
	 rJujWJLJxznWmcRns3cTiHThkZ/K8udSzCh7T3KopkEHBxrOvifiKftSy+XazRCLWA1ua
	 HtcCX5HORMjz/rOHHa2LDtULNzkt/TkTJobepY+PaUkoIROgN/vql3vOXYVVCQqfqFUBU
	 mCzYQr+AjAUSvtRKSaAGJjsnLB3cpdO9hHuD/tRY8n3rsfrTHqaLVMI3fNxV2Ok2++g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=n8ct3x5BZe+N1+McSajJKGbZ1XuS+vv0rKn+hFyBBMM=;
	b=OB9AX/8uAh+kP69XO3SHEaQX3NJ8igEZC8z0QzdDLVy8PXRXRLYnwlQszUGFbcIpd14k
	 UHbtJu5Ja08bu+ysKvyA7ywDZgLKJpysqZP2bosFcHp9OD0FVMCVKNw9zl9a15kZ3lfck
	 jEiPi7lKMPYql2Y7NDj3aH0q6GsLDjiB0CT7KPn2fpp5UvGd14HxCRw9eBETQf2PgOB7e
	 DXLO6ZELuBcSZW49mkkYbG3NGPxKjkHcsWy8dXJKM57sSft13cQ+Wd2RJf7E1CRcGPtuM
	 MIUgVnWycF8IiKeXmUK3f5ez0cP8upvLXW0jQ/8MhnjCRORkum+vnCB24CCj3Bp+BNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFtxiJsx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0D4606A6AE
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFtxiJsx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 315A71F000DA;
	Fri, 18 Dec 2026 12:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598420;
	bh=n8ct3x5BZe+N1+McSajJKGbZ1XuS+vv0rKn+hFyBBMM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GFtxiJsxJSbpITjsK6CIvovL6UurFbXsCMUdYun/GyAFHhE3HWrVyGw21ebgrXDN0
	 ak++lP5W83nDg3RyHu0/9Kmw06OV1u3MLhQRC6nu86LTYGQ9qGrn522WOFQu3hZle2
	 aG+rejLn27/G1lW9O6SH9jUChuvkrixQ5xzdlTsUb06vpbdvrVHW2XiebjOXiMVunf
	 OGUTaWmWTraijvFLJvEhSPdt2XNaU1bj4lgvj0KSst61jj6iIDA6l4o+EWo5GNZ1ZE
	 21VRxmTvF9cblun+IHUKr9fuRGxeYjIsAaSx5+4K9OTXfuDMLCOojXDpyh7CTQXO+S
	 aFv5jp3BCUXyw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Maxin B. John" <maxin.john@gmail.com>
Subject: Re: [PATCH 6.12.y] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()
Date: Fri, 18 Dec 2026 07:52:55 -0500
Message-ID: <2026-12-17-1-daily-reply-0037@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215184841.180662-1-maxin.john@gmail.com>
References: <20261215184841.180662-1-maxin.john@gmail.com>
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

> [PATCH 6.12.y] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()

Queued for 6.12, thanks. I added the upstream commit line, the mail had
none.

-- 
Thanks,
Sasha
