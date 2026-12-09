Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814191;
	b=R8884XTyTFvd7K044i20CyetcRvIRFWg0EcT8Z7r46UbZxum7NhN1puT8dMt4cw1p1EW
	 rIjs5n15C4oFUzdMh6ywK2W+aoP/2Q+1EDvff0pGV2dIXYV90u02iTDp3Ea0PXPS9lLHd
	 teWf9ZNsa7C6NEifwsW6fBYQ0Qaa5o+MxIDrYMrw0b2Sr9ghyW7LdtXJyQlz/mpFU2uCC
	 akHNwmaECdsySy72DdITqJd7+fMizhmX0TfJ7uTpUAj3xEz//ZcypsUyJQEKIC5PN9IsF
	 l3nxFxctZUWYNvNDjpnMsR8PcceT+4bh6Ue/EvS1xGjksx6yBsQsroNoTSqndx/AIxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814191;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
	b=n+wAH4gXogA6i+rkbGPS8eA7KPoh+WcErJ5IRsYkPrv0PMEf8mytL8ZvbcTYj+zc09Lg
	 bztxZ6aOKezjV2hYm6Uba686QjG6yWXqQjC36knBSl6vQv2f/djv//ncSYVHmxz7Ue6J3
	 L+DjiY0bnGhe+SkREod7xYkh0P8xaKOgrALi4BeHFs7NJnQ3yyQ4JcU7RQcz6n1pejqNl
	 gJdwIDLONUkgbTE2MxkKSFPyTFQ7gIWK0FTFKwp/oQFxmbHohkQUOB28MXPdrtx6tgfUw
	 55JdzRvgn2XceuH2//Wsk0J7ZAD5UFsWmnjRLq+ut9Cnfr2JpdEoJlR0lc+8VYENZ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z7e4AU4d;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="rlqGKd/9";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC5A606A336
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 11:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC5A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z7e4AU4d;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rlqGKd/9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814190;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
	b=Z7e4AU4dXkvwvdNjmHi1FQ3hgu0jyWlqUgT8OE+Oa1q9v68RyNKFsA9zmcKkt08OLkg+Jl
	dsAxSD06soE9GtSXh0peNUjis67NR8qnqXGw9KCMsnfqj3Rg34Flplq/hn2l8nZLMIy+iH
	JvuP+ViI0AXiiY2qtWjI5Qgu1tdcWwY=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-104-yBP2nKJAOuuBXJFAPgsPww-1; Wed, 9 Dec 2026 11:03:08 +0000
X-MC-Unique: yBP2nKJAOuuBXJFAPgsPww-1
X-Mimecast-MFC-AGG-ID: yBP2nKJAOuuBXJFAPgsPww_1796814187
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a359c7f47bso6451845e9.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 03:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796814187; x=1797418987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
        b=rlqGKd/9H0UX81vIDI71u3IQKu8lpd2cP+BZBkEMsuge1S3chDSMbSNb/myRdfb+Ji
         e7HEAbnicTq75izkgKBDVdyf2/XCeXv6EGcxB0Pj9o58x0UjJM7Fzwfn3Djlk6UAashM
         ptiyfF0PQJOtHc7TAur1lM0R22dYsHrmr7FsMK1fupj9gO+Bs0Hu5JLPFItEAlZQ6dlf
         qyhuJBXs2331VjOMem71oMVPPJsyrdtXzR3hCtrHOiWvl6ZZ4OUl0R9P+8+rgh6J0h1X
         5yuMVE4xFCZrAh9NF0tAAciH0RKFdNBv6f6wWOGt8Xcqlm0HzZ3opz7dLJIAw0v+cvLF
         O9GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814187; x=1797418987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zpqBEgubClFF5NEZ+i4Os0SsafQjuYNuWIQGMlvXMA0=;
        b=v8F0iCn2TWrHo4u6qbk+5459m0/51f9gC7UEbriBIPkBDs+gjABvczX4z9QyvQHNsq
         vIeIS3JbiJKjVxtquV3W0pCc+fDX0VlpLtxqc7OYbexTVATldLFcoaCUtmh/QUF9oGW0
         v0SEtHy/JYRumFTbVAFexOuiJCB6Q+/nzusALmul41f9wLwh21+Mt4tAj3PERtosncfV
         wrbqCiG5vDmTfgbI3XmXqxEwSj1OespbjlvSngZ9dddp3G1oCIWD2ISsoiix1Rmx/AW4
         IuaHyayqzYIAjZ0SQpsKsHclmmYoOrsNw6lp//KebK0jXNf4tOUqYG9qAEH5akuvOYp7
         rYSg==
X-Forwarded-Encrypted: i=1; AL+hErFUJK619/q/gQ1HN8BHDUsL5gAPWjHrWCEP8DD/XZQfcWlj+yLLn1RnJekJxnhR78nC2iMrQ10=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5q5QzPx0APVBejNcAYqpG2MGIU15duEaOO1oOZccgkz9MYCTc
	7T+RohU06ObBj94IlHiek58creOmdPNkgTCgsz+Wfw5tDTyuXJlESsC+v0yj9QhLhwrTIJOEs48
	bT9+2ZlRlYN8rFjXQaAR+WQ0HIr0RSayXahNUuDTSTQDknAFTTBLnryiZjw==
