Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631139;
	b=TEd2HIuT70OsjIruFSRndwDual4LX7t1sFbbI6KhjgVTEjQJo3zmxzpJ799W7OnNtwpN
	 EtR9zX9+VMhaonCOBbX3da783n/MPdO4ljcw6hl7ScQuJaF1Pw8qZDwJA6e6ShN6TID5D
	 XxDHhgm10Hp4ZSpHdom/ZR77AO9FLJ9K5XmmjEvJkNj1ED5K7uewzxAdgF0AxpD6dA0qm
	 WfTvokAqzLg9pSVpaa7Idy2Df/EGORFulZcFf9azqvofamYdOw/SiD2UnCp0dab4T+oqo
	 qYj0naGei4hu5n6vidMNQPIcmEflUUecz/jX0u6B4Z6Vmmot+nVbu1sA0bvc4EwApaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=gURhSHxzQucQleVTrduw4tjker/eBS4gAa81L2QN9QuUosfVphDNyYXdktHoM5Ng8S/k
	 3Lb/ovr/L0HA1eCjmbXhjXrlRi4g9hf5mlsqoyrMDImCJy84lkVIMQ2pX+Hu7wnwHONXV
	 oMsIIsLNMi12t99sDctwCFSrKzIvzA98ex4WyL5OjPty2fbMEOZ6UtFU3yPFcpHmazhTX
	 YGWmvl4dh5vnmyUMNy1xY324hbfqdeRZZdfGKRqJviFDjzJg/EK+GmG1wT9kDjNaONlG3
	 4Apz7zV26WhjchxqdAvROxc5IX5LdzBR431kW22sdvrnmg8QOVDu47KhfYB363BtJ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUG3LfaC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D4B606A337;
	Mon,  7 Dec 2026 08:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUG3LfaC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941831F00936;
	Mon,  7 Dec 2026 08:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631139;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LUG3LfaCk4H70z13m+3L+kHSdrygTR16n9gW0tYZY7Jd4qQ/XEg7luSPNbTQJ0gUX
	 IXlFvB1bGV6hB2a1jXbC8JXz/aowiXu5HbersZY9WgW5eLFx55Rm601gcdKJq28yWR
	 IDEV1j5pi/0Wda/nD4Tqgpp60WB5bnqm2ZhsEgF0FvqkaWQHCRjao7SyL1AD7j98jF
	 /eqT6qLaCChnTqjzS5s9v96BSCRlJ5vj7cAbQWGAkgTaWpmWB6ggIW0Gh/XFnvLmoJ
	 siPdRcV1bLM/NknAq/zEPUo5Ad7b7g+lj1jmAT+e4VfqGE8f/76sFNb9sUN2Pr9fYt
	 Gii01A4h9TCyQ==
From: netdev-bot+sinfo@kernel.org
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Ioana Ciornei <ioana.ciornei@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] dpaa2-eth: defer freeing S/G table page until after
 Rx processing
Date: Mon, 07 Dec 2026 08:12:18 +0000
Message-ID: <179663113810.3307.12809491210474103851@kernel.org>
In-Reply-To: <20261207080748.3315082-1-0xbeac@gmail.com>
References: <20261207080748.3315082-1-0xbeac@gmail.com>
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
