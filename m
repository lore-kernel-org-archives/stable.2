Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364563;
	b=zeqdfCdq+kNevTeN8FZgS4ZrnB51p0rGFChN/YoxxwAPkzdGgOmmv7w/bUb7qHqig9Vi
	 LC9nzxDHSar1DFt2ffBHkhT44NQduiaBEaczn5IjtMz8mBeZOdHVAPGoJ8NnmM+k4cBO7
	 4+mTXp1DgYphTSKnqfiV1lGbUGVSBqaQeFNxLpOM+z9Xb4W9TpV7rWCtJPNV1wQwG6lkC
	 rAtRZ5x1IKKJodTttt7lBU89COfDgcLiJmSDoEnKcsTXc/Zz/R/KiOB9jwrgZIsqfVAOo
	 gc8uQz+tlv878WDhgoptQX66EKGPaa6eAlcJhS+Ilb2Uf42rNBy3jF4BHswhVP+LRgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364563;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0mAo+ICMWVwu5ijgV4tZz2sN9KFXF/28BSwjcDpxIQc=;
	b=sa+WEYkMfZsqV3rlIpE7heCTPLQQ+UoOFxu02Bs9Zw/hYhDQzEcou0r6yIjeRf+aU/d5
	 zcOVznMiNUQVdkMoeYnbKRPt2t9HWOIKDIWmDY5gw/6AYl6FGBpMnstuPD21eS5DySYfc
	 wQmM1EbDVbZs55K/12zXYbXrsfNjb39WKITLWeWYt64WbRINxjM6357tfVt9VkZpIpn/v
	 3bGkc94jv6+Jj69IIXECpdyA0mrqLxO6dCGEpqnfFwbazF1yn87TLsIdZsn/h4NsAlUay
	 jvQlqcsqPjta1/ocOyt6MU26j/B+KMYjRn+6Kwuahkc4QDS+0gwWJosPxczoYgkjK9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqLzaEEb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 333FB606A31D;
	Tue, 15 Dec 2026 19:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqLzaEEb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3666C1F00936;
	Tue, 15 Dec 2026 19:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364563;
	bh=0mAo+ICMWVwu5ijgV4tZz2sN9KFXF/28BSwjcDpxIQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TqLzaEEbIvshI74zsQhqtsc6OZ/LEHEUbwXvjSW7gDZynCmDuZafObrNypSWylIIs
	 OvnFY9lTWojDgchvE+zYoQs6vk7oUm4CHfiyMZY22JBdFh5GOuXFwssAIBZ52EmN3w
	 Z2dzIU/eSBRmwiaKaJH1ZQgkG/ZdJNsCrEcXgZBZQ11dwlveDf0n6ZCptaqXrHBmsy
	 5Kq9cJrhbRpaTdt+kxPDxHUKpVZHC4uPLpkzhizVJxVZhHcajUpXrUY3sqQSMbf4dt
	 sIJR1QBNFW10U2DYYeHoZa64bKsZnHvlb8Hbit5TKgbRYlhLkU27WveGIsbl+lRw9M
	 CqSKNg5jeCn7Q==
Date: Tue, 15 Dec 2026 19:55:59 +0000
From: Simon Horman <horms@kernel.org>
To: Bin Luo <luob87709@gmail.com>
Cc: David Heidelberg <david@ixit.cz>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2] nfc: rawsock: serialize sock->state and dev read
 in rawsock_sendmsg()
Message-ID: <20261215195559.GX192805@horms.kernel.org>
References: <20261207065308.498-1-luob87709@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207065308.498-1-luob87709@gmail.com>

On Mon, Dec 07, 2026 at 02:53:08PM +0800, Bin Luo wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> rawsock_sendmsg() currently loads dev = nfc_rawsock(sk)->dev before
> checking sock->state != SS_CONNECTED, without holding lock_sock(sk) or
> using acquire/release ordering.
> 
> Meanwhile, rawsock_connect() sets nfc_rawsock(sk)->dev and transitions
> sock->state to SS_CONNECTED under lock_sock(sk).  If an unprivileged
> SOCK_SEQPACKET socket invokes connect() and sendmsg() concurrently on
> two threads, rawsock_sendmsg() can read dev == NULL, then observe
> sock->state == SS_CONNECTED and pass NULL into nfc_alloc_send_skb(),
> dereferencing dev->tx_headroom and crashing the kernel.
> 
> Discovered during Sashiko AI review of a related rawsock patch series
> and reproduced live in QEMU KVM on an unmodified kernel using
> /dev/virtual_nci without delay injection:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000590-0x0000000000000597]
>   RIP: 0010:nfc_alloc_send_skb+0x35/0x1b0
>   Call Trace:
>    rawsock_sendmsg+0x15b/0x4d0
>    __sys_sendto+0x36f/0x3c0
> 
> Acquire lock_sock(sk) around the sock->state check and dev load in
> rawsock_sendmsg() (matching llcp_sock_sendmsg()), releasing the socket
> lock before calling nfc_alloc_send_skb().
> 
> Verified fixed in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) across 400
> concurrent connect()/sendmsg() race iterations (0 Oops, 0 warnings) and
> tools/testing/selftests/nci/nci_dev (8/8 passed).
> 
> Fixes: 23b7869c0fd0 ("NFC: add the NFC socket raw protocol")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
> Changes in v2:
> - Resend with 8bit transfer encoding; v1 failed to apply because
>   quoted-printable mangled 'if (skb == NULL)' into 'if (skb = NULL)'.
>   No code changes from v1.

Reviewed-by: Simon Horman <horms@kernel.org>

