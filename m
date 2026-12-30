Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652148;
	b=TzRQCfz/YQ2/Lf/m+g3W9vR3IVbMF89gqkNdgiWnsuPy0t+wcbWHbUJajoRkNmzHKiZy
	 HIzHli7IaDtSUvPxtD3R8wcmnaRQaGcdIXUyJsETFgOpq/JKo/jGDPEqCtUDgXte5ipn9
	 wryp8mIcXxmfnZHaxNldAcr98Qk5uE2R14l4mhw67z5OQNmXKKnmdyuS/wEJY+75Q1d1t
	 rTq/olF4FFY1bvENUxr5MSSqCRmPYQxcfU192uVMrCtwTvpWpN038ZM4Uwsp7TrYBfG9I
	 EGEPTOQGKGK7SYVRoaDqNjacEGCQHwNZw0Ff1nYEiqY4Au+89Ugaq47yMylbd4jKdTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=He8E9gD45lHkdjegtfDtkHAr7/QLGiEa6R6F3zEOTfE=;
	b=p1R28qCOR4VK6IWvN/pait2GC/g8o7KwR23mSOi1mYY3RN8X62AUCUusX79g+bbixiXU
	 kc8HaLH7jNIEoya3uNZEvxauL9xzIA/YwxCYMk9J5aYvomSlKOyA47QaSEi/ehxD/cBIh
	 6CuiMMnOLVx6kPanGpzy1P6JhM2ZmtLQfPGvtiGxwo9H21UO7zhLFrRZbMpbMYLNwKXWH
	 neIx1oqvAtUj+ivFwPdLPoiXjZgGl/HZTRH714kzeJ6LhNsLNW8iki57JBA/ImqyIGt+n
	 50DW6SUKCFomHKCxdEuq6FqeFdTy5g2HiT7KeSK+UKnZGRFZxYcx3Sg2+ooh0X/bExA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S+sLmhSg;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A4C606A685
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A4C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S+sLmhSg
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5608cd83b20so124750201cf.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798652147; x=1799256947; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=He8E9gD45lHkdjegtfDtkHAr7/QLGiEa6R6F3zEOTfE=;
        b=S+sLmhSgl9+c/z3Co6MB23QmiAw6yIfOFM7svGH0j7lMaxb6Ua/ZySl7sHm9fpsOQC
         RCfFB0VrHi3DL+jyeAyi6v7bB5n5LWbJiutI23tp2UO5nr6U3TmLBIQwXNDjdo0vZKUG
         LXw1e2upzqnGIzZtTtixEvCp5CYR5BKvGtFZz6Ewf8FdVV3dLIUvUGMIgfTWGrIIVP+y
         hE5RmMmh5XUSkVTqyrk8rP6SZxxQVSD9k524Nz6oZUXtMah69p4WD7nqQaR1MWRwws4z
         GVNO1M1UozlrAopAJQBlF4QJVrajv0jDQ+NyLnb/BFV0Nl1CRW0mV5d49veBP4fDCBs/
         KAZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652147; x=1799256947;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=He8E9gD45lHkdjegtfDtkHAr7/QLGiEa6R6F3zEOTfE=;
        b=e1DCdmqosryGMblR+nd/e0vRwrw51JigsDz0OcOOQY0jH236iGKYzUSVnsyTexV78C
         Q3zkNKeWjOTgo8B5gq9GMhaCqoJLCDkBdsu1jm56ShUnxxmp0L3FZT6pdCJgQsITz/sB
         /dZ48cAJ9T51Fm75vzz1wD/LE4qWfx/LVEeK94pC8PAUKGCU1cOOg0hTdOphzy5fz9KO
         wKiZCE7i60QfZCEMYdxAExsVAUtVfsexBEJ40cRe58nBwA69BOXxgDx/9RFZO++jsFOE
         GfbVngyF51UWhJDXO+nwgIq7guusp+rCr5Gk6pv7a8MYmwh3ZElPMX97XhG3mBlMgg/Y
         MNmQ==
X-Forwarded-Encrypted: i=1; AL+hErFALEwlEK2/xhKxkJkXEH+YguCwafvaL2K9LtrA09QELWDNEyVzUxDP4BrO7Uo28iNe9Qqa4bs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg0nh+Qu8dVmr3ZvrP39xaj19hAiOHn/MRR+PSppSlMmvgglwm
	fbxMrrI79P/cpS9dJ4SXVTYpa14p3RanEpscKLX+apgLsEERbNkfo0t+ozTaidEVu4krUY6G+Nj
	gKV3Grr1t7g==
X-Received: from qtcoz4-n1.prod.google.com ([2002:a05:622a:e3c4:10b0:560:7838:9dff])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1649:b0:560:70d0:99a0
 with SMTP id d75a77b69052e-5608f4d7a0bmr459106671cf.36.1798652146013; Wed, 30
 Dec 2026 09:35:46 -0800 (PST)
Date: Wed, 30 Dec 2026 12:35:45 -0500
In-Reply-To: <20261222143944.586571-1-a879650736@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222143944.586571-1-a879650736@gmail.com>
Message-ID: <willemb.1237da85d9cf9@google.com>
Subject: Re: [PATCH net v4] udp: gso: preserve outer pseudo-header checksum
 for non-partial GSO segments
From: Willem de Bruijn <willemb@google.com>
To: SiyunaSun <a879650736@gmail.com>, netdev@vger.kernel.org
Cc: alexanderduyck@fb.com, bpf@vger.kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, Siyuan Sun <a879650736@gmail.com>, edumazet@kernel.org, 
	davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	stable@vger.kernel.org, steffen.klassert@secunet.com, 
	alice.kernel@fastmail.im
Content-Type: text/plain; charset="utf-8"

SiyunaSun wrote:
> From: Siyuan Sun <a879650736@gmail.com>
> 
> When forwarding TCP traffic over Geneve through a bond, a second round
> of software segmentation can produce packets with incorrect outer UDP
> checksums. The receiver drops these packets.
> 
> skb_segment() can return a UDP tunnel child that remains GSO without
> SKB_GSO_PARTIAL. If the inner checksum is CHECKSUM_PARTIAL,
> __skb_udp_tunnel_segment() calls gso_make_checksum() and overwrites
> uh->check. Non-partial GSO segments need the pseudo-header sum in this
> field for a later software segmentation pass or hardware UDP tunnel GSO.
> 
> Keep the pseudo-header sum on such segments. Continue calculating the
> checksum for non-GSO and partial GSO segments.
> 
> Add a veth/bond/Geneve forwarding selftest that exercises the two-pass
> software segmentation path for IPv4 and IPv6. Disable TX checksum
> offload on the bond slave so that the receiver checks the outer UDP
> checksum in both cases.
> 
> Fixes: 07b26c9454a2 ("gso: Support partial splitting at the frag_list pointer")
> Cc: stable@vger.kernel.org
> Cc: steffen.klassert@secunet.com
> Cc: alice.kernel@fastmail.im
> Assisted-by: OpenAI Codex <noreply@openai.com>
> Signed-off-by: Siyuan Sun <a879650736@gmail.com>
> 

The fix LGTM, but please resubmit as a series with the selftest in a
separate patch. That should not be backported to stable. (see also
maintainer-netdev.rst).

pw-bot: cr
