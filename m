Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062556;
	b=oAnnvTwxoMF9H8E0aDF74H4Ap5Vb4lMl3s+E2omA1B2s65EIpuJNCl1+NelyaTZDzx95
	 MAEC0ScBPzooo9f5VDN0XGaLu8sO/qT1/1gDupjyjRBEjJobgZkjDk+eAZ5dskkgZw7pG
	 j5S/hoviIyl/1HOecqWUsUMjHXckykfNg8992UhZ7xAVvjh5uIC8hg9qzBo7ZYnrDQphU
	 AVh6199yjChdKpUvI+Xx4KrTVEv5Ak9dzXM9BK5SgiiMf3ovXcwc+0wE8ModDOS5qxqbQ
	 m69fSzyIdo5ijO9pqbneZTQm3CFmUtOuYDahcvQpLS7fxa4QBLNJCRFFZYqdw+y9S8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062556;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CQKx0x/qXhd7VwsVo0jCUGBlN5nhHbilVDrUqxr/mwU=;
	b=flBpm/6w4NT58eYTDp9FvOXxIS9Me2oWohckmqatxdnDvU/5XnNAHiQXH1eJvXOT+Brt
	 XeGl6dV/ZWjTTRDRsdsb4DtmDg0rOaDNdF8dB7ucLInHTfIlJXYgypXe08HS3UzVOK5f2
	 Ia3H0xAR1WTvcvls8pTCmdMSa85YdTLnPnwlOLA5pEyFl4x3VWcttTLKrb4bkbWqpBJbZ
	 CYNQzkpxSVI+K9cjAEp6O2VE1Boi7H0MrTffY37kLfl5VW94qPPtjWtpZtUS0t59yNOkM
	 vb+LCwZDUUpimIVUjK13RzAf6OWZ/4GxDarQXogAWG2sVZTcDgHoxM8Z0wWp1S/BEiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VWq3fqyq;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JWSBEPuX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2980606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2980606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VWq3fqyq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JWSBEPuX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796062554;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CQKx0x/qXhd7VwsVo0jCUGBlN5nhHbilVDrUqxr/mwU=;
	b=VWq3fqyqz0MhXe0YHAm5Giczino+m67yz8Mdih6MQTh++luX6o3JftPpkUiEq6mAKbEckw
	L+lTMzs9Pekrxo/RWCc2r+tUyddF7utzPFxE4nbFkJY9DC7HBGp2tRzHTaHwnsFVP7YjEs
	XbjThKnNBEWmtwpO1OSIfMGo/YtHt84=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-113-FC1wjix7Mumy_AXRx7k-ow-1; Mon, 30 Nov 2026 18:15:52 +0000
X-MC-Unique: FC1wjix7Mumy_AXRx7k-ow-1
X-Mimecast-MFC-AGG-ID: FC1wjix7Mumy_AXRx7k-ow_1796062551
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso76362515e9.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796062551; x=1796667351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CQKx0x/qXhd7VwsVo0jCUGBlN5nhHbilVDrUqxr/mwU=;
        b=JWSBEPuX7C2iLdCzPwiv7zGSy94SbXIbGx6XLm5dgBTnQOYEY9ISIq8GcOZ2kIf7Qw
         bCn977RmBXJIOaHEQXaVipPcs4cniP1p9xIF7A8+3FO3izUWzy7+DBjH5O0hMsqVu9X3
         UN3c6Frn+VkbPhXZZJi/wII2ZLvUuvAFe0V3OJXsNKTLhKZIHOxKQcqmVSlMD50sD3aj
         Ap8AgPhjhzHL/6n8dbBAzLP+VbDJ19c57ogJctSQAzmajQGUHR+eGgk0M+34VPTuP1WW
         GvgAktgH7SjOcUpqRvbj8QVMcIu6OBEHSa6hrMQvKCCLNVxCsTOkUvikFT6Ecu9QV03K
         lM+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062551; x=1796667351;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CQKx0x/qXhd7VwsVo0jCUGBlN5nhHbilVDrUqxr/mwU=;
        b=AQaRBuZfTbBuOjJ27wL5k+pIapiZ4xr8MZfS+2UL6G2edhD1iLwLVk9wJhAjAemIRo
         lYdmDoIBp2vL5ocuPwQF2fgDmfco8GU8XqwATiAX/7TCzrA3swOGd2Yg9TeXIEiT/jOS
         tAIvnB1tihQTUZNYaZZTaOzmNp4W8ZLu1S810io3dwtq3huNciYtbVZ1g/Qqs4PeJ61z
         4zMnBf75tTIba9uTLU/o0HwQM4T1rzlXHq40ujlThJKqaCMsaiFV7UBRp1C4MCGFaop1
         YeFmcDkGRb0uXdi1G6DxuZ9v69oXQtymorGpQXOH8gludkZG5An0C1WK08p/nWtkQYU3
         VzAQ==
X-Forwarded-Encrypted: i=1; AL+hErEfr+pLQDvPnKWFjYkCl1DgxHw0TUt+/pVNE3GfTm815hVf0kob/6sdmfLD5b1+TA8WB7/9ZOc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/flDup5Toy//Ah6XRnhlh0PFmCFGQNR6cBbJcooRb0uY2J9PJY
	eopHqHh1rs8ZdrGhd6y4vCsZRkgbTX4K+bJwTFZGH8CItL9Y5jPVkxHHQnYTl8PGutZ9TGbypex
	fefMQH4aCvDx/D22HQqrnBdTeKy9crxOibV8iPVF1UJdd8O/HBkXReGGcmw==
