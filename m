Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527118;
	b=pTXf4pmxvve5KFujm1TAstkFJFOAFzPpOmoreKa+A0wuJfEbrqzhhaL2CT6lyKYiX2m6
	 UGCh4uuiUR/oxbCcyN5+jaAfl39KBJNE4OVF2BCKxw3HcxZUieJuTk/Z4f34piblbTRDK
	 fghSjP5l9J0QSW0rX1u+gYTiu2wRhbR3e1psyElnzWbJ148RZwKg6zEAw5h724TT3nA0L
	 EaBPY+upRyVS5pvLtBAWKcsb0GifbwK+JCyM7xWm6qGbeG2EOnvA134bTw0xdWWis7bjq
	 clbj6vAW+MSrHQFjv8KMzYpuVdzVKierdNSVIJYpZ8aIiDWSizFH1lIlwSY+T7Yagag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527118;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=JsafSimYiTv8QbyhO0xGAWjg0UmmC6ZSAqxED9olfJIEJXVy/JnHniIBXuEGg3BHzb2T
	 8O0bRfeuXDUZo8JJuxcAYM1zlw20hOmtj/NAL1o6MacR+U6uFf9Nk6h6mMRw7p2GmOrTd
	 LEfQqYQoIPCVEwcyprn6DRVMsa7/fVMDa+524kGJqL19gpmKHuZIEOsR2aSjlua3ZWN8F
	 bpyi8LFkRueRj2JPGDJwP5oFy1XWvxWfUx6/5WdjFD9mZDao+ip9ffNrNhyr9J0FdQWA/
	 dnUTCHuan2fw0g1auBRogmpUjCdpE+wjB9pNl8l95ZKWlFOaWi7Si42NiQuwul7mh9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFFqKPFg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAF5606A31F;
	Sun,  6 Dec 2026 03:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFFqKPFg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76AAC1F0092B;
	Sun,  6 Dec 2026 03:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796527118;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TFFqKPFgsUX8BXg6BiyKkMJrfDSE6pTIMyY8jvK1Yq1n/YBoi1mfIyI+1YN2XFlN5
	 aFgM7uQwGFXka/yY6R8FkBMpKUo9sOdauscpr4Jk+z4Eo+j1py8HCyvT0OstploNGT
	 HgUi1F9lD+91KFEF2vtJZpzTwPjxq+fxFYKODd5cL4GryvFZPRphX6NYz5oPUz+oj2
	 1CcHuQhwccrA325fQUEEVuMwIOvNL4tuxFAhfe0Hg/pSvmlle+BrCHxngLeIbNtIpZ
	 CMBd8ZF3SV0JGymwKATTbWNKfZRq9NBZX5skt+QXAJQZynw0wawSwnzp3qMYMr1QYt
	 Pxjs2sCWsZhWw==
From: netdev-bot+sinfo@kernel.org
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] igc: clear tx_buffer_info on setup failure and check
 ring setup errors
Date: Sun, 06 Dec 2026 03:18:36 +0000
Message-ID: <179652711699.3307.16411516795629618133@kernel.org>
In-Reply-To: <20261206031215.2280320-1-0xbeac@gmail.com>
References: <20261206031215.2280320-1-0xbeac@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
