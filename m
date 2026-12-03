Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295903;
	b=cupM0+asiyU6YW9q4nf5+oV080jeyc37Bh8oyqpgghig6PGcHk+xDxzrjRI0FEaudYTP
	 Nf37pWj9tFDA8vQh9v8u1Jp+zzxyKu4H155ePxEcJDC+SIj1x8Sn3EXYCrG/aV9toZjst
	 i66R40y8SZO0z0qJdYoTX873j2Zxo5kDUcuIKyo4dcEpFfiPBzCqxT9Ea0m3ps37kXp2B
	 an2BqWrxM1rJLjjMGJJGQTUtHRN9Apegu54+dHybWU9vUR1F8u8unQGB12hhRBwEHd4qX
	 zcBD4lrop4j8REO4gPgR2+nAZcpBYqCVTdxnnrgOya4CJ6L1ImPc3Iy+DboXz5FaWTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Zuqn66/ASYPi1NMVcP61CLtWRlPgSuHFChqgZJ7Afe4=;
	b=2rCSknNY+Pv7xxq+EKszDGA8dxwsdohcoE5EFEU+nK6IPkTmi9LOp7rnkZbKmhqYE2RQ
	 fhdb+B9L/mYbDTgbD+OWuYVXdfQcxD4RyRniYe/u5SE9ln5JWeoSUJbRPM1IGfljY784N
	 bz8oYlVvjjhPB8MqL0noe2uiGiEhKpty0n9O71Xqlt/HPYPrEB5Chq1/0mfhEK3dPRBCL
	 9s3jr1uB9nKKU+YM0QGpb1CXqwnTku6zYOUzG6w5kumB02/Y2lh7+6pBw/6TET5LQCF9q
	 6mrp8VQDq/NXgHpwVFdt9hu4reT88uZeQ1pbyoSdVXHXdW4AeMo4BgkJzJyZl+xl1qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psAbt0zS;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4206E606A32D
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 11:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4206E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psAbt0zS
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so117154225e9.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 03:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295902; x=1796900702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zuqn66/ASYPi1NMVcP61CLtWRlPgSuHFChqgZJ7Afe4=;
        b=psAbt0zSEgX+Qjvvp6bBtiCcJB89v8o8Sx0nf00agNpXcKRmBhhLvkfHoExWsDWHX/
         /TGeFIkhKYSmy+Y2YRsVPHfjxn7SKwr9XfJ4ang98dWLqN6lcR8Tx0YxFWkrng6ltHEn
         D5HUz4bD+uKLeqJcyht6lUb7fZAr787QO52tR5bNAFq2z1uDla4xci28qQMr19ykSfDl
         cZf2deq3f0jMK4bMPswrLhRBOKjixYeRpoi6AkF5ymY90yXID/MEFDBH5ezQO5E8w0Vv
         VJNQD2TC//fT7LxlkA58YwQVJoFdsLKlFyJ0gR/CgToMIywx1E3kt3xgRNekVdCK0fm8
         jpKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295902; x=1796900702;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zuqn66/ASYPi1NMVcP61CLtWRlPgSuHFChqgZJ7Afe4=;
        b=k1hDszMnMl/4kjwHZN1FDWWT5pdFi/S7AApWlBu++y7Qe93XVHDFUGraq6xEHVAGDY
         hW+Rne/qM5/ag2Xywv8/2ogCBZcn43E+rUKQEnbKm0cRFaKQB2RUSWkEIky3ezGD5K4m
         VunEXFk+E2WRnKcpmHQ/g3qJp9/0zhw9wd+T6uGDlgitslFoxsbIzrJDuaEu820yik96
         NzAwz2jtpElCQD9KtdOlMTFsTrw6J/KHA1PyIxWna3EEFZfNYAPqJRmnJsSQPpF+/3GI
         RckfRIqZQZxYs36sGMptSlgcm60pVH02LB+ac7cZESp7KYXV5tvvfUMdWeCrtrIVpUWP
         WfDA==
X-Forwarded-Encrypted: i=1; AL+hErFZWe8SuKfHwKcAaWD75k6AwPTVAEClnNP/UBnNfINgz5t2oh40cjkKA0OlqVFh7kMCeh+NkXU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bqj5TKpL5TvfwODPbMBofradWGJfdK7GwWAY1DLsd53Tk9Jif
	zNGA994CUtqNZiuAL5yM7yew1BVnyfx3CsT/Ozrfcn69AnQXKb4TgW+c
