Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465204;
	b=WT9rcrYFLlhzHCDJvhQ8sGJMuFiMvSyFCe+N5/OUuflGL3S/Zecq99bhcmJpXQ9D3Yub
	 18BkBIgSOecz/gJb3khkHlCRPCa1hoUaO1t08htn9q0BWGb+lNoK+WhXjl1ROvO15xY9/
	 w2rp6bBGyHBODptAx5lVpybIsk92RCqykuKcGQe1GmSq+ZQhNO/tPDN5oSGLfB5bOnAIv
	 T8Dbr4BrF+Idx9FpgSkuHkyqvptUdM2512pLVe4x5HJGSRJ+5RdFTNaBSXlFdAFImgp8y
	 qEcCq/Oxa91zmvRf/ocg0X/tzUBSNUih9t4NdeunN2cfwrtGmASJDP9jJnmeUBIjUEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tqfBcdFp+sYdo44le5fE1aVE7xoM7/wXPcA/ZmPkD7Y=;
	b=Y1YA5o4gIfvNBmFeQTbfN72vg1LbVxUPoO66UbNkRFbFuKjHGc3Aq1q4CghjzpmAxCU5
	 KDkaVKkKVvbMxBh4EiNhomgI0v8xdYQbxuqiSz3Btxh/lTOOM82y2LGEVSiD7IEx3OiyC
	 BwnAgAIf5SBi1q2LIe7eOuZCTuV3i3XapzwxuVVkUEUikaDBZoV8SP1ROc3xv5lNlRPwr
	 sQVm6vtblkp258FwVgKjXK+8c8C6Yd2jbq7ms4eYmpXaP/yy0kfr1ba2zwSg4dyeY67Sl
	 m6q2YoTVe8XnUSiAbHz98bXsQ29575lJBo3a8aZtz1i9yCn70M3YXhTkGIywgjD9qXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=bQgFIkZ5;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E20606A696
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E20606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=bQgFIkZ5
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so5755320c88.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:40:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798465203; x=1799070003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tqfBcdFp+sYdo44le5fE1aVE7xoM7/wXPcA/ZmPkD7Y=;
        b=bQgFIkZ5UDZU2y7/mAqrXx2k25BLKpvOXhKQsZWgzsMvSE5ng0qlxovVSSll4R+V2X
         xUs7fxeUjr+3SvFVkQGX3PoPe79yiHhNL4WLCClYs0gBM1ji2tft8Ag7i+Li/0Tgsnwz
         /+eqE2NLm4zSLeMVhGM26oq6TuGbiUWJeeofA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465203; x=1799070003;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqfBcdFp+sYdo44le5fE1aVE7xoM7/wXPcA/ZmPkD7Y=;
        b=o99+S36kvGlZJfXYApiDlqodibenMR01P32rpsW3LeZlbLZJLDOJWggKLT4eov/m5c
         HM0mk+OKiEtCpD+e1So291Z3FudbQXav8TU54AMQoH8zT3vfF9qAXjLttvXLqSHQE2VV
         hjY6G2cUAzhW91JYX2HlEtzOPIBovFdA3Op82gxZmnKa1yDcUcOaPXj5ODZc5S8nphF+
         lmNaUpz/SQKgkw6r3bGv4flTljRC4csVKd3/xeepT/HXu/9AZHgcDUWGlS5f8fKv6XWY
         aDeK91gPw5iD/OdeKH4Fmbe8MppCXG4PwTkvXvMwRKObrxT/SXoqdQhqgIP2XrzfSeML
         2SKw==
X-Forwarded-Encrypted: i=1; AL+hErE/AcllhCbNxg1WSmYnF3CHCPkdwWExSlm0kYWwPjo0NEuc7w1wQpuTBySF/uIYpDYGRLlnGjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYH/bLnH55+bi7gv83j0DiUEjf5HHgxuNZFQmOJdbKAd2Uppn4
	ekzfswmsNhOWsc1DNR192+ZO0bGK7iqt7y+yiFdueDccaxLq4YknRsXZDOOJZlSIbQ==
