Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302622;
	b=ud6A/v3w2rW8HGWsFzQT5nmuF37mwYdOc3XrzHcHml+i1E/PQ1A722ZiPh/1YY5bwy1H
	 zWHNjJmJY/tyB72JY6Sta3JIHjJcLIdqN0kEqAyArqzrzR+3dsNTo7QryHqAksTF0s9kD
	 T1Bp6oahNZL2sHd7aFQ0VIAszF4egNCt5E4W1Q/ovxBVAIjEfMS1Ug46CZVXGkRcVdEId
	 QnNTfrtUnAdxfW7LrlAEMJG5LtszcydNrMQL1qtIWBrX5Iq9uOBO9QdbWu9MU6uhPP+gc
	 ABTM73F3XgbQdSDNqKs8VjL6ls5n3mmQy2pcmkhHO32iO/dB42k5/qgHKi4vUhSZoCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302622;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=rqneCGsfZnv83kMNeoFdaALIt0EKLNlvPKqudpE0R9M=;
	b=bDJ/GUYLxYlVO49HWnlbVBzqLkwokh4dTkl43i2w1whBpXYIZclBEuT6WRZrcM6FD2sB
	 aITjSZqqVK32qP9H0VIw0hB0l5VmYbFX/xO6ps1QWap4pGix/tKbpElYZqi6pTdEMYmXK
	 w0xOmLDbP/ABwDSDxClbTEMup4JNNjsQAU24F15t02WqXDofM9tzZgmJvVdW0qFcICm+g
	 Ka57ExtuzTFoV3/LZlTwttBYnllwpDsnFfO4TB0QWuXDvf3S1Eo7n5fKl0aKjBiFdmyhI
	 meqQ6J28CV4CUV6+bEbTJdBOU0FD9dkys8RpGavUfYcpXn+vOBjfTmc0H+QUwpieCnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pN5aKMj3;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C83606A321
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 16:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C83606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=pN5aKMj3
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 71BB71A1C43;
	Sat, 26 Dec 2026 16:30:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1C26D608A6;
	Sat, 26 Dec 2026 16:30:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 22C6311550051;
	Sat, 26 Dec 2026 17:30:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798302604; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=rqneCGsfZnv83kMNeoFdaALIt0EKLNlvPKqudpE0R9M=;
	b=pN5aKMj3FP3lvQXwewIsqQh9g55mhLEciqJe08hGunKVvnfv/RBW8oZBFVR70yQM16N5rP
	IXZIo+0qsmWunvkdPwx49XNgXnXlzVLtR2/N42czXItMklSkgxuB6DngtQFhTe3ChJ1b6T
	BuzrU747lYBUXClRYQgy2JNR58YnnvNvJcg+uEXMnxhrh8hdLn0S8cX0qqfQ2PJrytznj5
	7UURakctYVGpq175MGkuBUSBnn7epYAoiW0/blkLnJodMnq1Y432PbIQqN6tKyFC2jvfmG
	FUmmV2dqtsqHUYoNjgVo/K5H5oq5pt2mA6Ypn10COHfhSbGtN2uO7O8PGqAD0g==
Date: Sat, 26 Dec 2026 17:30:00 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Jimmy Chen <chunchichen@linux.microsoft.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org, Jeremy Kerr <jk@codeconstruct.com.au>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>,
	Shubham Patil <shubhamsanjay.patil@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>,
	Thara Gopinath <tgopinath@linux.microsoft.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] i3c: dw: Do not complete a transfer on an IBI-only
 interrupt
Message-ID: <202612261630003f449448@mail.local>
References: <20261218054744.358196-1-chunchichen@linux.microsoft.com>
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
In-Reply-To: <20261218054744.358196-1-chunchichen@linux.microsoft.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello,


On 18/12/2026 13:47:44+0800, Jimmy Chen wrote:
> dw_i3c_master_irq_handler() calls dw_i3c_master_end_xfer_locked() for
> every interrupt that is enabled in INTR_STATUS_EN. Before IBI support
> was added only RESP_READY and TRANSFER_ERR were enabled, so every call
> was backed by a response. Since then INTR_IBI_THLD_STAT is enabled as
> well, and an IBI that arrives while a transfer is in flight also reaches
> dw_i3c_master_end_xfer_locked(), with no response queued yet.
> 
> dw_i3c_master_end_xfer_locked() does not check that a response is
> present. It completes the current transfer with success and starts the
> next queued one. The response of the first transfer then arrives while
> the second one is current (every transfer uses a single command, so both
> use TID 0) and is consumed as the second transfer's response. The second
> transfer completes with no data, and its real response and RX data are
> left in the FIFOs with no current transfer, which keeps RESP_READY
> asserted.
> 
> This was observed on a downstream 6.6 based kernel as a write
> immediately followed by an IBI and a 65 byte read: the read returned
> zero bytes, and the controller then raised RESP_READY at a rate of
> roughly 230k interrupts per second until the CPU reported a soft lockup.
> 
> Only call dw_i3c_master_end_xfer_locked() for the interrupts that report
> a transfer result, RESP_READY and TRANSFER_ERR. IBI handling is
> unchanged.
> 
> Fixes: e389b1d72a62 ("i3c: dw: Add support for in-band interrupts")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jimmy Chen <chunchichen@linux.microsoft.com>
> ---
>  drivers/i3c/master/dw-i3c-master.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
> index 34aa8f8e1..566090ac6 100644
> --- a/drivers/i3c/master/dw-i3c-master.c
> +++ b/drivers/i3c/master/dw-i3c-master.c
> @@ -1527,7 +1527,9 @@ static irqreturn_t dw_i3c_master_irq_handler(int irq, void *dev_id)
>  	}
>  
>  	spin_lock(&master->xferqueue.lock);
> -	dw_i3c_master_end_xfer_locked(master, status);
> +	/* An IBI interrupt alone is not a command completion. */
> +	if (status & INTR_MASTER_MASK)
> +		dw_i3c_master_end_xfer_locked(master, status);
>  	if (status & INTR_TRANSFER_ERR_STAT)
>  		writel(INTR_TRANSFER_ERR_STAT, master->regs + INTR_STATUS);
>  	spin_unlock(&master->xferqueue.lock);

This doesn't apply cleanly on my tree, please rebase.

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
