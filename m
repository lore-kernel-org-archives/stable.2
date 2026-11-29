Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978815;
	b=Vpiy5SAxySJYCSh+nKsLjjcvKsY9ZJgoNzWdbxW/2JjjklovA7mkpSkOl+vujndigWTj
	 iJxkLl8ivBWPajsQiLXmDfhvLB8fjsIbCrXhg5WIWbAvw8zD8OCVEmCKR91XAAR5BpozC
	 HeeQB2ZayVPL0VCbeSR2lfYELtQ1p7ULiWtfn+nIvvlyoWpPuGWG6OZOcba/eSJzxpKax
	 8Z4Ib/7lz6U8ypvnKnSc4wX5ZtVgHoT2dS8wk5UCp6WuAvZ+s7x502uQk4r05GUQYWlfw
	 7LWa2Oo1R0hAh2IlATfSqrazIxlt7BZ1ao29pxHwjn4RVCKVqd8eUUsgz55F7UmrRPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978815;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E+Dt54KWgvAFm57Ih8bAxMOLKZtUuZs2jTJiMOdjCW8=;
	b=yBUT5VeUng3u4t926lYLB2bEcM5CCpRYWuFJI/HSWexh7+PN220xOLUeY1EWFl9AEdgT
	 9wXqbrI8FPXbGooF3VJH5AA1db/st3U6JVoca4VkOL6u0qA+dBBOyOxGnabcLCXb/5GeV
	 Mocp71BboWTcC3/VODsz/ZnBkQPKl1Bkseo6+9QiJTZeBpz5gdFWgB/pGOdOH29EQppbb
	 qPSryaREf4F3sldWsdQfhu/mfLpDbRvIKyehX0QyIkWwzSawyv864iNr9ANErJfJLydk1
	 G8sB3CTywYh3Vu54vDMtA4GGTT8F9r/rIQSmhzJ4Pm4Dh941a9zBhFCaF8QlfkZc/nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CILlxYbi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B68F606A32A
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CILlxYbi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4EED1F000C1;
	Sun, 29 Nov 2026 19:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978814;
	bh=E+Dt54KWgvAFm57Ih8bAxMOLKZtUuZs2jTJiMOdjCW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CILlxYbi+X1OaJxYj/+cK0ZXUMvYAjXKwaSYNGRYp+mSgyHlDnb3aMHMsb+klg2df
	 7ZIiGP5ENA17AcBz5Yo0hWdwHQwF/H1QKZJneLIn4t9sKDgBMZOBx4ZcVz6jxr4xFx
	 ZCp6vTtpayInE4O3MZmrDakBBHncBsImHVuppYjtsZazNf9pvmYDWbm647rSL13PE3
	 finDuZwOcqo2QRUWB39NrJPdphyAalEm+2e1KB1t/IhkGt3jZgtN9sTY+o9JrAgDQA
	 4EMuxvg+K+qvMylmGl0IOOzrTZhZ/Dhiugb5LyhnRY10I0lzPJiwe1OJleLEnTAYFw
	 Azq8E9RE15UNg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Haden Sangree <hadensangree@icloud.com>
Subject: Re: [PATCH] Request to backport drm/ast: Handle framebuffer from dma-buf to 6.12.y
Date: Sun, 29 Nov 2026 13:59:36 -0500
Message-ID: <2026-11-28-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <62B1A359-C39D-49D6-AC40-0E057B4C430C@icloud.com>
References: <62B1A359-C39D-49D6-AC40-0E057B4C430C@icloud.com>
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

> I would like to request that the following upstream commit be considered for backporting to the Linux 6.12.y stable series:
>
> Commit: 3dd0be7a301bb0adcca4f7021cfd2e366ca90a0e
> Subject: drm/ast: Handle framebuffer from dma-buf

Queued for 6.18 and 6.12, thanks.

-- 
Thanks,
Sasha
