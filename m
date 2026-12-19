Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684329;
	b=N0DBTX3Dr3Yol6i9xx1mj7xfHikypzZn6moDx+XL25V0t08WO4TZF5ezIziTatdVFVIi
	 gihOIPh0ddKovKSO/CN2mUi7hwsUSxENKB2C6FqrCGW6+thyfuV5+tSy8B2VOJHuRKAx9
	 qafNiaIynbf+R7zRHEHOC0Vs/fIHrRyKnJpQiM5M8qfTJbyXzTQSuI3EAP4qI/rkpcbUz
	 /6/HHaUNsxncCgtxFP4dkYo8Xb3pXiUc53nMrbBwdmS6Rf+TiPr0+D/NytKZvW3BxSb8i
	 ftqokScSncv5/wO3wUMGkcyOeS+6MgS+19iGkZvCBHLPBLryUsZrhfybyT/2ZYqxaOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=opu2fx7869QTjqlfLseMkr7d5OUAzfS5phBUOSy8E23FmzikaFfL2hvDtPbsvdcaCTg/
	 b3EW9q/9zNoHrbB0jdiqZFDBnqEnH5WkU9gUdHnWnl2g5BteoajYka8mIEWzFmaKIsPoO
	 XXFWX7vDKgWJDhcEj8gsldp3gFXCpDuD6vhutc+5I4GiMeMRuZiQYvlbATiKLu+Nmie47
	 5FEbJGrtnHICgTBb3hIiYR+sQz8S1ewRCj4oX27H6WsxKg5kmOkgdBwzArAWE4A/AwMmm
	 pgwJu+WPDF6Kuqfd3Sj1p0vjih0XZS3n3dwDzHLPjS/93Wy8w5KoQ8skAgPIQc9EssQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnoHK8pX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E09606A32F;
	Sat, 19 Dec 2026 12:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnoHK8pX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D4261F000D9;
	Sat, 19 Dec 2026 12:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684329;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mnoHK8pXdHX65DIRPhirtRbbxypHgf9IAEjOaP/zYLEtaXYXm7SSPEFwDQ7qmqpUI
	 xZmcQZ7oUv7lAcrb1UODKjcgvL4PTK6azPLA+Cce3U/trRI5/4iny33PQLL08dyIWY
	 RW+m2M2dTMBSPqHiLErzweK/c1zxt4/FjToClhCve4vHCGoibTB2J3SCgGy3aNJhh4
	 +YmQ7PbtrvULCcq//fY2rOny+XD277oMd8nqKlSOn83yDlkNVjvK2vUcaBSr7vrJoS
	 ArjBSv0Y6BREGILUwMTy3PpD1tm9qXbcSjRCqSy1oOuQU1rAI/mE7FZmO3Xi0Tx55C
	 M/NTfUUrwq64g==
From: netdev-bot+sinfo@kernel.org
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Michael Grzeschik <mgr@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Lin Qiaojie <linqj@xiaopeng.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: arcnet: drop RFC1201 frames shorter than the
 protocol header
Date: Sat, 19 Dec 2026 12:45:27 +0000
Message-ID: <179768432785.382735.2186133727099137900@kernel.org>
In-Reply-To: <20261219124235.10691-1-liuc63@xiaopeng.com>
References: <20261219124235.10691-1-liuc63@xiaopeng.com>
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
