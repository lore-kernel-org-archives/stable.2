Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798845860;
	b=h8YnILnCoMt1TnAcOCsq8zIyKVorPxB6W1G+R6pNTPCQKgyEgvE3MBqEkp+eerrzYYIs
	 xk3Gau5mjKE5o74pxXLI6lSMcX+Sz+EwZnIIWMQ65U0v+aFYi6Vltb93tV+JxKZSEemj8
	 hajv+7jzmqFEkl14cqKiKuNDbnSvCcuPI0zMJdFRyHFhGE6IES0ru4rE5I7iRUKQq9rmf
	 etCHNR4AiVd8g3VvYBmm/YMhfaSAHV3R0HA2p0fEykfy0wKH6uyeknpDAUlWnSUEeiLu2
	 jx92uVLjm5tx85lz659t6kPDGtpY/TQX8J4C6/x+ubIkG32UMuUkcY59elMfhi++kww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798845860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xkmnJbfKKy8BYcg8PCvZEuRQsmad/Ml80VEnMcwJruw=;
	b=Zl7cUo6BAJ9vgv6IpJzF6qJNedPgXv8zJ4qKOCSakQ4XSL6tLvLiMKJt7QVE5gzskuhM
	 kXfsTlbIf2W+gfuJsW8l4t+5lso9UtRmzPHdCZn5O+70NZyFjPsN7oJuVVPAXtZ6mQnUz
	 L9oVdPZ7pS8ANsSpvcdUMP4kb1m+5XclVILzg8s0xU5v0CdmqzoGQ3aVvXSvLVJqnB+lw
	 4PWhslas7plDfqtV8F86XUY5fWmYpgIfcVXe39VuN6kSCTgPodSvut9N9W4bdVz0p6DQt
	 JLPQW7e3HCtmQdESq4E17l6djh/ivYZGh2ymSrmBMbMPHILhr/77ez6CbTcuZcNEPfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=mSdtSGDD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A43E606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 23:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A43E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=mSdtSGDD
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7dd88740877so4997743137.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 15:24:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798845859; cv=none;
        d=google.com; s=arc-20260327;
        b=gCLfGF1GjgcmyqvhENCDwolypHfPjv6KmKFeCRgdluOOg0weUgJqxmyyh5jBIrLubG
         ULie/NQWbIA2e/DexheDYXl0c4VnCky5P4N/bcmj8OsG+gRFvPK/4tCmijv5WxYcpgBB
         NwYFTZhvaSrd3HQA5I1J79GoZ4u95BiTlMPRjWsktb7QwXi1VwwPLU9oxYy2kM7zCsOI
         lcDl75qg/6kQAFzmampdlyFZsQA+6XMXI5+TEXnPwJdrFJjOFtp2SlYApcefnYWG6RPy
         s2R1ahHXMizoZ+JuoqxmjrLsDgJrjjlOZqx9MoOPbybRgoqobGK215PT/A6ISThqoDoO
         qTnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xkmnJbfKKy8BYcg8PCvZEuRQsmad/Ml80VEnMcwJruw=;
        fh=bjOsH/h7h0ln7vHVb0S383aGIPu08lEvPlRSeBbxNwU=;
        b=kO7lkQZrFJrtJPg/67whtkUDymzX40/Xpy/HpQ1o26wj9F37khYysPoMREQsUewEdH
         n9HX/yK5wr96+PwjK0teipfetsFaEqv3kiulT5kgu/eKR31hVP1BqWAFMQzYf7RvOtZb
         HIEHpnF1Nb3YLeClv0fklnGg7+vuhXbRytWi20EIL43sJEj/XMVwTaqdvqjUD+PlslKz
         GjqVkKE3PcxhjBhy7j3g8q5FK/sNG7ENdZEmEMryUyRYuzperhCfl8j6rJEiFw3H2iEX
         udgU0hVrFtjh18pl8kwmqi7p/n/N3zXnHH5iML42Dl8NWwhCsqYdgLZ/fWbpWif7HrRF
         BxSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798845859; x=1799450659; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xkmnJbfKKy8BYcg8PCvZEuRQsmad/Ml80VEnMcwJruw=;
        b=mSdtSGDDlBBxmj/B+SUjKi/d+h8gx9lrgUnMNLfpJ1mT0W+xoHhT+N+9KfeZ6gU/qC
         AVwbA/MQnw66b5F7seZLGkWw6fO0b12pKHhYwrqqM98UL5c6L+N8u2oIrxYKfs2VmVUb
         01q17WyQrJU3svy+I09Lpbturq7D7KIWlWFSdYXEmLBCtHqPu2sbQDaG0frNXCDXexmY
         vLte4OP3FM2T6wENkd3j3C5wRh/G3MIrnIh6GMLLygypXoxoSKcdax+2nfzXg7XLbN/k
         Y570KHcqsFKj5qtz+D/uF2PLx9D5Fk28ZT8flEp9PVKImPLPUVBOhcSKyMB+SX24dSwr
         pPNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798845859; x=1799450659;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkmnJbfKKy8BYcg8PCvZEuRQsmad/Ml80VEnMcwJruw=;
        b=inTXWbKbnZBL7qdo6eqyVmnj/KCPPp+ha2dBHdOMp0igyBLcMbY8H873t78LEiitiU
         JsVVbxRNET0SqhNDadurFiF7egm3Uzq4499e4/XaKZXTYBMfa3QS5MqH3gYbN3cvB/hN
         eegUgdsxSmtL5c/hAiZUZzEioiy40KdwOfZzgnSuBnbZkFreuEyHrdQZCQBp7VT2TxT/
         IS7ro3BkiN/s7L9w4x9ZrtPv1JZT9icLwBynE98seBajAEY3RGTfGDu3+OL+bypXM+Le
         DQkaBxLSHy9SLpBx8z/nzA/wmbifbgUM4zkJmQ5ngtVzOsMrs2VD6as7jqbK7cL+8qXI
         H8xw==
