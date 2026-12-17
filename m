Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531692;
	b=5amb56ayUgcAK03dex5rpTaWp082259urnaxBqXriNLBs382z/fOWwpR9zqGUvypoc5a
	 qAoX06e8GU3PhbQQHVazfolJAou8aqHtZ6VL5mn1CH7/AQs1JpGQXIQZR4g4O1zxnBNbp
	 UblcsKPIGxicjh97EVNhcpnFiBc/OeapqI2HUl1r+nrx7F2X2Z0DFGQv8jgDw096I5sPI
	 TQEtGA5rR2IDQV43o8lFM1R2c0HD3KUopF1s0+SmD0okogBiwGSMk4iEBxiO/q5T99ZKU
	 HhPUExkbpNvFMeoz6Z0PzmsKqlIdVWOy/e8VyafVattO91wTeRdOnkoWSXxjY9oNsgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=K+o4FtLCNTAPJz30MS8gMPszwrgv5V7GjRy/RragpDE=;
	b=UQVYGWYxO7lO6ZW7UVRJJ/dJp754Avyw8peFL5zqVMbZ2CxtUCcXoFg1uMXBrsIh5w7R
	 20lTXasXNtoERjrNdLdCit7BNuhXXac4IntKsLaGZG/Wvfe5GlBs/J7HKI1m8xIPxaw3y
	 WUT6cT4OFXOlic4pzV4EdlelBrUJcWLRVhdMGrP4YCi/pxPqwE0Bayl/LTrtmrwZ9yEnc
	 ORYMDQPNF8ZpG5BhMWU9Tnm3WBFyu7KvgLW0yS10ShiuzoRAdV6xBL+RyrwLm9rjqHHkM
	 SHq+b7KYxq473N1jThee04YfjBZHmxJTYwgwYzEFFdzonjxGRYo7QY0pZv7M0U4JUIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A290606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A290606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71c60b5442fso747228eaf.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797531685; x=1798136485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K+o4FtLCNTAPJz30MS8gMPszwrgv5V7GjRy/RragpDE=;
        b=Xpz155RTzikSs0i7Ks4uCVe1kb0zHYijnDxSV6EHquBvSt4ktJv8TQBnFBk0FHDrCI
         CcFHg9IOFaLnWWf+uZ6VH+3nQLXR9FE6MlSa8JKCD0zFkjRT0kRVS6lHtjzMKYNzN7s3
         eNNtJ1IwJuzH/YDkDTLbzN4GVWRmfy7meB6y/zJiSgL7X40UmKPCN5P2JncdMZo1Fzzu
         CzZ0ZMB7gbmd3DnrARrc/9VmCKuBT6n56ag3POLBqVHH3BnRZXP9fcFQU5wdRGh21sHF
         LJwZ5AcKGhK5oWMSURdVlfa3nBW2S210WOSheo5ki8ux5Q1dH6QEk4tcz5SCWrWGqYpq
         uy2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531685; x=1798136485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K+o4FtLCNTAPJz30MS8gMPszwrgv5V7GjRy/RragpDE=;
        b=ARfQxl92zohP5QcZN9CRihzYzztypOuLw8uqr++rrS8a3AmEhALGsWHZ0m3bUjjtIe
         17XCt72wsw28I/Snb3ZgQlNy78VL6dE5/2eudeyXrivE5+AJlgKYcpotkHJ5sn3rdzTR
         gFCO62+khb/FFPhKsF3L32sh7yibgSrhDFGrGBnhIq4db0FiJC09zf/nNIsXFyotAdZU
         epHHwSaW4rFOTXHUB7SLn/S37HzoMv3GsdJrypYid5UvMK/Nq1LXJWrO4F8cG8c2VPRu
         XUKvxtHJctelYjEnBFUMwd/qwTdMW8Qad8qdrIIlIGVR9fk/tkpnYRwtjNYoZMyqn0z4
         hXGw==
