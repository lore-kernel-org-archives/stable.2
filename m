Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572242;
	b=ggK0F3h9fPzS0XHJcl9csukVVVeZjGkoqDdus8mSvDtwOt1xfUJhwE88m8piPx/6ERFt
	 y147izT1jS0BT/SV7A8veFiJ2oS8yTlcLX1oqz8ZqdxFBAML+QNpEUDitLH1RlS73cSt7
	 8hiC+/YkDANQvMb3bJZe1zNxfaRf2n8SE2iimXSJMlee4cXpTcBiGqoPmhMgfH6BUsWF0
	 e6DU5cFQb9oBM3zYa6m1YF2zpJ+LiIL8U5KBbFbb1C91vBe2qSZwd3jODH+dRdlf0K0Dj
	 vlBn91h82N20eenLr5iMYAsvEmynNskBcRmTl++iwoY5oZufmsDxH82ChPiP4W/XEOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RzN/V9qYGRO5Gkw+QwXWf90x54Wl4wW7hhSrvwknGy0=;
	b=VYZdNPY5RS44SgIbwkalKh7JWn8fkueUnITpxEaA7zKl06fuU0dRAbHursDYTmjnEKPt
	 K+bq3YVMZwQTJCCtRDGx4QnjAiesjRI7uD8mXHf1s03nqliX6QoPUMKOLPgdTMjGZ87+4
	 gPUhUnN2x8vmtV+diuiR2FRzwbwBs84htIbLzCbg0OJ+fKyrsbKja2muXKQPl6LTMJHlg
	 63d9BGUM8BvwS63qqCNyjyeIi4CPizgteCtvwYwwRgOtvodAcpgpj/Q2LBdUOhhXrrwKL
	 yOgB235d7UNS77kmb1r4ImubeHoTyzZ6bhYFBR4CcnQj5TYWd1GbTeF7k/kGqLvuHgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=eF2MwOZ6;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48198606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 19:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48198606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=eF2MwOZ6
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a456f1491so1172031eec.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 11:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798572241; x=1799177041; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RzN/V9qYGRO5Gkw+QwXWf90x54Wl4wW7hhSrvwknGy0=;
        b=eF2MwOZ6m99I4hMkVOSQ3si3tK5A6P7L1v6TpvJ8RTGbzhRz86EqK5tScZWjhVnIzg
         J4QtATU2tBTUJzI7kzo45XAteeh1OcT1qRdzsIYhJ3+3oY57Omx2IcpHRa3ziwmbzj30
         4D3UM+4y3OqBDRFgjdRLTc4FPPd8BDR6Dr+U2YHwhxlZRtQE1MAXH6uar54j6sU7W6vw
         pGaywmrOr1DHghQEOUaL+vqvbDNJVQrFZqX31x+kaswDTB8rXELOl/G0YQS5VxjHnUof
         HEUCDL60KX30yfi7yfLEH3w68I8Cwthjclt9jKkq97hxq8l/ekTCyTNV+h3u9K/hKhgl
         hS5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572241; x=1799177041;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RzN/V9qYGRO5Gkw+QwXWf90x54Wl4wW7hhSrvwknGy0=;
        b=Urz59ADH3X8heL66woF8ymNHGZFIeXPQCEeMPzV3QcTzF5axu1zSNuKl/S2TzGSMQr
         bGMjhO1BsALhfzJuf/S37dvt3GdUtmMf3fqvT+wYbhUZlTY1YuSYg9dhssiJ1GUh+RS/
         rW2aTxFzhSHNeInFZOpIPtZfF91SMVTLzF44UpPUIAZcBnmlNE2F870Hrjh9IF/9jWm3
         1owsLgeZHJmpD1wnb9H6Xt0fbzMbADV8EW8HcvDRf+zLrdtqM2ATUhlKn3fiRL1HEDF5
         unSiXDGXQ+B/fMgTA12i8WAlD4Gt9rMtoaVOv2I9BmBnu/cfI52efRD6qGyj0k/9tUtw
         5/qA==
X-Forwarded-Encrypted: i=1; AL+hErE9wEUSaOqwYlydQe8NQR2qN3zWfJu1+d+v9UCjRNkk10/AL9NrhN4eS/9/HM68K3MPjBombwg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgeQ3+VXlZWcZv0H7Ex1VLMleZ34kokReNXrI2R5npTQ2MsKFv
	sVR/Ql+4OYNmc3cFWDKGpsOF5kTtpRcFIxY8NmEze27PK7pJzZjBlz7FdR7bhXnCiEA=
