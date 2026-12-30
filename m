Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663533;
	b=zNq7vD/1TbH0DySDu+qj3s73gHpNUSrD/WXDwLmULAnz6qwHT0IpFg9QfklyX8gVFZhz
	 um3CoB7DiDvieh7ck6/MF2xIkov1tZHGnvS3XJtd/tT3vJXGjd3si0XHz1shx0/fCllkp
	 48n7Fz1WC+akOMqEmR1ETNCaFo6PyiabFXxr4/ARrgTeynTVlth0PyZkXMxXgUt+cRkfc
	 ahlTn9oh3E6KPXch3MIRMLt2u+PAl42HuX5GuPRLTtBLvUSnPcg6QcSMu8ozdKQu/gpqQ
	 QTA3HTT13p4L6mWV80TP2DofZGLJE84zRHa3q6JOVEfN79uENtQIQhBdwrzEzPexsBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663533;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W7mcPAobWV8ZJy9BsZDAfUbHkc+WUl0pJCCynlVnMzo=;
	b=nGL8Khhf4EfXPTTVsUnpUbE82hxg9wyUsuq9ddIstAluzt0GyL0B1xmHpPv2lk4hWYf3
	 qq6krcCt7rgt/MWj/j3zOMt06D7Cixan7DWj6tJXhymNT33d/DNQFDE4ydCqEuTQkuyi4
	 +ErJGYtQsrhezO7k6CsJo9oBbOfFtfFRYY8o9xbxs35/xjzs99REPs65H8X/YNOq98zXg
	 xBVlE3qHgv3JfbgGzF9lyXWmAfEv3ocDQpb7VUSatrWHTtwBjx/E0BIjWKkD8Iw+F50YQ
	 9flpHA7UVKgxA8sQApIKhkHCLJtdWXRQ+MzWsiavS8LmZMi5ubifeI0Sb7ecf/a7tdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dviVBUZm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93FD606A699
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dviVBUZm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0013E1F000DD;
	Wed, 30 Dec 2026 20:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663533;
	bh=W7mcPAobWV8ZJy9BsZDAfUbHkc+WUl0pJCCynlVnMzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dviVBUZmC101RPOezeKMBJ8536QNQ5aI8Dmfcqeb7YXXso8DJ+TgqiBfT2gZLRVan
	 vBZJOZ0pVD/RdsGA6YEOzc/cTH1y4XvE0UsL3Uuf1wRi7rBRBl0M82kH5twvDBv9dl
	 z/9j3bk9gejk9zo6Nndb2FYXtGSEkkcTb12esK62pqjrNsS3QG8SjXB5Dm4/wJepIa
	 pwkXaX4fIgo/1OWO9MCZIQ+WZoxOqMb9PGreq8KbuKa2n8/qyy70SJzN4IuBXPmtjA
	 FveKIos9M76d4/kZ+TnoPLihDbKBYxWA2PdysYdye48K0WK9ARiNUqxGTzclpoarNB
	 71Io7fe+iTVMA==
From: Sasha Levin <sashal@kernel.org>
To: Mark Bundschuh <mkbund@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Andrea Mayer <andrea.mayer@uniroma2.it>,
	Jakub Kicinski <kuba@kernel.org>
Subject: Re: [PATCH 6.1.y] seg6: ensure packet data is writable before modifying SRH and IPv6 DA
Date: Wed, 30 Dec 2026 15:44:58 -0500
Message-ID: <2026-12-30-1-daily-reply-0026@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228183028.994661-1-mkbund@amazon.com>
References: <20261228183028.994661-1-mkbund@amazon.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 28, 2026 at 06:30:34PM +0000, Mark Bundschuh wrote:
> [ Upstream commit 8ae3f4067ba4ae3a15581392f6dac422e3d3def0 ]

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
