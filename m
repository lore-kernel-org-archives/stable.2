Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557536;
	b=TMnlfw85aKMVGJb+R7AmB9D0zxSYB37bSwb4xwvBWmkovjzEX53UYw/JxzAJ3o5rTROy
	 OM+FuMVEJSbgWzkJCCp05tIU9xae7S4sDG/v8YQ/Q2cJhA6m0OwdoBfNdMj/pkpWkSnQC
	 0g1ghWjHBX649N4/lwr08Gj/LIKrpVAxO5K1MXJ86d/gBMvz8P8/4dW1uCiHd9jfNj3vw
	 RCXQRTU4Ev6Bbztr/XjDJ1mzOsvCsIbDm0JgONFnNbw5Bg1p8FBJxl+VLRYoFMMZVIS0U
	 3mbxkLNH+hN3Msy2yvshOM9oJLD5ViK/f9qanfFFW8TMMF5CwdlMY544uWxIKuZnINQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PK/c0vVRzWxn+OSheDMDrMrLpXTukDgcQ7KEeq1VDGY=;
	b=2GbL3muiFY64LT3s3+mmsiPcaIa6H7lirNEPVVJvMeCGNKXagd0QRpfbwZppcdIWYXsp
	 c/FFTCsML2fCZkBHaUHzjIp15mUI9VyZr9zA4UxsUC71STeF/HjmeGnnatjHnX2HeYfRq
	 9iTzdPsERxCdoLzUDcfDB6N0ourtS53pjzFXTawhiY71jk7nw21lTch6tBbLjGpvuV/6m
	 96Et9FOC6dArk4Nm8j0hH7uxmU4ZG628woELbMG5ardWKemj8etrrDJLzHdTbkSalLD7t
	 8ciGgVpkoPJern2C4OTnCWI0yUkhUkspc9nPj7+pYE1Pen4KfEet1jzKSBSMbXV5Luw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=NSsbIYrc;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A75606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 15:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A75606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=NSsbIYrc
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1579078b9so2984617f8f.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 07:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798557534; x=1799162334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PK/c0vVRzWxn+OSheDMDrMrLpXTukDgcQ7KEeq1VDGY=;
        b=NSsbIYrcJUgFAyPddba0Vn6xJaghRtRPbcXePoypN5uaEFrJ0+Pm3wjkuqqpNbVocq
         0lpE8TnprpnxcrixCxg701t5cSWZv+0mST6KwjX0GTowUK9/nFmEbnO55/xRRRUj4FCG
         Fqsu7fOmyVFd+qHvcbAX3Iz/TCfLDJoGdZaFeGP66WCjnz2oBQi8mFvULp/7/nGNOQWs
         rBbQcNJRq3IL/oEm4XU8KMDo8BJMNb+bgzcu5ilnSzkbdPnwbj4YhZQB9/AMoJke+lhS
         cZrNMqj6PfpJ3zOW81/HMjCa/SRaA6txNoV5I1+UD5kbO9tVrMJ1Kj4Nfqf1Hbj/2ijW
         RnlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557534; x=1799162334;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PK/c0vVRzWxn+OSheDMDrMrLpXTukDgcQ7KEeq1VDGY=;
        b=ZZxEKvMcQ/0ceI215N4DU2PH3TF9K3dzyrlYRqoAcXMpc7TWSamAc+XpUrDzsZuCo0
         oEZX3oTD+GVtnYm3JgwbQVXTIVQn0v56fDuv1GThGz2CQFlJx7ZkIwXTr6qhUqN20Fco
         Lq6tCOSJYd+Od4brxDc6TideF0ET6RLVA5Hu0oiCteu2vRHub6/HtKhjAjqgvL3dKG4M
         cj7ALse8A+hXDq1ef6YbvTdryDlOV5Wp0NzrygEddqXFcfzptu9mZmGGR6wUwiP896aL
         P22/TDKQNWNqW9i6ApuP6wdmpk2p+0lsnWrStxRhRQyWlw/Yx+pfwupffFPiNyBUoFM9
         HFPA==
X-Forwarded-Encrypted: i=1; AL+hErEV7QmKKyd1fSclEJbwYwNo1crb5WeAR/q/xb5BjQj7C6y5B8WTw6NjELKL7fDCYOl6D/DMyX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEEHZCX9a1H9ZzmSDcdiCW/wb3CawgXJiHh4Sh+FYkl3uJoubw
	tZ7GS7SPhHUudDcgcncPkYx1p3S9qGPdJkbQmekZ741IS7HsIPRmlcc0zJR9SACpQps=