X-Gm-Gg: AZFdTZflziZoTTpyKl0rFk6RvbunSKt7WuwRWzl1Eqc33JhkcPpDbgsfR9MyVh2pdNf
	gBJvDIeTgbGYEIq4qsEedXxKzPEJt/geWmxP5SfTHjBVryRay1h5TqlVwGPUINh/8jzjdEyX2BG
	P4Vb3hImWHzqZBczYwq8WEGE2clWfjhyNaDeyFVfvk9IngcvbEM/0CbZtGpEXLdwwWBIRyb9za3
	kP9SaCryqQ8Kk1Ei2fxPwkSD68K6SBWtHlPvw4ml6PUj6osRmeoDcD/YjBPGes7ikJK+5W8OPnP
	G4htgFlaVHUnGHiCkaq5Jm5NEVJLa0OdO2dXqJIudi7aXORCQbudtOUJ+SNQLPApTNofK3L9q9d
	fxdG8UNrQYwNK8vPSU+Iw/o2lnJ/JHvvaBqIdYJKgfp8DgvPay97m72zRMq8N3UlheC14ZazS0a
	zARbT0KJLxqu+RoTqOH0arCXD7pGt+3Ji79MEbe/Gf/ac=
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bc0ed2802emr46170715e9.9.1796814186894;
        Wed, 09 Dec 2026 03:03:06 -0800 (PST)
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bc0ed2802emr46170125e9.9.1796814186448;
        Wed, 09 Dec 2026 03:03:06 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e05c5fdeabsm4744692f8f.0.2026.12.09.03.03.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:03:06 -0800 (PST)
Message-ID: <595c7b2b-ddf7-4ef4-8e90-ecb878dbf19d@redhat.com>
Date: Wed, 9 Dec 2026 12:03:04 +0100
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
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation
 failure
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Michal Kubiak <michal.kubiak@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@cloudflare.com,
 Jakub Kicinski <kuba@kernel.org>, stable@vger.kernel.org,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 John Fastabend <john.fastabend@gmail.com>,
 Jesper Dangaard Brouer <hawk@kernel.org>, Alexei Starovoitov
 <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Frederick Lawler <fred@cloudflare.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 00:01, Frederick Lawler wrote:
> In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
> NULL when it cannot allocate an skb head. ICE currently clears
> xdp->data before checking for that failure, then passes the buffer to
> libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
> find and recycle the page-pool buffer, so the NULL pointer can cause
> a page fault instead.
> 
> Leave xdp->data intact on the failure path so the helper can recycle
> the buffer; it clears the pointer afterward. On success, clear the
> pointer only after the skb has taken ownership of the buffer.
> 
> Observed on a real machine. Patch not yet tested on a real machine.
> 
> BUG: unable to handle page fault for address: ffc0e085fa000010
> PGD 0
> Oops: Oops: 0000 [#1] SMP NOPTI
> RIP: 0010:libeth_xdp_return_buff_slow+0x33/0x50 [libeth_xdp]
> Code: 53 48 89 fb f6 47 34 01 74 16 8b 47 30 48 8b 57 18 31 f6 48 8d bc 02 c0 fe ff ff e8 d7 fd ff ff 48 8b 3b e8 bf ed ff ff 31 d2 <48> 8b 78 10 48 89 c6 e8 61 fd ff ff 31 c0 48 89 03 5b e9 a1 3e 5b
> RSP: 0018:ff80ef514ccb7ba0 EFLAGS: 00010246
> RAX: ffc0e085fa000000 RBX: ff80ef514ccb7c20 RCX: 0000000000000000
> RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000080000000
> RBP: ff80ef514ccb7ca0 R08: 0000000000000246 R09: 0000000000000000
> R10: ffbe1c5fb6497e01 R11: 0000000000000003 R12: ff4ef6240d34a6a0
> R13: 0000000000000000 R14: ff4ef62bd9abe400 R15: 0000000000000536
> FS:  0000000000000000(0000) GS:ff4ef629f203f000(0000) knlGS:0000000000000000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: ffc0e085fa000010 CR3: 00000034082dd004 CR4: 0000000000771ef0
> PKRU: 55555554
> Call Trace:
>   <TASK>
>   ice_napi_poll+0xd6f/0xf10 [ice]
>   __napi_poll+0xbf/0x200
>   bpf_trampoline_6442499332+0x79/0x123
>   __napi_poll+0x5/0x200
>   net_rx_action+0x325/0x7c0
>   handle_softirqs+0xd3/0x270
>   run_ksoftirqd+0x25/0x30
>   smpboot_thread_fn+0xf3/0x220
>   kthread+0xfd/0x240
>   ret_from_fork+0x12e/0x190
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
> 
> Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
> Cc: stable@vger.kernel.org # 6.18+
> Signed-off-by: Frederick Lawler <fred@cloudflare.com>
As per recent process discussion, I'm taking this one directly
into the 'net' tree.

/P
