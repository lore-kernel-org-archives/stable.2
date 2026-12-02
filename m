Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796176391;
	b=Qr7xIddpedLjAznJ8B82JsxRdI8HUwK9u+4A+Tn5IVQQPHQzEfLEbNc9KGyk5Qa4QAIC
	 k4NuIPvOvGBIVE6GzQmR95chni4qpnujPXn8wwH7at9shWXlrnNZ0pHxRml86bSKOvbBB
	 /1TWrtwDRRSRknMhVZEXF3jZ3nMkDSNL9ZRm0VD9L764wspk+RdFRUaH6i/rBLzMvbwb1
	 cxH3GpH6Oz0O0yD5/XDGetK4fmvV2LXBoHhARWVrJB4GdBxGd66sirQEswN+e6coXlc0z
	 Q02tPyVfvtH7KhSqj15xaFNfnnFWpgCQCQWMjnDUNFO/4NU8DMySlWDxCTckESO4Vbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
	b=SGMFPOVXgTksUNcL3Un2KB+VA+nB2oQR+/oeNGVTkUVtOCffojPjVeZYW7mhvqrOKPSx
	 QfWXHNql0VgZ+Y6ospdm0fQDMVwCNZPeu7d+ijaORh4jUCEAURAw8C7fhx8jPYCtMaimp
	 vYBQ6c9uGyxPD6WeBh0Ql2BvRIXmEO3OQuB/EFT0UxJfk4IXMK/v+DBMYkl9hgVp/3wnw
	 KKbjkKSbwpnJ7GD5T4jAocpuvRrk8PH9b/+IqKujtTIxnUIbHHsnlkNBZ8taO/YMNCb5W
	 FlBIM+/DDjjDDap2v9ZyA+2/JQw30jHaJtgxJup8IF3L/d4Rb0QzbZ7yXRi7mEL2WGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kyktcp4K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BA4606A32D
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 01:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BA4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kyktcp4K
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7d2e43ff4b4so8811928137.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 17:53:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796176390; cv=none;
        d=google.com; s=arc-20260327;
        b=bmaGUkdVlwVhm7HiJYFmZkx1bU4HYnibTUDaI1q75P7cJTxjm25NN6JVwIo6l3neNp
         ZU7Ynw/3ZubFU7F/UAXuav0TW7gtS1pM9PwBS1WW83zKC4JfOTXKJBwS3HZ4kQHzB/Eh
         trGwTo9MV9hBiiQxYt0j1vcRx0+h8zpazoLHr4456tI7Q7oShQ/VImEqj941m+DvdAUz
         6FsDzHwXISrx+S0z4sH2RqvwPKxE7D/CTIoPBVLXrlD5PB1NxKsl7PnTv4+FeRMYm/rO
         PkG2A+OyNeu+EhDdqmKdx9SnAqgcqnbF8gLodImIGg8+6CqYq1Y45UCr1DmymsouI3fN
         1Oxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
        fh=6bjAIuOwjxXPCJO1LLvgPD/yKNXDCEb+ioph+aPLdSw=;
        b=sKdvXJT4rAY1XJpOcNxR9E3J3b/8Fv7efM8I4yELGvcXjvx+eHKjVvryNaIcgd6YN/
         nijxt/VKBTHsrVTcpuC3iRsneK8K7rOG8Us/LrBLMnP4KRG9J20oJECUNWiG5osMXUEQ
         unb4Ky2+JJ7MKg7AeEdw2VC/lWqAE2WHTZ4EtZXZ24Ku5YP3LrSBFW1FKHsxEIdy0IWp
         v7sQImkkCIh9uFmGo2jzrUoDT3lV419Hshgepoh40ukuBSGXlxQ6lBCKsQVqlt6e5GGZ
         EvN4tz7XktL29W3eXTDxyqdSH2zYfxzcAL8wwDokUdUIkA01XtBJFsw0SMWfO6ps0ox+
         7aXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796176390; x=1796781190; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
        b=Kyktcp4KSUWmYE5qNkJNRbPQFAnfElF8p/aHeFj8tJl89+0s/T+BPIjLHguFqV9+6G
         Ub55AC9BguTS4G1Cte1GoV0EgJ1OZSnwCkHE7Kyryg+4wUNfT6guOnN0vIF6sZQcCeDt
         O0jFscRGlyWJsZuQkkosPP9wZUwDiWcR3hunISB9G70kww19StcBQZ7CH9oBD+wFXl8h
         91E+zRtkmfy4NKfhP6yfBeP0iLfMo16Jfwavx9ZZTOKV/SSb8FEoszfVtVUnMkrArWRD
         tP5w43KfghhJhTtBKuzB7BmiTjDWNP1PD0gHIm5QWzZ7ZOB9dz5vceITQoG9bahVmPJ7
         1xCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176390; x=1796781190;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hXPAu1aRMQSOgKBERseBWjubY41H2OEnmOVkOzBi0eU=;
        b=yWc7oLxnx275MucOKxw7SJnL9uiLh/Sid8pmaIjEwFVhol8zxmwcxEdu4lwCeP7HlH
         xqVkwdhZNuqEA050RoPsgKEiKN9F0lz/eFmFKMUKxI825A7OeofBICq/01S/A2vM1ixZ
         7ZXTAnd/AaawCFXU0CaLx+ybJ/M1orjClu2cmclG7yi3gMi66gw2mO4dEh0a6xNy0YDP
         IxxyqWLk0oR/G40Zy12DTf9OwBnmAk9Si5OvgDSZ1tMePQQ/p8qczbdT/koXA/TuhKUI
         2zrNWmFEM/5UkSGjwZwrfXXEO9GuxC2pFs2NHGjjaNC3LFYjSsNlnVhr9gsr4w0DSdnP
         e7kg==
