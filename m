Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851288;
	b=my3vbU6Q1LDCNtutWzto+OS49O0yrPUbUryiFwOSYfFifLkDzFj1uEouoqmjGpeLjkZV
	 4KqjMz/nf7J8KU9kDFMOQsMA/BzpDaY5wQkpLwBE6pUql6mHw7z38WgaQ3Mw4WHVrG2eW
	 9TOFltXbilYLjmlgR6FwTkL2QV8iFEJ3AIcvSYEapOpSIVqk4Q4VL2lgyv36E4x1eIGBb
	 7Dmwve0ueMF5Zq/iP1XcUjwblRxBKX2yvxYmXRpN8wESRJHaj2BXAFYGAV3ulb4BTShQ8
	 Fr7Hy/xu0xPI2d/wDHwmzdffAdaOrQbXa6EpCbZsTKuG7C9uJ3GjXl1Wu7RbEQ4ZGsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e2UlNZtelcl00WHLTmwdGzhJnyr8dkQsWvFKWWM53p4=;
	b=07IyL1tfZVFxqfFypsm0uE08pxjZDw255/trGbHzRpV2AE6c/BDJRxOw5J7bhac+WzQv
	 kFRTD0NMoaGmUiVWD2vFuRpBodumOExskW+yv1vYfeP0GFEUPXsDj23smsR3fGsvcU2WU
	 QDyHosxjG8z/lpj7ZbRry/60kABo4p9geEr2oZL4AjphMxd1aZJPubQmqzASf+XPO85IO
	 DrEE3NI6xLMai2E/SijOwyKEHkRfIYZju0qhArqZpmSdqJh8nICrhKax9LH+uIcLCY1Dy
	 42qbFM6ERllYVmzX99PRwtEA7XUHWGWgnJzpJawXZuDM3ThoQb6/9QZPjspxbhbFYPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcuTQiQl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88E0606A336
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcuTQiQl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36B5F1F00936;
	Wed,  9 Dec 2026 21:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851288;
	bh=e2UlNZtelcl00WHLTmwdGzhJnyr8dkQsWvFKWWM53p4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PcuTQiQl9K9MKjIpYYWOp3qZBc0UTACPOsUe+xL430eCgsCdEq8sukL5j6Mj0ggf8
	 XrTREHwcEMbyG/C+W/lwf3byaE+lQUf58oqz+MjXlU31FS7M/8wI8TyPsEtMS5iQBk
	 7KZnvX2A9MOWhZdErn9UK26KDgisP9n8G4SvJGCQhJRDfmA+LWpSkElQoattRvvSU7
	 iFs57oZeAFs9aCvNlzTRr7m1YTTRMQT6Wc4h8rJ2FVJAkIETD7zQn3f3aZ5c9XanSA
	 hACKv0L9krU2Sm7g0l06XUY7TDvNqR8Sle72mkbZagES0gTCN4hXYc0Ag/R6wO+sbL
	 p8vW5hHzlDauw==
From: Sasha Levin <sashal@kernel.org>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	skulkarni@mvista.com
Subject: Re: [PATCH 6.6.y 7/7] nfsd: RCU-protect cl_cb_session to fix use-after-free on session teardown
Date: Wed,  9 Dec 2026 16:21:10 -0500
Message-ID: <2026-12-09-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <11dff016-061d-4cf2-bf7e-12c02e8498ae@mvista.com>
References: <11dff016-061d-4cf2-bf7e-12c02e8498ae@mvista.com>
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

> This commit is already part of 6.12.y & above. But is not yet merged in
> 6.6 & lower. Can you please merge the patch series 1 to 7 in the
> remaining stable branches to fix the associated CVE.

Queued for 6.6 and 6.1, thanks. Patch 4/7, 999595a651a8 ("nfsd: handle
NFS4ERR_BADSLOT on CB_SEQUENCE better"), is left out since it doesn't build
on these trees.

-- 
Thanks,
Sasha