X-Gm-Gg: AZFdTZfj9eYMmh7cLHZ4urabOO/zGrnbTv5t5eC1jGC74cPhuXcEiWJTNzb8MitFzvn
	AzJs3tj9pF0vB4+0DJ6dLnoflbulu97KZDhkRUBKhXZtOd+tYEFO+6X6yxbvn6bPHvHNYpjhUgk
	Slm0CnF/TiYZZiurSidRJH3eBLgEu46TtumfBPXjF+1TrgQPTyLm5q7Fq7RcKtKm93665bQEBFE
	f8oASaOKnxbRxHWT14gn1MfHI4n4kXAf5v1gLLjKIUown9TIsuD4jESOXdKGfZqg/DT2cr99JO0
	RMHv69uexR2Xek7E2CIFSV3Wx8QPO4HeXl8yq+H8QPeEW/xNmrexOtyi5EwqVE0PmjRfBvPXcTI
	kURg67jCsd+NmGAG+6WLxrZarX9LTdxcrtOF5ezreba/T2+QlpeI4DSWVVGSgCuy1LTnxNu97Q4
	kXZrD0nJPw7h7lWnSpWiAF73JYkQburk+E6oA2xnqFcRT5
X-Received: by 2002:a05:600c:3b0e:b0:4a1:efba:511 with SMTP id 5b1f17b1804b1-4bb8882508emr728899985e9.35.1796062551427;
        Mon, 30 Nov 2026 10:15:51 -0800 (PST)
X-Received: by 2002:a05:600c:3b0e:b0:4a1:efba:511 with SMTP id 5b1f17b1804b1-4bb8882508emr728899505e9.35.1796062551006;
        Mon, 30 Nov 2026 10:15:51 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1488606775e9.14.2026.11.30.10.15.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:15:50 -0800 (PST)
Message-ID: <e0925dd9-6c13-41e4-a2dd-9c7aa7dc25cc@redhat.com>
Date: Mon, 30 Nov 2026 19:15:49 +0100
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
Subject: Re: [PATCH net 01/10] tcp: drain the queues of a listen() that fails
To: Kuniyuki Iwashima <kuniyu@google.com>,
 Neal Cardwell <ncardwell@google.com>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev,
 Davide Caratti <dcaratti@redhat.com>, Chris Mason <mason@kernel.org>,
 stable@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Christoph Paasch
 <cpaasch@openai.com>, "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
 Mat Martineau <martineau@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Geliang Tang <geliang@kernel.org>, Florian Westphal <fw@strlen.de>
References: <20261123-net-mptcp-misc-fixes-7-4-rc5-v1-0-278042217e8d@kernel.org>
 <20261123-net-mptcp-misc-fixes-7-4-rc5-v1-1-278042217e8d@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261123-net-mptcp-misc-fixes-7-4-rc5-v1-1-278042217e8d@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/23/26 14:24, Matthieu Baerts (NGI0) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> If listen() fails on a TCP socket that has listened before, the sockets
> of connections from the earlier listen() can leak, together with their
> network namespace.
> 
> inet_csk_listen_start() sets TCP_LISTEN before it calls get_port() and
> hash(), and its error path sets TCP_CLOSE again, then purges the Fast
> Open RST queue since commit 342e62fd34c2 ("tcp: purge Fast Open RST
> queue when listen() fails"), but not the accept queue. Pending request
> socks outlive an earlier listen() and still point to the socket, so in
> TCP_LISTEN, inet_csk_reqsk_queue_add() adds them to the accept queue,
> with their new child. These entries, and the sockets that they hold,
> are never freed, since close() drains this queue only in TCP_LISTEN and
> the next listen() stores NULL in rskq_accept_head.
> 
> The fix used here is to call inet_csk_listen_stop() after the error path
> sets TCP_CLOSE, which also purges the RST queue, except for an MPTCP
> subflow, which needs mptcp_subflow_queue_clean() first: only its RST
> queue is purged here, and mptcp_listen() has to drain its accept queue,
> which is done in the next patch, "mptcp: drain the queues of a listen()
> that fails".
> 
> This issue has been found with the help of an LLM, and reproduced in a
> VM, with the reproducer shared with the original version of this patch,
> run as an unprivileged user: listen() failing with EADDRINUSE in a loop,
> while the connections of an earlier listen() complete. Without this
> patch, sockets were leaked, and network namespaces too when each round
> was in its own one, without any message from the kernel:
> 
>    result: request socks: 10000 made, 2535 left. Sockets: 33373 made, 5070 left
>    [...]
>    result: namespaces: 1000 made, 694 taken down, 306 left
> 
> Fixes: 079096f103fa ("tcp/dccp: install syn_recv requests into ehash table")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ Shorter comments. Commit message: how the issue was found, and its
>    symptoms. On top of commit 342e62fd34c2, with a Fixes tag for the
>    accept queue. ]
> Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
@Kuniyuki, @Neal: an explicit ack would be appreciated here.

/P
