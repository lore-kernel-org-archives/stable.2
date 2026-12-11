Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951381;
	b=qmhTYw7npkAW43LNZafeznZxXMY2XjINf1pFAfvZQwSQ2iSfHLVQQST+cj0bkvFAH1uX
	 fpJ+B8o4K/SrC1du5D5mbvAVvzDfPlQPs/o/QoqXyJ/nfuQm/IYnPQwe8qtGHUuIy8UJz
	 Lj7JiCJ/O5cJl9s6iYtizcYYed8uBils78i1P3x28FQhY9d8LlBqZNnPJfKI44XWz8v1T
	 ociiJdtj7Acjoo0lIxc2FLTcNN3Iv5EZTDin2GeBY/NocrUQH9DM68Dj/dNeLpGZwcNVI
	 y8K/rMVxFgaOinsev8eNRH6rxDUjEnT9JlwHll6Il6RLuOyAuxk0fmHUtR+VSkSoGxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951381;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=g9vjwd0LXKPRiKCLBwN29qQenVSofAT8JPDLB9bZFG8=;
	b=4ZE7v2XCKutAln9g40h4vKoVcN18gtDisEnFI0dAMAEIaBmJ9frIRac5r9ygukEOh1Yk
	 xksYsxA3cPIvhaCILSyF4k+pD5Vf369k+EQ8n7/oXvbFK+IUG2esKQ6a6m25pGK//OFzW
	 9DMbejfeMCetLa0D0EQ9+syv9zwrSptzM4s2zE5axGWY6PB4Ao5iiZoySA199TpU1OBdm
	 2dhIFB01OhRxB6z/1yA0NMdJzNwEFWR9Eohg/k5VKXBPmawk2WaOH99eiLrSgspM8g5dJ
	 3FR8Tb5yfu3/wTB7kgB4UJzbDaHrKPRHUr6tFxB3Z5F3QlFFNIwUf2o5GERZOvYYqfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=mafkvgz27zdlli5qcnlre52h6u.protonmail2 header.b=dEjIBPlz;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F20606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=mafkvgz27zdlli5qcnlre52h6u.protonmail2 header.b=dEjIBPlz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=mafkvgz27zdlli5qcnlre52h6u.protonmail2; t=1796951377;
	x=1797210577; bh=g9vjwd0LXKPRiKCLBwN29qQenVSofAT8JPDLB9bZFG8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=dEjIBPlzyDHFSk9eoJID5fzkcO2jd12a1x/w0noSymng5094roHior2JfW3pQ0cPD
	 vCZ5SrsEDLQLVIJ9oPt0yC6urOh0DjAg2h6Q572/PsXLD6eqAwFImVVwNaLtHdPPMt
	 9sjXsm74YaPgT5wTtq2YtIcY+Ul2QaxGBhq7yXCEsuES/N9iplpzgBc4kfqbkk2SGf
	 PCMh3zdMH/xaLxmAtIsiFuyysqBIu6txhwUIxEp8QMML2yVLxPgeE595/JE+jDRBvC
	 gqCqXyZgG+8/qo9rmUWHTuPZ1toEDzjDPPWmvKtsfuPAHvT5lN5haATLlDg710CW+L
	 ge5VZN6EAEPGg==
Date: Fri, 11 Dec 2026 01:09:32 +0000
To: Ernest Borowski <ernest.borowski.git@proton.me>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH 4/5] ntfs: do not consume delalloc reservations for compressed writes
Message-ID: <179695136536.1302860.3681054584904657198.b4-reply@b4>
In-Reply-To: <20261210-b4-ntfs-compress-fix-v1-4-e47c6b90a93d@proton.me>
References: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me> <20261210-b4-ntfs-compress-fix-v1-4-e47c6b90a93d@proton.me>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 3b4b500effd7d07d5d43f906731554a9fee8e855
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

This patch makes the same change as patch 7 of your large folio series
[1], which you posted a week before this series. I missed it when
I checked the list before sending, sorry about that. The reproducer [2]
gives the same result with your patch alone on ntfs-next as with this
one. In both cases the compressed write no longer takes clusters
reserved for a buffered write.

Since it fixes a bug in released kernels and your v2 is waiting
on my delalloc series, I would like to put your patch 7 first
in v2 of this series, with you as the author, and drop my patch 4. Your
patch applies to ntfs-next as it is, and my current patch 1 (patch 2
in v2) then only moves the fixed call into ntfs_cb_cluster_alloc().
I would leave your code and commit message unchanged and only add Cc:
stable@vger.kernel.org and my Signed-off-by. You could then drop it from
your v2. Is that OK with you, unless Namjae prefers to pick your patch
directly?

[1] https://lore.kernel.org/all/20261203040352.1161120-8-liubaolin12138@163=
.com/
[2] https://github.com/xerrni/linux-ntfs/blob/03b1e1d92c03/tests/ntfs_compr=
essed_write_errors.sh

Thanks,
Ernest