X-Gm-Gg: AZFdTZcXEYQ9eptCdnDvaYhS0nrO0fY9Fgdjsuvjiv46N3mn/4EH22gY32T4fqhtegv
	aGKr+jfgGPmm/PGKXdB/fUWZbmmvwp8gsbpeDe35B3X3gtgFRcmIzFqlc5gTNI64UCKw9JNl0Xf
	AHqzX5iOUN2hRu8YC+RT9yJ96Dm2paDF3XnyG4qqu+Gy2GhMRgNqZliODyorgycbLZKMxV1Gkav
	fXpmJlaEmJ/2PDvYXaV4LUarmvrL99Ba3vH8U1fp7LWIsQp7/L/bqzjeNToXkqICAZoWejIs+W/
	GLtaTJid2b3+Zsm94h/zoU4Kw4gWJhaaLW9ru76WCnTu+05vw5vif81F2ChFA05oV/jRcbkg8CW
	68BDTnhsPFFbqSRo7Dk3KI6ztKN6eGM8AKz88BSTuFlQiDC4RDXw4Aw/RQ5Y/Xjm/eDOGxYNY7Z
	ZCtdRL3SmVM/BO/RsG3+qqz6HMuE2DWZV64oMYqB1B3mG3qe64gCkJ1nqX9B3K26sdX6NPkXEMY
	27PLKtedCEd6ATKHbE1R0Y2NChjFGupK8m8hoLfBoc1ucMVyv4fCv3mMPF+idAfnVLgoRgAAhbj
	g6+IEucUAOcdkHt1uLIAObvKc1EQTtn/FjrwvRAu7/Nf4gryGmTh68ZOOsO+
X-Received: by 2002:a05:7022:785:b0:1ba:a4:a0a8 with SMTP id a92af1059eb24-1c9b7bc7f14mr33604886c88.27.1798465202635;
        Mon, 28 Dec 2026 05:40:02 -0800 (PST)
Received: from ?IPV6:2804:14d:5c54:4d67::1c9d? ([2804:14d:5c54:4d67::1c9d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm95029067c88.11.2026.12.28.05.39.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 05:40:02 -0800 (PST)
Message-ID: <18a2a619-7896-4d16-b160-eb388eb693ab@mojatatu.com>
Date: Mon, 28 Dec 2026 10:39:58 -0300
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
Subject: Re: [PATCH net] net/sched: sch_frag: fix use-after-free when
 fragmentation is nested
To: Minjun Choi <sbfmt06@gmail.com>, Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>
Cc: "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, wenxu <wenxu@ucloud.cn>,
 netdev@vger.kernel.org, stable@vger.kernel.org
References: <20261228122510.1293-1-sbfmt06@gmail.com>
Content-Language: en-US
From: Victor Nogueira <victor@mojatatu.com>
In-Reply-To: <20261228122510.1293-1-sbfmt06@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi!

On 28/12/2026 09:25, Minjun Choi wrote:
> sch_fragment() keeps the dst, the L2 header and the cb of the packet in
> per-CPU data while ip_do_fragment() sends the fragments. One fragment can
> lead to another sch_fragment() call on the same CPU, for example when it is
> redirected to a tunnel, the tunnel packet is fragmented in turn, and act_ct
> and act_mirred on the lower device reassemble and forward it. The inner call
> overwrites the data, and the remaining fragments of the outer packet are
> sent with the wrong header and with the dst of the inner packet. The inner
> call has dropped its reference to that dst, which can have been the last
> one:
> 
>    rcuref - imbalanced put()
>    BUG: KASAN: slab-use-after-free in dst_release+0x2e/0x1e0
>    Write of size 4 at addr ff11000007efba40 by task swapper/0/0
>     dst_release
>     __dev_queue_xmit
>     macvlan_start_xmit
>     dev_hard_start_xmit
>     sch_direct_xmit
>     __qdisc_run
>     net_tx_action
> 
> An unprivileged user can do this in a user and network namespace. On
> PREEMPT_RT the inner call also takes a lock that this task already holds.
> 
> Keep the data on the stack, together with the temporary dst that is there
> already. Each fragment points to that dst when it reaches sch_frag_xmit(),
> so the data can be found from the fragment. The per-CPU data and its lock
> are not needed anymore. This adds 72 bytes to the stack frame of
> sch_fragment() on x86-64.
> 
> The bug was found, and this fix and changelog were written, with the help
> of an AI assistant (Claude). It was tested in QEMU on x86-64: the
> reproducer does not trigger KASAN anymore, also on PREEMPT_RT, and large
> IPv4 and IPv6 pings through act_ct and act_mirred are reassembled by the
> receiver as before.
> 
> Fixes: c129412f74e9 ("net/sched: sch_frag: add generic packet fragment support.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minjun Choi <sbfmt06@gmail.com>

I believe this one was already fixed by Jamal in net:

https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git/commit/?h=main&id=11329569f37b83539d891c1ea6431a370ab2329d

Can you test your reproducer against net?

cheers,
Victor
