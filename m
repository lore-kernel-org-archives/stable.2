Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202945;
	b=iuTfLG71DxcJ2M17Cv3AaSF9RF1EIt2SXnR9vqSSop8KI7y6I3guEjv/mDR05rw+Z+EE
	 wL6BBUhCiqabj+oEqtTcgbRGKvlUGeP0AxlyvezTbCtsHxCczVHc6bfYnN2FhSE7Z3qUN
	 bw+XnFw1Cwvrl5+KrZUWikkLeLFGRPmJF80osMewPNPt/nNIKEioCCuR3xcPxRnXJ/dEZ
	 dLKJ2AupG2ZdHRLamAdae/rX8PEA7Hh1To3UTzLXmVuGX9Kuh/mbzy9RFnFLtXwmSMYFH
	 8pH2jbXi69OSH6foZWiaKAFpRe1mb4lnkJWPp6QiYqndopfhFzZN5ZC5uQ/jYynx2Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202945;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bR1yhJyhOZu2tBvNUe50jeMUNiyBDytO6T/D0+Jeq0g=;
	b=ijdac9OwMJAXeGcP9p3JRTMlzEk+y8UtUiNKHaCNFeMGTZggXqmLkUfYcw5WOIS3NB1j
	 kSloRr5gut0gjILcjrRn3gldh36zXv9zzdcwRgpltmdkFRmatN1ggVfZ1XgAufner0K29
	 P45pRUkvX5GRXJldqBhtclxLRWzHrPEXhmbDkjXGl672N+aWEnMVGG6XtFEz8PMZizEz1
	 636btcSlayZsognSO6xPbsURevce+xPXwEawo0e1kjOeV0BA4Jq4qDhzmRDqF2m7Md7B8
	 6AVpM8jvWGeHB7fv5UWgloxUR2FZC14FtoBrG/rHIMqfeQfecXj8nLV+m/q1T7P5N/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q3DAtvMD;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cDhl8Lds;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D90606A686
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 09:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D90606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q3DAtvMD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=cDhl8Lds
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796202943;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bR1yhJyhOZu2tBvNUe50jeMUNiyBDytO6T/D0+Jeq0g=;
	b=Q3DAtvMDTANVvRtKFqg2cemZjD5qciyNen/WQ3JrKbdRF7OxV5Gw7iMkPI3ubTsNOP78ZJ
	a0XRPJs7JKOs5BhcyeYnvc3pTzf4L5h1IRUJsRK3/CZYQulW5Y9gveID7qn3ftCMeRYjr4
	hnDT82/0MnP5x2wGSBsfV7RN0Pcebeg=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-549-8yLAXVdDORyGQ6OaYf_58g-1; Wed, 2 Dec 2026 09:15:42 +0000
X-MC-Unique: 8yLAXVdDORyGQ6OaYf_58g-1
X-Mimecast-MFC-AGG-ID: 8yLAXVdDORyGQ6OaYf_58g_1796202941
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso91347955e9.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 01:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796202941; x=1796807741; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bR1yhJyhOZu2tBvNUe50jeMUNiyBDytO6T/D0+Jeq0g=;
        b=cDhl8Ldsc/RKszAbH8h0lNpGZ2a7Ac1omgINFK5s1KbMWnor5xL7XsnEz7yKldTukX
         byVP8D4QcKs8UC2tt5DlJE7mINR3ffd5xaI0IfAljYKrZZIdjhGaLNFc+TzsgUbZayqI
         vfTScbdmoY6HtTWK4MD2kPj1LbafKpthqqZR58sWB9g0o/3gM4nKfm7lH40RHZVqeVIQ
         XtylINtqCN20HezYXRWbxslGuT9zeHFG8Kl5ezAus73SY+sWnyvSQ2dkfiVnUSYOsMBz
         ynQHyiHzSNlp5W5NY/jlHAs5folnB1sx8wolRIbpqK5dXGIKc6/+kE2aWvL/cGeTrs+q
         KC2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202941; x=1796807741;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bR1yhJyhOZu2tBvNUe50jeMUNiyBDytO6T/D0+Jeq0g=;
        b=CvDQ6lA0vy0ikGnlY0PUMcR+zdD4tBzmQmSWoWEIHXv58m9f/ThoK0D3dpTLsbibK0
         rLOIobqvKtClUNlFIHrqF05sORQWGOco/1ZD4EDCuwOomg9LZxdFlTZwtKXy3sSpcGA+
         J4UPVq3hRebuxY6OK69/mss8pIaJ/4/Qcv1JhBjLmQglkgeJMZthpZD9WyoJkerLAjL7
         /y3wC63LPJj+eZbeliwcqNw2FLqA5wq9Lnxi1qmZpa+zG3puRWr0n0QJjOG8qBJpXtea
         z5NJwTBL8kYGSq15e95Xd3k4bGJNyOXMvA1u3VMCl5jGuETYYzjUgPW4YPnlbms5FlOq
         ceOw==
