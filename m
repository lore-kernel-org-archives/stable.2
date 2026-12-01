Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125391;
	b=H8iql4uSjLWDMKoaTgFfmwEpMhAR30zKRp40t1+ljdUQJkMtHfwsRNtjm3OmlCLLk7/T
	 DjqB7aE4MKPSgstQ9jPDdRVzrIcvtrQQpxcmqYmJBLEDtpf/IsXsjCROH0AAyy8uWxqg8
	 NreZ7RFwxf8GeSRReKMOZSvJJ3w5Mn8ub/izkGEIu1u8gg/0S+teW4ME/Rq2YWhDvRkR+
	 5ut9mifdqTmKb6Yc92ghDg0g12dWtENDP0MYeuaf4t5SzlIyK3xmxcjS2kTn3V39eGNbL
	 JjkLHvuzSPMZXZusKaNimcLskAspCBqf5gVy3RFC9NaavIKAAJZ5scpOjqwLSJPC+1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125391;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=PbABU5Qfi+TM78beyA8iOWC+CWSXkBDLWrS8I4HD9zNCPM0sJ4WjGFGjFjhkFTRjvKj2
	 5v49nkGG2VE1AgqcJWRvp0flIKlXLh/2g6V2vhjP645MfE464vh/nEUhG8/R0mbgw0Z7F
	 Q35GwEdORR9HHcEpeoOE8ZB8MDEva3Yaffsl962t+8Sgp1BHLCSsXb0yB0uBBpzCuf9gX
	 XabnxPCsU7fHRcT6dzu6dgUHVF2dgtL7SySlxvIh3h6Qqo3mevxE7glEX9gO/SE4jPmRG
	 LMASM4igEklev/xymG8eJCbwVWaRmWWW7Xm2yfKDlBVqJzvxtEpav3nTqHmEVAUyr/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+NjfkHy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28A1606A31A;
	Tue,  1 Dec 2026 11:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U+NjfkHy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3968A1F00893;
	Tue,  1 Dec 2026 11:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125390;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U+NjfkHyNM9hrTQJot+Hx9o6AdE+ur2w4aTZuNsd6a7AAfPOgZIpRX/6BsK9kIZu0
	 NXeuJDPcU3884zL2qlCkwq1HP0+2Tu8jyVwYhUJm6VM/TYORf8fONExwBg5UHQ6LKw
	 MDc+KbTVj/JMfy28tWRSdupwYX+6JjC3ZpTl2ZbqOuSRUpo4zPHeMs9RCbXirlCBJ+
	 VcGTXzIrSCaCSvn7bH37iUGfVGsAszHLnZ602Gvh9Quf3+tf8olFjfS1BtPJ/5tD/E
	 aiLsKJs7R8+opkNiIBnEw+YqnxiRru/kPmIusHphsZ255nRsuaUx4tEdDqyLQMzihH
	 DlodPi/fsbJDQ==
From: netdev-bot+sinfo@kernel.org
To: Martin Schiller <ms@dev.tdt.de>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Hui Peng <benquike@gmail.com>, linux-x25@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v3] net: wan: lapbether: validate the frame length in
 lapbeth_rcv()
Date: Tue, 01 Dec 2026 11:43:09 +0000
Message-ID: <179612538976.3305.1172327481071345665@kernel.org>
In-Reply-To: <20261201-lapbether-length-v3-1-97ab596a6714@dev.tdt.de>
References: <20261201-lapbether-length-v3-1-97ab596a6714@dev.tdt.de>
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
