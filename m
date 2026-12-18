Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598400;
	b=SLMkBxPTPuQ8ct/OjSHz2TdJiWmVHGu9hAV/RJh/Ay/1UZEuJ0+o0EXJnx1sq6KNOBi8
	 u85fRKAP1e1YVN8OsbF7i01f4ocGyIeIaVsh/DOIoH5+JyQOwtJi/L6ncu5mTLL5EvsqI
	 aEZFDW0cuDA4lV6OZuelzf0e1KRBuiU9yEQhlOz7y11/Xv/jt1KrxYSjF85BqsQyIHATl
	 U0gIdksP72P0WF2aIJpaS6YU9Vyvb74JPT9WlCLHy9LhiMA+WTRtGvHWsxx7WvscONRk7
	 QjqLJGF2K+8fTsp5xgPfDO0mRSTyijzL4QLYmsS4INlGZq7sucQs2fxypHzv4oFGLRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598400;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H8N4IN2fs+0N3yBatxKlEhxhRozpXWPXZoQVcK4SPvU=;
	b=IH2/BbdZsRVv9uWuqq7+tIIYzoSQruxNri3CMLG0j/sHxueEZ6VxWd9zjRBxBb8A/iJJ
	 xaby7npw/P3Xt5rONXAgwM618lh8n0E7bA9L4PCDZ/j4YpDuOqLqqnEFRdU3gMn58dkCl
	 BugdxcZ4IJSxubmj3tjdMb+6mHh5yJkwdGsRe4XgMQtQKG9YlifCjxvaWU4D/93LURmZ6
	 6eogJwD0DnnK9ESiPvLSNZ6Bh/DHgIsDvUsqu241HgXvbJnm5C7GDE2CwrEXm0O72gorJ
	 adgDPIEsoOzA7Ym6AmojX/dtjuAS8B34Z25bmhI5TdkwkNYpkRO+Nm5FYX0l7u66c+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AblySrMT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4C8606A6BA
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AblySrMT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE8311F00ACA;
	Fri, 18 Dec 2026 12:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598400;
	bh=H8N4IN2fs+0N3yBatxKlEhxhRozpXWPXZoQVcK4SPvU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AblySrMTOI+Bvu1+schBrUg0fnZQpTSSGuNi1x1G5TZMOMOVE/vlXy1lPh44C+/XP
	 MvvXYoNscAVDJYszmPOitz0pTDyh1PHd3/p4T1VYPWRGi/8ilHR2jRmu8PLtxrQxGf
	 q/8gGsEcEz52cOPpbHhzZMgx3n3IMgsSSn4GeLIQn/DOiyLndHtj5UGUHZBjDC+fYY
	 gbnzPhAW+fm0aymVgVk2LtfS/CNRVvnF/vNzkLh+b9AQD5qEdQcWw7QIny9odz1K7C
	 KHQSX0S7QpZaj60ikat0X/5k3BVo3FUFl4qCCVKkcIT50lcQnKO4yXgd5dOKamLX0K
	 JgBigwPYCMfEA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	Fil Dunsky <filipp.dunsky@gmail.com>
Subject: Re: [PATCH 6.12.y] Input: sx8654 - check SX8650 status read errors
Date: Fri, 18 Dec 2026 07:52:35 -0500
Message-ID: <2026-12-17-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179741540349.39.13307327972928471905.sx8650-6-12-stable@gmail.com>
References: <179741540349.39.13307327972928471905.sx8650-6-12-stable@gmail.com>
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

> [PATCH 6.12.y] Input: sx8654 - check SX8650 status read errors

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
