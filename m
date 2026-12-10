Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907196;
	b=CyncPbPOUrd7H+51pu0YQ6oNTNb21rinfbEK2ioErRPelwo3g4YbPstgRgd+eM2AmdCT
	 8SaLcaLzakv8FmA6iDdmwM8d/+Qi0pcQBI9E8Omd3Fnpuo74T2tHn9SM9qF3mntaoY6+t
	 fZ+xDvEA0cRBAnSf1bdzRSYUSlVQWMyFUR4gHnsLCj92CRpD5EPK+jB3yv8OD/VJdvfP4
	 uSe4gCpJvaMPxYqp34m3pvBFE8r+aZe0Q4TsJWHn+hDBmYwU77JgZIRzFI4PwKqO3ytg1
	 cRwRH1Gewe1FRfI5PBMQ+bfv7G+taFWSVPK55ZG6OYb/DJ92zHIYDoaKAzjOz9Y9/nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907196;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=uyOSXa6AsBl3uGY9jXl5J+LEY2Dq/n62qj9zFbTsLQ/n8Ui0oAXT0ZeN2xs1oLEK2mT9
	 ADJqV84YKNpL8AOd3ZiG1LvP6idMDWpuSLP/X4ogY7gUuzM+WlAMRmpPE8hrY837VzLz/
	 kXZQYWW8qXecV4qtuQx2r5c9N3K4fDly7pTvMb+le1EnDX3WpE6wHn1duq4eVsNFaMu1w
	 B5xRZ7LaTVlkd0nDmZ1pp6JT2Z02I8IWqGDu38bR2Zwh0BzxTwuSmulZQVe12ywB+0Q4U
	 nEfpp44IIC4NLHXO4YL7R1pbtn9kLHg4t5BUjwvj0FnOcqGtxNRavNlnREqnT025GnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAVDVHPW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968C2606A31A;
	Thu, 10 Dec 2026 12:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAVDVHPW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F741F0092B;
	Thu, 10 Dec 2026 12:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907196;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mAVDVHPWks5WnmqWoql6Ske7e+7ZsQmdjrAeItgU0HvTZaHKnI1Jd5oNcanxCLNOI
	 0LBmIKPoKTNeNng+ooxQDDS+mo+gk63F1f+6zv1hinw/usuDuvu0YtEpMlX0IdeLlT
	 OJozFNOzlxizrddCYqiUStp2QAbFI/9oaCP8HcytnU5yoTVTGWCoTkV7mPBVhW3KXg
	 bzptkyzlZluuX41piKDenBlENrnFPRSzwVT4SJ+eSoWkxL1va/hsioB9YaUvHtAm0G
	 3M6WMx6MHtok3OC88BovK4K1eeB6RD/iLloXyn4QA/WQowXMhwTD2I35QS2laAz2Fm
	 Y1VObB71pP2/Q==
From: netdev-bot+sinfo@kernel.org
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Sunil Goutham <sgoutham@marvell.com>, Geetha sowjanya <gakula@marvell.com>,
 Ratheesh Kannoth <rkannoth@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Bharat Bhushan <bbhushan2@marvell.com>, netdev@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Hariprasad Kelam <hkelam@marvell.com>,
 Naveen Mamindlapalli <naveenm@marvell.com>, stable@vger.kernel.org
Subject: Re: [PATCH net] octeontx2-vf: init QoS state before register_netdev
Date: Thu, 10 Dec 2026 12:53:15 +0000
Message-ID: <179690719515.3307.9317060096792502967@kernel.org>
In-Reply-To: <20261210124849.969554-1-yuanfuxie@stu.pku.edu.cn>
References: <20261210124849.969554-1-yuanfuxie@stu.pku.edu.cn>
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
