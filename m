Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305687;
	b=qM5bt/5bIs13SIGax3A5RxcWRWofsk2BGmomqfKDbxV4Baq6Yge9iMU0rYv/m9fXEJAm
	 d/ZA+mKsfYCM++YKpEwCnhLxJoRtNkPGQShn9roxHX/jZ4mQAU1YvLdqzvDVxhc/hMmZW
	 GOxXBLIovDrVX5cVUHpr5a7Jtjgbsn+8oiYvDFQOxWwqKDtTzyX0cqQxGTKh5MJ8dVYBm
	 E4iG8P2cHTVgeqbC+d+qQySMFhlapSN+OgD5g8la5q4aPKLXjCMVSTYW0Z+h/X8G0Cnup
	 j7hmIXOIkhAmRwSUi4gGnALFE75ZgVKRmLx8L3znHy8gwENLFiKOGQzmSJY8mOjKtOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305687;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KaL31Wu7d7VO82tw45nWsCuoX3/9G18y394lhLWR5hE=;
	b=hLzfgNOAzjit7k17V7tOc/1/X9GLT+tZfLyEw9joIJf8UxmlPPuuTEXGEEvuJra9JQso
	 sGGKFx1whsJLMNArWPf0ABIhpTv4qUZZs2Lbb3mpTih6dFXUoSFzBD8TlWqx61jDCAx/M
	 aHozMwqaPKJhV4DuF9ymq8sk9/QQb/PpvhQb6bFc88Y8aLBTiT/2/8C/G9EaitI/mICdB
	 OoQl4nMl8xDgmwQPq7/aEn9fR0LAXH3GxB4dO2L4Sua2/nNGkrLXQR1C8tyk2nsyNYPE5
	 GGTinLPM8tGrdyPyq5H165/au5bMGRH5NuVWIK4g6Et31tNktGCPVUu0oBeqJlpwlVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyCyNqac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33E5606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyCyNqac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B564F1F00893;
	Thu,  3 Dec 2026 13:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305687;
	bh=KaL31Wu7d7VO82tw45nWsCuoX3/9G18y394lhLWR5hE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OyCyNqac2wsvrwmvHoltGT+4cd7VzkuVvZ5roACLtKOQ3p7PnVnzdNPo2Tu7331jS
	 A7duf7XDw7W3+jSbIlaOWpRIbFmvJM5HqhNb3JHhckBQNKSVML+Igul6yQOYEBlQlt
	 e2c/6beJqrJGlqJWVpKYithubL1Ns3ScD2rfp4Pbkid5PQSWEXtcOVqHHD0pEkZlI+
	 gKxZHo5i3cnZmvQmvOLvgSctoDDM10xJHyQBTRSmW+KZSYOgE7/neCeN5aOgp0x/n2
	 zQHvADyWgxcr1bEMN89C6qck0dVFzkWqKce0TVksx/0yKqgeLZeLFo5d+gkTqbDrJK
	 wK69qGGqcxIXA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Kent Gibson <warthog618@gmail.com>
Subject: Re: [PATCH 6.12.y] gpiolib: don't overwrite the entire flags field in gpiod_get_direction()
Date: Thu,  3 Dec 2026 08:47:39 -0500
Message-ID: <2026-12-03-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202150120.94305-1-warthog618@gmail.com>
References: <20261202150120.94305-1-warthog618@gmail.com>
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

> Update FLAG_IS_OUT with a single atomic assign_bit() directly on
> desc->flags.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
