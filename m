Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721408;
	b=oQlEw/9MwtbfuAY93DUDDm655r2xyc9E2KUqZo3e1PEry2Jln8VZj5oj40fW7vd+CZJu
	 nyZ6C+pgdXHtbYMQqb9EFEwb5sN+sesJiPXehiw3PAvT4RLyhj0pWnOEXRe6JCsoXLW26
	 mdYpXpS0MkN1WtDd+MLNcVFUP7cxcxs2r08qDxEIUoPO0TEcDJ9vAVjWYdloshPebkSgU
	 pqmxJFNxD4MXyWwW8HzLicpLxeVtx+oxsDhrY68e1jT6MjxqPMADWnojRwBcQMfIfpNZv
	 n5EZbnZBqRJmmkjJB95L7cqEelGm681Ms1BCO6fxNBeM2QxeyG+WYTtDDWgJag/gpVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721408;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=SuestZH6LuC+LqxlFPmn4POFXBmKKIBzgvfLAwCYEgQ=;
	b=IwaKjdDZLnRRMzIgTlEorO/tAqHmIcd2CtJG59vdBxk5dvhzQrQbNUfLZp5FxV34PaQy
	 Vdls/fW9LMwrkjsCt0osDK2KiVJz85ePlJFwjrS4DVUSFAnLt77IGP2ofGvdn84NsThcY
	 xeg+BQgHQ/fq60jG1dwGPZB2/kYlOiXBlgNLGlyfL/iJQDr/p77jOIZCoU/RIkAmlovkY
	 YADveLcMF4l1M8z8pEfCHA1shD7WMs1GGfjF80c+GK0qF4uXV+w4MPMfB3RyT3A3qyLbI
	 CiM23SWVlxzUHqfMLCOQKihUb3NvkFeQf/BqrbD32ddl80Of0gO44FtW4TGVFSg7ozQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1148606A31D;
	Tue,  8 Dec 2026 09:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1148606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0E71068CFE; Tue,  8 Dec 2026 10:16:44 +0100 (CET)
Date: Tue, 8 Dec 2026 10:16:43 +0100
From: Christoph Hellwig <hch@lst.de>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Ibrahim Hashimov <security@auditcode.ai>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
	mlombard@arkamax.eu, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
Message-ID: <20261208091643.GC1483@lst.de>
References: <20261207102116.70518-1-kenta.akagi@linecorp.com> <20261207102116.70518-2-kenta.akagi@linecorp.com>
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
In-Reply-To: <20261207102116.70518-2-kenta.akagi@linecorp.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 07, 2026 at 07:21:16PM +0900, Kenta Akagi wrote:
> Commit 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating
> command buffers") added a command-wide SGL length check before buffer
> allocation. The check rejects lengths above NVMET_TCP_MAXH2CDATA,
> currently 4 MiB. ICResp MAXH2CDATA only limits the data in each H2CData
> PDU; it does not advertise a maximum command transfer size.
> 
> However, nvmet-tcp does not provide get_mdts, so Identify Controller
> reports MDTS=0 (no maximum transfer size) by default. An initiator can
> therefore submit commands transferring more than 4 MiB, which the target
> rejects with NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR.
> 
> Provide an nvmet-tcp get_mdts callback returning NVMET_TCP_MAX_MDTS,
> set to 10. With the current CAP.MPSMIN of zero, this advertises 4 MiB.
> The existing allocation protection and per-PDU limits are unchanged.
> 
> MDTS and MAXH2CDATA describe different limits, but nvmet_tcp_map_data()
> also uses NVMET_TCP_MAXH2CDATA as a command-wide allocation limit.
> Match the advertised MDTS to this existing limit so initiators avoid
> submitting commands that the target rejects.
> 
> MDTS enforcement remains a follow-up. Passthrough is unchanged:
> nvmet_passthru_override_id_ctrl() may report MDTS > 10, but no failure
> has been reproduced.
> 
> Fixes: 4a3f00262a04 ("nvmet-tcp: bound SGL data length before allocating command buffers")
> Reported-by: Alfonso Kuen <gerencia@idkmanager.com>
> Link: https://patch.msgid.link/20260829013900.10392-1-gerencia@idkmanager.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Kenta Akagi <kenta.akagi@linecorp.com>
> Reviewed-by: Alfonso Kuen <gerencia@idkmanager.com>
> ---
> v1: https://lore.kernel.org/linux-nvme/CAHAfc0e9QXPknL+safsVFdvcEFA+Q2F1LN=6fijovzT6E0H55w@mail.gmail.com/
> No changes from v1, except for the trailers.
> ---
>  drivers/nvme/target/tcp.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/nvme/target/tcp.c b/drivers/nvme/target/tcp.c
> index b649eb61cb7b..d2c1a91a3352 100644
> --- a/drivers/nvme/target/tcp.c
> +++ b/drivers/nvme/target/tcp.c
> @@ -25,6 +25,7 @@
>  #include "nvmet.h"
>  
>  #define NVMET_TCP_DEF_INLINE_DATA_SIZE	(4 * PAGE_SIZE)
> +#define NVMET_TCP_MAX_MDTS		10 /* 4 MiB with CAP.MPSMIN == 0 */
>  #define NVMET_TCP_MAXH2CDATA		SZ_4M

Can we please calculate the NVMET_TCP_MAX_MDTS based off
NVMET_TCP_MAXH2CDATA?  And also add comment on why they are set to
the same value based on your commit message?

