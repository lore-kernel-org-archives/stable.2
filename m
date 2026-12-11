Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797019665;
	b=lqy+/IjjMb/DT7Dnbz3ySfBxEcZ6YKUz34da3QDFZ6rxwKbz5Eps6rNvmSxsHzEdTZqm
	 5ni9rH+sIl2lrTaVQQH9DxjRDPknwvUdD/w4cnfuT1A/dbkSgRrcM4+0UsKuw2R/xY6gu
	 oYT5OdUD4r7PqE//XEmzai7RZTRKpuAC11s42wbIZcSwqq3j/GaQmsW5XVEOYW57vQvoG
	 LwbsmVrcHIg4ovvdbQa+vOnMbhzB7afmBpqt51ZSgV3oFyjwxBhCXbL7vWUTEAiRduB75
	 qW6/LGQgNLwF7TJhqnIgt2HOxrSBhetIIdDBmaLtm4BK5kiRNoT33Pk03cKtSdYBHhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019665;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=2BYGOV54jMynykUR3WGdTS49eLkdYSRzVm+lP268W/g=;
	b=ZXgrH6oeXx9Lb1ev4GgGEiEQAdWnLsDDlunrbuqJt4sgFcwCEyeuQSVLDj0vGAeK0/Eo
	 Y3dLrVLi8LE7ZJ8txU81xt1/7EKk0HN1ymdi0UatAzXD1oncmLW5QeHs2L+EMQ/v1qhFL
	 UC6dAuXcQ79QOyGARKmSkTrZCMZEZ2lZhbT1cDUjss/7B7HsrJsKU469a5/FITrAreBdX
	 hXpFGTvnKoGWXv+J/96LK4G2iapxn91oeRgP96/tg5q54Y+7Wqp4x3E5GuWPLLrNlZFQA
	 KAADe88/YMT6KW++J8D0vzmSeEFpEvSZ85QW95PW+CoqaRYlE0+q/xtiEun8IOzH+fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=8alias.com;
	spf=pass smtp.mailfrom=8alias.com;
	dkim=pass header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=fiB1zM43;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.173
Received: from mail-200173.simplelogin.co (mail-200173.simplelogin.co [176.119.200.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FD9606A334
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 20:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7FD9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=8alias.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8alias.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=fiB1zM43
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797019661;
	cv=none; b=vWQbuta0OqyWEOr5Up9y7+w8SFRZwBeDauJMBfslcbabIEHf/sydvAi9Q0+07eRt9jUI+sF7UwKhL2KBKtalX5iXb89chwvrUa4+tssxZTVbqr04ts7AC4GR+Rgh9WrwGk0Hs5wytqjzOPtrnx7R6lCLka3Dwk3Y5ZLw6LH9OuOUbkudSJhX2zxWfrCZWO6ocALTRUA6O5yyXTYJLY+rV1kOVBlozBZfqc3p4tlr7iCqXXNnWNTvADI1yn3cFQFz9Yu6BJgLAilm/7EyCWRBBRHTrjrpOMtSkJ1Th9cTrkBDOM0B7zQNkgi5fFgNVRgpdjzv/ITqAWzsCw+rphwutg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797019661; c=relaxed/simple;
	bh=2BYGOV54jMynykUR3WGdTS49eLkdYSRzVm+lP268W/g=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=2unsczpipTbZgRstHzaLhLcdGujF1DJjWna/VKvce0oPaordzJsZRV/wfQyy+/FxS6g8W5ZRBjvrvdwJtMMfvSF8XrCsRhlG+n0WWEoJ4hQF/NFmG1eBVP+hhzOQaxbCRfJgTsyZB/X+txOvQdCMRuZfwZlj4HQv+7TzgBvi39jfDiYaIKzrrrIC0tDqty0ZmVssg3nQv0y9hUqV1EASfOa9FWuuwJQf63PIEq0Hea1x8cDZY6S87SoU7/AwAo2eZNJKFSMI+SdHz3FqlX3VEk/0cO92VesV2j95pnAO+tvcO8UMFeG+Q5t3w7uRN60fhy/IfYJNcHz8iF6k/UqCPg==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1797019661;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2BYGOV54jMynykUR3WGdTS49eLkdYSRzVm+lP268W/g=;
	b=fiB1zM43K7Av5ohX7QSZtHBIblusQVjr48MubvXp01YsXYmmus8t2hLhqEY/c/fm8DwDA7
	Spd+fEE6FvAICHf2ycxZrR2Bw+kt5WWQYPGwqPgL6KkkpLYUmWlpC71OEEGrkZDorQyfXQ
	7bwlImqmU7hRWHclZbYYluM4TephZEo=
Date: Fri, 11 Dec 2026 20:07:30 +0000
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
In-Reply-To: <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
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
From: =?utf-8?q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>
To: Dave Hansen <dave.hansen@intel.com>,Sasha Levin
 <sashal@kernel.org>,stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,David Hildenbrand
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179701966063.7.4608772741601792994.1853951449@8alias.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
 <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
 <179701735704.6.3040549551865701971.1853860078@8alias.com>
 <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1853951469
X-SimpleLogin-Want-Signing: yes

> Why on earth would you be running a 32-bit kernel with 4GB on RAM on
> 64-bit hardware? Is this even consistent with the current Debian
> advice for running their remaining 32-bit builds?

I needed to compile something in a 32-bit environment for testing.
Incus was handy for VM setup, but always uses qemu-system-x86_64 to
launch it, which explains the 64-bit part. And I bumped the memory to
4GB since I knew x86 supports it, an I wasn't sure how much the
compiler needs.

Presumably Debian should support that since they ship linux-image-686-
pae kernel "for modern PCs", but I didn't immediately find something
more explicit.