X-Forwarded-Encrypted: i=1; AL+hErFC47s0eMPg38MR4DrlFYvQhYGq/wAKxl9yXLW20CTxc0911n12GoqPK56gpEylqOgx9fnlMGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAnLAFJGqYNKcEAlk8ALuGuKxZm/JrnGbhSJVfXQf0BntSzPEy
	TvbFjz4rPcujTBs12md5crmHkxyub2k5STIZxxR2qMNXdb5fn8bcG8dCeLXBAte83cYk0h+gJdH
	spKV0Dk/BND9a/YT9TZWEFtvWtleHR7zYj0Dj2N8N3Q==
X-Gm-Gg: AZFdTZdQnuBoLON6ESZXrHuoYvL71mpsKxXVz8sonTxH8otB3gVdlK0GYYs1MouikRB
	eXiqfkAtZRjaTV6a9rt0gTVmeoqiq8slQq8Dht8I/pF/K+cB2Grn7fvj58T3r04BdNzLWZLQYSM
	j8gYLxXA/XxPguEL8/VulomVq4aYC5BNQ8aup3dh57njO6BjZeEowBqMnhQ65nwwVgxJnffydCI
	bm9y2I9iS22qrdy0qw3ImzifEjvCcdkUTNjxtr4D9563WXLVYInKSeW3uqIU1Uj7lZyhDKTKdp5
	wsVVJRZps4bodsol+GjIE0vlbmsr/pgmv7BSaCmHmrjXmOHEqj3XJNZx0Y9rWOyvjxn4Xn7x7Qf
	ppu0P4QZ7HBJPQDtSUwSKMPCuVAQTVH5RH8ZqG5G2+cBLbwLsnLD1HHRC5g==
X-Received: by 2002:a05:6102:5128:b0:7a1:f951:664f with SMTP id
 ada2fe7eead31-7ddc00a2151mr10096968137.22.1798845859292; Fri, 01 Jan 2027
 15:24:19 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229223714.1655609-1-utkuerol71@gmail.com> <20261229223714.1655609-3-utkuerol71@gmail.com>
In-Reply-To: <20261229223714.1655609-3-utkuerol71@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Sat, 2 Jan 2027 00:24:08 +0100
X-Gm-Features: Aa3M54qSURpscF3i7beJxnJ8463NK5FQh8DCUe6S339xWd03uYyv84xjhFAkVSg
Message-ID: <CAM1=_QSKAkreUVYDoERq=BfWo=AbZjFeEenu6yt+hKnu42OMCA@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] bpf, mips: Use only the low 32 bits of the tail
 call index
To: Utku Erol <utkuerol71@gmail.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, paulburton@kernel.org, tsbogend@alpha.franken.de, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	bpf@vger.kernel.org, linux-mips@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 3:13=E2=80=AFAM Utku Erol <utkuerol71@gmail.com> wr=
ote:
>
> The index of a tail call is a u32: the interpreter and most other JITs
> ignore the high word of R3. The mips64 JIT compares the whole register wi=
th
> max_entries, so a tail call with a valid index and a non-zero high word
> falls through instead of reaching the target. An out-of-bounds access is
> not possible.
>
> Zero extend the index first. R3 is clobbered by the call anyway.

Please clarify the statement that R3 is clobbered by the call.

> Found using my test setup and fixed with AI assistance (Claude).
> Tested by comparing the JIT with the interpreter under qemu-system-mips64=
el
> (malta) with BPF_JIT_ALWAYS_ON=3Dn: with index 1 and a high word of 1 or
> 0xffffffff, the JIT did not reach the target before, and does after.

Please add a selftest for this if there is not one already. It should
verify that a tail call succeeds when the index has a valid low 32-bit
value but nonzero upper 32 bits.
