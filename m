Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150783;
	b=h4uPgboWjDUJgTTI2UhBc7fWrg2QFbQ6LZEfKKO9UhUhKRQ5EfOEgLsjdwwwasdVstRP
	 JJxR8KMLPeWSSwk4sLfZ2vRh5gNxHnHCwq//S1e8cEY8VDIZdBiStqBjwnHjzos2MTSKM
	 D8LuHM8TGT7yxl1ml5D5k5M3KvVoUwxtvyQRDGZQphwIcFzZFuyFq/LY2q0M5FmLB0/vC
	 C8Gtm1iw9oJUmjXnTKRlkBTSNnPNSpr6mBmaEpaJStJzoFN2GeH13ZnZoFwr79TL1KoFE
	 naJ2w5gLyrrwiYD8RcOt50YMtbZxWuEOHIdZ6fdn+CUbolZgkwXHy/LRQCbG5jhNkOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XJnoKCPPR72KOBe5PPOJnmvUMlRBhcshOUstQgZ07cQ=;
	b=4yXylSIQJgLhKtz5+IXp89pHI2oUjklrNs1rOnjO20d0exVa8/xhTKXKr4RvPXZ0Xt90
	 lE4PA/70af0u2wZ1dn36H+CVeRH/ZlVgKA4KU8JEBCKW21/KZq4uKdlhyOurEnyiP13F+
	 2klf/C5J2FN5ZGD/tF1mBFwOKAqLdCtS/5sJkjLBVaUulWwRw0twWD/yLqhmhG2nwPhM+
	 Ii99yBZe5Hpl6w9C1xaiNROSXubnMwJDeGE0Xprqvkkmvp7x6pW4TXVGFnpQnebacwR43
	 zgQLs4UPeM33oB8JRrDl9jZqfesDt9s8G7bhnx9nUKLgZL0TrOkjnbreiSnJkibRApw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KMEFRXgD;
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846AA606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 18:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 846AA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KMEFRXgD
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so31463015e9.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 10:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796150782; x=1796755582; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJnoKCPPR72KOBe5PPOJnmvUMlRBhcshOUstQgZ07cQ=;
        b=KMEFRXgD2p7x/Fq6Qe5mYWJKK/1GrM9iQTmKiEro5OpRK1smWlfqIrc6EszaSxEALd
         BesDXsT8YNUjyKVvgegMGEP3KNoraDSquQFug2pt6kZPfDs5qhLwbVywmXkN7njIhlLx
         ZX32j2659kL/tVe57NQjaq2rLeX/QcjY3t5TNAdKxXUU0d+ptjf98ZnbeGYjjAoDW/ea
         XeNx1PlbNw+gACeXolT/6THW3V3W4IW88VS4EGQfl+iDJtdT4M7xgp+ow5Ew1FWAVSrD
         cRrAj26TaQaxuGjV2jtqqSwOZFTpD8pQ0vTVqcR29rQql/qHUHMYTAYC5jsHWl6IxtJl
         uIBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150782; x=1796755582;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJnoKCPPR72KOBe5PPOJnmvUMlRBhcshOUstQgZ07cQ=;
        b=Z6nKVLmg6z6MHHs7XXEsB/YbeDcm99ogwqn+oCXbFRfdmx7s8hhDqqqjBRVhgZUu5O
         niPPH6ZdfL7cwNcpQsiOZB9wmL1CeUN5EfDTA4VEZOenCJAlm8+E15zT53LRcnQgA2gi
         LUkNXGSHrBFesCRZCrT8QmfVMf5+CK5uNiK/3oWTaWy8urJE5w4UmOasCHaGsbxahkTF
         7UjD31I9/op2ESY1IoMfgc6ZLFGSbSSy0Tv//aSH4o/J3p/h0+T4cTPVP75Wjt04OeDr
         CmMcGPADRjGcmExMUxL28Hz3tuKTKEhQZ/oYrSOZew6nWYhVGBOh5IDYX+OZu8pfkwf3
         vJDw==
X-Forwarded-Encrypted: i=1; AL+hErEWMX9lXlYeR44u4TkUudKeW4eg0oWtXT7aILeiq0dyyRB9YBt/J5q7eUaVKz/aFs56q9W9xQw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hKQpefpk7RH4OAuzpbnSM3jTaTOYSawBblabrwiEWj1LwdO8X
	6/C2AfxhupW+JnbDQQy71J2eQO3HYKkWgbYGGTUqBYvTKUFYrs40NtmX/2EbxR1fsD4UYgNKGLK
	zLIxdVFsQmR4K8Q==
X-Received: from wmbiv17.prod.google.com ([2002:a05:600c:5491:b0:4b6:5d12:e070])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:848d:b0:4a5:1cf1:b7bd with SMTP id 5b1f17b1804b1-4bb88810b2dmr736528145e9.16.1796150781783;
 Tue, 01 Dec 2026 10:46:21 -0800 (PST)
Date: Tue, 01 Dec 2026 18:46:21 +0000
In-Reply-To: <20261201173537.1103264-1-jpiecuch@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201173537.1103264-1-jpiecuch@google.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
Message-ID: <DN9MAIZ8BM6F.CG91AXVHERNO@google.com>
Subject: Re: [PATCH 6.18.y] sched_ext: Fix this_rq() assumptions in dispatch kfuncs
From: Kuba Piecuch <jpiecuch@google.com>
To: Kuba Piecuch <jpiecuch@google.com>, <stable@vger.kernel.org>
Cc: Tejun Heo <tj@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Sasha Levin <sashal@kernel.org>, <sched-ext@lists.linux.dev>, 
	<linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Do not apply this patch, Sashiko found a legitimate issue that
requires backporting two other prerequisite commits before this one:

https://lore.kernel.org/all/sashiko-outbox-243916@kernel.org/

Thanks,
Kuba
