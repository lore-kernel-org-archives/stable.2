Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733145;
	b=mvLgDAXGNWzBsIXJz8din7R0nvmxzMfkGfVC4T/erOYh7PAlo78+y2D7rvQ5M1+vLWkF
	 VaZvIQjyTPFRHx/sUmoOJnztxk/zUc0IJSREScx4uVOCVSJ8fpNZSAsYxdDm8sn3ndg5M
	 mQmGDITmGPuF43gnB6UKd5uKB6lUDc1yrBgQT90efT6F6ed9NCcQGg1zR9ZtmMDRTlef+
	 Gl/4PTrmiVq2ZrfkmKUDkGgAMyKrc0/Mytu86S0/6E4CoyEN3BHAFgkLgpTZZCF5aMcuQ
	 h/zVQ/l1rU+4RHW2t0/q3jcuZIaG9/+kTraNvGUse8FL6N6zAUs6aRiRAjp5m0xLcRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733145;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7u194ocLAmj/Z/Hp2IcsYTibNYwEmRAFTgsNTnnf9so=;
	b=mJj3wK02RFN2RKcaWSi9lhebAq+Bn3Oj9k2o2auNhqgSWRwwOQqZmHHmc8Aj+De4hy1E
	 mV9d8LxOmqRIsNzwOE4+willZWVsR0GWu5kzUh0g/BANZ8DlBDla3eHesUI+gEKyArfoK
	 outhN8hXCSzkndmwG3HNKzmz0DoZgdGkzCla6CprXnwKwzQrCTg4lHyWo6eJnnrJ+oAZJ
	 V7pbh6wqechS6eNfga9CfCkTjhL/HCYwji7oYVbmcf0kJ/lOq5rO0m7azD5Hw1AsyEPqV
	 ok4UNGAd60XClGbg7zEJYEGPBF8JDM7UJZ7mzo9cE4/kU1ZhSnD8ZoAg9M3ZIJttT0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9FBfXIZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461C4606A333
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9FBfXIZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF6EE1F000D9;
	Sun, 20 Dec 2026 02:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733144;
	bh=7u194ocLAmj/Z/Hp2IcsYTibNYwEmRAFTgsNTnnf9so=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L9FBfXIZ0ZHQvuihvc/zreeFyuOMg8op7h7WVxkudRn6QH92RKjndXS1GENsRE2Q1
	 ykzQHL1x8cQdtKZsfwXzSamB9gJ25t9V+DaUIoZUVbIOvPf7nPqajpTyZT7xoU5DGA
	 igf2zqH/BlgUpYGuXFTBQAuKis1chkkav+UB6jaxyd68CFkMyRV4u7+/9zere8+y72
	 GjpCELuvzDOQgCym6tNqshpTx/jAGockgIFzTgKfPD/KrLe++BYz42ws0YLwNwmTiR
	 2pLAR6BSmF54Eb9ojY42TlONxek4HxWjPtjiOAhpAxkuTO7zB3UmAFeiyrWskIIiAP
	 CIX9uOSkTZHeg==
From: Sasha Levin <sashal@kernel.org>
To: git@hardfalcon.net
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	tj@kernel.org,
	jserv@ccns.ncku.edu.tw,
	chia7712@gmail.com,
	Andrea Righi <arighi@nvidia.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: Re: [PATCH 7.3.y] sched_ext: Fix the stall watchdog testing and blaming the wrong sched under bypass
Date: Sat, 19 Dec 2026 21:18:31 -0500
Message-ID: <2026-12-19-1-daily-reply-0018@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218160726.9419-1-cheng-yang.chou@linux.dev>
References: <20261218160726.9419-1-cheng-yang.chou@linux.dev>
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

On Fri, Dec 18, 2026 at 04:07:26PM +0000, Cheng-Yang Chou wrote:
> [PATCH 7.3.y] sched_ext: Fix the stall watchdog testing and blaming the wrong sched under bypass

Queued for 7.3, thanks.

-- 
Thanks,
Sasha
