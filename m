Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797482257;
	b=KwZZz8zXj+gx/3PCCwK/24b434yGPs3Tte5A99U8AIk+g5CL3HHyAdbYLVtZApXdZbE2
	 dcRfQ5g2CBuS2z8YXfnjW9lcuWK9NkVBsO1FQtuHhpRMXpyooqJElh63DCq0ozIHZmi08
	 P2XJcHZlZ3SktDq5iGDJofY+zeT/lEuOPbK8tmMExmBmQQK4C4KRi8GFg0OzHn0YyzHk+
	 mTFIlV2SQKEVvju7RBOzfNcaILLIM2x+lFBzEr35YYBTqXZ2QDB0kMzmim26V1+JcMJrd
	 EpGo7OPN1uHNOEJFIjnB1fzC4CXDdsNg8CBYJBMpb9ds8jTC8xeMM1QKRE6WBoVMvYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pahvFilzUf4osZX8ofB7GRVH/Qj4C3yfQnK4hoU8fEw=;
	b=DBuzFZBhwhW4lV3L9UmSwA+HmNgB3mzTjVP3KYaQrCx2vbtkkaIkiHLJLWB8BPhFn1PJ
	 EwLKh8ULhVLQPzO5gioEzfKpBOrKZESRIRtCcJEK2bmU1sqm033VcyHV3WzFvgA4VFswp
	 Yoq+flp9GFYnBOg3DTt+iO+J9r137zIwlCzWv6xA7lnDbmAyW9vu9iOPvRH3K6uZ7oo4c
	 sBEwI8qLZNgmeHNj+YiovLDzQNQ4uRBcc6CbKhPqAXAsSHHipBQF75MGj2VVhNX8omqSD
	 ADxBeZSe62ZWvRljhoffV53hhu3kiJbpy1xXpGPuE993nyL4XqGvwOJDVJH6IkrZVUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHFiK7UB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853CF606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853CF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHFiK7UB
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4d543b6b6so1919717b3.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:37:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797482256; cv=none;
        d=google.com; s=arc-20260327;
        b=mTZxl26Q8yicgZg77DR7NEeL50sHV3udL6fZbnCxViq9dwnL2CrAr97J9Q5VeI5v6T
         +UV/B+lfQvwAz/g2a+XddM6kX4Oi0+iHhPm5dJ3yDyStMORPq7KbCQ9lWwwhjpCg0Io8
         E+pUVqItzqaJRmXBnG3B6fEQr5as+9MQIOkCek84mMHLVjZJSMhQ62LcCTDAfPjqjCJN
         vw/nhTuk8UoMlMw/0nOypeJQgnMFFXZ1F/FA1rv1B9Y5EIHW74Al1OSZSeKVFUSm+3Hy
         r2+GT21HpoQxFzXxqenCKMDpj0qmGg8cd0RHEqNPv1hgOLDovB5Ro63nj48tFOnar6IV
         w6RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pahvFilzUf4osZX8ofB7GRVH/Qj4C3yfQnK4hoU8fEw=;
        fh=gc2Zr+1DnqLN8TpDH2czwWZlhBIqc0Bw7C/T7wPJTSQ=;
        b=Aknza2LsHi/fQVDUI4I53gVxoRrPlZVwRSOk7pP04fF9LuHzx/T2Ti6qw31HAro+De
         5Z18qr2Sj5yBrRkqIXeXPpgPGnCHk9B4U6Ms9dE5Vmi8IYBsjRlrQOVJdQdxaDRqcBwE
         cvDTfwmDvzbhQ/Vjfu5Zm1WTiaFn0yVZMmqq0JRm90NIRT2FE6Zd35eXPuV/QCjS4QMg
         1lzOJVGpO9Vr3949cKsaNYpEA2XyktgSQJJqkRUrq9vbnLnaSsMrmfUlOf6TrgJnJrcV
         HrvKLf4hP0RebERwyPagIbWUX8hNi3BapyMnLBfESXuaIHijqbjzsA49KMcD3oJCWOs9
         caMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797482256; x=1798087056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pahvFilzUf4osZX8ofB7GRVH/Qj4C3yfQnK4hoU8fEw=;
        b=mHFiK7UBvTsIMr11ySTMVUPi2iRP3sPGvddgd5L3gOAD9KUPBurbNuEuTv2zomQZpC
         YTbHFzVTB91oLGzB4TFYL8g74o/9SzAlWAyicTSB+zQ9zqK2tPe+aNjBODVh/UKjVbML
         hgzgL+QCehg8ou9QKRWXeXhEEZrzCiVR5M3nDXknUZS+gW5OWc+vSnxmTnw/408x2hfC
         SoxPC4s26bDnHWzgjPfcY3/fiUtLuqxmOsTn006s9mV6RQgNv5NCOhuKKsGGQjqSutX7
         c/geMSoIujb7k6Mtp7irr/yt81HrHuPIG6aLud5rIfDvl1FicSoSLTU/H0IQcQqoBKkf
         DKkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482256; x=1798087056;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pahvFilzUf4osZX8ofB7GRVH/Qj4C3yfQnK4hoU8fEw=;
        b=cjWKHzDJLmUBnv74+5WI7IjyNtUGhhwdGN70l7KrkbPaWVqR+thU0qt+nmFeRd2cMP
         +RI9hzaCUhNGHxaP5Dhnjln35dTjfja6/JNyThsFTJq9emVpzfP/q4R/+bTE7bxtDmMr
         OfolKtaCWg7SDL8wdPL1e5ebYx2BnfHKCzryEhQ6zTDdOuFRbE4S+OJbkoI/iWlgUutn
         oOJMXJAKI457yr7wJq7q+0IVlXnIGznRab1NJ3GxRLE9/eQ6qYx5xGD7itA6j4C9dknx
         TnhHTP2h9LY7KBZMj8q9x8d8k9ABsAEAXzH2CH4470PafnCOGEMLfmRlwSzqqj0tfCfe
         tDjw==
