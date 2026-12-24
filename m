Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105562;
	b=dZg/b9CDPYfiK9gOcPH/xT8KnRZ02f/opnJt0T06Ne1bQVLyqTxa3tTOkTDJsME15YD+
	 AFy78A83Nnw12udXx8VoD3HjoILHK3QD2/aniyJRf95XsOMurUzEbpcPSGX05F1bp0Z6y
	 LE1o9OQhPD1oHycAs6wd7IljO8XgekoCUmd22oR2aQEl530En3YO2SNu/MmOdDg9N52+h
	 e0ADloopESEBDVaALMXYr4qdZioEGDkVyZ4LFddJO7Jwn3r5WsL365e2787ioP3KNs6EO
	 jN8x14BLV6sj5COgmmlFxNygpJhARhb9RTPR3kto1S4M+nbj/zst6xxFA0w+SkycvkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Zgaf+uhSnLKKGI6V37Q7B6soPTrki1DPbr5RTYGTAB8=;
	b=WFBFLAWzH2m7s2CbUEAYVC8T+BnPUbF+x+drR+tfRNlFmLeyz+2mYdtmdsXNGdwOYOnh
	 HzZPFymDf6msZhExDF2Wjo/aG3cnv/hZmjdNE5Gr+oL0UiLrU6M84k9rBBhWkDsD+UeRN
	 a3Z0cgwXFxZv2ogRC3rnx/Xq0XOy+d8zyHP/mEOkxYZ1K8oXkamcvmr9eupsym5JW0eSA
	 TH7X313XKzMRZ9Io91fP5u4JmcMtOhbsFwV2IP/c0B6UgFc06q0j0wwV7p2OfYPecqfbq
	 itV5M/DEEvkak9urLsdRbRvM24e3myrM74Vc4cao4z7KcLbDXQCaVqSVNZrqO/ZIWAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBzbWbDq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5B2606A320
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 09:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD5B2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBzbWbDq
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8f6f6b224so24241717b3.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 01:46:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798105561; cv=none;
        d=google.com; s=arc-20260327;
        b=PEqBt52vrPpnOkvSsp3atHx3k4hjksmqJh6urZmgK7mXBstcOsWcEOQ9N3mSCnwxfA
         gCXppuvCTmyT+kWyBGEeE4w2/kDIEatH5zFFL+83tPaaOcr3xZ2CpmmbgtVeBrvATxzU
         OUAfXEbxc+XVCupgkXYVLjcu1o/n4uZF4RSOiDteZks29EozegpHx09q860YQqFa1jq5
         a+dRQ72UB51GVm/b/xTBbU5fbMpaoTVzGSzOJMzBxIPzaAE8T4KUOQ47ucurtL5qIC58
         8Lu6c5T2MvMnnbJaJWUWe3HnlwB+h4+cj38DKoAZ+PMuNyN9PgErERKzOs/5fx4vxXx3
         aGQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Zgaf+uhSnLKKGI6V37Q7B6soPTrki1DPbr5RTYGTAB8=;
        fh=rQS1eKyXZ1orJ5lft0fdIMgnEiCN0b5aJqqG3e1+Rr0=;
        b=CChbLhA+jyaWZioV1cSnih4H2mwgK3LNWwaV2QDy3VvPjmXFLHME6WgbFtpt9pl4yU
         5NKBbZ4vuQi1LGoiubJteTnVPM+kU3F8ZjDGY6KFvOoiyCQhHftOXEUoQFxo9XDlG6I6
         Q5LdewRmcICQxpya8in1/QivjhMo9DTo0JdOCiLdTfqPrwdcIF8cGDnA1LTNbxtxwxAi
         V9RmRYSFC2BFnmLzY+3lQNBauDtN5V+kbtOvr+fBpyt03pnKpOE1M5laIB8zgnVc4hqO
         M0Fy0LAFZND1SPtGVSH3qJ27bhE1Aop1zc62Y40jvXmQfpI54XOZ9k2KedzdopBMn2hA
         k/0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105561; x=1798710361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zgaf+uhSnLKKGI6V37Q7B6soPTrki1DPbr5RTYGTAB8=;
        b=dBzbWbDqPZPQtnnG2tBsm/y1FBUcc73hsOzyi66rvY5VF/BpOCOuaLvZVrdcm07Mik
         AuyvbIqeJeitdU+9Czn+Z6eJUFGFCetLm3IRMdDvjCU3tB2hCcskdsoezjvc6hDLRYX3
         TEEln3Qq4f4Gjetf3/z5o84dYnHTHP9jNqDmsC8SdwG+OddQ+GUBNijA8QdNjt2a/sat
         F7S9YqPgAPhv9yI+yDBZqIGFNPzOwd4XpcZDsphD80Jh6vn2x4FU6Voj/U1NA4FkBLLj
         Ynb1ZOvckcr2YT6Z07s3gnYcVOM41xCbR1CucieBxFaYT3p4BYjWxe49SxC7KvMSrSGv
         YwQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105561; x=1798710361;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zgaf+uhSnLKKGI6V37Q7B6soPTrki1DPbr5RTYGTAB8=;
        b=c7ohxtY4iLKd/H8YTt1CV4E0BME0CKrKOrMZzR+WyZb7xacMYYwRrJBFK51M58yyOc
         eIB8V0Oe95jcfXoDKTQvqBdtesAjYXZnDdlMc8HkJDazAbn0wvvjGQ+k+lrDJZM6y6hB
         eA5dWz/FWbCGBombByCk/Z7b+6wClkZVvt1S2MPUrpxI+MI9ylyA15WhiN2JUs0I7kmH
         BVgBS4Xl5jWWVC774552X0QZHVqm4k07znxTKT9yaId7uGZcyIKt24BL7vNjNW1+85+f
         E91SS78gbPGN6VQ1XoPFcyFOnEcMO/mgUUheeb1kqQf+QJbzYcEzxj3TuTx2l7RKr+Wf
         wkbA==
