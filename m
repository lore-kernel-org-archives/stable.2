Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914226;
	b=OIoiGQcyszb01P8oHOaQHLW+WgeyoDKQXaeBwyRyS52l3mYIag/BWzy64K33nMfxNcX9
	 5wzkrWfTyaAtgSzJlK5JZT5272OgQ6P1LE/22hzQKXfkYDiYQlfc0yYcApP8mLAwCbGsm
	 p6l9RNV12RJRoVQAspJQXXLNBijXDkl7PF8yY4XiZJBrtHlhieNH60LO/Bnh8at1ymsd8
	 lDmBSBaSmw95LkmVHBk7t8BJtqwcZyklgfC6v8WAyg79MqzRlLdFC7lM4WvAU5oVKblW0
	 YmYGcHtrwu33B2QXU/VVH/smD9nXDSGCSJSeJ8FRulHYQf3RiiBdK9uMlsH7TXmmB6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914226;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=36xXbDSHof/75pFrIV4knDFlu0PksHfeAXh7XSgE1bIySkrqXX7ge13gZiRpjnjD5+Dy
	 XSuI8vFfGrzju8lXLt9102uz+57ivQS9ukgGhBShfLXciAnrvXixdsACMZ24VQw316n5s
	 V96+8eS0XOz5FCDeXuixzIPFQMzKmdqGRkzyW8stAV3667gOflC5VmrvyZUnpX+LDeqws
	 UQVKy0NccAMrXNI+qIVdnxpricYTTMx4VXbCtXSmyxlbynW1AhPfilpkt9tGnVOfcCy+b
	 SAoqwIpYYOyYRtNrU5sgKMY1ksHu1bVdKL4huLBgog0WcSGevjHZFoGvu0DAQW4NLew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506AE606A31A;
	Thu, 10 Dec 2026 14:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 506AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 76AAA68D0E; Thu, 10 Dec 2026 15:50:22 +0100 (CET)
Date: Thu, 10 Dec 2026 15:50:22 +0100
From: Christoph Hellwig <hch@lst.de>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Ibrahim Hashimov <security@auditcode.ai>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
	mlombard@arkamax.eu, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] nvmet-tcp: fix stale comment on
 NVMET_TCP_MAXH2CDATA
Message-ID: <20261210145022.GA6507@lst.de>
References: <20261208164713.9536-1-kenta.akagi@linecorp.com>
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
In-Reply-To: <20261208164713.9536-1-kenta.akagi@linecorp.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