X-Forwarded-Encrypted: i=1; AL+hErH2mM5TxBBIJR2h1a/KXIHg1WJFFudwFza5QLUqa8EeuCtcMsCCWfcCFJO6d0GHyTFd1s+me6A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8q/IA+nn3qDR7kBjFPMd4KIio2/dqCI5YS3ZxG40MvODxy09N3
	ZCo62u9pf62LbFuZCGGy6iqns6wwvm542NZQ6csP61/V8bmMemXM2SvTejZV1lrIQndeEiDTRZn
	f1Ci04gQgoBdcbrPFBmHEG97yKd/VdSMlbZZeUdXa9/zJZqA2C1tJ0Voo0A==
X-Gm-Gg: AZFdTZfWBsR16B47/DZwKWDEMjSxWIacl3jqkV/PKy2MqZSxtuXhQgjlvfsOovxXxB8
	UY/doUURf1w1dLBDXcuDl0L7Pr8hwl3CGCHWjXtd4gQ4cPsSDxkptyoS4uosUYeZidiSKZ3XdSB
	BV/q3SRFsG9McZpXKJwq/nJsr1pJ8Pgdgi31FJRvICoL26S52XXoU/BgrjIpgErXojWt/Z3m6Ry
	g9TqpFZk5035yYZkQRvH0rrPEmy/7yCYnHFyw3hxSv5m0wanUk6V8KLvIrufAEtmfGshb0zE19v
	ViIe22mp8rHm8pHxQyf97OjtVasJmvVXwp8RgXvgOrQwkMiYcYB8eRtsXb/9xk9T6XKIQSbPxnp
	Mlxj9L/xMADG/AjpS4Ze7ti6ABkyLt6A87UVz6352oYM+b4Ewc3HVLkQDhj4QbqzmK+ItqGKH+A
	t7SpzT6pd1rQ6yMg==
X-Received: by 2002:a05:600c:674f:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bb88814c37mr750116115e9.20.1796202940714;
        Wed, 02 Dec 2026 01:15:40 -0800 (PST)
X-Received: by 2002:a05:600c:674f:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bb88814c37mr750115355e9.20.1796202940105;
        Wed, 02 Dec 2026 01:15:40 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1072833965e9.10.2026.12.02.01.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:15:39 -0800 (PST)
Date: Wed, 2 Dec 2026 10:15:32 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: jrmmhm.kernel@eldare.de
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Alexei Starovoitov <ast@kernel.org>, 
	Michal Luczaj <mhal@rbox.co>, linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH net] vsock/bpf: do not count psock->ingress_skb as data
 to read
Message-ID: <aw_g9_8PNUl6BI8o@sgarzare-redhat>
References: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261201-kup7-ingress-skb-send-v1-1-54ae8d4bf0a7@eldare.de>

