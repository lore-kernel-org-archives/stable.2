Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796555344;
	b=D9kBJqUN0C3oZnHdx0a6J6vamDjJA2Tld2TL3feM5CId3g7VqEs2SDehXcHI7Aqqp6cY
	 TU9OUg9eitlQRbvLAu1S/8CkNg69yG0Db14D+rVdpDFMVJcq0Pf+gk9OkUm2QFT18j5S4
	 J421KHUxyU7AGqy2tk1yxHY5Y+Ep2Zy6eqf7XVY+hrC7tvUfp/60i2GBrbh2s2o+udS5z
	 I9+B70iCQZpKyoWwWDtZpEKPRsprnh8gCeu23Bqe/mTtaGMWzzCyVVIZZ3JTpHiia5K53
	 PZV8GLrFLTEiPlJ+7flMhNjIgKg4eSE2nCjFodQdZIqcU9AlvzOQfxUC2o+Q6iQluJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=9kee8Wc51DHqYnqZNvWCqf+okEQxu4W0NKpvEH6dccE=;
	b=frdGdHEa/Vi3QAgeN/1Jo8G8Lx0KXq+vwItupw5MRunU3izcGUplE/3PVVeDMEp3p8PR
	 J0dE/0gDOEC4W6/NqdYUPKPWHFV1AwzX/Rf1Z5AVAZLN0uZ2hj5IbtjGXNS6cE4xFPsKH
	 P3X2dzg3p0ZYta7j6A6p/v1rFOTYp5srZ+FwCWeTd+jUNnEwXNPigb7jSO9Hj4gXZGf39
	 tRBCu+JeW6SS1+Yv5hPMGqHlr/rfpLp9V60WccAEDmemFqiu2rx4CBNStvM/8OIsBpwsB
	 1lqt1nxK+h+8+lFTBapszpCBeNKyZoUWSUvRhfjm1x+GNvSoP6Qr66oNE8bLqm5zUlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=T7y7fS7I;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F35606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 11:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F35606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=T7y7fS7I
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AIh5L1057376
	for <stable@vger.kernel.org>; Sun, 6 Dec 2026 03:09:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=9kee8Wc51DHqYnqZNvWCqf+okEQxu4W0NKpvE
	H6dccE=; b=T7y7fS7IbvHXyRgkkfK4j+UFMG1tLoUZoLMrs8Ftf6pBKL4COWUeN
	RyAprFr6YAY2j6r2FLhj+neUh8L3VQt9uxbEf38felCCY7MSrl3ppAFbOBWp3vnt
	2xy+2iNTkAghwkp2BI4hjyfAySGoJ99vuI6fjdMSsoNf6wAb4y6UPa7wATNPk5MA
	s44KQia/beegEBSNf7lbYTPUp9neyvuCAC+JEY/SvICY1VwVY61JGBxAIaJlR0MN
	MZS3pIfE4hm9XNQ7AfcTJkoTEIivjo9KOvfd9GPhHTH1nmf7it8EqqeAciFDZP3d
	Z/gvetoVmX8ur2ZJ13cWP5hNVk7ycaiQg==
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jch7gkr7v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 06 Dec 2026 03:09:02 -0800 (PST)
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c525f9b4ccbso198055166b.2
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 03:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796555341; cv=none;
        d=google.com; s=arc-20260327;
        b=HS8hPyLa9qAQ3MRYyxj3iEOt2/NoJHZzwlQmosp20KfJ1NDfuA6NaCjLbzGMOwOHRh
         goKjIa48iv3BncbMrLZvHhVEZrFyMyXNRWl/dNXYmejVgtqv9+fAiVFuEr6jB7VSEAUM
         4iQi5t0YZoqFTvo2p0ZiowGj9RV5g7Q0U4VCfA1/Th6vm0kjtQK1AmawaEiIE4I+pIjF
         jXGvTs8skr3ygS2VHyeElxz2S7eqArpgQjG/MwYyzEaB9OgSWOHQh7G9Y9eWlRKSCnsJ
         1UDngTazteKRaj/PeMSKKzatr6jNrppDQwipbf+umw4ZAOz0umbnSLi910Lv+6LbVxTo
         NlGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=9kee8Wc51DHqYnqZNvWCqf+okEQxu4W0NKpvEH6dccE=;
        fh=dM0v2T9lzWiHOrkNJ59alra/i9RL6jN9c0s0+4lc/0Y=;
        b=KfQ1keRobRa7R9wNmuS3vFBe9HLL5zfnWZJdF9/ubOE+O2HEuGppS7+HLxd6KAs4Yo
         gEzGNFhA95V15P+5jkmXLnI39m7Lwm9BgbQeByOXh8aHKSoXkIsc6FzwX8Mm3ToFuP0Y
         p/kvJf+bZfQ6kUbvWJTkCF0KnMRzQSN/M6nfzkJiYLfV+PI9HbregNH6zQLdPlsmvFmU
         KKIGE/m3otPxTMLaYWFF70mcFGPC8ISHP9hgq+twJGe6lvRgjy8ocw/diB/TIIi1YyFQ
         bSez6qgHZyYvsbQMFE0Uzx39QKse5AIevc4jiLfBpFML+CNX3v0D9FoYrSea/hJ3KdkJ
         5CbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555341; x=1797160141;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9kee8Wc51DHqYnqZNvWCqf+okEQxu4W0NKpvEH6dccE=;
        b=24E9ABvmqcUinK5znOinQKQlU5vt96GlSL1YQ0eoT3Bfi50UihcvRZlKJ87WmbB7M4
         Gz8TohQ9L7VeAu8c9NSjWu3gvPRS5f//5IEPCbgdXsxL8ZzxFGf+jJr72KW+Z0zsJDix
         wDzqiv/fc4Yw1aX0/0fvZ17/11/BCyH1X3QGEgwTp+iWlN9F5y5jThRV0ru+znHOcKxY
         P5VCezH2HYbWYWM5vpfoo6YjILkHuUKuSqWrK3sR7puKbYU5hUk9+lq/DMeN6us4Rp3o
         XwrMOLJx5+280bQTmUTE5neqBvz8he9ONHl/t+4oc4Chu7DLa9VaPpGU2HXFO2HSSQXU
         6CPA==
