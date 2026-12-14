Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239286;
	b=pNnXs/CnRtdI7gzR497ngW7aN4GklHOmMrdvvPFhGv6zPUyVwB1MuOaKwQCE61xWx0IT
	 hndFIr1HWAvJ/8Ms4QSoIpyblxrj8tEU7rNXtRe6jrBjHplWjY8MPqt+iACLmRgzPjHu/
	 bn2FKAv+KkpQVkk8fZ9wLuLJI2WSqiY3XG+vJDPxJmlBzC7Dzm8acbdWIEzTZZhQzE5Ou
	 JmJBsNKeEQ7yUIY5VErL5BOzQ4RgxyQPbhNDVvGKk0vH4/mFgYOEd71MiGvXYBViZAZp3
	 04yZoMf1rwL+j8KD0Jnhkl4S8mo2CvvhWwtx96nrXbnwW5wVpnIxpjQ7lnIXSpbtwlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239286;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4asDsSNHTf6N736m4fREK09UJESSB05RNUOZCZmgUQc=;
	b=jXwxJzlh9t39P9EyiU01D8bI0WznYYuBgz6GAOyojpr9+8McwI4i+E0kgO+3hv/jNR/O
	 IDcnX/E52jgHl4FaU8SsbHBDVROKR0OpI5RQyNGz2ABcg0cH7tBzul4cJE20ePwCy3cGx
	 lucv8eqm/MWP4CjUqGfZig5Etx0jarN8JdurtdE9DD36n68CZoSX1lfDUOYkKdf1bvo9q
	 DX5dIgGoKJd1Agd6kUW9P3oh/FqOGA2YkWIRYrakx44VNFGDejD0pU7eA9+OIk16WIz/1
	 fc8QG2uwKVBy36iVqvPj9zoICrVho7qViNzDxupgy+Mg8efYVHzfFEo16d6yeiFI8/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOSQxSr2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4681A6074A9C;
	Mon, 14 Dec 2026 09:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOSQxSr2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BCEE1F02803;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=4asDsSNHTf6N736m4fREK09UJESSB05RNUOZCZmgUQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lOSQxSr2izTA62USA3iqUBSrunx57nch9BpxsXSA3RhmNQ/BTWC8qw+Wb3U19bt+j
	 kK/Go7D9T1plRosMnUtj+TpQBgtB2KOOFVXyxo0T80wI8IYjYauLLRzac22S5Cd4OJ
	 IB1vCPpeNsolmwBxAmbTaI8h9+2V2Ol2bsP5oHf9RtUNwepWHgArYQMYeT+AWQ0H12
	 kCiLIlo9PySwwLN8X/S0UnnZT0K+saymhXbgUv3D9+ebV7QytgaoG1vDyuURRttIku
	 bxNVKFj7OwZmTltZLpfvtPERtJTGiBxDJH2e4UwJhe0y0hQs1MWReQSY4lNcdVOflZ
	 KP6/AMiZb8BiQ==
Date: Mon, 14 Dec 2026 10:08:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Srinivas Neeli <srinivas.neeli@amd.com>, Marek Vasut <marex@nabladev.com>, 
	Michal Simek <michal.simek@amd.com>, Vinod Koul <vkoul@kernel.org>, 
	Suraj Gupta <suraj.gupta2@amd.com>, dmaengine@vger.kernel.org, Alex Bereza <alex@bereza.email>, 
	Frank Li <Frank.Li@kernel.org>, Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
	linux-arm-kernel@lists.infradead.org, Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Subject: Re: [PATCH] dmaengine: xilinx_dma: request channel IRQ after channel
 setup
Message-ID: <20261214-nippy-aggressive-porcupine-07d6d3@quoll>
References: <20261211150211.1670341-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211150211.1670341-1-yuanfuxie@stu.pku.edu.cn>


On Fri, 11 Dec 2026 23:02:07 +0800, Yuanfu Xie wrote:
> xilinx_dma_chan_probe() registers the channel interrupt handler with
> request_irq() before chan->start_transfer is assigned and before the
> channel tasklet is set up: request_irq() is at
> drivers/dma/xilinx/xilinx_dma.c:3133, the start_transfer assignments
> at :3141-3150 and tasklet_setup() at :3165 (master b83b037f934e).
> From the moment request_irq() returns, xilinx_dma_irq_handler() can
> run concurrently with the rest of the probe. If the DMA status
> register reports a pending interrupt, for example leftover status
> bits on a device after reset, the handler takes the FRM_CNT/DLY_CNT
> branch and calls chan->start_transfer(chan) (:2036). That pointer is
> still NULL at this point, because the channel is allocated with
> devm_kzalloc(), so this is a NULL function pointer call in hard
> interrupt context and it crashes the kernel.
> 
> Trace from a v7.3 KASAN test kernel with an unmodified xilinx_dma
> module, on a synthesized platform device; the test environment
> preloaded the channel status register with a pending IRQ bit, held
> the probe thread for 3 s right after request_irq() with a kretprobe
> and raised the interrupt in that window, as a device with leftover
> status bits would:
> 
>  BUG: kernel NULL pointer dereference, address: 0000000000000000
>  #PF: supervisor instruction fetch in kernel mode
>  Oops: Oops: 0010 [#1] SMP KASAN NOPTI
>  CPU: 1 UID: 0 PID: 87 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  RIP: 0010:0x0
>  Call Trace:
>   <IRQ>
>   xilinx_dma_irq_handler+0x25c/0x270 [xilinx_dma]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_level_irq+0x120/0x250
>   </IRQ>
> 
> On a real device the same crash happens whenever the interrupt fires
> in this window while the status register carries an IRQ bit.
> 
> Move the request_irq() block after the start_transfer assignments and
> tasklet_setup(), so the handler is registered only once the state it
> uses is ready. The code between the old and the new position has no
> failure exits, so the resource state at every existing failure path
> is unchanged.
> 
> Fixes: c0bba3a99f07 ("dmaengine: vdma: Add Support for Xilinx AXI Direct Memory Access Engine")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/dma/xilinx/xilinx_dma.c | 22 +++++++++++-----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> xilinx_dma module built from an unmodified v7.3 source: a test environment
> synthesized the platform device, preloaded the channel status register with
> a pending IRQ bit, held the probe thread for 3 s right after request_irq()
> with a kretprobe and raised the interrupt in that window, producing the
> crash above in 3/3 runs.  With this patch applied the same test gave no
> oops in 1/1 run and the probe ran to completion; there are no new compiler
> warnings with W=1, and checkpatch --strict is clean on master b83b037f934e.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




