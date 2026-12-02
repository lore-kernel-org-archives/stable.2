Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173411;
	b=4MLKAMPRf4N4a3T64bjWz4l8UMMXXmG+RC3N+g2Q0ONwpjiMd0lCINobtooTQSGoGFkf
	 jTjDMHPYyg3gHs7oMR7+R7eIAIz1ZCu3dwp65GdABiBLieN6hxydNSm7BLerE7H12QX0g
	 SYTG/T/HF8CEyGG06YaYIJsJWUMV9W7/kenMqdB0PQqLYWQAEJgW8QiPPODH1woMyRhhn
	 ZsSfbq/cPKtM1dHISnqw5qj5C3VZYLxirrDO0HQ54A4BI0/802wK3e7fbfmOQFq4OdWkl
	 zqBMhFwJxoJRIkU/pPd8CPVZ3egmN9VnusBfdRnXXAOQ3Ts37RYQsqUoNnCAadDpeDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=KMOU2lzMNI2g5zAMPM+Nb8bKsMRpkg2NGo/aXjHEGx8=;
	b=vDrgnIkfiGZ2OLUKc693zlrSeHcR+XDBeB4w76PJ5gtkUaN9sJmOl6iaHQ1rHDS0Ksmv
	 SlNHreD8d9nW+3w9zJaGb/nepi5wV7TR5/qh04buGYlz+ot+72RKP2eAoZZIr/0xuK9yY
	 OIUSTjk43PrM3yLJPKGTUTlNevNYXu187+fAUt03jlviT/YBN+wSZbyc/piUkoDGDIeKi
	 pQKUXY80It8g6CxMeyUX5nxeIRtzmGedWElkksm10552dAN3ySqzRhkmKxtQNcA46Sf92
	 CA1jHZN/qtiHKVjBmBt4LB/2rG1iGDlgLarQEzZPVfDH4WYbrbX100sBvoNs9UszyXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f5isAuhi;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF238606A33C
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 01:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF238606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f5isAuhi
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386ad819860so8975565eec.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 17:03:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796173410; x=1796778210; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KMOU2lzMNI2g5zAMPM+Nb8bKsMRpkg2NGo/aXjHEGx8=;
        b=f5isAuhio3/fgnu6tqXRFlB280RG8cWNu/JLBXIajoYxHPglbuRRZIVbfJO7QnAzED
         P7P3xp61+2dADRBTt7wc89EwfCsBVatkHeEe9FAA1subYGnLBRl/1SEVvWGGKXirOD2g
         zO6Ip/3giG/UJwI1D3G/KKdxUav1RzvAxxWWWKRzm0rvNfaX87qQaSaAboNXs+g/SQz4
         86GkmFsZtNZM4ikH14p20QwrGQh0KOfoRFnbmVXopNCzRE2U0ackhxosWdYuQe8JjZZG
         xyUS4seu3k3S96PCJ81QoCl2QNrGXGoPrSVLgaFqadqB63P/If55hB0oBcyFepaEElYq
         DA6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173410; x=1796778210;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMOU2lzMNI2g5zAMPM+Nb8bKsMRpkg2NGo/aXjHEGx8=;
        b=Som/GKpSLxSbyrly8Nt/l++cNn5daSkohcQyag8tmGZBA4/nQxyettZMIAfvNyIq/c
         qhPScy5/6PLIdZqRMO98nfTaciJxLBwOcOU3tUYGg2uQ7tuwuN4mQi5OHERwRZbCnpC+
         ttpSd64xdSf+5pOxSe4UemcZqwagiQdLugMubSpcYvi7peC4qRqdqp3xaeNBGmMq5P37
         YWvyjkxuXtlKAvJRajlyBcsIMhiwgZ/jHZqWfUiVc6Q5WDC1+2mRObtFk+Gd+sXAfR4+
         8WN7nDqi+AS32eVI4RMNvGm8dZbSQ7CR6McaG3N5RDCMIcZIz8Qc36jugTBcKoWPknZC
         bJPQ==
X-Forwarded-Encrypted: i=1; AL+hErEB4NmedFg5dJFkL85us4eitdhMGNYyuDB6kWKe1ZotNGi3puPkmn1OxDSDpLhHhIaMlksuhgw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kSt7nfDORy9YHp99YyZJYSq8ugXQYXoimeKSc8VHdbXWbq+v1
	YlkHMIFuXPBV5tGhGqkHAbSG3T5QfuqIFiCtxB14nP6xQM01Fu6nLnMcOWJQ/EVt/aMFKVogWuJ
	Waw==
X-Received: from dycmq19.prod.google.com ([2002:a05:7301:793:b0:384:98fd:1945])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:87d3:20b0:382:8358:9e03
 with SMTP id 5a478bee46e88-3856ef457c4mr41818292eec.17.1796173409482; Tue, 01
 Dec 2026 17:03:29 -0800 (PST)
Date: Wed,  2 Dec 2026 00:59:24 +0000
In-Reply-To: <awgUBa_9VrhDahUt@jlelli-thinkpadt14gen4.remote.csb>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <awgUBa_9VrhDahUt@jlelli-thinkpadt14gen4.remote.csb>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202005924.3487311-1-elkin@google.com>
Subject: Re: [PATCH] sched/core: Avoid atomic cpuset_lock() in __sched_setscheduler()
From: Elkin Cruz <elkin@google.com>
To: Juri Lelli <juri.lelli@redhat.com>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	stable@vger.kernel.org, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-11-26, Juri Lelli wrote:
> Hello,
>
>
> Thanks for this, but I believe Mathieu's patch takes care of it already?
>
> https://lore.kernel.org/lkml/9194486f15bb0cb36b51e4525f471d1150c0d58b.1795115075.git.mathieu.desnoyers@efficios.com/
>
> Best,
> Juri

Sorry for the belated reply. Yes, you are correct. Mathieu's patch
completely covers this fix. Please drop my patch :)

Thanks for the pointer!
Elkin
