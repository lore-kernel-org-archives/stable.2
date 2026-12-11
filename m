Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006631;
	b=L9KPEYRHTK6E+Kfly7gDCbpJ/sUuCqVzUcSDchHeSTZcwY6m7j+sWTXLpaCkSLjsOFGV
	 TKOqcogPkhXIKfvW7PLOKH5Xtth21r8JgzO/5vU854It0uUso7hWzNgJaKdS2pIR+IUVh
	 XCnUO1d6SfnjIkjX3tEezuAkEZM/S+yYvpi3M/URuVKBPn2ElwL+PiUoERu/rVNuUlsAb
	 M13rsrcKeff7f0Th0746mdl93XfnJFcrUdX4SiAXV2THD8i87wqi4ncIkK0M3ylnQwxeC
	 GgEc9xJsSsKGfev5LAiPN0vE91bcNk1pX85zaOscJaKgLzNy3l0w6zz45XfcfwMXDrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006631;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kFl3USWeiSdeLyfPpd6EGndueVRBPKfW//8QgfHEqfE=;
	b=V+2vfrqvq9/90bvzBaJ4tjetAg5HtmFBt4lYwHnYj132CeAozzM+l64YsCxxdGU3eWRW
	 IJW0FFwwQwg1SRnJxUNK3RGqa1C61naqZxsYA5psaj7/iDbvm0rBazNiy5ZZuq8d8MuMI
	 O56WSF+Qsp1f1TQS+juZ7NiZiRVPQb3Gkjw2/bmeHu37OFSJ+KbWtN9SGAKVoiZ18rVHB
	 QRhIA1gT5irVAvcrrOrTMRmzE6nzD5siosaDTKan+rRGPHkwpN9BLW6KumsiDhcSR3qyo
	 5uxBqQVedjmLssvIilEMClmgGR0dk34/NOV7uRNQ2sRvlf9MekABvoZNoHOKMvkfPFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aPJ85gdQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFDC606A31A;
	Fri, 11 Dec 2026 16:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aPJ85gdQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418151F01563;
	Fri, 11 Dec 2026 16:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797006630;
	bh=kFl3USWeiSdeLyfPpd6EGndueVRBPKfW//8QgfHEqfE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aPJ85gdQqR/d9faNZC9xJGzWvfWBbCDx5mx4CmY39c28BQY5eZr/FyoUx43u+SRqh
	 nwNEHCobjbm16nF8D0Wl0IjrIZlfRnsi56fBz4LNL7qVBboorHUmDML6fqLfolHcV0
	 nfgbmxCzhKJ3bbKiD5os9KRRbLTTLa2+e6f2FTPo=
Date: Fri, 11 Dec 2026 17:30:28 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Mathias Nyman <mathias.nyman@linux.intel.com>
Cc: linux-usb@vger.kernel.org, Matthew Boyle <mcboyle1865@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH 05/12] xhci: dbc: advance transfer ring dequeue pointer
Message-ID: <2026121110-clubbed-vintage-78a4@gregkh>
References: <20261211160854.1094953-1-mathias.nyman@linux.intel.com>
 <20261211160854.1094953-6-mathias.nyman@linux.intel.com>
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
In-Reply-To: <20261211160854.1094953-6-mathias.nyman@linux.intel.com>