X-Forwarded-Encrypted: i=1; AL+hErHKS0gIQpHp5yQ62vtMN5IoMHgzTOQJCqv7av8NqmWaGkPHCDbofowXc8/jNOBTrRo6giiMx14=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi4UtXduaLyqGDeoFrXHzz9Edk/Zbj2p36W+9G2NjdkeRTW4sb
	bTbx2XL7j3KKqi1+8qsnHqTekdeghflMLbBC1/zOiMQisFK/0LkuRjedYMq8IJHmreA=
X-Gm-Gg: AZFdTZfzacEDu/vzumU3saQG1DJNVopL6mS6m/cl85MP45+8wMzvNlD9MycP14ZcckD
	n2YnRG7sm7xDLgLAVR/UEE4NBBBX66b6XnTGtFVZ+hO4zt8dUJrVbO6LbY7kQDG4lwTIIgic4VS
	fJUmbqFILPX5lvuEuwQ8nOf5h04bhOfdD/kmFc/YPsXdxs0Eip5xeFfAvHRkD8ppPY3JDBF8v1c
	GzMk6WegmH96rAMm1FNo6b5n9/p705VkYwNbOmMWhwGVr8ppDztOaVCnSVWuDWieKyicQJ+YG/s
	WhgcN3DmTLn4/je1WRu41+VUWhEgVqOGFXfsfCzC8/gUkwO75cGz5pFv8d4Bp87Yyo+4shJ+A/B
	9VjyodEl/fFNIUJRSxGIbx2rWhbdC1lyMoCpd7U4vFvBMgEjU6JJf0gIgLTAU6pujeg9VG4Bf5B
	6BO2iq5KXvBqj2N1CxTrnalCdyza7Z1W5DXM5raqrrGsdxAN+8zrNsJzJbjkvHbcM9xow6PJW1V
	YkikfxxriKjwMksX3Td1k2Xf+L4sw8T1mGW52dXD7G4Nf6kN6ZYwYXaP2G7AkfD36zTeg3K0lNE
	u3yJlgEd14VM1b3Gb25z+22fEoCtTJV8mMs4lMA0q7CpV+1QGTPgbdX0k+eNn9aAqsuLvu9P/85
	HKxoG7DYSHcFNtyMPGV5hcGkQXWCJvjj9j3LlnkfHmulqWinp52UJwNHkzz/sn6Bp5DOg
X-Received: by 2002:a05:6820:c712:b0:728:f2bc:2c5b with SMTP id 006d021491bc7-728f2bc2e0bmr453755eaf.7.1797531684878;
        Thu, 17 Dec 2026 10:21:24 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm8681943eaf.9.2026.12.17.10.21.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:21:23 -0800 (PST)
Message-ID: <a90a3ad8-8e50-4af4-8a17-da4cfde9eba5@kernel.dk>
Date: Thu, 17 Dec 2026 11:21:22 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: samridh@modal.com
Cc: io-uring@vger.kernel.org, asml.silence@gmail.com, krisman@suse.de,
 metze@samba.org, stable@vger.kernel.org
References: <20261208-samridh-seqpacket-waitall-v1-1-6f7a890000d6@modal.com>
Subject: Re: [PATCH] io_uring/net: don't retry MSG_WAITALL receives on
 SOCK_SEQPACKET
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261208-samridh-seqpacket-waitall-v1-1-6f7a890000d6@modal.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Applied on its stated base d14d00a5fea1 (linus/master as of 7.4-rc6);
it also applies cleanly to axboe/for-next. io_uring/ builds clean, and
so does a full bzImage. Verdict: has issues - the fix is right for the
record based SEQPACKET families, but it also changes AF_ALG, which is
SOCK_SEQPACKET and has no records.

[PATCH] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET

