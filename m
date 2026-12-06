Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597884;
	b=3qtO5e5ZAu+360/IsxthSE9WD9BdUoYaLQCpMRM7C/JUesZXJ5KbX+63DQIPxKznIhwF
	 Wwq2nSkX9M8cNi4D/04WEYYw1GnZPbvd8lN0O4dOeTiiRswBmIeJ/dLikCXFcRmFkNXKc
	 z5tS4TXjm8j7knTP/hfek8yZamK9o/bYlg7WITKNWhafumXnnpt/9qJyAVeTV3Rmx5b/r
	 tx5W/llIDZSkWwP2t7M0ljc3AiEp5eFGAzS5fVkQChahrJVFSsZKiDzLhm5w41yrKSxHa
	 n8DYIwnzqnusSeXA0OyfLHYJep/5TKe1k/CWLuJU2tjDCr1v14vLRDKTWJaziTXw1Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=jqgbv4j4H78EXxnbxpNe7b6zawr/+zmWBjdeUQGhfM0=;
	b=TZ+cGqp6gGWnAH6uWvIEowEZFcro1SxT5dpBdVgakZCmxJlUD/o/rb9zsuVwXT+WJ8Y+
	 LdafpidYTPwHvxVQn36lApL+Ezyc17Bbmb3BBGD2Y7iB2ODx78tBWFkABYMxS82NzwSHw
	 r5re0BCM+u3D/iUZNbia69HhMx+Bs2P6FqbgTwChhkOpzYm64DjhbLmCev8uUg3CjIJnD
	 H8bvSiZTwh48C3FM2HOAlYM6/taXxsT0CRaVcOFGhQj5rC4yide9HI4wIuZCbSDDu1MzW
	 FqXmwItx/eBF/ZXyDc+BrG5VVJraqNRE0ERXCYG7p6vNkVRwKQXjtliL5M0CaT0Fcag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1hUUFaY;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C67E606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 22:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C67E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A1hUUFaY
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso199759b3a.3
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 14:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796597884; x=1797202684; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jqgbv4j4H78EXxnbxpNe7b6zawr/+zmWBjdeUQGhfM0=;
        b=A1hUUFaYo4PBtSAsB3YDBn/ibslj/UVaRtQloaxjW+2NlrMVXW7gXja9KmSHmHVhYj
         YU4zAhn9LYXflMTY5WXT7w0PmN4Wdt4b+Le6EjK68M0yS+g23FYiYqj/x3yEii1wwBF2
         8OWyZ32xUr1G9S8XdNjgEx6/5qZKLaPzP5Nzpl/Ron8Pe9aK//uTaOQRsunlHGRcwwvI
         BE4wG0SrkF6C1QtEVR4Woc/JwiAoMCdBrTBkongcifdnCwif1Ywbny+FDtFXnO0gaCnT
         IaDXCrf1UgPcugP2En6SWRE62DM5vR3vRXEkpYGRJY7kGqk6W1DfQr045u02ODdd1tPB
         c/vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796597884; x=1797202684;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jqgbv4j4H78EXxnbxpNe7b6zawr/+zmWBjdeUQGhfM0=;
        b=jLrxAU+00GQmJ5WFc2ytrSUtdAeQlGCiXc3REbdLgUamK/fmFm9TKBf2wAPDNqGWIb
         i15YNBqUAu5wTry/bgIRNUVWm4tauNlr5OoPm9xG9xKQdX4KKq+gGK37E7rjfPBNG5ya
         syE7RXj4GgV88+eZWmB53z7LiovyidJqWeS5gdbMCyCWvvCayC34j/pNrKtRSYDD+7oL
         V33IkZPWahzJfOg54637kCaijhGbFRuEgnI651r2y8qnf6mb6G1YKvNXp3SCWKHgU1EI
         xMtayDsck3Folpfa2GQkNGqWwvQAsXuya96wVJIQUCJTI7Jaj53M7OvUvcSltefwbXR7
         CwKA==
