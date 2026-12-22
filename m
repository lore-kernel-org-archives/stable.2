Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962402;
	b=VZdwM564wgNxXAWCHMeRLYq+ZEIykhWzew5bu7uCRNcXv3lRS+O+iBaILY5FjaHWNg+A
	 SeXcGch3ywXlH7gjcg+vb6xDaBk8IRfm+MPokAITr6HGJuTq300VhIqMlFKXOJoCvH6ob
	 MjDYYjN43UE8KFuBDqO9PDeHk1XKwKrwMX/gIlbo359iQd/CDZFfsVaerNPRXZrKl95h6
	 N8XRTpO5i8hyf5+eL05jNQIheCOsxSaRcUTTR2ihyuR5v7wLjnG6IeeDJmNcemrlh+Ik9
	 ekPz1AZxQbsrokeLs4uog5vWV3+DiOjy9FVoourpe1UzSX0rMr6uduAKiRzOg9zo6tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c70mSYTZoKktTpeycXh+2nDxz7MeIF8H/az5G/ZqWXg=;
	b=ECylCYSyx7n+dDVD7xoAQqCpNlZJkmM99TpNmhG99XiwbLuPZTv/QrcrWZT3ExjhbzFJ
	 pEAs3w2+H/Rb8f8lqT3cAxrBeqEibAa0oWJtCTqGHxL9ffnbHDQKbn6AG4/3IphxucIOH
	 nqoJ00y7c9q2nxd92duIyUHRLmjxtYqFelsfZP5ajdg+WWGEu9dQBvbmMbKFDNp3a7RWs
	 H/I1ocZJkqzP1O5JCz5xLFUOIUJsh1z2ITr08g0cGNlVutIU2JKVU08++vxybONGkombn
	 K03R4Lauu/e6A9RLwZCVmMt9S6JyGst4kVyMwJw4xm5tI3k05WWymfWA5c9DMYub+rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DW8Mb+VY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F5F606A33D
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 18:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DW8Mb+VY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5411F000D9;
	Tue, 22 Dec 2026 18:00:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962402;
	bh=c70mSYTZoKktTpeycXh+2nDxz7MeIF8H/az5G/ZqWXg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DW8Mb+VYt8kVEGR3Bmc43jmrc/4M86tpuMlYOFlbxN/f7x5qqxVwmRQEqAMX3nwbU
	 gBNDFtjihDS1v5E5kdahjP+d4dIVL6M2Q3Ad4QwEYli9R/jTsVzburkFhYwB+tnj3b
	 YCNygffErdaFeiX3GG3bW94B7gZR2SyNz/WbhCXRPSJnAxHvWcOsVM7NUIIcZnvhxQ
	 suahTOTyVpq2jHoBBZRmNCQeqrluoGleLAf5KzDMi4FaV9siu3ZzPu81WFcggwDSGg
	 gWuaIvXaZx56vxRD9J+QSOdh/q+k4WkFb/ZE9CjrnRMIaUqqFpU7YRWDYgAfyP1MTE
	 J8kbTkPOgK7ZQ==
From: Sasha Levin <sashal@kernel.org>
To: Marcos Arias <matiux@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH 6.12.y] wifi: mt76: mt7921: add MBSSID support
Date: Tue, 22 Dec 2026 12:59:46 -0500
Message-ID: <2026-12-22-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221193400.10913-1-matiux@gmail.com>
References: <20261221193400.10913-1-matiux@gmail.com>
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

On Mon, Dec 21, 2026 at 07:34:00PM +0000, Marcos Arias wrote:
> Enable MBSSID support for MT7921 by setting the
> appropriate capability to the firmware.

This enables a new feature rather than fixing a bug in 6.12: the upstream
commit has no Fixes: tag and no Cc: stable. That is not stable material,
so I'm not taking it for 6.12.

-- 
Thanks,
Sasha