X-Forwarded-Encrypted: i=1; AL+hErFhRhI4rGOjoZdiCPwn0Z7mTSzTwM6iMmYKJ/eNWCBboNQMJpNAUy2IXaK4msBYEZYtZWM/9JY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FTTesJcwVDZWMnhD1WWRLdIdsAINLbs6q3Vx3v5pEC7uAVwix
	dWLi3LY8in7m8Du9Gry3ElvQ+D/aPAgUfuku1z5MygpZGeQ7qgLw5+bfl/Mo28OnvKKrJhrq/sU
	e41QdQojFGE0RN0KiNNPG9LrGsHNVfElw7720gSKs
X-Gm-Gg: AZFdTZfqz7WLIuAtiVN6X5o00yfXnUszwh2rJrAXkL0/gwWCqpopk/zN72yME+p0NXL
	OlOZ4jLjGIpDZEapK0drJsyIiVRegkp2pqmKdi+3GilGN8z+qVPSMetzoKZCblnJ4T6MhtrEFto
	EBuPW2+/fzoGlAmpyxEav9/oIP31RbK+BYsFfLqlW6aB9DY70JoHnEFdhlEhGhfu0ZPF1LVy/qV
	HEB7kT0ZplSaecEVXBlX610v3T6hs2O8nid02tZ6+gvwBTkKkwMFa9YmLZiraYdUkV2aw5qpRfD
	UeDRe60hI82SCRcZMQRcZtdsLqa93IcYb1aVVG8hYwp0iZc9+b1UnOH8VX4mxGXQ6McTIq6kj20
	SEi2hTwQuQCZet119tPpSSLGTGsZjsWiOHAwOCXfPu+W0z3ItJmHYDX3LtsJXJwvv/OG/GTZb24
	BPwHQ2gVKHRFVq
X-Received: by 2002:a05:6102:c09:b0:7cb:91a5:7cb1 with SMTP id
 ada2fe7eead31-7d6dba425f9mr20886400137.39.1796176389733; Tue, 01 Dec 2026
 17:53:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125221911.1425213-1-elkin@google.com> <6afabd96-1888-43d2-9ccb-73ca6702a004@kernel.org>
 <CAC_6YktVNFdtDLsNHgPEy-8_2YfZ42mUsuXJ6OKkm=T7zFnxHg@mail.gmail.com> <53788190-634b-4766-99ea-92f1b54c0964@kernel.org>
In-Reply-To: <53788190-634b-4766-99ea-92f1b54c0964@kernel.org>
From: Elkin Cruz <elkin@google.com>
Date: Tue, 1 Dec 2026 17:52:58 -0800
X-Gm-Features: Aa3M54oDy7ynyiuZlo810zT2C4ts40GNxIXV3C1nWkcnFAoG6DJTzOupXcdZEWA
Message-ID: <CAC_6Yku6CwKcKVzCskXKVtbzLf1nA8-f+OFZEobyBAriugfa9g@mail.gmail.com>
Subject: Re: [PATCH] mm/huge_memory: check VMA end bounds in insert_pmd() and insert_pud()
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 3:23=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
> For the code here, couldn't we do something like
>
>         if (addr < vma->vm_start ||
>             addr + HPAGE_PMD_SIZE >=3D vma->vm_end )
>
> ... not sure if we'd have to care about overflows.

Sorry for the belated reply.

I have checked with help of an AI agent and they argue that
vma->vm_end is exclusive
(addr + HPAGE_PMD_SIZE =3D=3D vma->vm_end). Thus ">=3D would reject the
last PMD/PUD of every aligned VMA with VM_FAULT_SIGBUS", so it has
to be >.

I can send a new v2 if you want with:

        if (addr < vma->vm_start ||
            addr + HPAGE_PMD_SIZE > vma->vm_end )

Or "addr >=3D vma->vm_end || vma->vm_end - addr < HPAGE_PMD_SIZE"
if you prefer the defensive wraparound fix.

Thanks,
Elkin
