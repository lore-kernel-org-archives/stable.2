Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219377;
	b=c7CM1DZx4/LI56nGTeK95TeorWpgzk4Cu6bdDkm4uN+4dGkP2JMGQg9yfB1532PeUCfM
	 moRMZtHeywRPLzG1GyaFX/kmWqOoaslDqRSeonvZgWOy4MAy/Rb1SoP1IewihGpEPAOl9
	 dAnh6oBsQqDhrqDr9+Z1C0P1B2fz/NDwIIDSazWlyTHO2jy9VBecEKDYudqW7Pmm86WDr
	 aYBJuiuULGPYCdTdKOpp1NR3MCJAe3gWAppdq54U/hMVu26vC6qSE2JO2q29yE4qxroMc
	 sKQzodnaFgL9FlQIB7PL1uK3Fa3m1kdK3SSu9lhcMAybUF3AlR8Rgz2rAnX2uw5rzYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I8Yj38hlir6puS+zbXjMIpoAbBhlL35v58J3tf3QkYs=;
	b=O15L8MHHxuYdTS4INeA3J0Xp30qE8qsyValAkjKi233DxaNLb+Z/00XcF4vsOv36fqj0
	 4qyEaeoELUn65i8kfUQb3vWXJAu3ZXqXyZkea1087LzzTPUVtQVdRND4F5STEr1q0A7s5
	 hnTqOq/jmFG4wgGMTEwRDhWfgQTVvnOY8OZcSyJqfUeNFo35zSeCTt9EvWyUZTjr4Kf8f
	 nCJozt2375ZZYoVtSvvzw6RFMKBZJilTxBUzNeMlVZKWZ3IHWjEnwypQ1K9rsGCK0TLVI
	 7kPoDsNSfW+jZHqjyRHLJfjApodOe22jIadD5L87i3d384A8Rs6DzUKF5LeedWWYN3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKL5kbfO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8B5606A32D
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKL5kbfO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 217141F00A1F;
	Wed,  2 Dec 2026 13:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219376;
	bh=I8Yj38hlir6puS+zbXjMIpoAbBhlL35v58J3tf3QkYs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nKL5kbfO9K8V0A37fWoDIZSgEIlnSvOl9tDjUNi+a72BSSjfPUPa8kPJGO1uePhOw
	 M2udtt9BKkd7OlJ2J489BICy5jixN7Lkobc/n0bzDC52ahEN3qhTnnFqeq+L8/kVRu
	 eLiplpze80PXCHJ5e/GrwLvOPaEtQwwDaWyM4sVIn4dF03EzV23XYdbsoyIYiDtZKQ
	 SqCKouXB+hRmi60DzJQldYesfgrnGNom+wd7IWvyYUdUdvdhCv78sKrwgCyHcIH/DA
	 SKg1ewM81jC/IzXM9sJSHhngg574zFm1IIL8q8VKzOzKF3gMbzyl/IqB+0amvQ9BJ3
	 b8QR0ao2NiVFA==
From: Sasha Levin <sashal@kernel.org>
To: Amir Goldstein <amir73il@gmail.com>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	Christian Brauner <brauner@kernel.org>
Subject: Re: [PATCH 6.18.y 5/6] ovl: port ovl_create_or_link() to new ovl_override_creator_creds cleanup guard
Date: Wed,  2 Dec 2026 08:48:42 -0500
Message-ID: <2026-12-01-1-daily-reply-0029@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAOQ4uxg2AHZaL0dDpMnUB0nb6=MVwSEW9R884EibCxKds=9WAA@mail.gmail.com>
References: <CAOQ4uxg2AHZaL0dDpMnUB0nb6=MVwSEW9R884EibCxKds=9WAA@mail.gmail.com>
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

> Please drop this patch. it introduces a regression which is fixes by
> 87c9e88ac4a16 ovl: pass original credentials, not mounter credentials
> during create

That 6-patch 6.18.y series was never queued, so this patch isn't in the
6.18 queue. What is queued for 6.18 is a standalone backport of
86e2facd8630 ("ovl: bump the impure dir version when linking a file with
origin"), without the dependency chain.

-- 
Thanks,
Sasha
