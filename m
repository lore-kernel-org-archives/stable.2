Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096407;
	b=g3FfCFSB8f60IOPDrNyUBh4MvutacbR6BU61S2yKzocWwh+JBfvRvi9hNwFP1RqG4EWS
	 r/j9my32k0CMxxA48irs9txxl0qY9Xb539UR6DJbAc5S6qNthX0kvlarqbT7aRVhEBfuy
	 4uC9Wo6Q7CxSBCm2lTlbyKBZZlBBV3Fg1JePt4WeE0sshzDSJh+KHKv5EBJ9pensJpvFQ
	 GyDBryBav3XILJXUSWKRdo8Ia6QnU8zDTj2x+vaMxfkZQ/t6zYdrIBQn85PirxTvIOGwu
	 6pzNPMN8HMCuN1If3Gi3fR9OckA9n+vijj2uS+J2XTHgqv+95hMChaAkfnC4KcRUk1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jPAC5Q4eU3XuBYev5i7rZNWgfomO8lI/ORMwbaju2wk=;
	b=4bfueigvuubj2eY9SHI4uCRPWFMkucNWSRNLvBvs6LZtzE+LSzCcif/55JKgXnUARS8A
	 516iW5pHWl8ckwcXamUiwqU57lgrs8FdJcQemdL3yEkv1ksjLyDuLsTi06h/KRXqRAMSE
	 dYcOBia2shPzMFFspeDeL6VMaRpIUA9ZQgz3wgxMw0ouxlcMTnDSv1tMmCxeXJ7RDD6PF
	 TNpImBCvJGjuVz2uaFpWWgmj5UjOHTGJS/2XdthzsRJHR4gJq8ZwRvaItyMcGAfOmjDqD
	 EOjhjgfSgahdlfIwxHov+xI/GIonOxmjb3Pl+ueGGfDzdH3AfuY6cFF50WbGDWYoFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrjZqRsk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C57606A325;
	Tue,  1 Dec 2026 03:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrjZqRsk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 400071F00897;
	Tue,  1 Dec 2026 03:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096407;
	bh=jPAC5Q4eU3XuBYev5i7rZNWgfomO8lI/ORMwbaju2wk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PrjZqRskvQCY50osQB0g0scbaR4NanOM25S7hjE8CMXWUF4hx6ZgfN58Hrqs0LbUh
	 HxnzeURZ4zpX/n/qwbvymPLUwpHolo+BMgFMjnyzoX3iokx73MoS5m0hG6km/3af/M
	 sdtHKZVoxwM815ZcPfT+jGE0IFI9cbRfCgkkC9u1H74lpImIhfXGU87YyDk7TomKn3
	 4jZ1/h+nDyoTUNbfELefEyAtHHSpNKcDYWet5Y1Y7sLU6DRI7oQBw9VI8X1IEhm0Q/
	 XIiGfz/j4LSOaWFJg627byw/hODHnFWgASShZAYVIRna1/jBHo8h61PjkelRqXkNhn
	 iHj4TRse2JrrQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346C538068C0;
	Tue,  1 Dec 2026 03:40:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net v2 0/4] net: skbuff: limit pagecache folio refcount
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609640601.4171832.16303975894572080434.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:40:06 +0000
References: <20261126-skb_refcount_overflow-v2-0-a6f600a5634a@kernel.org>
In-Reply-To: <20261126-skb_refcount_overflow-v2-0-a6f600a5634a@kernel.org>
To: David Hildenbrand (Arm) <david@kernel.org>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, sdf.kernel@gmail.com, willemb@google.com,
 horms@kernel.org, akpm@linux-foundation.org, kas@kernel.org,
 songliubraving@fb.com, hannes@cmpxchg.org, riel@surriel.com,
 willy@infradead.org, ncardwell@google.com, kuniyu@google.com,
 pfalcato@suse.de, cel@kernel.org, jlayton@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, stable@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 22:18:36 +0100 you wrote:
> Hi,
> 
> This is v2 of the remaining folio refcount overflow fixes that should go
> through the net tree, ideally soon. They address the known cases where
> networking can still overflow the folio refcount by taking unbounded
> references.
> 
> [...]

Here is the summary with links:
  - [net,v2,1/4] net: skbuff: limit folio refcount when copying skb frag references
    https://git.kernel.org/netdev/net/c/ee5c8fcd0263
  - [net,v2,2/4] net: skbuff: limit folio refcount when rearranging skb frags
    https://git.kernel.org/netdev/net/c/c4c0e59c6b75
  - [net,v2,3/4] net: skbuff: limit folio refcount when splicing pages into skbs
    https://git.kernel.org/netdev/net/c/7cdb6670b716
  - [net,v2,4/4] net: skbuff: limit folio refcount when splicing from sockets
    https://git.kernel.org/netdev/net/c/ee511454c59b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


