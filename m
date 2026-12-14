Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287758;
	b=ZXItELF7WVb6n+CCIwj0bJ/nD4/C3pIoHU1yuzv0JgDkxuU9zeq374KAQjcVffpGz1tH
	 iRogHvhMk6fUhHIMDDkjBWstvvhVMbMWA9te5aKQ+SIiF6gy2oW+nDJwTTvcZbwR4K9Q1
	 mY99/IZKM1pemfTmwl2XAKKlbMhqrIHNIuHKmOdbcR2X+jM6kuI8JkxDzrsbDHP+jsh20
	 ypNQTu3D5r5KholUU5oOaIoze97N+qUw2+BAy3W7aIxlN1fkng3MtOcH8MrU2lQBJlqMF
	 30oxKJMXdbEEvnNjI2jij2OTlUPl/JUYoi+vyKMcScN4xKcJEJ2Uy6k3OE3RBoKT2OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287758;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 Received:MIME-Version:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=2zn25MdsPkivSee0V93m7cPuDXLTajE7kzy5KjaiRyM=;
	b=vZqc+i7AOvvfsdwqr9+/NZjQJ0fJbVNHxbVRSdfZFGcloS8zF9z63v6MNPUQSicFAm30
	 c4XM3by9Fhz+vAh77J/b2kmoozHrGQCpJA9hNfz6GMl0qDDbfFZx2VGM3U0Ek+5ukOERj
	 1n/Y28kAT/QSYFZbJG3mrW+BI+NZJ49u/rwBswTqBwUQGtqeyWwTtfY/I6tgkWXu93B1O
	 Cf4/Jw++2+aqDg9B8dR0ApGybn4p/wLsaM160ryr+ZXkDB5DqLLhiiblHH0XbtmCqnHHt
	 M/mqu27QWeEmVSwKiHsnnq1wJY87VBwgPQwlmCXMxphuSm9FtxBK/MuHkvMmvmC7iMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLj46659;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41ED7606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 22:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLj46659
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1D31F01569
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 22:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287758;
	bh=2zn25MdsPkivSee0V93m7cPuDXLTajE7kzy5KjaiRyM=;
	h=From:Date:Subject:To:Cc;
	b=dLj46659hL3Mu9EqkT9bdWJ5aGICkqNfwApkkpF6FOhPNLjM2kcJJqQXKqfLjz8z/
	 SR+EJJ51r5v0hahiXvTFBXCr8e7iRBTBdgpJrp/JtdU6GqELMQP5zXSGSQvIUCLPnM
	 +8zTcFFRPGCcFfyN67vgU1x58kxbEHrvQF3OJNZpAXX/d/3a0DoZT6sjLgkjPwi9Z1
	 u2GFJeQzh71PXlInJE8bU+PTgR3PUbf0+8/6c0RK+ZYqif+iF0Q58NVbpbWZulCBRC
	 YIisyWnQAtwl9NhJl2GGBSMv8WDNrD83LY6acVdr96u5fvZB7Du7hne6FwD+Gujfw1
	 SU1jLKvMuN4qw==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ace304021eso1238681fa.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:35:58 -0800 (PST)
X-Gm-Message-State: AB4q+uEyaCm4EMF0XWHZSZKL4GO79Yrg3LaKblj8qoDtOHq+4GL3HwDn
	VqzFwe47/5kYBEEcDofqr01flqS/mFcO8o/2EB6BXc24VmXcsx+8pPbbpeZpXRAB8n5OkV1E3yC
	B1C2mxrl/kWRfXwkxh1D+YTmJCd0tmH0=
X-Received: by 2002:a05:651c:a348:b0:3ae:25c8:dc6e with SMTP id
 38308e7fff4ca-3b875829253mr1451951fa.10.1797287756865; Mon, 14 Dec 2026
 14:35:56 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 22:35:56 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: tamird@kernel.org
Date: Mon, 14 Dec 2026 22:35:56 +0000
X-Gmail-Original-Message-ID: <CAJ-ks9k6jhiK4f=EvuMV1y=2mOFE3T=P-j-kqSaQSr=veLchhw@mail.gmail.com>
X-Gm-Features: Aa3M54ocCVh9b18x4CDsnBKdsEGJFGnZjwwhLuz-2gNNrWxOmdqPc5Yvd5ZVFpU
Message-ID: <CAJ-ks9k6jhiK4f=EvuMV1y=2mOFE3T=P-j-kqSaQSr=veLchhw@mail.gmail.com>
Subject: [REGRESSION] 6.12.122: bpf_perf_event_read_value unavailable to
 tracing programs
To: stable@vger.kernel.org
Cc: bpf@vger.kernel.org, regressions@lists.linux.dev, 
	gregkh@linuxfoundation.org, sashal@kernel.org, yangfeng@kylinos.cn, 
	andrii@kernel.org
Content-Type: text/plain; charset="UTF-8"

Aya's integration tests started failing on 6.12.122 on both amd64
and arm64. They passed on 6.12.121.

Loading a uprobe program now fails with:

    7: (85) call bpf_perf_event_read_value#55
    program of this type cannot use helper bpf_perf_event_read_value#55

182d92b1cad2 ("bpf: Streamline allowed helpers between tracing and
base sets") removes BPF_FUNC_perf_event_read_value from
bpf_tracing_func_proto(). Upstream, ae0a457f5d33 ("bpf: Make
perf_event_read_output accessible in all program types.") had
already added it to bpf_base_func_proto(), but that commit is
missing from 6.12.y.

Could you please backport ae0a457f5d33 to 6.12.y?

#regzbot introduced: v6.12.121..v6.12.122
