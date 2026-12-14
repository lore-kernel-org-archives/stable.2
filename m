Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263438;
	b=ZrRDcR/cdBYIFkYUTw1DNmS7DZip4EuoObTNFZ5/F4oiPsynScsY4n9jXrwXtYPHKfBA
	 eaTDImnhwOiJACjHR5jlrDhAfAXCVBfSmoC0XnNMJazIjjVEchjSXS5Anh1qLFV9rst9A
	 CD3upPdQ5TtkpSqVB4EzL9RvXJe/B7f47eeuBu7dCijzvOguK7SM11mP9xlVz+Gcq9ST+
	 fLRCah3QgIDs8EhiHU5If7/9xrWjtp0FuTXZNpCJ1zJN8fEGOtM3jn77Kdu8xY5XqtBTg
	 vt3j1HuFrLNvT8eCW1kyGyHjDX4osINsNXlMWUS1epkhOsyEpZK2MZCb3HMkxCvK2mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263438;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0U8QSUdrY8Nt6rokjTAAQ/xlqeZcHD+5leOqVr6w7uw=;
	b=SSdSjCDuiXo2KWLJDbWSmMesE2xsBW2GW16ANfQrUY3f1wu6PUfmkmgOL1vZdxNvVEM7
	 7mnjWbsfVZKWwpsw0aW4Ii/3lc2nqOt5BQ4UsMrhKtjxL2mVZR9oZ3XoYQhburL3kS1oq
	 idrC5wrAEIqADwD6Ouy8LBHZHVtp7hMHzlvVCelboMtXXTbJC9Fx6dE64WIjQ38wTD9mf
	 zDxP9/fb3Fq7NCgf8GSgVGd9gvk/Cs+ef8jkOWrDDglLuwdyAQBZDypfbNEnZylrSuBll
	 +ojQFNwxv1pii3gJaxXlxptGSUW0r392Nmr5TUtzfXkSdV8UfPhJqItpXFsUTTTkiEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlUN5et+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4122606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlUN5et+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8921F00936;
	Mon, 14 Dec 2026 15:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263438;
	bh=0U8QSUdrY8Nt6rokjTAAQ/xlqeZcHD+5leOqVr6w7uw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DlUN5et+2S6qTWFZ5sGbMgS8Bclj/pqteH4RLZyu5K2H1WtwHHKriibq760NmpB3j
	 tL5m/+k9eh2i+wE/xGR5yeWu/KnRfu4b/D7RmcKcvhjIicNG018lv4z5TxsFnPmEfx
	 rHWlopLF0YvZM2UeMTlQmmFzmJsgDazdMO6p1l1XJwQ4HdNqPd1LtDYFA8fC4PVGp6
	 hQ3kVpEJsRrFWaVpXCRF7ku8xOQJ0gecpeKqE/CLYZGwGCRCcCH1qXZwNCQTfRIyQG
	 NWCq3XN4TA6yS79xIaWbslt6ydxfDaZx5ErLjPbwY91I/ujNZLe25XxfhFtDYLiIqS
	 vBm+BJPh2OZzA==
Date: Mon, 14 Dec 2026 17:50:33 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Gyokhan Kochmarla <gyokhan@amazon.de>
Cc: stable@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH 7.3.y 0/2] mm/execmem: keep the ROX cache huge-page only
Message-ID: <ayAQSUMuGCka6DRn@kernel.org>
References: <20261120174745.3785179-1-gyokhan@amazon.de>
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
In-Reply-To: <20261120174745.3785179-1-gyokhan@amazon.de>

On Fri, Nov 20, 2026 at 05:47:43PM +0000, Gyokhan Kochmarla wrote:
> Hi,
> 
> Please consider these two mainline commits for 7.3.y:
> 
>   d80773cedde2 ("mm/execmem: handle potential allocation errors in the maple tree")
>   569db54d8b7a ("mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE")
> 
> 7.3.y does not have 4c4b2ed5b783 ("mm/execmem: use
> VM_FLUSH_RESET_PERMS for ROX cache allocations"), so both patches keep
> the existing execmem_set_direct_map_valid() handling for cache chunks.
> The uncached fallback is freed with plain vfree(), so it uses
> VM_FLUSH_RESET_PERMS like the non-ROX path. Each patch documents the
> change in a [ 7.3: ] note. Mike, if you would rather have 4c4b2ed5b783
> backported as well, I can send that version instead.

There's not need to backport 4c4b2ed5b783, it would pull in set_direct_map
API changes in all architectures and execmem_set_direct_map_valid() does
the job.
 
> Gyokhan
> 
> Mike Rapoport (Microsoft) (2):
>   mm/execmem: handle potential allocation errors in the maple tree
>   mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> 
>  include/linux/vmalloc.h |   1 +
>  mm/execmem.c            | 109 +++++++++++++++++++++++++---------------
>  mm/vmalloc.c            |  15 +++++-
>  3 files changed, 84 insertions(+), 41 deletions(-)
> 
> 
> base-commit: 988117cc1bb17338c586a4e21ade88b5397eac33
> -- 
> 2.50.1
> 

-- 
Sincerely yours,
Mike.
