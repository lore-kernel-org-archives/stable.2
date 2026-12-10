Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914245;
	b=JCXwd9rMAfBRG/EVsQ0cwbYNROue6Tn6qscXmxpEF8whQz4vwjaFm6z5dbKhqA7CufG+
	 OYFnbrvgH7bBMZzacxOuskFIuFc+dbAsQ+Q2dFTZl75geqDIT7yG4s5SoWaJ9ooxtepVL
	 dIMpuVysB6thNnTabsPGW027Uto4vJ8ICbsbiO009vFofeaTF8pkm1t4q1r4qFAAMbABh
	 DMZqqSfBbU9o5WjyYS5A3c8a3sAI0bVjfFA8VU5NDb3Eb7dKyBGBVxwktRPC9r5xEGW5H
	 Qro5BicTXeUkSwZi9lEp4Ku0BdBr/ta6v7gdAJV8EBogmFrrITol5nsDgv6/hDqECLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914245;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=VJHVdMxaj++NJssvxPqOfDZdpXIZu5vRUq6Q8A7eE4rIIdM/jCceTcj6hgX5xic2OY7O
	 kHu1JOgMxG+KDzmtkWMf7dODUgsk7nfWUxQ2a3Px0jOQegt3ftZWjcRiOZLo5vW1tlNQl
	 t5skwJPs9l3qsMuh5yx88uckfRlm4Sp9TL6tF3+x1DRA3Zj6/XkI9MBj9e533nO7eRH+s
	 A/VBRGtIZmmFh9s5AUgY+N//hVTIy8xMl7Kw+l8pv+iP/WOxcMJ1wFuFQNKlP34Vsijou
	 XAkgBJZ21F4O96Zt9/KR0569pKaRv/djVeYsBalkWW6dWTZp+z9k8GHayt6BTlnOgFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4BA606A31D;
	Thu, 10 Dec 2026 14:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B4BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3F89E68D0E; Thu, 10 Dec 2026 15:50:41 +0100 (CET)
Date: Thu, 10 Dec 2026 15:50:40 +0100
From: Christoph Hellwig <hch@lst.de>
To: Kenta Akagi <kenta.akagi@linecorp.com>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Ibrahim Hashimov <security@auditcode.ai>,
	Keith Busch <kbusch@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, gerencia@idkmanager.com,
	mlombard@arkamax.eu, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] nvmet-tcp: advertise a 4 MiB MDTS limit
Message-ID: <20261210145040.GB6507@lst.de>
References: <20261208164713.9536-1-kenta.akagi@linecorp.com> <20261208164713.9536-2-kenta.akagi@linecorp.com>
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
In-Reply-To: <20261208164713.9536-2-kenta.akagi@linecorp.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