X-Gm-Gg: AZFdTZee7uiVfmQceqZSV8Xh7KoybA2FtnaJFHlSVRkKVGFI5vBwYYidlNcpFsCIPEq
	DLvrX1wPfj3j+ViwdcSdkh9IEyzeYwxIiONiqrdX54Ab0YquR5RkEkk0fHUViPCBUhlliWplscv
	g2xGk8YxThx2wMizfPJGeJUEXQTyHXkQwj15WgkUcAde3pMLrqKqZpxyDxKNgUC5whtb7yECmnM
	HkmjbgRwiG3W3dZvVX0VVXAPGiPdxpLPLVcb3Bq6fxtcmgZtWNs9fdbspZdox1a+or/rmEwWQvo
	cuoTKpzXUW38sNCUGiHx89hWjtUpj9lrMhX1TO3bfD+Olr8Ler8404ZwvBlA4AxfcSqefrAfvh3
	6Xlnbe5tWyhjDSAi1bJ84LpaAg1UBm555sUSr90Njj934wNrV2tMVgHHO2qG226YsTi49iVdFRh
	5qN8stSbFhBP1mHKPk+GtTdLJU5jkN1vG8G8B/3Oug2FVQCJnA6BTkLDTIVpueS2PwByPzDHEzt
	LL+DO3gcb+jpJ0CaQbYK5krQoHPhcbp0mLi6iuuRKomxor9YwNXAc4K+cGoKojpPMk90FjLo04i
	W5EtzcI6w3EbGibwRhujL5GqU70QKO3fefrTEJAhwHRYPGV5Y1UiQ8g=
X-Received: by 2002:a05:6000:1862:b0:4f1:53ab:1c66 with SMTP id ffacd0b85a97d-4f1670aeed5mr14139075f8f.1.1798557533822;
        Tue, 29 Dec 2026 07:18:53 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm43286946f8f.52.2026.12.29.07.18.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 07:18:53 -0800 (PST)
Message-ID: <36ff76fb-69af-436c-b0a8-40ef190c60f5@blackwall.org>
Date: Tue, 29 Dec 2026 17:18:51 +0200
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
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for
 Ethernet devices
To: Minjun Choi <sbfmt06@gmail.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>, Jay Vosburgh <jv@jvosburgh.net>,
 Hangbin Liu <hangbin.liu@linux.dev>,
 Shmulik Ladkani <shmulik.ladkani@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 bridge@lists.linux.dev, bpf@vger.kernel.org, stable@vger.kernel.org
References: <20261229140106.657-1-sbfmt06@gmail.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261229140106.657-1-sbfmt06@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 16:01, Minjun Choi wrote:
> act_mirred can redirect packets from a device without link layer header,
> for example an ip6gre tunnel, to the ingress of an Ethernet device. The
> MAC header offset is then the start of the payload. The receive handlers
> of the Ethernet device take the payload for the Ethernet header, and don't
> check that it is long enough. Two of them write to it:
> 
>  - The ebtables targets snat, dnat and redirect, if the device is a bridge
>    port.
>  - bond_handle_frame(), if the device belongs to a balance-alb bond that is
>    a bridge port.
> 
> With a payload of a few bytes that ends at skb->end, a part of the MAC
> address is written to struct skb_shared_info. It can overwrite nr_frags,
> and skb_release_data() then releases whatever is in frags[], which is not
> initialized:
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000008
>   RIP: 0010:skb_release_data+0xc8/0x200
>    consume_skb
>    dummy_xmit
>    dev_hard_start_xmit
>    __dev_queue_xmit
>    br_dev_queue_push_xmit
>    br_forward_finish
>    __br_forward
>    br_flood
>    br_handle_frame_finish
>    br_handle_frame
>    __netif_receive_skb_core
>    netif_receive_skb
>    tcf_mirred_to_dev
>   Kernel panic - not syncing: Fatal exception in interrupt
> 
> An unprivileged user can do this in a user and network namespace.
> 
> Add an Ethernet header with zero addresses and the protocol of the packet
> in this case. The bridge then drops the packet, because zero is not a valid
> source address.
> 
> Dropping these packets in act_mirred would break setups that work today:
> if an L3 tunnel is redirected to the ingress of a dummy device, the packets
> reach the IP stack.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN
> and with PREEMPT_RT: the reproducers for the bridge and for bonding do not
> crash the kernel anymore. Ping still works between bridge ports with a
> redirect to one of them, and from an L3 tunnel that is redirected to a
> dummy device, with and without a macvlan on it.
> 
> Fixes: 53592b364001 ("net/sched: act_mirred: Implement ingress actions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
> ---
> v2:
>  - Fix this in act_mirred instead of the bridge, so that all receive handlers
>    are covered (Nikolay Aleksandrov)

I did NOT propose this! Stop trying to fix something you and your bot clearly don't understand.
Also this only papers over an instance of the real problem, it can still be triggered.
Perhaps one way is through rx handler registration and the registrar can request packets
to always have ethernet header before the handler is called, but that adds a check in the fast-path
and deals only with rx_handler users, there surely are others.
Also mirred has egress which needs to be audited, I'm pretty sure the same problems will exist there.



