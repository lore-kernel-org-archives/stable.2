Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699218;
	b=0T/m8diPjXoWK2EvpOyvRiLjhpB5jzmkAMYXgKKjka9eM0PlueO7pcQyx+7OJqAG66VU
	 2s6b1vEVVLMdUiy/uNdK0+H5LvxW8QBKzLrTbo/Fr0S7J82ftgrXW1a1c52p4q0TpF30r
	 d3zc4ZeRBr7k0+RaudTmBGdmCt6IJoUONTDo7CBiGzxf7qGtMp3EfENxDn+6kGzGM7v8Q
	 u7wJjcIXL9BKuZaZnSllNsR3Ir/rN2t13A0ty1H3QUiF/ABN+/zYkz3v6nwdFohJlQjHY
	 FwEogYQGnRYTFv00KLbqcpeN5lZhMcE6H54XYSXLTjaqv2zf+XcT7JX/Rr3sqZ5t8vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699218;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=kNGkiXTj3rJDRdpnoC+LzmXspQ8l9sSOnr3cR7/fnB4=;
	b=dVLolLcZICG7Yx3CeKkph+lP/wqgD/3KlHrzLu0roug5+uOyLnjOtMSruvk1Qao9cyA5
	 yHLmjrJ9m/L+qIURxdWgaRXFZ7Ynu+QuXlpu6TaMII+xNvuzNqn8GOB3XXcz1pu+Qm1HT
	 mB28SjhuWIDu7D7/5QbNClDqCqfKJox/QMVW5KiXuQlLIYFYsIi23YcF1+0Odh+DN+Z9W
	 +nJp1Tht75xNAg3A/TVX4cQ2dSMcxNkLYVba1MKL0lEQ5b6SwVQVYRu+lwBCVR2+qPDcE
	 TwPAUgeKQWqFhM5uW2cINMqFiViSYMhDmYnhLfkQDjnBGIjx7K3mN0ldTEcJkbowiMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pinetinc.com;
	spf=pass smtp.mailfrom=pinetinc.com;
	dkim=pass header.d=pinetinc.com header.i=@pinetinc.com header.a=rsa-sha256 header.s=fm3 header.b=N9BfNyD3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=12cwDgV2;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AD6606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 03:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4AD6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pinetinc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pinetinc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pinetinc.com header.i=@pinetinc.com header.a=rsa-sha256 header.s=fm3 header.b=N9BfNyD3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=12cwDgV2
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.phl.internal (Postfix) with ESMTP id 0E0E1EC01A3
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 22:06:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-11.internal (MEProxy); Mon, 07 Dec 2026 22:06:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pinetinc.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796699216; x=
	1796785616; bh=kNGkiXTj3rJDRdpnoC+LzmXspQ8l9sSOnr3cR7/fnB4=; b=N
	9BfNyD3YsVpTw3BR5lkb9fyYKUcZ5ZQDFZpXPSAnmmvAWFzJj02EQ1blAxlcUvdi
	Zx2qjDt172TyxSEbvz9+k6LjiaaGtkjrjnolvTSdfPLPjGLenN4qN+cA2XK1mxCv
	7xitliseON9K1NVMTGIoN0hbnIpcnJhKCqwXIfKgT9xD6LoOOgZNg0rC6uScIrBj
	mKEBk8qf6z3kHwZcg5Ylmo/Et0HTP7XMnGMb9GdoIG58Enr17NYmsTWu4KFGvKNc
	zDzyZAoMcxARUDuMqpmwKWQALilHkPw/0s+qT+OHZ0DrYFw/yL5E0sOJVYodcTHd
	leQrz+4HGCsVMfLwpoklQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796699216; x=1796785616; bh=k
	NGkiXTj3rJDRdpnoC+LzmXspQ8l9sSOnr3cR7/fnB4=; b=12cwDgV2xtbrfvUge
	LlJ3ZSx8/mgBwjanytQXnJ6HINMvqYwZEV5T/32BKqi3K99XM/9zc3UqMoXTBbtw
	Oeg/Ylzchlpb4Bj5ooV7de1TWP++rt3Gt4DRoeJWIjmhDMZ8lFWA5kIFTnu3u3TI
	RVj/Cx5BXUDPnKh7ym2k4kg5sQ2fiLCcRSh66K0aDRWFawVr4NihaOFjDjCYVWjs
	uo0gREeyQvMkokxyDQoBhgDtLDD3K5woiPhXLnegqSwRCMQ3lgjLjsyFJDVq2VZX
	pT4P/vdqJJvMjTU3tGL0+bgWBudwcE/4Rr5s2EcV/pXNST9tp48157t4hMg6Nd1j
	T8LAA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pinetinc.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796699216; d=pinetinc.com;
	mf=PGh1Z29AcGluZXRpbmMuY29tPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:KV5ZoxLPDA/T/xjX1ejYOiYSO6oYkA2jnmV9fdCH6cPiO6Z
	1iYZXYfuhtXDOheqWrWZqHLbt3ssF4X6DhRyMMJbUCwTgjfFtFKRDuCSr9ZM3cR1
	CAS6oPiludLNJFPTMyfpH7Y9pbh/MqatsU6iJL/IKOkW0E4ToNF5HG6sx+f5KwVD
	7gHhGDsgd1pb1F2fMzxo+c0am8OPzxSumVZlgp8MWxpgT9nPmG5OGR1lAaC+94pl
	8xieXdHWpqfa35AqpUmOPYBqjHDe1KnwctyP/6xF58QI+yPQZ+evDr7N0tgXHiS6
	CB42IPL1YRaojqtdnDS1zPYAeMWEUxDhEq7PHpQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wlmfDB5ERDgKLQuiH3lXoF5NPhaJQIWoOvdpdC5SFRo=:CnAXI92oxZMW8+ds1WiA97jkmO6NbpXQDTTkTcKgMx0=;
