Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798135783;
	b=YH+co9cLH3mll9tqyX2/EC1z5tKGOwMmNQWYqXqFedBtTuk0mcYzjoRqtlOoOulGc4GO
	 ZlS+2sT25tkGNDvyiqCEUFVYHfjYQKzX9a8G26TfM9yE1yn2Ajo1cxvLDPcr4YTqG+5Pd
	 5mSojZHp7GGg84/6PPVjqYqksGS1WoTl7mmlXcj8xCLKuy6b/WtSoNYoCndK6NuuojlLz
	 gw8B+yKovGa4nuvrZhMf5mlRnn3znXy3vrPcspm2M8rJWXbyansoy9htB1PinssqZJF5B
	 8HHfjWz0JAx3gJZfwiAIgnR80Ip6xQl/nCw8pceN5Y85+PhbMK1nU31yQ+NhqXwZorw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135783;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MZgHMorfbC22AUI2fnLcsbkH7iQLnFyhiFVaMF4xzT0=;
	b=AU5C9oE6s2618j+hlEkOYyoQPwzPrBG6KtOLEvRfhxZfyxUVYsngRUAtf+oTA7E7pzOa
	 g4sNSra8/sZOw8lCcoWo4AaZYIE41IPLh59p76aQH/A0Ed3ts+8n0LHfONS60dM8KsCQA
	 i6ke2iy4WvD0sGGQl2ExCPQfqyCLTbgp8p/2ClBbPIcRFszdo+qEXxjgWYtKcYR2xOj2p
	 KpOC7bnnXBr96xaO9OJKBmNGxOqmCe/sbtKdHs/JFb0Dtonqh2KnyZJ4RitBfnTZ6XMPm
	 OoNyXZO35Ig1nLb5KQbN8H15TRO5tBoCJfGoLcdkrhASeMSqkX50YtbgMUtuEAuf5+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZMBGOfn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F19606A322;
	Thu, 24 Dec 2026 18:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZMBGOfn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B2571F000DA;
	Thu, 24 Dec 2026 18:09:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798135783;
	bh=MZgHMorfbC22AUI2fnLcsbkH7iQLnFyhiFVaMF4xzT0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PZMBGOfnhkahN/Eu4etJnFaPoWSPoWD8dvUoJ7NMG+BPdlOyJAsSTMZYAdJwux49V
	 GnzUrGqI+dZYFFAtxQmG3Q8av8hh3WWrQHzrjf0S9iEBHtNebmbhPTCqHN0BRqfICR
	 L+ft3OCZhCjA2Tq3yQVlCo9qJRWCE9hmW3saH4CrRLLwa4PHtnDjHGC4fnM3nQsvu5
	 4NNYtzukVZ5jwT5TC3AfmRdFkli0kFnFMcJMuhEfn0SfvP/LUUr3g3UWz1APfF8Zyf
	 7eP8RxTcjVvBUH2zQ6PyyJlfIz4oYEPXfrvRTGsHYpV/iU52lPynmnXX0JMXAlC5Sk
	 +WAKzU0uzOTCw==
Date: Thu, 24 Dec 2026 19:09:39 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: siddarth@nexthop.ai
Cc: Michal Simek <michal.simek@amd.com>, 
	linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] i2c: xiic: don't fail a read whose data is already in
 the RX FIFO
Message-ID: <ay1fzk3dZKRPTqN7@zenone.zhora.eu>
References: <20261005-i2c-xiic-rx-fifo-v1-1-0177ac5f72d7@nexthop.ai>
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
In-Reply-To: <20261005-i2c-xiic-rx-fifo-v1-1-0177ac5f72d7@nexthop.ai>

Hi Siddarth,

On Mon, Oct 05, 2026 at 06:50:57PM +0000, Siddarth Chilukuri via B4 Relay wrote:
> From: Siddarth Chilukuri <siddarth@nexthop.ai>
> 
> When the controller is the master receiver, TX_ERROR is set once the
> core has NACKed the last byte ("transmit complete" in PG090). We have
> seen xiic_process() run with TX_ERROR set but RX_FULL not yet set,
> while the RX FIFO already holds all of the remaining bytes of the
> message.
> 
> xiic_process() treats TX_ERROR without RX_FULL as an error, so in this
> case it reinitializes the core, the data in the FIFO is lost, and the
> read returns -EIO even though it finished on the bus. The next read on
> the same adapter can also return stale data without reporting an error.
> 
> Fix this by checking the RX FIFO in the error path. If the message is
> a read, there was no arbitration loss, and the FIFO has all of the
> remaining bytes, handle it the same way as RX_FULL and complete the
> message. Since IISR is toggle-on-write, only clear RX_FULL if it was
> actually set.
> 
> We found this on a system with several AXI IIC controllers in one PCIe
> FPGA that share an interrupt. It only happens when at least two
> controllers are busy at the same time. With 12 QSFP-DD modules being
> read in parallel for 480 seconds, the failures went from 2083 -EIO and
> 1158 reads with wrong data (out of 11.2M reads) to none.
> 
> Fixes: e1d5b6598cdc ("i2c: Add support for Xilinx XPS IIC Bus Interface")
> Cc: stable@vger.kernel.org
> Signed-off-by: Siddarth Chilukuri <siddarth@nexthop.ai>

pushed to i2c/i2c.

Thanks,
Andi
