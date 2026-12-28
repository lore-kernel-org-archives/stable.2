Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479666;
	b=5BilMiUSvuO/ScvnxJg1DZlSLBIueQ2ZVNPlArX/sixXJ191H+5cA5Z3CvlNNY+Catpi
	 BYHpHirWPDMO0M4RZCY91R5jR1U0ZMHm3cf2XqdYvIh7xJrm5okxBdNM8tmVXHwzNpK4r
	 22Vf8Lqn7KtGZadNIXi4yBAP1P6yiptX6fdfcSx15zxzfFw9uK4PfEAcU2KuMkmW8N769
	 6wmGnnyvKPP52H725jvpm/nE5E72tFkng3I8Ek4inn4wttCoe9Fqj6uf0GALd5OCFfSSZ
	 IUS72N72Jfoid0Q76jnfb0bmzy9ngm2lRYrjp4zVLQM5ibBwyblOwLuGwEJ37+XAmcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NXxeHcdhqH1K4jo6wmhtfP4mvJ+8PTRchE8UM9X2kDs=;
	b=qGOgwnJYIS7Lr5jKwMuotxc6CoH9yHma26BGUITRe6cDmw/U5Aj1IXr3kIZkV2ImA28n
	 SG8BV1E9DocYtv879LFTlPtCF8+cGTYLnBrRstP7wroj/KYDvIDmBtsGrdBVOj2xbr6U/
	 5SW7XsiDPke8wXQc3DK/cRuuFr75q69ykjcMwT5ZPpwiT0VdhF6K0MzJ4txstJGpO8bC/
	 fmoekGXnhCUZyDHmS0X2AqxjySpvsypKSjCdgkLx/XwhZZexdtdR7Fsz38gWGHaojJ69s
	 DUlb1I/0EuyZfgjTLeMaOn5goO5k/l6epAgIcMlLMQ2Q36CvdJVFmq+g+USc1d1/2Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXA5Vixe;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE381606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE381606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXA5Vixe
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab58f2d41so13161289eec.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479665; x=1799084465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXxeHcdhqH1K4jo6wmhtfP4mvJ+8PTRchE8UM9X2kDs=;
        b=oXA5VixeQbUpe1vC79yZU0yRlJIDa1B+F7uPbOT7+8pRNE27q2hoLYS35UqXAAEi+8
         nLnU7hEUyZ5pnLboYAXL626hhOhhDqLZs37IAoRrOBXitQEdOe4RFOsALd9nEHzHK0sJ
         4bSl5oxj04ZgaOcLs+RYRV0Oj/Ral57Xx8bDeD3vHA9RoclvUK7Z2f3LDVEaf1dxbAFD
         YjV6kkR/rTMYoiexv/1SY4fTy4LA7vHF11nlXQ5RgyWqNY/wRXqa135vEJWaCgwcoP1L
         C39Vq6rxcIdP7IRcYTBEtHYnhrPlbZbGJK2uEnEgxa3hJgVY3Dknc8+2YeKaBbLKEkpk
         3//g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479665; x=1799084465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXxeHcdhqH1K4jo6wmhtfP4mvJ+8PTRchE8UM9X2kDs=;
        b=bG+1o7AsyfzvHXi5dpnygmJo8zo6gX6pKESp8CKIzXWiujC/386+iDVykjoJDVbzOJ
         XjpTXto7/hNmFwvS5Ivt65SLHY4veQ1W9AgPd/BkS5KkrAGmCFh4bkF5K1FdWY87naZ2
         EKVuTI/wMu31/WMcaxr1BcE4dgooD/w1Prq705/RWHqbkR20Lu1AYYzD4WVTQ2UEMzaE
         EzNXnoiIOHPF0zyAZC3BbrD4xnOfn8IQO6wLLBjDAJj8miNiTE4jBNg1bAe0ubF9lBFP
         NtwKbgHHHEgAGE3jeF80Cw/m6F/ftKADiiSMFOOaxRRxDMNGHK65nraz4RNsC+nlWT1I
         iiRQ==
X-Forwarded-Encrypted: i=1; AL+hErF7i0X6+zhmw8FsNUKPOSb0ZWl22b5cpOFenfj2ve/nkK7n2B/WPMJyBqSCkZ86hbfYOO5TDi8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1/q6uvzAAbuzf9Ii38Lx01qLo9858pQemok2zLA+DzRprgpbj
	YmzZK6NZp7yO/N/EDk/WuzlBblIylC8d7xO+Fpo540C2E3QdCgYMw2k=
X-Gm-Gg: AZFdTZfvjOOxKtbucFtmf/XOaDyUor+vzzkmzuriPbkFpbzr3xVh1VL8GHCOTtiG9hz
	mJxsMCBJI+Mj9S2ofBNTzBuuhHO9omI57A3n51h7NbjofEp5q+B//AnA3hNmbTJlViMbsiYaKMJ
	4yd/16YeP+vy6OfMAxFpZYqWtwCDVLLOreZKpEtQgBZEVGF7+PuyJYslxwa/MFI5V66J4PcB6sZ
	QeCcgxJKXvzK5t3entZ6nCtukz0ZiIbJE4uqCHyiITCRynkHIJ8sG7sLprFEDDdhCysTE0vr0wC
	6GuPSS1aIAlF6XKnPFwB/jhqrlzSjwbBgFZ3HBZtnM9Dn4jc21OdDbM33iYa26XZPFOFJ5xyyIp
	WutYpT7db82VI8lEBDsksZ4tEn90CRf/PgDhqC9722fijv4qd+znxY3c+8qnPBgM8QkME0iBfsK
	ZxRZCNfaPoGB1RtvMSPTTnK53J/STAu5Kgx4p7WjzY6jiS4JGgKzCgxopQh4wLZeYr559KKNYgV
	ZOtqOsdVGDyiza15zhj69KIki49/NXIxsAznmjYA0vmsScmXlCiCxUsovbxhiah11jkgZ1Byv5j
	QxG4bP5C0BqzwxAnGzEMQ6lB3L6SAUlwIbeXyphVSUfKnafiqiwyB5uz43vlUPdt2m+hrErmmA=
	=
X-Received: by 2002:a05:7300:2302:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38b145b529amr28051274eec.0.1798479664664;
        Mon, 28 Dec 2026 09:41:04 -0800 (PST)
Received: from main-desktop ([101.12.93.193])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm46064867eec.27.2026.12.28.09.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:41:04 -0800 (PST)
From: Jhong-Ken Chen <kenny.kuo.fs@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jhong-Ken Chen <kenny.kuo.fs@gmail.com>
Subject: Re: [PATCH wireless] wifi: mac80211: don't build A-MSDUs on slow-path frames
Date: Tue, 29 Dec 2026 01:40:03 +0800
Message-ID: <20261228174003.382559-1-kenny.kuo.fs@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <24f5c3762d49ba71b43e6ee45498f72b7228dabf.camel@sipsolutions.net>
References: <20261225082144.553604-1-kenny.kuo.fs@gmail.com> <24f5c3762d49ba71b43e6ee45498f72b7228dabf.camel@sipsolutions.net>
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

On Mon, 2026-12-28 at 17:31 +0100, Johannes Berg wrote:
> My whole TXQ rework fixes this bug and I'm not going to take such a
> long-standing issue through the wireless/stable channels myself. If you
> want it in stable eventually, you'll have to organise that yourself.

Thanks, understood. As far as I can tell from v3, building the A-MSDUs at
dequeue does fix it.

Once that is in mainline, I plan to send this small fix to stable, as the
equivalent of your change for the older kernels.

Jhong-Ken
