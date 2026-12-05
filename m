Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508499;
	b=INWTVcwSDT1ljBqVZ14YJYImAzEx/tHhV832l458an6XNuy3VtmzGmnSZEo0sjcuwteN
	 Gi7ZGCvyjgS0xe+kw6WYmvMS2+JP9ICEK5utEi/s7Q5fX8fzCMmcdZazNtfCNkeTiz4eh
	 sC1YrhXkJH5dMGEpClrTOWzaijZuHcXBHLUfA1rTU6f6QqywqiwXw6k1PUdgICWaG1gcU
	 Eitjwiakb93HQkkBfBuir4m5PsG7T/RzRtmAr6lZvAohlRXTnHsbYGtfRsGFDS4tXan3X
	 9hmIlroSBuCfgV1orTtnTy2uCuSLiNg36jAjvIXAs2yN6CiXz3sgkY7RNDbC32lBXMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=EtlKcAAoSGeJQbq+kE+FZgiiXz+hpKXKRChz6hDHDMb/ttGoVCHRoz4mFfNyzfr0oQvX
	 h12BY7HyogHYoFkZuRUZWNBobPsNAQqaJv/uSzcudYj11vUrExatxjc53mBKR+44k7+Gf
	 T6RrY4z1dO6txsYaAqGDtVW7Lks9H3UUI7/S7m1iiW06i9aL/CHkVfNpA9TjfyapJ6r6f
	 0W4m/qmlbAzv3vkuSv7SGo+eQgHKjBIXfqXL7f/Ey3wAtR8SR0joWicsEAI5haJoInPjP
	 loSbsc71cEF9i4oXP2ZGVJ9jP+Fr318RWX3J39dObLZ+yuCePhhOGN28eBTY3tFXMKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmqbNjuX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9927606A31F;
	Sat,  5 Dec 2026 22:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmqbNjuX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52C831F0092B;
	Sat,  5 Dec 2026 22:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508498;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MmqbNjuXYG7ztD0lSZiYc+wkfXyqlQOmtVurcEwd4g9Q1pla/3J/D6QANNyr+TvAB
	 BwZWBtOQ4gDclIjCaQPewz3goNamhBFJ1qrjlvPj3z4cLym6VTafFAW022f2hSxwTU
	 KoIuAZTxx55po4y6P7nuZC9WQ+ef9vnn2o02y71YDLax01IzgNQM64tEHbjZvzxLNo
	 +lzd6ZYuygaqnUZ8VKBmj9qCucDSpFI4NcZEAdssnc6sMIORF4oRevHt7tPDRi8ppX
	 pMmzRpKuJLdcgSTohS0YYIGfZrmISjbukQT9vhny1bKM+ttEin1qe9NWescJvReBws
	 c9JBwEjjAbC/g==
From: netdev-bot+sinfo@kernel.org
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: netdev@vger.kernel.org, stable@vger.kernel.org,
 Michael Grzeschik <mgr@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH] net: arcnet: fix packet length calculations in
 capmode/rfc1051/rfc1201
Date: Sat, 05 Dec 2026 22:08:17 +0000
Message-ID: <179650849788.3307.7597125778374170796@kernel.org>
In-Reply-To: <20261205220304.399676-1-enelsonmoore@gmail.com>
References: <20261205220304.399676-1-enelsonmoore@gmail.com>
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
