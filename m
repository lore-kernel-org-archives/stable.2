Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219366;
	b=5W2ejP+fGpex6KLf8DsarQBfpZQj4tjAg6PosskEiiP5UcYw+DmCH9o6Oucr0q4aaoFo
	 Wfl8aTTMaxAA9wjVXdXdLWYh9Tn6m2MNUHiqvfvMXqeHe1ctqX4G1/wqyrzc4JdPGqz1l
	 bCM5iTAgoyxFzeB7LjdQ5zZdx4nq3dw3DRMVzeTwrT2QtTKnbTwv23oFNED+iJN6PN8tU
	 8Dn4h872QMLhtDelOY8j8a8cqJJgoy6lJcBF/r9vqMCRsFPrGv2f9aE8aak+HJiv4aYuZ
	 40HFntexpzbKY6HFVGxynDUwlbN6L1yKOSqI0VftjqwE8ySW2gr6CEwu71eZpgDDXfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WexFVlu6N9v1AjdBzAD7o6nQGaLX7s04SdnNXf9HXuw=;
	b=GpQEKE0a13252WjilusuYI3FO2LfGWt/oNoT8TWKpjc6RKkIJnt8/XQyKV1sJHCbP2yU
	 6ZzGlxeT7ekstbFvFMvrSp7VcpV7HL9pcYgh8Qe5TlX8Rc8R2WuZGtSbeyWRSbvp4uFko
	 9ymsjBkPD/qaEDFkyo+ZAYtohjrpug6uLaRBL//QVrSF7+netXjHfAn51YE/8YX+VhKCf
	 hRI57C0r0IAZD9/yADtwcvAxusc81cnPk5XMILQ1x0UJ+LlBn5AzIbT5ICoy0MNBb4sAP
	 dwaln3WKBryoWrrGiKH0M873DzSlpaBDGY6x2kKFqluZZsz6nsfNrVBjN9wIE7jRyGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7dWpAPV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE35606A327
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7dWpAPV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7013B1F00934;
	Wed,  2 Dec 2026 13:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219366;
	bh=WexFVlu6N9v1AjdBzAD7o6nQGaLX7s04SdnNXf9HXuw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n7dWpAPV9nY40844sLfqSQkYP8WMOlIF8IIrWI0Jner+wL4czgShGD3PE8930CDqO
	 fNcrELTaP8lx195m4JR+CNSjFysXrhzykVsUsrBIaQu1CabKb+AB0vycKW3HopJD7F
	 Srnw2n05sludjTVJRCNoOkXcMoJ899oq20WZ2gxOxbTVHOsypgxnZMiMYTaLPSC3PM
	 2dQLaVnOUK5/khpaOxWZ+K9914ItnYcfrwf048hfi8xh+tUL+fCXr5UB4RFh/G/kIh
	 hGzU+AUwRo/+1MpiW6eBX8Xus6bMdKAMWfjEvgKjI5IC0tEPfQPUilbkMZydNu+12w
	 glA8FJFZ207hQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	syzbot+16bf7cd0ebeb1de93aa5@syzkaller.appspotmail.com,
	Lance Yang <lance.yang@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>
Subject: Re: [PATCH 6.1.y v3] khugepaged: fix readahead lock inversion in collapse_file()
Date: Wed,  2 Dec 2026 08:48:36 -0500
Message-ID: <2026-12-01-1-daily-reply-0023@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130123040.40795-1-lance.yang@linux.dev>
References: <20261130123040.40795-1-lance.yang@linux.dev>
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

> v2 -> v3:
> - Allocate a fresh huge page for the retry (per Sasha) - thanks!

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
