Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452375;
	b=qAAM9TsjWMlEqAPxz9vX8hcV0bBjvTkDo2N4sydkxX2C/xa+MjXkhy31OVlieRMgzGbZ
	 SgWQIApqmNU63gQqzM5MImxPy2hnp+wL58nZ0RXwyu7jCdwiqHKRfbXoZvbtTFUdP/PdZ
	 sJ8EcSWkl1c4tESFiBbGr+cFUsfUSGiRnm/TTrP+cYxxMDq+G6zpAryheRZ36truM3f0c
	 y39NNLgoMxdVLa1VfBAWsbunwJuvW+VoWUU3kVxz59GMzva5knWRbc/QNI4fb32jeqPUh
	 s4BRttaqyz1SD3lcN5mitdveJH1XkC/m5ExDYYIxfEpfoCMfdFEfv7futq/INK6Mbtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=fjqcIPH89VmtgUNSp+lD0Lx3LREQWi0gdXUEWXhn3ZRW4SMLzgPyG71R8oVnmFgtng60
	 HVatd9eYkraU5eWqBvOd5YJ/pkO2nmh7hyKLlzZeSOgclH0ikNRUaqaQvJukG5FPMRUvc
	 qdemgaUBPcOLwmYa0GxeucJnTYgDE98r1EX1l/JWPa7rAOQEFiOOMVZ/hpUWyRZpgsrgY
	 yWtmJ58e8o36jXtJ+ZV1CN+kmRXyzAPXnYi4rCJxEcwZGLWBFo0geD3PiEJp5n01azVDN
	 d4bCbcR+zIegiOwjNlIvWIIaG697hxXz97K+xnX49WjN5UHlCnbYhKPPiqYgpuK15xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHxhHxXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A354606A682;
	Mon, 28 Dec 2026 10:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHxhHxXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D58F1F000D9;
	Mon, 28 Dec 2026 10:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798452375;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EHxhHxXMe3dV5qM9kIoJOQvFpApBfP5diPcD5Ottqp2APhcbalRSm+ZBX9z16FT9G
	 gnizHmGOv16SNhAxGVnpkpRckk8f1sLdUk9w2YWlPo8BIGr2Y3TbXzzPVXy8ycppoJ
	 sr9kauddtjcKXNecCCJ4WrWgv8WTL0cl5JCGU2cA0NzbXzDwyTwO+2SmFXn5RxEIeM
	 iXJ4RQm1s3bVm9tutaumo9vYIFJeZG+kKqb+t0CHUTwYNJWMspJPotxmIn/r67xunZ
	 BmqIcWZDF/eqGovuoMEONmgmc1sntW0l9nr+EYJE/nm0YtB66aSlQcMaK+n3AerU+7
	 CCGbzif5Jtxyg==
From: netdev-bot+sinfo@kernel.org
To: Yizhou Zhao <zhaoyz24@mails.tsinghua.edu.cn>
Cc: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Steffen Klassert <steffen.klassert@secunet.com>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, stable@vger.kernel.org
Subject: 
 Re: [PATCH net] xfrm: limit the ICMP policy exception to ICMP error messages
Date: Mon, 28 Dec 2026 10:06:13 +0000
Message-ID: <179845237397.3287.16489965260983803594@kernel.org>
In-Reply-To: <20261228100252.78969-1-zhaoyz24@mails.tsinghua.edu.cn>
References: <20261228100252.78969-1-zhaoyz24@mails.tsinghua.edu.cn>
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