On Fri, Dec 11, 2026 at 06:08:47PM +0200, Mathias Nyman wrote:
> Commit 7ee645963075 ("usb: xhci: remove legacy 'num_trbs_free'
> tracking") removed ring->num_trbs_free and switched
> xhci_dbc_queue_bulk_tx() to xhci_num_trbs_free(ring), which computes
> free space from ring->enqueue and ring->dequeue.
> 
> However, DbC transfer rings never updated ring->dequeue on transfer
> completion; previously only ring->num_trbs_free was incremented in
> dbc_handle_xfer_event(). As a result, ring->dequeue remains stuck at
> the start of the single-segment ring while ring->enqueue advances.
> After exactly 254 TRBs (254 * 1024 B = 260,096 B on a 256-TRB segment
> with one link TRB and the xhci_num_trbs_free(ring) <= num_trbs guard),
> xhci_num_trbs_free() drops to 1 and every subsequent bulk transfer
> fails permanently with -EBUSY ("failed to queue trbs").
> 
> Set the ring dequeue pointer on every transfer event where the event
> trb pointer matches a transfer request.
> 
> Issue was originally reported and solved by Matthew Boyle by incrementing
> the dequeue pointer on transfer events, just like xhci core does.
> This patch is based on his work, but chose to set the dequeue directly
> based on the trb pointer in the transfer event.
> 
> Reported-by: Matthew Boyle <mcboyle1865@gmail.com>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222348
> Fixes: 7ee645963075 ("usb: xhci: remove legacy 'num_trbs_free' tracking")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
> ---
>  drivers/usb/host/xhci-dbgcap.c | 1 +
>  drivers/usb/host/xhci-ring.c   | 6 +++---
>  drivers/usb/host/xhci.h        | 2 ++
>  3 files changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/usb/host/xhci-dbgcap.c b/drivers/usb/host/xhci-dbgcap.c
> index 48ee6a4f9e1c..60ab1cb9a182 100644
> --- a/drivers/usb/host/xhci-dbgcap.c
> +++ b/drivers/usb/host/xhci-dbgcap.c
> @@ -835,6 +835,7 @@ static void dbc_handle_xfer_event(struct xhci_dbc *dbc, union xhci_trb *event)
>  	/* Match the pending request: */
>  	list_for_each_entry(r, &dep->list_pending, list_pending) {
>  		if (r->trb_dma == event->trans_event.buffer) {
> +			ring->dequeue = xhci_dma_to_trb(ring->deq_seg, r->trb_dma, &ring->deq_seg);
>  			req = r;
>  			break;
>  		}
> diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
> index 7ccd89a4b995..dfc89a480ec0 100644
> --- a/drivers/usb/host/xhci-ring.c
> +++ b/drivers/usb/host/xhci-ring.c
> @@ -85,9 +85,9 @@ dma_addr_t xhci_trb_virt_to_dma(struct xhci_segment *seg,
>  	return seg->dma + (segment_offset * sizeof(*trb));
>  }
>  
> -static union xhci_trb *xhci_dma_to_trb(struct xhci_segment *start_seg,
> -				       dma_addr_t dma,
> -				       struct xhci_segment **match_seg)
> +union xhci_trb *xhci_dma_to_trb(struct xhci_segment *start_seg,
> +				dma_addr_t dma,
> +				struct xhci_segment **match_seg)
>  {
>  	struct xhci_segment *seg;
>  
> diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
> index 89a5daff9401..8e35742f3754 100644
> --- a/drivers/usb/host/xhci.h
> +++ b/drivers/usb/host/xhci.h
> @@ -1966,6 +1966,8 @@ void xhci_cleanup_command_queue(struct xhci_hcd *xhci);
>  void inc_deq(struct xhci_hcd *xhci, struct xhci_ring *ring);
>  unsigned int count_trbs(u64 addr, u64 len);
>  unsigned int xhci_num_trbs_free(struct xhci_ring *ring);
> +union xhci_trb *xhci_dma_to_trb(struct xhci_segment *start_seg, dma_addr_t dma,
> +				struct xhci_segment **match_seg);
>  void xhci_process_cancelled_tds(struct xhci_hcd *xhci, struct xhci_virt_ep *ep);
>  void xhci_update_erst_dequeue(struct xhci_hcd *xhci,
>  			      struct xhci_interrupter *ir,
> -- 
> 2.43.0
> 
> 

This patch did not apply.  Can you rebase on my usb-testing branch and
resend this one?

thanks,

greg k-h