X-Gm-Gg: AZFdTZcHs064OjM+gH8hKEKJboEhyXi5oe6ZDFUrKjlfqJMfL82xwbPMNp2e7jjPibW
	9uaZx5E+AzQZ9wBIj19LG2wmsRelo53PLVdWwCevddtl/tXsH0tmYdcdJxWm5eg19MPr6jp5OpG
	q0WhyDDcKE3S+FN97rXFKdRdK089NUiU/RPOh4DzmfhP48DkjebxWnxjpq9V8uvqIlQpa0Qm79n
	xeUh0+gqzCboJrGQsMkgfccfUsZT3r58Qm6nistsnqpHMuS8SGFMeHShjSBBO03goP7ElJEXPNT
	N1hWCwqQfCHlcoioBcpbTmcR0KTL4H639q4zbOSK90NN7q5+LTjTLwma6HvhpCIyjbQLD+ZvFgE
	wGO3ZoqYyJK3JL8DFOcqkv6Tpmbu0j6rTRey1woMatFalbH/BtOB5PtqyQ2GloezVCDuru9+y2h
	tlbynOHNIzaHqrky3MwEzv4WeayvqR/PgFLYDqUzeg3GWzrYPw9Fb93lRaeKg48uycGtLbBZxWn
	MOmDRurjN3REeL0ibXYPmwVNcOtEKmsjYj5WzEl7VII2XnS0uDtYNPZgZOoWuwOaed5isXy+U8C
	m+ET+DKFSuXiybF57UXqxftdU3kMl3e1Nsz8qHGxDhO1cPGhZqLRtJHYk6o2TPbSRDFOT8Y=
X-Received: by 2002:a05:7300:8c2c:b0:376:a6d7:8f6f with SMTP id 5a478bee46e88-38b182d3a6dmr36936180eec.17.1798572241111;
        Tue, 29 Dec 2026 11:24:01 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm46829547eec.13.2026.12.29.11.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:24:00 -0800 (PST)
Date: Tue, 29 Dec 2026 11:23:59 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>, linux-nvme@lists.infradead.org,
	James Smart <jsmart833426@gmail.com>,
	Yi Zhang <yi.zhang@redhat.com>,
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Soumyadip Saha <soumyadipsaha1990@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvme-fc: mark a completed AEN op idle before it can be
 resubmitted
Message-ID: <20261229192359.GC1108563-mkhalfella@purestorage.com>
References: <20261229151457.1399451-1-sashal@kernel.org>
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
In-Reply-To: <20261229151457.1399451-1-sashal@kernel.org>

On Tue 2026-12-29 10:14:57 -0500, Sasha Levin wrote:
> Deleting or resetting an FC controller can free the LLDD private data
> of the AEN op while the LLDD still has the op. blktests nvme/058 over
> nvme-fcloop can crash this way, when the target completes an op whose
> private pointer is NULL:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
>   Workqueue: nvmet-wq fcloop_tgt_fcprqst_done_work [nvme_fcloop]
>   RIP: 0010:kasan_byte_accessible+0x12/0x30
>   Call Trace:
>    __kasan_check_byte+0x12/0x40
>    lock_acquire+0x6f/0x290
>    _raw_spin_lock+0x31/0x40
>    fcloop_call_host_done+0x54/0x140 [nvme_fcloop]
>    process_scheduled_works+0x974/0x11b0
>    worker_thread+0x772/0xbb0
> 
> nvme_fc_fcpio_done() hands a completed AEN to
> nvme_complete_async_event(), which can queue the work that submits the
> op again, and only then sets the op state to FCPOP_STATE_IDLE. If the
> work is faster, the op is outstanding but marked idle.
> nvme_fc_abort_aen_ops() leaves such an op alone, so
> nvme_fc_delete_association() does not wait for it and
> nvme_fc_term_aen_ops() frees its private data. lpfc and qla2xxx also use
> that data when an op completes.
> 
> Set the state before the event is handed over. The flags cannot be
> reset that early, because __nvme_fc_fcpop_chk_teardowns() tests
> FCOP_FLAGS_TERMIO, and not later, because the teardown that it wakes
> goes on to release the op. Drop the reset: only a teardown sets that
> flag, and nvme_fc_init_aen_ops() initializes the op again for the next
> association.
> 
> Found while analysing a report from slockdep, a static lock-order checker.
> 
> Fixes: 78a7ac260e38 ("nvme_fc: add aen abort to teardown")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Mohamed Khalfella <mkhalfella@purestorage.com>

> ---
>  drivers/nvme/host/fc.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> index f9e25261d408e..b290ab6f04f5f 100644
> --- a/drivers/nvme/host/fc.c
> +++ b/drivers/nvme/host/fc.c
> @@ -2037,10 +2037,15 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
>  
>  done:
>  	if (op->flags & FCOP_FLAGS_AEN) {
> +		/*
> +		 * The op can be submitted again as soon as the core has the
> +		 * event, and a teardown that waited for the op releases it as
> +		 * soon as __nvme_fc_fcpop_chk_teardowns() has run. Mark the
> +		 * op idle before both and do not touch it afterwards.
> +		 */
> +		atomic_set(&op->state, FCPOP_STATE_IDLE);
>  		nvme_complete_async_event(&queue->ctrl->ctrl, status, &result);
>  		__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> -		atomic_set(&op->state, FCPOP_STATE_IDLE);
> -		op->flags = FCOP_FLAGS_AEN;	/* clear other flags */
>  		nvme_fc_ctrl_put(ctrl);
>  		goto check_error;
>  	}
> 
> base-commit: 51eeae9c13d686c90cde96159302b5c8b959b523
> -- 
> 2.53.0
> 
