Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173237;
	b=B9EYe1nF7wO017LShdcHK0r/OvSsLf4dYaKzPdFsMe9RTdbXUIztFUbhRIpaiTu4T7z2
	 Llk/zcvVGnpJjhJ3/LlYDlk7GeVqZlc4yVC33eG1x3eJoW7JIEvj9HzH3KvNMEsFBHEpE
	 DrCZst6YW9DFqadY/T2xV8PEQP4DI9ye7Ia15g9VKsdVHmLHTP74SOvofnI/T7t86J8vt
	 mxlQNqiNjmkAQW2ZuC9LxIODAYXx00W5eJfDIZ/7pNT5dRU8CdS9dwJzrvMrloBXEaz2/
	 bcebmt6DQfgJfxj9/ChLUycGD9NP0Fq1jqnsJMWUAccmxfZWHGxjZkGkRVD/2zYrm2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vKyUNmaglNBDmPnxYRLoaVhnFUjA39VVWNMZDXWxWuI=;
	b=fSztQwsKTevlp4xo1Nj6qu1jg3nxMjEropVVdJFMU6AfUD8ZdA0iCZSUcDvmKL+c6e/Q
	 uX0jiDMCbwPVKKtF9laq4ivP1xIN46FwLQnVA2WExOdYqBu5j15ixbcXlqC1eJsU28mJP
	 MMTO/IP3FIB2mVTKXXAK4c2M364PVfUgRWYgYGB/umH+XO6o49eMQgxO3jtEfSlHoc7+h
	 oiNn3rZjVsh4VUu5TRQv1v55S4lGMdTGMf0DXmITF8XdYzl5kMCNMpnlgUHxNU+4pNzlI
	 hgWP2l8HR/9xDAn00TMVWl9TSfPin/adHczf29SvH/0QLkyo1FmCbiFExZ0rhwr0lqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btfuIHn6;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B8C606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 01:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B8C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btfuIHn6
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso6132878a91.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 17:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173236; x=1796778036; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vKyUNmaglNBDmPnxYRLoaVhnFUjA39VVWNMZDXWxWuI=;
        b=btfuIHn6FFLAeM8PXBZZYv7uhDkoo5W01Spya9vhvpW7z10w1Tvb1xiwJzgWBQm2LB
         h8uDM8Hq+21rW/szs7P4Ea51N/dn7M1EwimTIkR9BPpzgifi8JcQwQD1X9UP32CJKQ8B
         uCE+f3OGqUIp1IvDOBN9bP6BH+RtDzWlT5WaG66dq+KMD/HiDsWUZ7InIOGANrPnP6B4
         uSWRVM3ENVVXpH6uP3K897fOCBbGL5vlB13578bMVHf5Z+LYxNpscVKV7PAqIKy+3z1x
         nPCDHC3QBLAwyCfxblfR+dVKf6VJp28d2129p8Kbs2KgcXcHEYqtZhEA5nCMWWkAgQXV
         Xr7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173236; x=1796778036;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKyUNmaglNBDmPnxYRLoaVhnFUjA39VVWNMZDXWxWuI=;
        b=y8Wc5fSehcM1R3J70vATrdUwInm/QKBIWAb92018kdYAjPTfsTgd69Afr0JQhx0ri+
         GekySTWBsPFwfu2GagjJ/tNL9zHvEH8TTQznzYhoWtmf3woXr0TaRx63YcxBGoYm6BOD
         SQ3HrT9fKaDESYmNVQVraDIZ/ENCyRvXqgTbf/W1xAF6mQIWoenbcYZ+tgo8qbAXUer+
         GkwBNAVLFlLGDwGyYyiPieXjssMxKdMkp88JFD8BAT2LqUcN3Se3OQ2flpT/gelV+8pg
         wFifGUy4jhGMr1hZKhY0UrqT/D/EHKVDEtCWGG542wD2dSO9RWmrNJydYlG5z6fHA9HR
         k+JQ==
X-Gm-Message-State: APuU4Z9EyXLoeu9fK4fpy6MNGY7pIQDzfdfH96SmXMvvwceOGqrAKprE
	tLzY98txfrbWdWV1+5S1qnLgZucm+oWmkJrNhqS/AYND0Q2kMiEkayf0
X-Gm-Gg: AZFdTZdZKYOyjr+GQKGsizaP/xoXjrZfHcVpdkgJzN+v49Oqi8t/3P9HMZo3PLr6ywp
	QsoeRGGz4Efl1wkHKYQbv0EMCXZ/mk/HOA4aEq9SsDtnP7f6pF79JZ03I2Z4yDdTgH862nQLu0R
	4iK8UVmqsnetGHkI+3vgqocwd+kf1wSS+EdgFQOXNGzty3q6LhXEMN2Jv7TS+TMQIJyAU2pCXLN
	jZDlBmQtNYUdshqmseFylcLJKFLMXDBxd7HqQwA3oJJmJSpSVA8LBhVd4meEjKHtrbkYHtJh/3y
	+rRnTr136ZdkqeyKxhIOU3aTUrpAOPEnzBSiD+0LGlvzXsTDDttTu4Hyu+bM+9NiO6zADuMMtjz
	/+ndYFCyZPDc1jmO+8KYlGnSbkzJzljrPmbJIediFM/9AMnfqOYgeROkwl31OmHMgfclB8VMoF6
	FhFU11FoJ/QkGcaZsMjaGok8+w+Rm5O2aK/GemOHDCXx3wH0p4azZaCGbSrw0j4LnzLUc2LF7nd
	f9CNzc1irbBtvIXHdozUvb+PHLt2xcHpI8+Ve4Cdtk1nB8YnDyTdS974CniUNfZELo/iWtQSLYI
	D0cNVLUe848VqkUvUG0nWAPJ0KzdTKORBBLM2aIh+BQ18MI5t5hxrzzUc53qCBhb87patPTwv09
	VknwS2rn3WwWGgl9TcGbSVRBehewIR/xz7w==
X-Received: by 2002:a17:90b:3f0f:b0:3a0:b312:1fbe with SMTP id 98e67ed59e1d1-3b41c9006d4mr54295752a91.23.1796173235997;
        Tue, 01 Dec 2026 17:00:35 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7d36bcsm27026545a91.3.2026.12.01.17.00.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 17:00:35 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 01:00:35 +0000
Message-Id: <DN9U9SW75S1I.2VWPZ7BD0SWM4@gmail.com>
Cc: <stable@vger.kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, "Ingo Molnar" <mingo@kernel.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, <linux-mm@kvack.org>, <bpf@vger.kernel.org>,
 "Sashiko" <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/maccess: Check nmi_uaccess_okay() in user nofault
 helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "David Hildenbrand"
 <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Andrew Morton"
 <akpm@linux-foundation.org>
In-Reply-To: <20261201211926.3463573-1-jthoughton@google.com>
References: <20261201211926.3463573-1-jthoughton@google.com>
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

On Tue, Dec 01, 2026 at 01:19 PM James Houghton <jthoughton@google.com> wrote:
> Unlike copy_from_user_nofault(), which checks nmi_uaccess_okay() before
> accessing user memory, copy_to_user_nofault(), strncpy_from_user_nofault(),
> and strnlen_user_nofault() do not.

Acked-by: Alexei Starovoitov <ast@kernel.org>