X-Forwarded-Encrypted: i=1; AL+hErHXJBRkbSmbvFLsuZW2CSTn9xoj6Xmh1GNARSNytpFs3rAUKx0BiVzjBU15p6AUKcHq5QDYWX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjU06ccmsqSi5I3v5aQb9cAu4juitRSk2ZgOhuykHeUFVVuHMY
	BIsERZIy0+QTcrv32GlNUtQ4EwXyoXvwzTXdfxwsLH9EmEz0HjvLgqgZ
X-Gm-Gg: AZFdTZdvjd8hMi4GhMKehZi7PQue90k+GOkthHyAqHFL+j4pcbBLuLYwb4Lx8pp4fWG
	uIefWwHkjYZc3saAD2+2XGgn6HetNQIVK5shm0eyHOa6WDkAcQLrGk53uibrp6R3RrgG+1Aw2Dc
	davesKJUg8jIKF5QcLmAb+QIrFzoc0kHI8n6T+fDRqUj3Vn1BAv2XlXsTzXSslnDLxoMLLzJO4z
	1wvc23x/+MnDeYkWKnejxM5kP5FTwIGDJK32GlwDu68O1nR1jb2ROTPPq2sc0uL3zkiwlPkHoIn
	r3HQPgRMtT92/JsPBaCM2iP+Ve167k7pdRkwHj3d6wVCQHtXTnzWyt+io0Tst6NCq4oHVZ3VXn8
	JAxpjjd0kfn25jkvra0mqErHfC1jvJLG+hvGnxTFa3vJUEOg8FQ8GK+6hD2Bl7EQqpc68o8fwm4
	2w56N8E8xCYNoNOkaJKaTlK34pw+A3NqKk+F/WJ5sCiDgHEzQ47sMCYxYvBZCywSkEujLjzr05N
	9X1jYv714JAbp94ZDWZ+jah9Jom3HbKsnEoAiDSFuArNhAjemNDgn5lqK1hI8EvhBDM5aXU66n4
	VpOvU0pTrMupZs6nO8zniDvSOtAHnqi3QXAeVGdbDZR2r5ntFW4BTlTRNRwpYLlup9B4xYmTjoH
	MJg/YaVksC481n2pI/BiUmFWvJ+5DcQSmEHtBxPNTuzcpKKx7cJCtTO0dvA==
X-Received: by 2002:a17:90b:380c:b0:3ac:9599:a689 with SMTP id 98e67ed59e1d1-3b5e0622a36mr6945781a91.34.1796597883486;
        Sun, 06 Dec 2026 14:58:03 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de04dbbasm13497184a91.6.2026.12.06.14.58.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 14:58:03 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 22:58:02 +0000
Message-Id: <DNE0SPAE1M31.FXO0BT6E7OH@gmail.com>
Cc: "Kaitao Cheng" <chengkaitao@kylinos.cn>, "Kaitao Cheng"
 <kaitao.cheng@linux.dev>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, <bpf@vger.kernel.org>,
 "Zhenwen Liang" <zhenwenliang@google.com>
Subject: Re: Request to backport cb339ac61d72 ("bpf: refactor __bpf_list_del
 to take list node pointer") to 6.18.y and 6.12.y
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Sasha Levin" <sashal@kernel.org>, <stable@vger.kernel.org>
In-Reply-To: <2026-12-06-1-daily-reply-0017@kernel.org>
References: <20261205185145.681529-1-zhenwenliang@google.com> <2026-12-06-1-daily-reply-0017@kernel.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 6 Dec 2026 16:24:08 -0500, Sasha Levin wrote:
> Ugh, why do we need it?

We don't.

The only fix in there is smp_store_release() in __bpf_list_del().
It closes a race on arm64: one prog pops a refcounted node while another
prog adds it to a different list. The race is theoretical.
Similar "fix" went into bpf-next recently.
Not a candidate for backport either.
