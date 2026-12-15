Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297332;
	b=wALhpaaUP/UIuMTSv0/ebzdNqiJQeucKmhXEiqX1m2uME+x/lE62qunexQgkn3/ITDh0
	 H6ZMUdH5AR+xIpf4Or//uu6dgp9KANUIQ0I1YWTiUTFlQRdLtD5phsSmmxcClPZwGMEsT
	 xasAsA9b/EZtWHz6ofc/bl773fJZpeKpz/1Rt1gBE1qWZMpf7Zk5tr3HUVS1NWQSMi0xk
	 O1egEH1/kdgqgodII44yuBlcjKeb58SD2hDsZVPZ+3jg00Nj+4uUTInnPIB5vyL/A3gTY
	 jq94Oz7ChiHxOJGCZqtpalY/+T90T0ZRCRZC5AwUQac+1QBQltuPiD/zt3oij7E1dQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297332;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=1ySjxPDSAFj4rWMEOgUvCq0FDCs3KF0pJ7kHDABC3Jc=;
	b=KRqN76hqDDdg/JI2jNPKHp1jU7pF/nrEQN53hHZ0296nJzG8AVNl1Qr84p/f8D4kiKv/
	 DznTqnKs272Q4h+LOM2Q1RCrZjQWUqM/oGtD3OqBYL5Z7hlXXFdaPXPmf8hYnYof/lDey
	 oulvb9HiPcJMq6X8lt/N3TDxl1iZVqj4Dur3/eVsHyluYkHHDkHIS6wyaW2Wk7hRj/SAR
	 L5jUx1T8oi1gCaWTVtSJLEZYRz8ym0tp1bAJuzcCDNYMFvUBP/TXOCRxrGJgzIk2WBQoO
	 /uPuJkqq6yhxZ8mHCV31Lx/bAM/BMTgVZRC+FMrxLlGPgUp+X1AfV22pOX/Hm3hdnyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=D+MpKvRw;
	arc=none smtp.remote-ip=109.224.244.31
Received: from mail-24431.protonmail.ch (mail-24431.protonmail.ch [109.224.244.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18FE606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 01:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=D+MpKvRw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797297323; x=1797556523;
	bh=1ySjxPDSAFj4rWMEOgUvCq0FDCs3KF0pJ7kHDABC3Jc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=D+MpKvRwPGagy0qsKQLOwTcqTZPmC1Jlh5WHlTBplstQURqWBZgGZ2v4PHxXCjX03
	 pU1V1Z2FshDlrRBf+09GYM3NPnrP/a9fmCb57QoIoYJ2RxvuqmbJEtDfFAZpMq13aM
	 DMLWSR9SFnwOePCa9++fmNCsqv4WiLTOXIFusnn++kgabGkTvqBm+v4AY7mMxKQRlM
	 s1gTZ1ax70bioP6c4VzZaoBkIfkL0uYeA8e9xNSoxx9LCpRjd1XJH44Q5K6TkgScfW
	 cQA8W3ZOExf8WLpwZ1dnVZuhW6W5l8RdatMX7jmOL8VmKgxs1YtzklfaUwR/9Ihwdt
	 aTn9BkMkBmcAA==
Date: Tue, 15 Dec 2026 01:15:14 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v3 0/6] ntfs: compressed write fixes
Message-ID: <179729730695.1229797.12563902124581368326.b4-reply@b4>
In-Reply-To: <767d5f37-0f70-4ce5-ad60-34958484311c@163.com>
References: <20261211-b4-ntfs-compress-fix-v3-0-bb0a356aa6e2@proton.me> <767d5f37-0f70-4ce5-ad60-34958484311c@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 0d7365577467d46f05150c18c4a6e4ea1f060c82
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Baolin,

Thank you for the review and the tests. v4 fixes both points.
In patch 1, each bio is submitted before the next one is allocated.
The mrec_lock problem is older than this series, so it has its own
patch, with a reproducer that gets a KASAN use-after-free report from
getxattr().

While testing that I found one more bug, also in ntfs-next. A write
to part of a compression block past 2 GiB loses the rest of the block.
v4 has a patch for it too, so patches 5 and 6 are now 7 and 8.

Thanks,
Ernest

