Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366978;
	b=tlmH90XeMl2vqGlMl7DOAzPK/euPrJ9aKdjEqE8fSNfCVkMtcel92JJczFS8zfS3mUtV
	 Lu3GhER/8q6e8/L1Z9pqE8EzcWMrCYAHnWz8/s7oNMd0bKq0WUlzt/5NcBowkVVV74Eoz
	 +t1LiqLYfeOBXwjVzq/a5DdYxD3fz5YOroaFb9fs1loxHhNc3NN5prWel4Si5QvWxXszj
	 iKpns1iYLTIdpeuScX9/7zgs0V5dkrokg8tzweWBveEATpRNDV0ZksEaIUDhK68DSy0QU
	 pXIY/DTd9zClfeoXW9R810g60HUvCS4gY/acgvW8HxgTzK+jrxJrVBNev2OKzOpJDNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366978;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mWgOF1RmDuD9QWCicwYjd2zI0ye5UP/uyWRGMmTNmJE=;
	b=MMU2uMCSM3c4hG70Crs+m2oA8bG/phf468rtWKJ/uEPqMBZaYjohti0ggAWWycrNmH1E
	 AsJnjNjPvRSbnweyjr0VX27Q9kf0fVW+QAETaJ9oKHdsuXHYBKFI3hIBn2WYHULu9gYxy
	 YBYjANJ8uI6eu63xO8ksKwZfePPhDANudoUde7Z78NSWABfRZMF2H630sFUWwrl/GPvmS
	 lpUjcwnNrWozXZIa8NwJDAkM+uDh0TLNDef7xZCR4DSDtYy1utg8/QT1ZIb3fCN3X46zr
	 13jQbUqjZ44a788kdw7/wsx2J7i9jvL2T2zU2DEKKnCIiTRbwrz4qDngfPsxqC63bSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=G7aThqcx;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF258606A32C;
	Fri,  4 Dec 2026 06:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF258606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=G7aThqcx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796366975; x=1796626175;
	bh=mWgOF1RmDuD9QWCicwYjd2zI0ye5UP/uyWRGMmTNmJE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=G7aThqcxZevBPkKgaBB/hhMqHejpdp6U6knWaooI+E5Whf06L7cBIYy/EZZJ83Cq8
	 nsawHosXUum1UQTGkXcrOWpeQyW4YtwKKTUqYwp+9TpKENhd8jXhl6det56y/P6zXt
	 O0gHWo3WfckrYAaQecb+HNOd+42Te7xjxUGa++D6ITbjA0AG517wUw4R8Ni38pm/NM
	 Jglwz7NGjOHuLcPyddXkAswewP6mKXGkc0oBScA1jOErFWbyfoOVAG7hiLKi8vjESK
	 aAYxnEwa/lUo/fPPxELWI5RKc0AKdv5C5r2fffiHmniMC9UKocotPAQOkf+vWxzhom
	 Gls2GSeewPD1g==
Date: Fri, 04 Dec 2026 06:49:32 +0000
To: netdev-bot+sinfo@kernel.org
From: Paul Moses <p@1g4.org>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, martin.lau@kernel.org, kuifeng@meta.com, Alexei Starovoitov <ast@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH net v2] tcp: Skip congestion control updates for the same instance
Message-ID: <bLP1Wf39iCbr7qojSmxLVPMZ3f_gVM18NMbCCC4o1pEpcAxhGptWg3hOaDZE0TuItDdsysv1cjFPS1vMQnht5rDfADViIf6AAabgwykKavM=@1g4.org>
In-Reply-To: <179636681177.3305.6291918735910856287@kernel.org>
References: <20261204064347.1236840-1-p@1g4.org> <179636681177.3305.6291918735910856287@kernel.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: 2bf161da7abb53b86a7e260bc1384ce88026c7dc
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

On Friday, December 4th, 2026 at 12:46 AM, netdev-bot+sinfo@kernel.org <net=
dev-bot+sinfo@kernel.org> wrote:

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
>=20

Found while auditing/modifying tcp cong.