On Tue, Dec 01, 2026 at 09:32:33AM +0100, Jerome Mohm via B4 Relay wrote:
>From: Jerome Mohm <jrmmhm.kernel@eldare.de>
>
>A blocking recv() on a vsock socket in a sockmap can keep sleeping
>after its data has become readable, until its timeout or a signal.
>
>vsock_sk_has_data() counts skbs in psock->ingress_skb, which recvmsg
>cannot read. With skbs only there, vsock_bpf_recvmsg() falls back to
>__vsock_recvmsg(), which waits for transport data and never looks at
>ingress_msg, where a verdict program puts the data. This happens when
>the socket is the target of an egress redirect and its peer does not
>read: the socket's own data queues behind the redirected skbs.
>
>Do not count ingress_skb (tcp_bpf does not either), so the reader
>stays in vsock_msg_wait_data() until the backlog has moved the data to
>ingress_msg. Before the prerequisite named in the stable tag that wait
>held the socket lock, so this must not be backported without it.
>
>One behaviour change, read in the code and not run: a stream read of
>at least the buffer size with MSG_WAITALL (or with SO_RCVLOWAT that
>high) got -ENOMEM at once while skbs sat only in ingress_skb. It now
>waits for data, as it already does when ingress_skb is empty.
>
>Found by the netdev Sashiko review of an earlier patch to this file.
>A way to trigger it, an egress redirect to a socket whose peer does

IMO this can go after ---

Anyway, if you are happy with that and net maintainers like it, I'm fine.

The patch LGTM:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

>not read, was found with the help of Anthropic's Claude. Reproduced on
>an unmodified kernel in a VM over vsock loopback, with stream and
>seqpacket sockets: the reader got -EAGAIN when its SO_RCVTIMEO ran out
>with its data queued. With the fix it gets the data. The vsock
>vmtest.sh single-VM tests and the BPF sockmap_basic, sockmap_listen
>and sockmap_redir tests pass but do not reach this case. I did not run
>this case over the virtio transport and did not test a tree without
>that prerequisite.
>
>Fixes: 634f1a7110b4 ("vsock: support sockmap")
>Reported-by: Sashiko <sashiko-bot@kernel.org>
>Closes: https://lore.kernel.org/netdev/179123556339.434549.8635789838298158117@kernel.org/
>Cc: stable@vger.kernel.org # cfd56c8720f8: vsock/bpf: release sock lock while waiting for data in recvmsg
>Signed-off-by: Jerome Mohm <jrmmhm.kernel@eldare.de>
>---
>The review named an ingress redirect as the way into ingress_skb. For
>vsock that returns SK_DROP since commit 9c5bd93edf7b ("bpf, sockmap:
>SK_DROP on attempted redirects of unsupported af_vsock"); hence the
>egress redirect above.
>
>Also run: with skbs in ingress_skb the read still ends on timeout,
>signal, shutdown and socket error. The test programs are available
>on request.
>---
> net/vmw_vsock/vsock_bpf.c | 1 -
> 1 file changed, 1 deletion(-)
>
>diff --git a/net/vmw_vsock/vsock_bpf.c b/net/vmw_vsock/vsock_bpf.c
>index 41307759da99..c1bc4ed04680 100644
>--- a/net/vmw_vsock/vsock_bpf.c
>+++ b/net/vmw_vsock/vsock_bpf.c
>@@ -14,7 +14,6 @@
>
> #define vsock_sk_has_data(__sk, __psock)				\
> 		({	!skb_queue_empty(&(__sk)->sk_receive_queue) ||	\
>-			!skb_queue_empty(&(__psock)->ingress_skb) ||	\
> 			!list_empty(&(__psock)->ingress_msg);		\
> 		})
>
>
>---
>base-commit: 656683f2e292a8ab28b1863a9a8aa0f9417b58a5
>change-id: 20261201-kup7-ingress-skb-send-2a76d115d76b
>
>Best regards,
>--
>Jerome Mohm <jrmmhm.kernel@eldare.de>
>
>
