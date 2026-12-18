Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595132;
	b=okHs2oB0+ZwwEHYyYyUuKp67NEkWi+5C8MnB/xFQhfcgSE2UYMn20sgjKLhvKSO+ZyrB
	 /u5lZsNCKtFPkUOMhZshoflPoE7d+Nqt5UR8GygEzQ5K6PcxkA5RNNRcaKNbTwbbOHUHw
	 tWPheYELvbA8bfP1S2vDN0OPGjl+3ZK01wDwkOEDkhoU4G/DsTOhpjyzOXxNThts/Qa+O
	 6c80W57VL9T7FwuDrBtcQx9WCYBiPmJiQMHJiigAiMDULjZAiwsd4EKhTaczKKMzFS6f6
	 KfId79tUd+U09xeTYwn0EClEFOKv8uFPN9I/BlxxjOrwMvPn7FSa2sK+bi+jDo0MvnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=PS1L7ggr67DreBEtVylfdrzG4E7dmjoYBo4zKpPNQiA=;
	b=AfGU+orjdZJDnhZ5uqqZk+JXNNyCfNH0qk0heYD+wm7qArGNQ8a5XSqOiQ3arBQth4M/
	 t/o11T6DAcGaiVOryvbnjMAj0ZUJAdZVWzDUQAGUUm8Psq125sfUqBH3LHrdpX5W5sR4c
	 g2IuwiPm6vKng6Wcqi0+F469yAIT09k6mGnHjvo9lhUqcp/DhFzDkU7tgXgYoQ9aVc2Rd
	 Q9JiUyzraowJ/X6fJlWwQ0dlrsV9SaUW36SNPqB1mnBZbPIWxwVaXU7SGRXhaoiAon2Go
	 OqAIA6N3fOqAQX2toRIfagWBhU3LadnC7GfoHtGkQ52/DURT47trM3Yk0BCL3K240IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OQUutho0;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42825606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42825606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OQUutho0
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so2429268a91.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797595132; x=1798199932; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PS1L7ggr67DreBEtVylfdrzG4E7dmjoYBo4zKpPNQiA=;
        b=OQUutho0e8c12bL/B+/AWQuMSBJ0jtUoBG17x+ruqiMiXZwluWWcsuSRe3oPUuI8Z3
         aCWvxRhwxLx9w10nHb/5eMf5zFnygm6WD1xqqzRsCMdZKb0Z2Yo5u6lxIVV7D6OBo0b7
         9tiNHojCTDhRnjuyA2IBxUZVSlNUDllsbdFEBkF5E9VFLqy6COlG8vDnxKglyj0Y0MKo
         m4PcBby5m5k8mQ4KC2gFK+oeheDywQFtmKStoMc8Y1qmLtsLX+KvYepVjUyuHBZqgp2o
         XAma1Okos9gt7Do8JQGwoqXWb3Y8atuEbmb6omRQNnNK+azdA9IzJGDv5esCliEAUw/g
         3meg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595132; x=1798199932;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PS1L7ggr67DreBEtVylfdrzG4E7dmjoYBo4zKpPNQiA=;
        b=cGcgCzxryx1LxdD8pgiYadCxeRPbafybZjmkpMCKNsQk8qB+rpqy7hYjDpyQqfuAwv
         LORgT/fXGOhQgQv/wDklPf4DpsxEthBSpS34eAMXaLmlib4ueHsVB1Zj9y2L41vQX0yc
         05PPYGyNnIYMjBuHy8X3+KKWIXNa38Q2K0vq6kqZ4FtlQKpSNavSmNWIp/+yxKnIdA0g
         J5vK5CszDRZf2RAX26MoLH1lSVVS31S9OwSTL9QBORrJDPzE62ZIr+FJjbSXbNGtoVVp
         4E1oZBPGDO+7ECHGImts1682kCuve8BlKiXlmQCRRrIy0/0uzu8dliU9H+tj7UcijXKH
         ZKIw==
