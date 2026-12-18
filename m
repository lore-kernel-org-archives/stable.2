Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598397;
	b=mmcN4+htwJKcZ5LdC9vm/nWYVZpTKluzLTNQJ0O1/W+HZZV/cMCt3qGR4bAZZoQNSCrf
	 H9i4k8Kx0kaQH6L03MKlhlDdiXSMm0K/S0VdyyI9AOIpCKCbCpoz++fjnI0TvazRLON4p
	 XWnQY8b18uKBAzjgtsjhdJE0C5wo7sTTI0QIMyT2IXk3QGSQydDFNGUg3id3Rh7lAavsm
	 mPHio2qRrB3axAUJG0MW9UlHM6dfLMye8+pB0FcxTR9H/XvpzuUWqXorDxWz6aHaY8O7r
	 GawpWnDfm/QoHO1uJ1VyE7gFKGARHNow1efKL+B3XfiVPXqLgENBaLgjr9PQ+86WdQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c8BSNo43mxXv6tkJ9S5wxgrNR2FgwsxwyBcgRL6zisY=;
	b=kk9JwGcmMMWfWMq7nm0kbTwBzfBp5BZX2M/GoeTmFxhhcJeYhXIjqTjPtSrTDuHfqJ2w
	 ZzMBPiWWvaLyLr2EOgfW9CH4DyWxVzH65CjugQN1Rzdr3lpp2b17cMJH4w9iv1HsnRABx
	 yD55HCkwzdK1KqeyCCP3YFxZuLOMFUyKe7uNxjPJZFVNZ6950TnbhxhzEnmUEmF1nkcV1
	 9xJ3evVxizUBDp/d5jilq6vtZydJNJZ9E8kVFEt0+Zh6gLlkJWRRtW53vGMeKUIaNJmRI
	 4st3m40AZI+QK9JNO0R0X66CSoGmVQkvyRxQCLRqcwswHQ363/bHE7vjU/PwigfzRyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="obSGm/v1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7932360A2610;
	Fri, 18 Dec 2026 12:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obSGm/v1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB811F000DB;
	Fri, 18 Dec 2026 12:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598397;
	bh=c8BSNo43mxXv6tkJ9S5wxgrNR2FgwsxwyBcgRL6zisY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=obSGm/v14sLnerecpNyUrrHgidb9fVR5P5kUHfwxuuZw+FqGXp/Hh1YyhuhGQftzv
	 e+iSWlhMzb0Ljm4+S0dRNbjhK+Cq7dDjzJ/ZY2QO2ip+7Z4Ia5CxzzSHMA7/Ojh9Sy
	 7GigxcXRUGd9uk4jLnIYOR3MA8d6aenQ/1wXCBcqASnBNOaskYXWOav/jFihPWtKAh
	 ii/KoNcqcI0BKh6c96WwuBalRvPCFTUcNopLfid/hQcepAkBD3Nvpn7potG3AGGEPp
	 vO7aeekeQ4gXjjZo4ZFiZir2GOroU5J8uEeUTFquFOx4kt81swU66vAMvf6TY18qcb
	 PxVB7GbDVo1kg==
From: Sasha Levin <sashal@kernel.org>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ye Weihua <yeweihua4@huawei.com>
Subject: Re: [PATCH 6.6.y] ALSA: vmaster: Fix controls_rwsem deadlock in snd_ctl_add_followers()
Date: Fri, 18 Dec 2026 07:52:31 -0500
Message-ID: <2026-12-17-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216002803.2850257-1-yeweihua4@huawei.com>
References: <20261216002803.2850257-1-yeweihua4@huawei.com>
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

> [PATCH 6.6.y] ALSA: vmaster: Fix controls_rwsem deadlock in snd_ctl_add_followers()

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