X-Forwarded-Encrypted: i=1; AL+hErEUqTndUmz/2lFIF7yAIVe61lORWKRP3dbDt99485TZezeMabG8FMYsYjw1XmBHLx+ULpbueV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6MF6tt9hajW8cHJbsRexxo9i2LArRGm3B4gIh0LXhZsj27tO6
	/6Tf/dgbdT1F/G1ygKML6YV/cZ1XR593p9Rvnb9jpxipyruujXhDvgdSE9ACcIYi8PXjuz547wG
	CThenAfvJTXOYvF609Y0taZJzTHMBApU=
X-Gm-Gg: AZFdTZfokkWAdVD+pqLH95qRwbouVCS4/gyNXJUtcagBoZUJKY50M+GEoDg2BPebJuh
	IXTWTsv0dEPDNCcXWCxcf89/E5u4FvL+T3ZzDhvnefxXSITuHUKnHIPGyLgVGuWDMIRhRX5DU3u
	HOu04K3QYvKoElWEUo7xv9KWJ35iG6vEy0Dwl7wOqJMrJJF2AeH5mMJ2Onrkwq3w2IQon6snxZr
	NkxEU+h8yKPL6T8uAsbpgEkMiI2TVThgmmzgNNdynSKqTGJ8AHViEXb6lYx7aUPiUCe7GJnEUT3
	OVcu386QCTjinzRHFW1tglKfkggy43/QuAJ53QnUSoIfYRyBauZgmYyE7ZAKL4LWpTq5BSwpjGn
	Wn5bL/eCF/68fmInhuBP5byz0LdTsSBuqU0bUVVfPZEshwDw0ztxLWXv3WY6vxcBpdz++yNOJjw
	XyMJph
X-Received: by 2002:a05:690c:e087:b0:8b3:2e4f:6bfe with SMTP id
 00721157ae682-8b7d8a1c798mr1018797b3.70.1797482256631; Wed, 16 Dec 2026
 20:37:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217034734.253531-1-jmaxwell37@gmail.com> <CADVnQy=D9n4z3CpU0GAVAyh8fQmUd_=+zR=Qr7LMnAXnAx7tuA@mail.gmail.com>
In-Reply-To: <CADVnQy=D9n4z3CpU0GAVAyh8fQmUd_=+zR=Qr7LMnAXnAx7tuA@mail.gmail.com>
From: Jonathan Maxwell <jmaxwell37@gmail.com>
Date: Thu, 17 Dec 2026 15:37:00 +1100
X-Gm-Features: Aa3M54qUcFv13wHnL9HUwIkKfTtUE_C1Gooe1vix9-xGu-0urgAJ0WFAGPu7xbo
Message-ID: <CAGHK07CPCU=Y2-wTzG8p9AT2BVfvdo9UeSfpxyLRiJt4aVFJUw@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix tp->retrans_out leak after non-SACK undo
To: Neal Cardwell <ncardwell@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jian Johnston <jian.johnston@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:25=E2=80=AFPM Neal Cardwell <ncardwell@google.com=
> wrote:
>
> On Wed, Dec 16, 2026 at 10:47=E2=80=AFPM Jon Maxwell <jmaxwell37@gmail.co=
m> wrote:
> >
> > tcp_mark_skb_lost() only reconciles tp->retrans_out when the skb is
> > already marked TCPCB_LOST.  A spurious-RTO undo, however, clears
> > TCPCB_LOST on every skb in the retransmit queue
> > (tcp_undo_cwnd_reduction(), unmark_loss=3Dtrue) while leaving
> > TCPCB_SACKED_RETRANS set and the skb still accounted in
> > tp->retrans_out.
>

Hi Neal,

> Thanks for the report and patch!
>
> It seems bad to do an undo operation while there are retransmits out
> in the network. That's because, if some of those retransmits repair
> actual sequence holes, then that means there could be real packet loss
> that the connection never reacts to with congestion control. That's
> why tcp_try_undo_partial() checks for a non-zero tp->retrans_out and
> bails out if that's the case, rather than actually performing an undo.
>

That also explains why tp->retrans_stamp is not reset to 0 there.

> Do you have a sense of how the connections are performing an undo
> operation while there are retransmits out in the network? Do you
> happen to have traces or packetdrill tests for this case?
>

I don't have packet drill tests. Jian reproduced this by introducing a
partial ACK
and observed that tp->retrans_out leaked and then the connection got
a premature ETIMEDOUT on the next retransmission as tp->retrans_stamp
was stale. So the main outcome is the connection dies long before it should=
.

> I am busy with other stuff right now, but will ask an LLM to try to
> figure out what might be going on in your scenarios, and write a
> packetdrill repro test case.
>

Thanks please let us know if you find a better way to fix this?

> Thanks,
> neal

Regards

Jon