X-Forwarded-Encrypted: i=1; AL+hErHzTgR2nzPMAUL4e4rYLv3s9FJqgZuzyFoq/n8fKHtzzgHkvZ4WF/He8HtsOcy/LLOW40lzyeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxDs5NTHHGaMTDIEl0wf0aw7fxYUuLovQEDOyqH0jK9tyLOJB1
	mwdrnT0u5QMKyWJfRHDff5NgXVUmougtNdN9ueIxttzwUIU3jpYzfQqv/dYvW+zYJz8c3djCD0/
	58zyuae5OXPafPI4U1k9zmdOX5JNNtgh+ZQKO82bQlbEoRfqhZIuXr/kibtY3fDiEXytsO1c2Ke
	UL8SkYbHMPa9jKQ0qHBuppGJ/YWhgfPo1cUzIqX//Lew==
X-Gm-Gg: AZFdTZdsBxj1SPsE2EU3ItC9/Vjfi5iJZazJk9ifNafdIKBpcz01Vc4f/mqcRT6x4VK
	D76+GN2rs6XgzyGRrGTSHMVAJji/irhzXJCR7xdYaOmXY2+AerewiWiEI5SKVRM2KXrJ4T+L3mp
	EnT7GGeCFSNConcoGC4m4tWZI1C31BvmlmsZAqNn0Fq91lv9qe/M2K9wec
X-Received: by 2002:a05:6402:c9e5:b0:6ba:56e9:2980 with SMTP id 4fb4d7f45d1cf-6bcc0c63ae6mr3919450a12.23.1796555340993;
        Sun, 06 Dec 2026 03:09:00 -0800 (PST)
X-Received: by 2002:a05:6402:c9e5:b0:6ba:56e9:2980 with SMTP id
 4fb4d7f45d1cf-6bcc0c63ae6mr3919444a12.23.1796555340557; Sun, 06 Dec 2026
 03:09:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205012134.1218271-1-tahsin@meta.com> <179652321690.3148.12264992033294773363@kernel.org>
