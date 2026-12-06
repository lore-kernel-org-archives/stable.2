Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554627;
	b=H9LISZy/Gu+lT4fbGDNlc32oMrFO628l9eajTK9jIFuzTJc0T6V//EO/IqrDq6kku8mY
	 O+sRBl/C22a9QsEeC/+aya6RKZQTWp6Bno7rfLRsavspgK8pyb4JL8zIpi/Tc7ZS9KLRU
	 pJ7LPC8Bx0hpo/Nn+HMBgmnoHL8Kaqpif/MHJLw8vfhn6iQLL7oxbdJDDVE/3uVPCzOwk
	 Gl3ixDtS5wjL7LK909s9TJ14ZhSY+KB0UoGq7myYGiEOoBEybbEpbnNVx3jl3gskGeImx
	 F/vFE+0J88mn5znPTxGRMOrIsYttF/+IGJAZd6XTHD25iDswsFfykHprMICktYZg+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554627;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=o/1I5TWBoP/Mb2IE9yWPqgaYCHdpNwIUGUZHsQFhCn3K9p0YIlw+QoxfTFdmwSCc63Xl
	 xABT6HU4DrIFwWFoPrzDn8lxlsOjy5XWtBTlIO9WMjAkT+lhMOt60tUFffq+n9HpIvdUi
	 z0hfSxbOuc817wgxfXYA80/v20mHe0mEtKh1PpuB1rbMunhREInZLKZIhhPBIlR5HFnf9
	 LcK7dAglctImkPQGYmzSRF2iV3mRsgp/SZa2z1psh73uSfmLBasTDyOVpDiZXJ6fRSYs9
	 wKUFeuILu/k6K1WxPdpl1Ke3Dm8D3thwEo3sIL5NsPwR2ycebmwca5JWvWAm36oQL8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0Cd8RwF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F98606A31F;
	Sun,  6 Dec 2026 10:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0Cd8RwF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0C711F0092B;
	Sun,  6 Dec 2026 10:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796554627;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G0Cd8RwF4oPWCwfNjI31+uuwSyT3+ypCQ85iJDmfz/UvomEAwXNCUGEdH0QsSwdaF
	 e/cKwHczawhQC3hFPhtNMv21Y9ID+IsUCUE/OH/HbF4L8pu2IMuwEn+fCoNHcN0Shi
	 4st/O9Cd+ZPLj269egsSrvJEveGvRW+BVjrVrDiXwnXfGvEdNlENVP4bzHInP8Lo+C
	 sNpDlsmygza7ebiWdiw7FSE0zlauRGX7Ysaz9mj111foJMON9s93y72ae4L8crZCf4
	 dO8SwjuYA3phQKOn6uxVF/h1d+jkbz2pPe/m5MJ2KsurR2TAlvYOGwg5X80XX6+BIG
	 jlZNtAcZ0rfqg==
From: netdev-bot+sinfo@kernel.org
To: Bin Luo <luob87709@gmail.com>
Cc: David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>, oe-linux-nfc@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v3 0/3] nfc: fix LLCP, nfcsim, and digital teardown
 ordering races
Date: Sun, 06 Dec 2026 10:57:06 +0000
Message-ID: <179655462622.3307.9541314615601036808@kernel.org>
In-Reply-To: <20261206105215.479-1-luob87709@gmail.com>
References: <20261206105215.479-1-luob87709@gmail.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
