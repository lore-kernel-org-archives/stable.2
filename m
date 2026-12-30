Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798616089;
	b=XgwkvQ34LxZZJaC6NLv0z+yZT76de6qHMF/ZiCYBpWa/oKDGHz1g13i5plxUDMXBMgDf
	 6yr6AAlrH2kkfg+LDV2P+oAFsy4r25GqATdvxqWGdGnsfnOhV7QZUVuuTb1BPMJ2noHqm
	 0/saje8QfKxuKa1XYpI+OykH0rpHcJIheAt0Y1n6I0sQwDXPEMBtZJkJdBmq40sUajcxL
	 NZXfJR1fHIUl+uKL2Wb394QybHu8A9liyyXs2DRXBO4QQSdSW03xDhi90G1UY+X0GMjvh
	 jcz8jWqvriLHC9L+Pt+Rn4AAjW7Ue/aufzmbyF2UlEw4KcjB80bxP21PCNLRp45r8Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798616089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=Z4O0+AcFWF+87IZHLlVabahr69TN1z7UBOxWus009tLwnzy6Hd1d0dKIgjpvuWFWk2KQ
	 dX+rH2sMqzzYFkp7Q7kyPkfGUXBXdxO/Y4S/ztnZeqaLKzt+OKbudPOXuUvvfOUkFXXWx
	 x4pOcDT0LlwhRKHmWItXbPt/Q0ASEzuB61tEKCEdIYIfmSBvuDt5YbNyoD9MFYmk7Zw5M
	 PjzfpfEH/8r1t165iNeaSosdwYBcnxA6hBTW+NGa/ZOpRX0TwXGSZbp2eULGw5QA2TKOc
	 89GLfo0Wd6Allb8LcZNM/6fQsJpHW+WeTVlSFk4Zp7YqveORzQYSaIacZ9FjQE8bK+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+KSrne5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EF9606A31F;
	Wed, 30 Dec 2026 07:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+KSrne5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2092B1F000D9;
	Wed, 30 Dec 2026 07:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798616088;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K+KSrne59B3X6quNA47MuJZDuMfWDU1Y59QBC+1+oM05rwWmEgC/ZLelkEPdtBiUd
	 vmNfO4NRWIoEDrQXtGmOCcxndzmfjeKrZeBKrHPCpEcWspcXEvDj026SAsJWsxsSHT
	 hbCZMzAvsodMb5Q81yIfn20PaPM2s/g6zZeAtcNXSqy8IR8NkeraaSmRo9rc5KtPV3
	 g9gQwtcBYbLaB237o8/b2c8w0B1oaGCeLKP5UvjX6HrLUUZ37Cg93iGJl3bH2hfPSr
	 LI6wpCJP/RWtauaZnKv2pzlAN/HWOgTAgIFC3de+8hs1auTM+at8m10JC3DrOFOoJp
	 +qYVy0t/iqNFg==
From: netdev-bot+sinfo@kernel.org
To: Qingfang Deng <qingfang.deng@linux.dev>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, wireguard@lists.zx2c4.com,
 netdev@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH net] wireguard: receive: let the stack verify inner checksums
Date: Wed, 30 Dec 2026 07:34:47 +0000
Message-ID: <179861608770.3287.13912993662595239399@kernel.org>
In-Reply-To: <20261230072926.25330-1-qingfang.deng@linux.dev>
References: <20261230072926.25330-1-qingfang.deng@linux.dev>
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
