Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496707;
	b=SZj4vUWOF2XktYaZ9aU5z3SsDTzUQafacXfKgEgSyDbFpPHp8MtzDMPnypgnidlvsUhL
	 KxO94Z9RpPlP0zyXSkHmJhSFWmS3r0vCuQa5iVG3k0ltRlxcFfzYfws7WsmUY+wdwNxlK
	 Az+ogsVA0xBoK0xDBt73QgxOW/lvWtOTbT5BoDR74meRbersatXyLAvK3pb0Hw95ZzYYN
	 ZvHYY4g766Ac92Q1BYYK3DWEXOiVveFNNoUJ4C3rZWVbzTG7TA/dGTP94o9/UmAXiFci+
	 C8B3BCZR3CLCqgBtg1yl3FKvH4up0x5c4vlWbTdPPnWpsMdAwMeXQoddYKJzEvzwKtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=p7xCPRNUaR8HU4ePw5UJwy7WwP/MWoWiNa3AWmIb3Jo=;
	b=5E2iQjikiD51x/S+hYBXS9G/sHyVOP/TuirJMiFwwTlnq3p8RrdSQMGTAg6hrx1a1pF9
	 yOoPy/BKCNOpf+rEAMJoZVbYXXrW7obs2l4T0dwbntXHsYLkJP1n/1aiuI2rgTwpWx0US
	 YZgYlR/otcJlKsoaVER+liQLZSbHpt6ylz7tXW/oMAEVl0e7UPqI0UREo/UVbjXEWCaN2
	 8sV8qBDWhCoo4pZGUN+cvZY5+AAbofOWrF/Bx5Uq7FdwpWAiB1ngh88ksjUpMT40cFHZE
	 zFwNbcRoNsRVqW4QrFabU+GRh2DWxcQUVX4DQr6KOfEYWDNHWXr6TputEu+0aHsGjhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KnnjxrH3;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6A2606A68A
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 18:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6A2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KnnjxrH3
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0ac2d8225so17491575ad.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 10:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796496706; x=1797101506; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7xCPRNUaR8HU4ePw5UJwy7WwP/MWoWiNa3AWmIb3Jo=;
        b=KnnjxrH3FNPm0v09J5qdZhgoGPcPg2xM8LL70zCYf6sj06bRWF7mr1ONhubBzdjobG
         0OHHLxC5DREvujT1rNWiILLnlqBN8VhWaHO1c+bON6zu4SBDZtlBWKF50Skig13JIXYI
         +F3jOLiWLxObvGgNMW/yi8JdY7Nadjq43CCb+yCbQWDyvn1Ryo6ghZI8PE5Ab8GX8xi8
         nl/17sSytWmO2NXzPRWG5ZzYLt7xqM//ynTothvWM8qC3fthAiaOC6QRZMkRlhi6nUvS
         fN8UPtCZEEjJwikWozJWVxK/4phXRw8YN0ItHfoshHhEeT3IbKn5j4vf6BuDXtzlgi4F
         2aPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496706; x=1797101506;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7xCPRNUaR8HU4ePw5UJwy7WwP/MWoWiNa3AWmIb3Jo=;
        b=Y9MnhD6Ek55w5Bw9br+OZBYYR66fKTPl3sMrcFB04NuuilY0YbcK77FIeeASMqlnBI
         0X7NMbHZgMogjYaLdOSgI4lKmJr1h6hGKOHfrQsnQPQERupruojz14V3hZpwN/V1ajGk
         YVu2B3LssBg1yotp+7S2K1TrqUZK76lCtJ3lFs4m3ZRVHHepyl/kjmVn8doyomzCpIph
         z1GYGAxgiwCV3W771g4tH+JzGkM0xkXYnmViosGs1pgIPReNTYO0P7fxsUcSTtr+T+vS
         xOl0VQhrvPLQaCbzVXD7sFPPLrMbVdFqgpgHtsK3D6qpGwni85oS4G460PcXwCxcKacu
         AyVQ==
X-Gm-Message-State: AB4q+uEitMyEaD/1IANKhZ/7Wd2VKJkOLIpb5Vn2bLWBp8JOlSEPcrim
	OHpFUW4qDMDJJ+80fnwQtVz/8M1vYiFw6agXbXRB/LKqbZF6bHqtAaVsXB19JTP0JmCEHV1fApS
	MXgd3Qx7dZ/vLl+4s7oXvACPvAPfpQIhMgkbCQdFp4c5+Mbn1Vjbo3HO93g/shCPIedQocUeWzZ
	rFj5tw/Jl74S0pdOH89arzc83L6w7teg1/Zr9NBy7TB6nDi48PX1QIgu9TquY7pRJFG53b
X-Received: from pllh4.prod.google.com ([2002:a17:902:7484:b0:2ee:11d:7853])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f64b:b0:2f0:25ea:8faf with SMTP id d9443c01a7336-2f1ba1a4a1fmr59301905ad.36.1796496705874;
 Sat, 05 Dec 2026 10:51:45 -0800 (PST)
Date: Sat,  5 Dec 2026 18:51:45 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205185145.681529-1-zhenwenliang@google.com>
Subject: Request to backport cb339ac61d72 ("bpf: refactor __bpf_list_del to
 take list node pointer") to 6.18.y and 6.12.y
From: Zhenwen Liang <zhenwenliang@google.com>
To: stable@vger.kernel.org
Cc: Kaitao Cheng <chengkaitao@kylinos.cn>, Kaitao Cheng <kaitao.cheng@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Please consider backporting this upstream commit to 6.18.y and 6.12.y:

  cb339ac61d72 ("bpf: refactor __bpf_list_del to take list node pointer")

Besides the refactor, it turns the store that clears node->owner in
__bpf_list_del() into smp_store_release(). Without it, a weakly
ordered CPU can publish the cleared owner before the node is unlinked,
so another BPF program can link the node into a new list while it is
still on the old one, which can corrupt the lists. 6.18.66 and
6.12.120 do not have the commit, and it applies cleanly to both.

The issue was found in 6.18.y with the help of a formal analysis tool we
are developing that uses AI assistance; I have reviewed the analysis.

Thanks,
Zhenwen
