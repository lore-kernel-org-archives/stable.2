Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582800;
	b=4iRY68ZR67TZ/QLYFRTzvwUKvYWydd8cl7EJKLde0BXl6T894/YRExWGIFKcE7jGXRPk
	 vKIb/ezJViOjkMEQ/6zK1ixXDs8UQYwu++DWNnrYcPg2+TgAVbZov/BsHYcipE9cqvMbH
	 W4SptUX30Ite1zeQJxFhvU+Cik9IXxSo9uz1fxzwpsO+Vo7jmfRYCnMJxS/ttDlKsgkfJ
	 HeR3sa34LCEmcWMs1/+j7F7eYQkFRlgN4j20fZI2MsN1EkS7+8rWcHP/mx6nEGiMqrEKE
	 u5sZVmhh+OIDvngPrIhx9R38agayUdhhQ7rxgNVYjMsT7DJs/tXmeLmQhKUVBk0owCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582800;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rw55/0/tzUA2p89U051mVTPSTPrxZ0jUrADac+2w2Zk=;
	b=4n15OvTdzlOYTg9yb2EM605Pfv2koLTw2BkrQZscMwcGcB3Gez5pGnvZ02qS47NtNtfQ
	 jR0SUBIDJPIdQ7FDF85Y1ghNX41tb8VoSWiQjtwuEEn/0zRkcBoU9zBzSQ32ig4iK5bIo
	 dnTX29ZgC8MbDMiMfCtxmmntAHebQ7uIyByopski5hhmK+LO38Q2SncfbNTXP+w++sCq9
	 bKdDR3edMDpf56Hjn0iVP0wvWbZncXgj5JrR2RMFSFvVwgsLc1phjhXXnLnlswpfXU19e
	 V1fn/YynBcV93w40MToLVWKzYG+6vP93JViHPFnjH2/zYAU6eQ740ClPk76PmEavdXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aml47Qd0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2557C606A31F;
	Tue, 29 Dec 2026 22:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aml47Qd0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87C131F000D9;
	Tue, 29 Dec 2026 22:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798582799;
	bh=rw55/0/tzUA2p89U051mVTPSTPrxZ0jUrADac+2w2Zk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aml47Qd03EAe4R0bVhfBVIqKRP89eeTkIckLhJ7nyK+8RNw9t5UfMjZY2iAGG11Wx
	 ruNuK/FAyitbc3cTnua88QOvuStcFd+d4gKaGFfQWrfKk2l5BoqNxV04l9Nb0q+kCj
	 JO1xa21Hru3yKUyOFMRUO2970ZN8H7U1F2usUPJimjgPlz3M1GmyQu3Irj902E6iFt
	 jdVb1tD5coTUAPEaWbI4pkFwvDel3qaauzUYp7dO71wJTgOsRnDwV3fU4IuMGxqjVO
	 +nLCqQjPVzyuiscBZRqv0kxC0WsS+FvQwRBmaVImblX+DMVRjXNseSiC6v9jZA+gP0
	 MNobMnzNDgs7Q==
Date: Tue, 29 Dec 2026 14:19:58 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: David CARLIER <devnexen@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>, steffen.klassert@secunet.com,
 netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, horms@kernel.org, herbert@gondor.apana.org.au,
 ipsec@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH net] net: dst: release the child of an xfrm queueing
 bundle
Message-ID: <20261229141958.474bfe65@kernel.org>
In-Reply-To: <CA+XhMqzp-XkyNiWBbD3TbvbC7j=4J5KJ5ZmCRMLuc2FG2+c8vg@mail.gmail.com>
References: <20261218072605.64955-1-devnexen@gmail.com>
	<179770319285.3147.13571522478618520266@kernel.org>
	<willemb.26ccdb186d41b@google.com>
	<CA+XhMqzp-XkyNiWBbD3TbvbC7j=4J5KJ5ZmCRMLuc2FG2+c8vg@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 29 Dec 2026 20:32:29 +0000 David CARLIER wrote:
> Thanks for looking. I had a closer look and I think the bot is wrong
> here: it missed that unregistering loopback already does an
> rcu_barrier() in netdev_run_todo(), after the hold queue is purged and
> before ip6_route_net_exit(). So the bundles are long gone when the
> counter is freed.
> 
> I also tried it in a KASAN VM, tearing down 40 netns with IPv6 packets
> still queued. No splat, and every bundle was destroyed before the
> counter. Without the patch, all those routes leak.
> 
> Happy to send a v2 with this in the commit message if you prefer.

If you don't mind can you resubmit as is?
The bot is now supposed to pay attention to the list to some extent,
looks like your email has convinced it that the bug is not real.
Let's use this as an opportunity to test carrying such judgment
forward to the next revision.