In-Reply-To: <179652321690.3148.12264992033294773363@kernel.org>
From: Tahsin Erdogan <tahsin@meta.com>
Date: Sun, 6 Dec 2026 03:08:48 -0800
X-Gm-Features: Aa3M54pmobJSa4QyqqbBGN08OegqVckD-wJT2Sxu4zRSncHLS-pSBeRe2QTDEwg
Message-ID: <CAC06M+WnY-a7B4zrV5BUkE0h-kWiDg5_RB-gbx7-5cxfd-RXTQ@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix scheduler starvation in tcp_sendmsg_locked()
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
        kuniyu@google.com, davem@davemloft.net, kuba@kernel.org,
        pabeni@redhat.com, willemb@google.com, horms@kernel.org,
        sgzhang@google.com, joe@dama.to, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX0FcruZL/pBZW
 tlyDECLuAskrEgoXYUndqSXMJiATndy2JRFs/x1ajRrTCPTWWG7dFYux5ovStLyZ3t4OfwOZ36B
 HcsKt0ECuZVro3Qm6W3R8ZovS1LrF+w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX/D0mKIx5IlS5
 kiM2ARSTjMEfOxFu3ltZRnnshpyCQHfme9s1Wj92WlXUZENBhZhp91vDLIFYBAFpQAxb3lq1bTK
 8fK9IyTP0I8xsw1GZIc6Hla2AcIyyLA0+CHipAuCWLapm6pZ84Po3PvCaFH2nE/wictIz6tAtdK
 e/+N3rzvLNQlONshACHry5h62Ksbrde4jRZFhl9PUGtF43RlDKR2+IyZmLBUh3Rby9fiq1ax/Er
 efBqFXWfo6dSjmUUY/uX2yoMJeeGMMLQuhsEO7YRerdxjQvWgDYo8OfYVuCNbBDLbKQaVAi/EFX
 9ZwG3pVLaVpCwu65YWM5LiJWp6Ef5y+0kZ3NrZUXzUjY9saaBU6yGS2GR2Udz755KYgWsF81kzF
 o4kP+gU+xvZ9pHo9fhasyRR+jZd5W9+VRHS4WZ18JD6wJ31cuz6vefyuEm7IuUaRcd5lDp3LQVI
 D7QnUZ3WbZFfhm/yvAw==
X-Proofpoint-GUID: xJv_khF6_8n3d8pi57-NBnR2xWoPsmvj
X-Proofpoint-ORIG-GUID: xJv_khF6_8n3d8pi57-NBnR2xWoPsmvj
X-Authority-Analysis: v=2.4 cv=N/i8hG9B c=1 sm=1 tr=0 ts=6b15424e cx=c_pps
 a=edIAN7ErZTGbxav20d8A7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=VwQbUJbxAAAA:8 a=Cudo12gxexuBH8o-OpUA:9 a=QEXdDO2ut3YA:10
 a=nIuFr-8touD1a-RngYHT:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01

On Sat, Dec 5, 2026 at 6:13=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
> [Severity: High]
>
> Is tcp_sendmsg_locked() always called from a context that can sleep? This
> cond_resched() now runs every time process_backlog reaches 16, even when
> sk_flush_backlog() found no backlog.
>
> Some in-tree callers seem to reach tcp_sendmsg_locked() with BH disabled.

This is a good catch. tcp_sendmsg_locked() can be called with BH disabled,
so calling cond_resched() there is not always safe. In v2, I removed that
call and instead updated the existing rescheduling policy in
__release_sock(), where the socket spinlock has been released and bottom
halves are enabled.

> Would it be safer to call cond_resched() only when sk_flush_backlog()
> returned true, or to move it into __sk_flush_backlog() after the unlock?

Conditioning the call in tcp_sendmsg_locked() would avoid the atomic-contex=
t
issue, but would leave the same scheduling gap for other backlog-draining
callers. I chose __release_sock() rather than __sk_flush_backlog() because
it has the actual number of processed SKBs and already contains a safe
cond_resched() call site. The new accounting guarantees at least one call
for every non-empty invocation and spaces subsequent calls 16 SKBs apart.

> [Severity: Medium]
>
> The patch only changes one caller, tcp_sendmsg_locked(). Do other loops
> that flush the backlog repeatedly still have the same gap?
>
> Putting the cond_resched() in __sk_flush_backlog() after spin_unlock_bh()
> would cover all of these callers. Could the commit message explain why a
> fix in only this caller was chosen?

Yes, other callers can encounter the same lack of a guaranteed scheduling
point. This is why v2 applies the fix in __release_sock() rather than only
in tcp_sendmsg_locked(). The commit message now describes the new policy
and its placement.

I will send v2 as a new thread.

pw-bot: cr
