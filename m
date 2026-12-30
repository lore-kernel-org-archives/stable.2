Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663535;
	b=5Ics6qPCJNTGTfgyyInnOdcVQuwjcJNGp5uMr/CkPEPaf7ZPYftms0zFxl3ytc6FJfVQ
	 QB/Qbf3FmenPUnI3NoU9dvPukJRtjeQrHayv24CGNGnc99dYhxSufEDl2oRFUdp7O1T0g
	 P6HYpghh4bb0LcOHtmJPL4XtkEMAr8tddUraAnjzpt+wDHqIu/BQf5xNuwtEdQPSHWam0
	 lNUsKrae+d8Dk3PwixGD7DXTTyU2anLVlSBafetHd/BaKZlwFzSbifvcOBK/MrJYEVHka
	 lFdIA7/FbPdqb7O/PpL38iifbieBhBGiDvDyCYpWDo8TtsWrGUpuWI/N3dnrfUSTczw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ALCzzgsa8hZRknZpos3HS5DXzq9m9IBSlsmd+IO6yC8=;
	b=PR73w5+hwgbrqq+tJpEqbMu9FGm+Z9aqYigVw5+v4IfgtNxPmffCOWNo40ybJtd+kQ7L
	 38L+n2x/5yATqFrlogQC98yeL46xhrbejZrApjvedDPnpHeYfUc3HWpUNqxb+RXMUDFTt
	 jHJZv8Me+l7zrC6ttdMSpsr5GnEV9xK4ybEMLtfWyqPk18w+nDQzOVVCnxQNYTI+omVFU
	 hyCjm0Fb4QYZW36fjZYSw4jpxxD83qMsPF4AIKB5pcd3jBiUBqDTsDDg4E/SF+D+zwDil
	 qcBSO9Ux3NdAzBM36XbK68CbLupETIHnAFQJ1EOUNLn9A2Rm/EODMDkBcRXUO9ItCQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dY02eVCM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D42606A688
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dY02eVCM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDA2B1F000DE;
	Wed, 30 Dec 2026 20:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663535;
	bh=ALCzzgsa8hZRknZpos3HS5DXzq9m9IBSlsmd+IO6yC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dY02eVCMQaTe2uRXId7M2goI5X2fht1FDFjPmjmhO1/8SAxs7zYcNobj+kVdyU+7W
	 iq0yP+gE7m8EdVvU5uJZJEuEV8riNOEmQ+1jbBm+u7UUyD1RY9TAxAt2lJUdsVVUGs
	 aVx0n4S0z+7x6F9Ih/49kD2N2k5Sld+FZXALT6LllMTQFwdRPKkNooFZvHHIYqyESI
	 xl4e6qChS5uu6i5xCgPcDeJI9oIwYWJb4VtzZ5F6QTBA81uoA9OPyk9A1kjEr3/aZ9
	 QfYiIaEaTYGmwDJHmKRu9/ZfS3Q1x2mp3y8tlvO6hWGTv+66ebcvD+NPoPNudBSl2z
	 m5450hTsYlrQA==
From: Sasha Levin <sashal@kernel.org>
To: Arold Ngoumkoue <raskteg.dev@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH 6.6.y] pmdomain: sunxi: Unregister D1 PPU domains on driver removal
Date: Wed, 30 Dec 2026 15:45:00 -0500
Message-ID: <2026-12-30-1-daily-reply-0028@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228171533.195304-1-raskteg.dev@gmail.com>
References: <20261228171533.195304-1-raskteg.dev@gmail.com>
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

On Mon, Dec 28, 2026 at 06:15:33PM +0100, Arold Ngoumkoue wrote:
> [ Upstream commit 9b3137eb3d70b01eb1d8c75d26515232620d12dc ]

Thanks for this one and the nine other 6.6.y backports you sent on
December 28. They aren't needed: 6.6 already has all ten fixes queued,
from earlier backports, so I'm keeping those.

-- 
Thanks,
Sasha
