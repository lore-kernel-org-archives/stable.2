Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725513;
	b=c6R0QmJIYmWqnxPR0NDMiBx/mkI997OTe/fqWZkwjQ0O/r6q4SbCppoV98bo1YMvm55h
	 8ohvZXRW6mZ/yzkBA5Qpxbw1tKmj4GNeWjPtnZ7LPAe2n1w7EbjmhVqw/TReWndPPCGc8
	 CgKpLKGY7JgbitjUsbXG3GyDJJ7E2e6C772ri9hPiSc0+bf6/oBJnhv5z4PkQLMmxTZD8
	 dh2DzG7sWO3sfpDtHe7VS7YQlgjZKKpFGZFd6uhpCRvKqRzDYG6/CIO4bvS/wz1dih9Q9
	 2CRDxRvZ8NPDg/cpmIBAsjuXMfqnItklQXrZuWL4WBaYZjaxCUzJfJ7mqOdVXIMCTzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725513;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=ycbSh9LwUvVztPJPMFDKcjIIug/dSLZRuXIiz74dlv8=;
	b=ncXZ6BnDTE54hcbBKFyZHGMkuoK399qI6EOPgQprnKp3BD5QRk10CzdhNe+mPa3Hn2GG
	 7mOBRaYTIjfSowWwopqjzOrcviT8OTcLaCEJlGUwcpYWZpmmpFDkHTwtLi/S9fUZrdCD1
	 9uM0yKE0NKPGvI4P25IN2k8iAqZftcbLnBrRvTJ1hiIJc7OhuK+WSmhUUmbG4dMiRVcUm
	 B3OfznZ/DrHbRnw5CvEOSIj54yUm///Ji3k14XsxukyENLIWwzaojPpKEhejVhtrGjjyg
	 5UVIbR4p1wlDjd9n1/X9fmThMcMgyRxzubSY/Kkj5vUSXxamO98/Ev6L9g2PTxuLj1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6150606A31D;
	Tue,  8 Dec 2026 10:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6150606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5251768D09; Tue,  8 Dec 2026 11:25:07 +0100 (CET)
Date: Tue, 8 Dec 2026 11:25:06 +0100
From: Christoph Hellwig <hch@lst.de>
To: Kenta Akagi <kenta.akagi@lycorp.co.jp>
Cc: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Ibrahim Hashimov <security@auditcode.ai>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
	mlombard@arkamax.eu, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
Message-ID: <20261208102506.GA3525@lst.de>
References: <20261207102116.70518-1-kenta.akagi@linecorp.com> <20261207102116.70518-2-kenta.akagi@linecorp.com> <20261208091643.GC1483@lst.de> <CAHAfc0dHo6JmatDrVRJcaDX4H8HAvFQvy=GO4a36XyuGO76jtw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHAfc0dHo6JmatDrVRJcaDX4H8HAvFQvy=GO4a36XyuGO76jtw@mail.gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 07:09:42PM +0900, Kenta Akagi wrote:
> 2026年12月8日(火) 18:16 Christoph Hellwig <hch@lst.de>:
> ...
> > Can we please calculate the NVMET_TCP_MAX_MDTS based off
> > NVMET_TCP_MAXH2CDATA?  And also add comment on why they are set to
> > the same value based on your commit message?
> >
> 
> Got it, so you mean something like this:
> +static u8 nvmet_tcp_get_mdts(const struct nvmet_ctrl *ctrl)
> +{
> + int page_shift = NVME_CAP_MPSMIN(ctrl->cap) + 12;
> + return ilog2(NVMET_TCP_MAXH2CDATA) - page_shift;
> +}
> 
> Or would something like this be preferable?
> +#define NVMET_TCP_MAX_MDTS     (const_ilog2(NVMET_TCP_MAXH2CDATA) -
> 12)  /* 4 MiB with CAP.MPSMIN == 0 */

Yes.

> I'll also add a comment.

Thanks!

