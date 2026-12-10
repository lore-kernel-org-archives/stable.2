Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918606;
	b=EJEEG9KanBdKr0T56xM4CZF3U5Ou6g1N2/2lchQtDI8bND0XPIrqawbmqy8dzjvedrRN
	 dIz+dkTflTY+jfVuIfCQM0sDVIJCvuvFzWSxyKeS6uJ1C7hftiDYYuv0C3EaAXPNQYdFC
	 R/5YuuNYH5FNng8PDSltDCXzWGRDTLdNrWCz+sLTtROKF4ppunkZbfvUTaZfk75SqKvRO
	 mDTT9ViAZ1dRdGvG8nEdHTEUYQIlSCDuTnBtYjlVISMcb8LMi2orN95VB0MfE3y1mPUO6
	 NLkD9jKeBh/6yE2yR895k7DNS3+8SFPLY/HOQFmHTePT9ZsXauLZ8aR22xOADplyYlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918606;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=dd/grobGtzkgmqWckQDLOvDz2VM1tp0UtKz39JTOqlVdOn4AMZ9/QtvGB0UGT4Cp8OAG
	 VFjzuiF2tmr/SUZMd+uMz8hL1eQB3rfqqnmJNdLWRi38+8dS2RDWMMDsB929YssAHGR+D
	 Mi9vDOrWAlbCfpr16NF+RFeNkKml/+4mcad2DNMAeDqNn+oK4VGftMPJu9NHoCrZQt3s3
	 k0yyxjNiQJQdDi3sPqMqjs0f7JqA4kbAfPCuFSumRFEk0Q08SuLE3xUw54D3GUu7AXM8D
	 vDusvAmTgSQVjS9wcZu302FOMo2LKdG42u5Eha1mQ8ZGkBBrl612xKqYX7FIjgrqQOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fwB/aSB7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71FD606A31A;
	Thu, 10 Dec 2026 16:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwB/aSB7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76191F0092B;
	Thu, 10 Dec 2026 16:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918606;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fwB/aSB7kZ6Z2Br4m1R6YbdJldzVwoEV8BHPD3+InVlFHbxBbM+A22zJWJErqeMSN
	 UteHok5AhND/XR6qAcUzQMJ9R7HKXB3bgCL28ZzAH0t4FjhRtPBTEFRGiE5THgmT8Q
	 YZUI3fovQDCqdK4ZBrPq/u2XlFOXeSP4lw5iWP1vNmaNW6oMEUPS6VlubEC7r9PBgG
	 rIwRoCGlj/IK7sO7/DLUrXxCXxWG097905LqHbdc2EZAWGtbRKDS8D9uC5h1kiJehf
	 2pTuZEbSwkg0c+HBTNZJ8qKvq2mBeZ+4AdkhAlvB//uFLfiqa+34Dzsywk+bClSB2e
	 yKrLtJs0YfUvw==
From: netdev-bot+sinfo@kernel.org
To: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
Cc: Sunil Goutham <sgoutham@marvell.com>, Geetha sowjanya <gakula@marvell.com>,
 Ratheesh Kannoth <rkannoth@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Bharat Bhushan <bbhushan2@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, Suman Ghosh <sumang@marvell.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH net] octeontx2-pf: Do not add headroom to XSK buffers in
 the CN9K refill
Date: Thu, 10 Dec 2026 16:03:25 +0000
Message-ID: <179691860529.3307.1018969601873805501@kernel.org>
In-Reply-To: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com>
References: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com>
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
