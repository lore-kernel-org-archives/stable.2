Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278351;
	b=HSJapA8+mhAJgoiRFVaKpscffP8vKTsH1XCTKAo5U9/0Z3xsmnrOTELY56B3c5aVpdIY
	 3I2c1Fjg7EJuWyLX0/nEL0V2wvPPAeX3/YGKSclITQGaPmafOUZURYAalB7CRGbE+0Zl1
	 RnS6B3/3P2x4eDz9YSvZJlqcgQcOiOIBZoAScLkpfuImEJBdopfI+kvNckHI6b/8CuAI1
	 dqQWLO4Xr09nfGzfrLgXFkcO5wN6f88VWyx5fuIhDCXeSjUpAJZYwA3iHQjJ/C7FZ8Iu7
	 b3/tXGq+5Z1Mx9fkzQTVn42UCZr0F7gsXjzGstH1TjkMgFSXWxvamH9nz5g8HANyltQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T0MKrBpucy0Ou2NrbYWb4Ugu8qjDq4+/afaXJWhg+G4=;
	b=JzMgGPTnCcq1bHE2TJf7GjO/3Crg3XcKfu5Hfqe86s6kosA9kzdQcyC7i1LZcQHln+bC
	 Yfcd/HcXmKdPY1ao5E5Z9rHciVYCqOb6bna0ZyFctNSfDK1p+VjW/oy9bZvpGGTkhVv+z
	 wnp4uOYcA3fajHGJI2NMOL3greoo8/rcAREV8EzXGggezI5ovPvsbTDJYBv0rlJ7F8cqv
	 U1Kpt8Q34AJA5gcgnOu7cO39YIRUArV4+kdNe4VbGBy4cqaU0sH9aiz8RNr/nOdBMPdrR
	 IyKPoMM3JeHeSviD/ITXnexcqrI094I8GYvEN9IckaGvhRCCleK0x4SF2n7qFDTnqQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2YPeKJY;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A06606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 19:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2YPeKJY
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92125687442so37070366d6.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278350; x=1797883150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T0MKrBpucy0Ou2NrbYWb4Ugu8qjDq4+/afaXJWhg+G4=;
        b=Z2YPeKJYQGNPaGBeErfM1j+oUI6MAS4P932NqK7xGUlJm/iwFn89bfdWAvbJkV0PE6
         DRGoSVq0qiVlULRDZXFLKId3+ZpPQFREl3yl0WjDEQuD6N0hfSOy6hseTxTl40e3rtS4
         /BTda/VdMy8GkIKwav8LhqJlGqmzL+8ICQovRTjyiT6RtlA9o5/90wmzFCNtFj34pEnm
         iJtuzXlNBQhgZmDrYcB63v1BQbZxpfZ0n+uVt6ieOUcqG9lfWqX27i8cn9eTao3sUUXP
         /Ism5ZmE6nHi5kEvcb8R2ciXbUskYofRrwSHzivTd1SxKMwxSGBBMaF2XdvI2hAwyDg2
         t8CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278350; x=1797883150;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T0MKrBpucy0Ou2NrbYWb4Ugu8qjDq4+/afaXJWhg+G4=;
        b=gZq/Tq1N1ExikJC2j1nJDMvd1cfJHx3VKePGfx3qrUINhxfI29I7sZsRiVGmIineib
         MI1peJT6iZngqd0hm3vO5pqQZNc8y4pQUmRZtTDPlECLLEhk6kCNNfwkCRX0JS/u/a0E
         xMNax9g6IruCedy3TL9gjNEuhRyTaaCAHX2y7HFcH3c/OZ1URvduUtCTv8C25uE03wQ8
         p6fpx2Gr90m54IKMTjw4mr0AXqVUJQoL9hwiCdSfF2XMXAoCUxmrF1H8eU5zb18cMc5N
         rgmZpPTa7wXcB6KIdevU++xzqIq34dztFtEt4I52MiJuzL7fMx0GSXKMWtSQyiFlIdaF
         ATJw==
X-Forwarded-Encrypted: i=1; AL+hErFbwbtr2/E7vYzh11tplQAJpteclmDKjIEA/G0JkfScjTgYe7oZcNkFBi9SofHvkccsyNBZPqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBesHpnDxT/IfzrH+dH7CQeFAwr2G6SF+SuMu6DrBpaOrI+BJA
	VvfJiRvgXGMAHtvSneqpGThnYEDNb3CMr25sRzDtNFECOIyYMqMraUpY
X-Gm-Gg: AZFdTZehZgRus21sxIcar/EUnBdDiZMFAiUyL2KmaaIaFqkt6MokBX7bN7XH3T13khr
	wtid856kaNOmPr051w+uHCX5gswo3jgDUiH0oixftl9SnSLoOx1ib9djRlqzwm5/KjHsRsMPB99
	9TSg7zbwXsAYp1FBS1tUtN3KJqwDc3Fh03ODWfM2Yod/my58e1OtLWp3qf6t9JNZ7qzdH1R3W6c
	nhqyR0rEh4oKBw3Q3QZIY2XE3AqbXzbAOC8sUvigWUgXMYXNrLRgqe2KmVnvDWPyk0Mnd6zkKUd
	UnZEM6vR7BmEfOCcRgY2qRLLSZZv2HP4NHP5snf24j0HrtwKWiMmb1VC6uiIbaRrvfcdyAvgbj3
	wVJxSgQV3KittesR06C2mj+N6Hmo+HtrUlVz+gQoA7SOzg4lffEfqCPDZzQX33wafgOfaVZYr4F
	uoEerJypvujwURlDrrKPXJRJfmcI/ybqLfMHN4OTr0TlPj5UfG3FRzCt/jUGcQwSpU3odQv/huJ
	AxGlT8u56KfweHAnsnVIZqgXztstlIscZFZd6kxHp1kFV1DYZcZXF3pLkRX8uMVmCGUmNxsXsWK
	JgfNYhrxG3DGD0dPq+mjb0KQcChEVEEr5m8=
X-Received: by 2002:a05:6214:4882:b0:923:b679:718c with SMTP id 6a1803df08f44-923fc110ed1mr135729396d6.26.1797278349545;
        Mon, 14 Dec 2026 11:59:09 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-9240795af58sm42991366d6.2.2026.12.14.11.59.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:59:09 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Steven Rostedt" <rostedt@goodmis.org>
Cc: "Masami Hiramatsu" <mhiramat@kernel.org>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>, "Tom Zanussi" <zanussi@kernel.org>
Subject: Re: [PATCH] tracing: Compare field offset in compatible_field()
Date: Mon, 14 Dec 2026 14:56:50 -0500
Message-ID: <20261214195650.0b088a095af8734c@gmail.com>
In-Reply-To: <20261214144818.0b75886c@gandalf.local.home>
References: <20261214154811.0b25605f2f163195@gmail.com>
 <20261214144818.0b75886c@gandalf.local.home>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 14:48:18 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> I don't know of anyone that uses named triggers and I'm wondering if we
> should just deprecate it instead of fixing it.
>
> It's one thing if someone sends a bug report/fix that discovered it via
> using the code, it's completely different when it's discovered by the new
> AI onslaught because it's something that can be fixed. I rather just remove
> it than fix it.
>
> The commit this fixes is 10 years old and nobody complained before.

Yes, good point. I found this through AI-assisted review, not by using
named triggers myself. I'm happy to drop this patch, or to send one
deprecating named triggers if you'd prefer that route.

Peter