X-Gm-Gg: AZFdTZdCAVGUBZIBVJnmk8x8NADX7jeA624GurRuYFVqeszkZMLn8pVEbXhvWSHAwi0
	/375/fYnc5MNO1UVB3MrA6Ff+BnlCPMFl7gVxaPZH+O8lAFemAO4dl0wlo3VgaeyNZgrdJ/dv5F
	hJSBSPchwOk/pXnpBIP9WfrV9KcMYtOhYlf3OEj8nZl5zisxGE34b4pgrl5yP9h3N/IZ3E1ItCm
	trbvP97eHDc1mGViOU5gi1Ejw2us9kc9TZjkQbk2Z+zok1ilZFhpr2U5425b76zA7F/1PM8OYkg
	kGEK5FBvJOzHrS+rKi5DHnrlBeRPV+w9hTMHyicg+3jfzt9SRhmmjUQhKHsif4PmF23bwKMSNs7
	ZAA7bOq/cAh7bmDeQhGSbEpCkgVUniS4GH7uQhftOzMHk6bCLa5QrjkOdwIFSbxjEAF4VqoLOjP
	cguekEnoBTZ3C09DqH66ewtbQ2UlrqonN4XFAnF3AXC1kajC2fdbZyRtsAx4hsF9BCa34XspP4b
	bwr7ISv6utOMdiyr9fUrJD34sDvYIU6iFoK6IoyzfhqT6f0dD2b5oRg4cOvF/3FGLmW1vOKzSbU
	0qxG2mxd5ZHeMjqhgNuU0FJuBZK5l5xmgIn0
X-Received: by 2002:a05:600c:3b0e:b0:4a1:efba:511 with SMTP id 5b1f17b1804b1-4bb8882508emr896715525e9.35.1796295901574;
        Thu, 03 Dec 2026 03:05:01 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm100752235e9.0.2026.12.03.03.05.00
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 03 Dec 2026 03:05:01 -0800 (PST)
Date: Thu, 3 Dec 2026 12:05:04 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Mathias Nyman <mathias.nyman@linux.intel.com>
Cc: matthew Boyle <mcboyle1865@gmail.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Niklas Neronin
 <niklas.neronin@linux.intel.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] usb: xhci: dbc: advance transfer ring dequeue pointer
 on completion
Message-ID: <20261203120504.59ff2fca.michal.pecio@gmail.com>
In-Reply-To: <beafce26-aeb4-4d69-ae9f-74510d603d3e@linux.intel.com>
References: <CAD858L_rFUTS_63uBFb=HytY+U1DKSVtNTttKqXWSPf0Ba4TRA@mail.gmail.com>
	<CAD858L_iB6zkTXk4czOfen3+PbGc2VjBNHio4y42L0k73vk0Uw@mail.gmail.com>
	<CAD858L9Tq__bcFvEUHSTWyA=GQ8nJGq45L1F6vfwtZEEV4+4tg@mail.gmail.com>
	<beafce26-aeb4-4d69-ae9f-74510d603d3e@linux.intel.com>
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

On Thu, 3 Dec 2026 12:48:55 +0200, Mathias Nyman wrote:
> On 12/2/26 18:32, matthew Boyle wrote:
> > Good Morning,
> > Commit 7ee645963075 ("usb: xhci: remove legacy 'num_trbs_free'
> > tracking") removed ring->num_trbs_free and switched
> > xhci_dbc_queue_bulk_tx() to xhci_num_trbs_free(ring), which computes
> > free space from ring->enqueue and ring->dequeue.
> > 
> > However, DbC transfer rings never updated ring->dequeue on transfer
> > completion; previously only ring->num_trbs_free was incremented in
> > dbc_handle_xfer_event(). As a result, ring->dequeue remains stuck at
> > the start of the single-segment ring while ring->enqueue advances.
> > After exactly 254 TRBs (254 * 1024 B = 260,096 B on a 256-TRB segment
> > with one link TRB and the xhci_num_trbs_free(ring) <= num_trbs guard),
> > xhci_num_trbs_free() drops to 1 and every subsequent bulk transfer
> > fails permanently with -EBUSY ("failed to queue trbs").  
> 
> nice catch, thanks
> 
> > 
> > Add a dbc_inc_deq() helper mirroring xhci_dbc_queue_trb()'s link-TRB
> > wraparound and call it in dbc_handle_xfer_event() before giving back
> > completed and stale stalled requests (while dbc->lock is still held,
> > before completion callbacks can re-queue new TRBs).  
> 
> The transfer event contains the dequeue TRB DMA address, how about setting
> the ring->dequeue directly based on it instead.
> 
> Does this work for you:
> 
> diff --git a/drivers/usb/host/xhci-dbgcap.c b/drivers/usb/host/xhci-dbgcap.c
> index 48ee6a4f9e1c..a9c011194cd8 100644
> --- a/drivers/usb/host/xhci-dbgcap.c
> +++ b/drivers/usb/host/xhci-dbgcap.c
> @@ -835,6 +835,7 @@ static void dbc_handle_xfer_event(struct xhci_dbc *dbc, union xhci_trb *event)
>   	/* Match the pending request: */
>   	list_for_each_entry(r, &dep->list_pending, list_pending) {
>   		if (r->trb_dma == event->trans_event.buffer) {
> +			ring->dequeue = xhci_dma_to_trb(ring->deq_seg, r->trb_dma, NULL);
>   			req = r;
>   			break;
>   		}

Not familiar with DBC, but I suspect you actually want:

ring->dequeue = xhci_dma_to_trb(ring->deq_seg, r->trb_dma, &ring->deq_seg);

Regards,
Michal