I ran base and patched kernels (config-7.2 + lockdep, plus SCTP and
AF_ALG) in a VM with the attached seqpacket-waitall.c. Output is in
the attached out-base.txt and out-patched.txt. The claims in the
commit message hold for AF_UNIX and SCTP SOCK_SEQPACKET, for RECV and
RECVMSG, inline and IOSQE_ASYNC:

  queued, 120 byte buffer   base                 patched  recvmsg(2)
  50 + 100                  120 (50 A + 70 B)    50       50
  50 + 70                   120, link runs       50       50
  50                        never completes      50       50

On the patched kernel the short receive fails the link in all three
cases. TCP MSG_WAITALL still collects across two sends. No splats.

This is also what io_uring did before 7ba89d2af17a: a short
MSG_WAITALL receive was returned short with the link failed, for any
socket type. So for these families the patch puts back the 5.17
behaviour, and the Fixes: tag is the right commit.

> +/*
> + * A SOCK_SEQPACKET receive returns at most one record, even with
> + * MSG_WAITALL. Don't retry a short one, or the next record gets appended.
> + */
> +static bool io_net_recv_retry(struct socket *sock, int flags)
> +{
> +	if (!(flags & MSG_WAITALL))
> +		return false;
> +	return sock->type == SOCK_STREAM;
> +}

This isn't true for AF_ALG. Its op sockets are SOCK_SEQPACKET
(alg_create() takes nothing else, and SO_TYPE on the accept()ed
socket says 5), but skcipher and aead receives are a byte stream with
no record boundaries. A blocking recv(2) there loops in
skcipher_recvmsg() until the buffer is full, waiting in
af_alg_wait_for_data() while the sender has MSG_MORE set. io_uring
issues the receive with MSG_DONTWAIT, so it comes back short, and the
MSG_WAITALL retry is what made up the difference.

Tested with ecb(aes): 4096 bytes sent with MSG_MORE, an 8192 byte
MSG_WAITALL receive, another 4096 bytes sent 100ms later:

                            base             patched
  recv(2), blocking         8192             8192
  IORING_OP_RECV            8192, link runs  4096, link fails
  IORING_OP_RECVMSG         8192, link runs  4096, link fails
  IORING_OP_RECV, ASYNC     8192, link runs  4096, link fails

So the patch makes io_uring differ from recv(2) on AF_ALG, where
today they agree, and it would do so in stable too. It answers the
question below the --- in the patch ("Does anything rely on SEQPACKET
records being joined?"): nothing relies on records being joined, but
AF_ALG can rely on the retry. I don't know of an application that
does this, it needs io_uring + AF_ALG + MSG_WAITALL + a receive
larger than what's queued. Not counting AF_ALG, I found no
SOCK_SEQPACKET family in the tree where a receive spans records.

If AF_ALG should keep working, the check needs to say which sockets
have record boundaries rather than go by sock->type alone, for
example by keeping the retry for sk_family == AF_ALG. I didn't find
a generic flag for it: MSG_EOR in msg_flags doesn't work, AF_UNIX
SEQPACKET returns msg_flags 0 for a whole record. The planned follow
up for SCTP SOCK_STREAM (records on a SOCK_STREAM socket) has the
same shape in the other direction, so sock->type is the wrong key
both ways.

Is AF_ALG with MSG_WAITALL something you care to keep working here,
or is going back to the pre-5.18 short receive fine for it?

Smaller points:

- Efficiency: the new helper only runs after a short receive with
  ret > 0, so nothing is added to the normal completion path.

- The commit message says sends keep io_net_retry() because of
  kcm_sendmsg(). I didn't test KCM (neither did the author); sends
  aren't changed by the patch either way.

- The Signed-off-by is a single name, "Samridh <samridh@modal.com>".
  It's a company address rather than a handle, but it may be worth
  asking for the full name.

- The liburing test mentioned below the --- should be sent along with
  this.

- I couldn't read the lore link to the 2022 thread from r7625 (bot
  challenge), so the summary of what Pavel and you said there is
  unchecked.

Attachments:
  seqpacket-waitall.c  test used above (static, links liburing.a)
  out-base.txt         its output on d14d00a5fea1
  out-patched.txt      its output with the patch applied


-- 
Jens Axboe

