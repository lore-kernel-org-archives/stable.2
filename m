Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592269;
	b=Juks/XmVOlRnTs3uQEd4FPgPEOxyZWZB1k3vt4ARxMwDrK6ZRBQ7q7ahcsIfC9HYiQgi
	 o/mAVuBxbvG69TvjPSic+oKY6D8NGMRDXOZR5rUlOQsd3prcTPiNLJntT8zPJSBESB5gB
	 1yyCYrrRlRkzoumiMb08c7RbyhI16N9csX/gtH7u3+FIl+ceWALBxzeZdtcDE2ZPrWa83
	 rQvwkIBHAwNPtQ8APSDEWS7ZPKgXx/Q2gt5fs4sn8Z16RPVAwoHhggomsE5CtH4017+jW
	 FjWYio1No1laTJHSWXjWUkdC0Y/ZFMkc3u/gj0CLqeG0a6eRjoU22eL/MwC6vkkJBlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=K58lQ/MmQZDMvNtXDYCFN2O0eWpbAVwLb4u1wyKnseo=;
	b=vyPuBxMu+tvogYgxZHZ/7JluHwq4U53r3/4mpxuaeVzQpA+likXrgI+KXEwZGSJVePFn
	 TjWijHu+Um5YqPqLKytUPQskB26Q4L6D5GOdQlG5EMMNdZe/hOlEoiIUtFOAX1wXoderP
	 D4jdOY/ZBWLN8wW/nEVLtT1+BbGklGXrkfNVKRvJ466Em/F4CeCAWJg0hPQPW2z2OSPRu
	 nQB2q0QALphOFL2W8Ir8uHisGyA6ksYjregbvcS4T6fjJdnTT/Zi5aRg+OwLhyW+G9Mtq
	 xmNKM2UrcxMnXil4k9oaHCjioduIV1LqYQPzRw/7Hw927FAmBWzlvNPnayHzDKWew+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyV8Yzym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6DF606A324;
	Sun,  6 Dec 2026 21:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyV8Yzym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53E61F0092B;
	Sun,  6 Dec 2026 21:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592269;
	bh=K58lQ/MmQZDMvNtXDYCFN2O0eWpbAVwLb4u1wyKnseo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nyV8YzymrRZg6ma3vyP/Zm/5uw7Lo0tk6QVe+3Bz1OsEGKDm5tORYNYlvofvSMVqn
	 CUB0mznjACQkuDxZ15hk4pZ2BweiGu+XpHS0YhDBw9SjdJnQyUQbpw1UgA0QyjyuhG
	 0Bqtv7+CE9u4mzL+djdw8kJu7+SHLu++3CYNK/Po9vHB0Blb6QyMVCqdRg1elSTBfY
	 OmmuYmQaTlWq2DLusmcHt7dxK2mZy6Qdu2pg9gPjdSVD5HfgHS2VH8WVzD9S4DDoPs
	 z3CDqWtl0ld7osGBoc/XQ+pdQ1TmaXNSAVsSVjCsiNpvr6UOlC497OJxzwrxtvah1H
	 QJnyeHJa+pLRA==
From: Sasha Levin <sashal@kernel.org>
To: gregkh@linuxfoundation.org
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	kuba@kernel.org,
	linux-hams@vger.kernel.org,
	Bernard Pidoux <bernard.f6bvp@gmail.com>
Subject: Re: [stable request] ROSE memory-safety fixes for 7.0.y and earlier (merged out-of-tree in linux-netdev/mod-orphan)
Date: Sun,  6 Dec 2026 16:24:06 -0500
Message-ID: <2026-12-06-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAFAa3YDcY=0ot8sfXqOjPVJ1sCy=qCEErD6FV43meU8rpDvOEw@mail.gmail.com>
References: <CAFAa3YDcY=0ot8sfXqOjPVJ1sCy=qCEErD6FV43meU8rpDvOEw@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> - recvmsg() on a socket that is not connected looks at the skb at the
> head of the queue, and returns -ENOTCONN when it is empty or when
> skb->sk != sk, the test the *_destroy_socket() functions use.

The rose patch (3/3) drops the TCP_LISTEN test from the recvmsg guard, and
rose_recvmsg() doesn't take lock_sock(). So a recv() on a listener that races
accept() can pass the queue check, sleep in skb_recv_datagram() (a TCP_LISTEN
socket is allowed to wait there), and then dequeue the next Call Request. That
leaks the child socket and its backlog slot.

AX.25 (1/3) and NET/ROM (2/3) hold lock_sock() across the guard and the
dequeue, so they're fine.

Could you send a v4 that keeps the "sk->sk_state == TCP_LISTEN ||" term in the
rose guard, next to the head skb test? Fixing it in mod-orphan PR #111 first
would be best.

-- 
Thanks,
Sasha