X-Forwarded-Encrypted: i=1; AL+hErHz91bM8GsdAi66T12uRz4CbKC7MxhSiHQQb1J0vaOz7hZ19erMmOzseJqDj7pbHDpbQNghcxI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYI6VmV3Rqft7T+deGgMJ6CBvdgERTVyVCKqV0FWqolw0aDN7X
	l9ddnkRAteznV6XrndWr8jYHnXRyJxM5RBqtYpZ4x4D4Xkee9jigZOaYEerChwiepGBx52Sz/7w
	LUBxo+Q==
X-Received: from pjto19.prod.google.com ([2002:a17:90a:c713:b0:3b4:1a46:d2f4])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4c82:b0:3b4:1934:721a
 with SMTP id 98e67ed59e1d1-3b98f6cc27bmr1757977a91.60.1797595131377; Fri, 18
 Dec 2026 03:58:51 -0800 (PST)
Date: Fri, 18 Dec 2026 20:58:50 +0900
In-Reply-To: <20261216120404.199298-2-edumazet@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216120404.199298-1-edumazet@kernel.org> <20261216120404.199298-2-edumazet@kernel.org>
Message-ID: <ayUf3KNTdwuklbs7@google.com>
Subject: Re: [PATCH net 1/2] tcp: do not let tcp_data_queue_ofo() drive
 sk_forward_alloc negative
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Eric Dumazet <edumazet@kernel.org>
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Neal Cardwell <ncardwell@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	stable@vger.kernel.org, Manas <manas@hacktron.ai>
Content-Type: text/plain; charset="us-ascii"

On Wed, 16 Dec 2026 13:04:03 +0100, Eric Dumazet wrote:
> tcp_data_queue_ofo() reserves memory for the incoming skb with
> tcp_try_rmem_schedule(), but only charges it with skb_set_owner_r()
> at the end of the function.
> 
> In between, skbs from the out of order queue that are covered by
> the new skb are freed. Since sk_mem_uncharge() reclaims eagerly,
> sock_rfree() can give back to the protocol the pages that were
> reserved for the new skb, leaving less than one page
> in sk->sk_forward_alloc.
> 
> Charging the new skb then makes sk->sk_forward_alloc negative.
> 
> A negative sk_forward_alloc then confuses tcp_wmem_schedule(), which
> can return a negative length to tcp_sendmsg_locked(), triggering
> a WARN_ON_ONCE(bytes > INT_MAX) in check_copy_size():
> 
> WARNING: ./include/linux/ucopysize.h:57 at tcp_sendmsg_locked+0x1150/0x13a0
> Call Trace:
>  <TASK>
>  tcp_sendmsg+0x2f/0x50
>  __sys_sendto+0x20f/0x230
>  __x64_sys_sendto+0x24/0x30
>  do_syscall_64+0x91/0x550
>  entry_SYSCALL_64_after_hwframe+0x76/0x7e
> 
> Call sk_forced_mem_schedule() before charging the skb, as done
> in tcp_collapse() in commit 031c403d13e5 ("tcp: do not let
> tcp_collapse() drive sk_forward_alloc negative").
> 
> The report does not state how the issue was discovered. It came with
> a C reproducer using socket filters to drop selected segments, so that
> a retransmit replaces a smaller skb in the out of order queue while
> the host is close to the tcp_mem limit. Running it in a virtme-ng
> guest, on an unmodified kernel and without error injection, showed
> sk_forward_alloc at -17235 in SO_MEMINFO, followed by the warning above.
> 
> With this patch, three runs of the same reproducer showed a positive
> sk_forward_alloc and no warning.
> 
> Fixes: 4890b686f408 ("net: keep sk->sk_forward_alloc as small as possible")
> Cc: stable@vger.kernel.org
> Reported-by: Manas <manas@hacktron.ai>
> Signed-off-by: Eric Dumazet <edumazet@kernel.org>

Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
