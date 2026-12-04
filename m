Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413803;
	b=yMjQviCUKY6FsH4IyTmInrZYjNWdTIoe3shnGJVQNV/IA5r6yeQoRJ4Hn0X/yc+1FAMr
	 lO4bryxrshEgX98Ao9Z6YE156NwPjj5es6r+MYFYDYqdBuukyi0iIyUh7BqwBjdtTBARx
	 T57wE9w2+cRf6rmh4OD0PxE0Sp+yX5pk1TSWxIhWNmGH5nYxK51ab1PULW4uYYlDne42n
	 F0SJzdNlujdU4KcD+WvmCngNUPIWa5oL/+vtprbTEzImhZ/jJlTTcTQhhIG1NXPoU75kE
	 OM/pUvz8xbw3Cd02i1ZeMRgwDVg6wzydUppzmFe/rGAyMtdj5wKkAhGFV50RrtJogGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413803;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2n70MGhks0IiF2YtfGAvOgkcw8tTTueDepVsQyTL70k=;
	b=M0TDFG/LXWKoWFYPMgmEgcoJPPWdIJgJxOUz1PWV48/Ljt/1K+InC2Q6pTn15cIKww2F
	 nByDRLXTr3eyWw2Gv4Do19IlZW62t7wJIjqoR+opkYM0gkGnqjwtldZZ26CoPLfvqobBk
	 yEEPykN7TQbD/nmF7ZqSWTVEVKbxkPRPgNo9ULWA1yC56pvQFuYEiWGEgGaQYPMdU4Dc4
	 MBk1blo/ZdVqixINCAjzK37CWX+/4KRhbsHuAqhvGWD7i6EFCSdRkmTp/sPdui4BEbOqM
	 HhaHGEz19DGgHKdUM83R3deUvjdne/0skF+WThsk3rLOshGDfcaCSCRAHm74mpIiWpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Koto/gJu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC33606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Koto/gJu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E8271F00A10;
	Fri,  4 Dec 2026 19:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413802;
	bh=2n70MGhks0IiF2YtfGAvOgkcw8tTTueDepVsQyTL70k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Koto/gJuzL6nDeNoKgDHavsCbOgGjJapJ4owMXpH7d/6GSFSTF+32tg0I56Zzz1mL
	 cGVuie49Xcj8skGK+IhQlRpRHt2hsBt/TlTFNO1nywGKqy2v5BmnGDHz8RzMGgkhPc
	 RCDu8NmCxfXLVPJIs7IgEn7lgU62V94nGDm0kLEQSw31L2fNZv+M3LO1I5urJtQtRv
	 IiN538TTKCXYSpUUrZaBMPBo7vKnkEtxgA/2KeDSds6+v8sbL2qGc0tpWQYW7xXxMt
	 sN2o/IBt5dbIGUsf1WwhK5WUz/rDr+whE2wtN2cdAooMUJEZy5LC89EeFQCmAyHRtS
	 oOHzS376FsApg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	kbusch@kernel.org,
	shao.mingyin@zte.com.cn
Subject: Re: [PATCH 6.1.y] nvme: reject invalid reconnect_delay sysfs values
Date: Fri,  4 Dec 2026 14:49:44 -0500
Message-ID: <2026-12-04-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203211637272wcobJSEocEOgELTZemwNk@zte.com.cn>
References: <20261203211637272wcobJSEocEOgELTZemwNk@zte.com.cn>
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

> This is a backport to 6.1.y, where the attribute is still defined in
> drivers/nvme/host/core.c and drivers/nvme/host/sysfs.c does not exist.
> The validation is unchanged.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