X-Forwarded-Encrypted: i=1; AL+hErEwdewWoUJBTGoOF/Epk0Q/8JugeAU/4luuXElBPJcdmwrBUkF225B+puao1RPb6G7oAa5wmkE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD76MzF07n7wtPAdIY4Fni7of80yi88iQ10RydYvkTdxx6SrWh
	UTyF/K64lNeukUm6+F3GkggN2LT53F5RHFL/pU1v6z7YiT+rXT8o7MM1h2MxypcLaacm2v5qS/L
	bU5ibPspvZcbeyumVEczQ5RvAKwvRqow=
X-Gm-Gg: AZFdTZcXFCxrsn0SXTujSeCu+DhgQ3r8eB6IEdsmjSliK3juvORrTNvMtGRwnY92ify
	KsK/HqumrXeIvO00EpvCnywrPGZtiKH5nI1T4RME8pmGL6B8QbBHvQPTA3DTBo7v2bFtX/uo0ZD
	MznpVVxeKveGo07S502ns+e/dkYPYalF+MilPS9GFulcMDRpagKoX9bgfJQCjrfydXmV/Gp6ePQ
	td17+kKH9rW0u+x/EJlUJiAtHrbPDyvipyY04BrMJS24fuCCD/nk/r3DHkIh8nzjW7jcYtDgTFu
	AEwseUx8ES/GjwFN2Yo1beuopMNII2caRtBRqyPcKvoeWRmM7vtMSzKOoDEdhsFHn7xjqDLjZAZ
	UO+nhJMQ8etD24ZFygTS1yO/J1a91DgjoO1dK6DL/Q5LSPtJPlJMG62ePrXBaeynXb8TuXoyIEX
	tCMb9AdOf5QBuW6Go=
X-Received: by 2002:a05:690c:fd0:b0:8b4:c989:d936 with SMTP id
 00721157ae682-8b91936b817mr25643397b3.63.1798105560806; Thu, 24 Dec 2026
 01:46:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223191903.2113888-3-bestswngs@gmail.com> <179805383129.3287.10813347224467306489@kernel.org>
In-Reply-To: <179805383129.3287.10813347224467306489@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 24 Dec 2026 17:45:25 +0800
X-Gm-Features: Aa3M54qI2Tmu-mT6WUpismV6sMiYNQ7ob9nRtxXTc4elCnqtSmV3I9aRElR_cjk
Message-ID: <CANgPUi1+WEn4HhM+52=zXCjOaE4u0hcXe=gWXW9vpajA4f6Ndg@mail.gmail.com>
Subject: Re: [PATCH net v2] net: mpls: keep transport offsets valid across
 label changes
To: netdev-bot+sinfo@kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	co+b3e1928dd33a1bd6@bugs.sh, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 3:23=E2=80=AFAM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.


Hi,

The issue was actually triggered and resulted in a crash, rather than
being only theoretical. The crash log was included in the v1 patch:

https://lore.kernel.org/netdev/20261011041436.1424222-2-bestswngs@gmail.com=
/

It was omitted from v2. If the maintainers or reviewers would like to
reproduce the issue, I can also provide the reproduction script.

Thanks,
Weiming