X-ME-Sender: <xms:UHQXa80WNkHmd1wiAImB_vXYv1BC2qO9r-ZHAxJ5GD0g2t1GCZOLXQ>
    <xme:UHQXa3xRL7ZB829I-T8s6QMF7-NmjDu2D3n0uy1lvdif10jJDe4GR1ZRMxxGX7JiX
    RqV3-1ozii_bhr86rU4vuojYHLNvyHFa0dN8w5X9GOa64Jh2R2J>
X-ME-Received: <xmr:UHQXazHuXwPjYgXShD0tR3MTizOsQcsnEXnGnIlr6sE9pgbmt6RFiUfg1wEYJ-_A7ILojPedvm9zW7tP1JiCwxhUiqdmlurbtFuWxginiaUrXnIkTHfMBlEa2EDTDNHvQ1xY-wi9KL7hdkqU>
X-ME-Proxy-Cause: dmFkZTGhLqDLJ2TcvnG1KGpD5k+vYU/zErw4F73XGkuNznC+JFddelnFC4oQLT9oBTz5aI
    WLUUmuTSmvptWMQGUNG+UH125+JFRx+piWzltzvFiZPkgOryz88bjdtdnKz/RpFLkx+elq
    CQL/GER+nH7FjLcxi99W/uTDNFJ+accsdZRPH1qFhKbxZw7v9wy3yI922fgz5gmsC9fCPa
    9OIytEjjy9DFLvOLSsXkt1E+J55MOiPyEtCZqoC06Uc5Jx/zeNm1zXxWG+bNFBfobg3o5P
    HQ+iYxDkp8NMEK2g5lMGrzLjdksyZdPDFO1ww6nO+sFDli1DK6LsFC6hA0QVSo6GFCalTM
    +vv/onzYImTIIcxXxxC/Qg24YzHfeWg5GBqfrx9QGKJdYxngrIJUGr/G3aDc4pfhOaBE+E
    7LQMpZ/N3DW7oC4pW3MJmMSqOTORmIzvLief0SneBKqcoOaB/PvmxthmK/K8m1jKecuFhG
    KQCV5qHM1DezpDSVMzo3dBEhQLHWU2vrTDyI2diInRH7mDfC2fAWczi+s9LWAa4zrKZQwF
    iR+MUE/DrBsQUD/iguujFuCrBEdjl5ggE1Iyumup4Uu5y+xc42h0ZB0RKNuTlr6Ib9mMl0
    CFDgZuiSt4PUnl4Zgto5mt00cz0BLjxGqYh6LXBmQoMqBMXGGXeYjrtF1xVg
X-ME-Proxy: <xmx:UHQXa6bQUQVpohwYZupv6wk8Wa26VvwkLnlBpTD-HXU_A05ilLow3Q>
    <xmx:UHQXa1BWLYa-Fg19HN-OLgTBrV62dcznRij-1uRBTuLh7BXE7uN9gQ>
    <xmx:UHQXaymbAl2FUR9cRje-tdDqKpT_kXCMjVCcIurq5L9uGMGVLASZ-w>
    <xmx:UHQXa2yk2xzkZrM9QNTocwuyg8C0k8vabMtZaYQ-6-x-CReAFBUfbg>
    <xmx:UHQXa0qK3FZCcNlYRpkmlfgYErZFyD4l5V7ZWzq6PsqD6wLnTH_Y8hpC>
Feedback-ID: i21984386:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 22:06:56 -0500 (EST)
From: Hugo Pinet <hugo@pinetinc.com>
To: spita90@gmail.com
Cc: bentiss@kernel.org,
	dmitry.torokhov@gmail.com,
	jikos@kernel.org,
	lains@riseup.net,
	linux-input@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] HID: logitech-hidpp: fix G920 force feedback init timing out
Date: Mon,  7 Dec 2026 22:06:50 -0500
Message-ID: <20261208030650.16645-1-hugo@pinetinc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130141337.14283-1-spita90@gmail.com>
References: <20261130141337.14283-1-spita90@gmail.com>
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

On Mon, 30 Nov 2026 15:13:06 +0100, Andrea Spitaleri wrote:
> Since commit 544315e40172 ("HID: logitech-hidpp: move FF initialization
> to .input_configured()"), the force feedback of the G920 (and of the
> G923 for Xbox, which shares its class) no longer initializes:

Same here with a G923 for Xbox (046d:c26e) on 7.3.7 (Arch Linux). With
the stock module, the probe stalls for about 16 seconds and ends with:

  logitech-hidpp-device 0003:046D:C26E.0009: Unable to initialize force feedback support, errno -110

With this patch applied on top of 7.3.7, the wheel probes in about
150 ms, logs "Force feedback support loaded (firmware release 1)", and
force feedback works again (checked with fftest).

Tested-by: Hugo Pinet <hugo@pinetinc.com>
