Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723867;
	b=m8qB5rzXSvgrcG65myRL1RHS5K4W9jeJlyDB2Fa+CuloMdhetbtvxI3PwmpK1qY6Pf/s
	 ArqRzqrzFwAzNTLjssldm+yxTUldZyzb3d2R8XoZsBcT9iW3PDNAbSqJKwja7VT61xbyB
	 Z5xttDgJY7En7+ZA9Mc+si1hrFgtmT7unqDS0g0lbt+kLoJWXjdBr3PXrvZ6AhFuurKL4
	 vKppRdMk4aCM/qfbiAK3ACqHySCr0S+dp809nIT/0a59AYOEgctLGrYm5BSgR2iQV4VIv
	 DLE6mO6oEV1l3ZhXtlfIlJqdcXpLDOnLcawuN3zNcW5yqW8EOJREokWF/H3y0dSE4GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=kI+8piykSr5kXYz45dprHZj9l7SihY3+cXXyqtJgz3A+MvaaOyWP1x43NlQ27R48xQmU
	 I6p75H/EmqsBVYKbRBDkOpxKRf5sk+L7ISfECEbOPDd3sJWc9WHCkirqx+46tmbqC54E6
	 +RLlirsgY+aaWAnsVWxnGs0ROozMbxkV7QB6av7r5ztDz7rWwy8SiZ5NHY9KyV4Z6ZQoP
	 GklZhTejMI59Zm0L9td+dQkyCHvu48t2K6pmE+wgDkWD+uIb/oY3N2yN6meQLp++Xm6tY
	 W4sXiBMsyetqQCFagOlLqPG9lMMWCDRxNMfncdYrmKF3Edi3vzux7tPYVGFxXXz8BGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NVUkvF/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DC8606A31D;
	Tue,  8 Dec 2026 09:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVUkvF/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BFA81F00936;
	Tue,  8 Dec 2026 09:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723867;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NVUkvF/oLlhE99Wsv46HDGeO2bSykrQYElCv9Hgl8SvaDeVdKgMZ/TyWJch+1UvbB
	 NmMV9JcXyonwTWU6i0pK402LA4QfJr1vNJQFAI02MJukQ1a7UFjTHcGr6sGFWuLZWt
	 2l28028yizrZGC47bfF85a/WCdiYmxAYcodtikvhJhoX9Ew0XLFwPHnP97qvBZTZ/7
	 IIwQ07e0IYz4AkysZJ11JpDDbNfHv8i0JgENp5bkJ72uFuolDP7IJcHtuvc3L2+Dzo
	 tGa+xQ0ld1KgM3q/f7QJeFTFCBk6YuU1wMEOTNmXUO9fQzl8n6tBuct8kugqKBdb7h
	 KP9qvjaTLf2Fg==
From: netdev-bot+sinfo@kernel.org
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Alex Austin <alex.austin@amd.com>, Andy Moreton <andy.moreton@amd.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Edward Cree <ecree.xilinx@gmail.com>,
 netdev@vger.kernel.org, linux-net-drivers@amd.com, stable@vger.kernel.org
Subject: Re: [PATCH net] sfc: clear efx->xdp_tx_queues after freeing in
 efx_remove_channels()
Date: Tue, 08 Dec 2026 09:57:46 +0000
Message-ID: <179672386616.3307.6199476901878841258@kernel.org>
In-Reply-To: <20261208095227.288494-1-0xbeac@gmail.com>
References: <20261208095227.288494-1-0xbeac@gmail.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
