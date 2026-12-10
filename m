Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928039;
	b=SxUpgdMC8x3HYfXMw6lzNdBHA+Z2+1YxqdRfTizcjFqATSbQ+ZSFYJtYsMRz80of9y1U
	 l0BFjOFTELf/zRy+D92km7qysmDXCYJ+FyKL1ASNPukhPR2Jucsan7Pde22nG25sTARDM
	 R5JGwaixU+///QUot+td0AIVsUhomr317d/9fhRj2dU3wTQT1HCOgVDQjEdf1KwGHNk5v
	 I9tYiEN65/OEj9NFgVP734mZj/QUjlKyYQZd5/35iwDs9MCbn0kpB6DU77qelhW4TYFXb
	 Qr/WKHOlw1h/kIbWsfRwXOIKzAFNgnacPbEPPiFiv0UWNmRRjqGJHu10rW6HtFRtyAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gndlhOiyPdeBr/wJrlIXu62BPt5g2VYmSaZnoKLfUwg=;
	b=IDY/xXSEJBMg1jT5f9/NYpwmnUK/gXdQJ5rF7o6dHHsFGQnCn6ifzrHCxBdm+Z2QyFFU
	 6Zqb6tiEqaLhd8HPMapQjgFzSVjffZXtF4Zc7OzjZHJ9nugc/b1sMQP8rFiXX6n2WAvmx
	 x6Hh9KNi82FHjN6zTWh1T9O2znz6QFr6CO7v8+s3R487LB0c+FyRKj/Z8QNrZme+EcHkV
	 RXMp145nHrEFt0A3ucAmqBrnQhRTuQDxceu9U8oJ/JGBWWx52AmWgCdBwR8O1Ntl2TLMj
	 ENOk5t1NFZQ9lDpeVqSpsJ/YEWqYFfwmP7uKZjOyqiPARftbT8nVC+Kpw77ZmV1UezQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WhA6+cJq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E993606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WhA6+cJq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FC051F00936;
	Thu, 10 Dec 2026 18:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928039;
	bh=gndlhOiyPdeBr/wJrlIXu62BPt5g2VYmSaZnoKLfUwg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WhA6+cJq9QiFZa2k1+jBjIuJhFIeiYOO+KXPMht3SxfKzulujrVY4/JhUSXNBJpzj
	 E/FsKkugqp8c6iaAX5vrcN9VWnQbP4gjEI8Xu2HsAbAa+9tjdgb0gr1lOBwwCE6dEl
	 OBwom/lVpPtAxHPQst2nAK8A79Uj6YJs56Dnm1icGpfVBQjrMb/TA+djoa+8aoELpu
	 +VMlALhtMogFx0Dm6Hh1sX3aaQcxymrfrFtbfvA/UTtNQ80oOZF3aKrvzkIKWCS59L
	 MFV2Hh7570r1SHmvfgpICiv4ULv2r4M37t/RvhFaOnhBRUGgHxM52MYi+yLvNpso1W
	 UF7H9aAskAEoA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Guidong Han <2045gemini@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Qi Tang <tpluszz77@gmail.com>,
	Junxi Qian <qjx1298677004@gmail.com>,
	Sanghyun Park <z2ad0nam@gmail.com>
Subject: Re: [PATCH 6.18.y] eventpoll: pin files while checking reverse paths
Date: Thu, 10 Dec 2026 13:40:25 -0500
Message-ID: <2026-12-10-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210002515.2159-1-z2ad0nam@gmail.com>
References: <20261210002515.2159-1-z2ad0nam@gmail.com>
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

> [PATCH 6.18.y] eventpoll: pin files while checking reverse paths
>
> commit 8b7e8245e2293078f657521236ac92c045552e5a upstream.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
