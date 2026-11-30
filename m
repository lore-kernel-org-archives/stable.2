Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030183;
	b=zTp0FsGU57cQ9C9SzHYoqwJhCCXKZT71BlMNADdrPCQZJ/wzgNHUAhiI8OD9QoSKRjfj
	 a/0CJWF8s4gkTM1evDBm1mOQTolTS2Dzwet8RXMEzWA6PbHve+7UErIO6R1rT904N5x3N
	 d/J/BDhQ7RXoAv8W6EMq7XVteQA9VQwMO30eGXiBY5wgncfSXx93Uvu8Sb6ZyHhp+BM4M
	 7GRfoy6bPpckK4HuqgS6CX3jRUVy8mQm2QyHqcfn+IrZPsD9+Z8XUtJMoFUy06gxFLaHg
	 XuWLo3iTl0Hq7z592/j3rK/wmV33N3BKBx9P+dyhYTMoES6qAdgoHj+utcq1xVIXTNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030183;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=NIcDZuXtnb7W+3kA9jg04jt6SmJ9olzRquyCvMgkf9Ox70u9/UR8vpMYkDDd3GStFASK
	 am8EcAQZrLwBs0srsspDJ+KvI6GevgDgv8dWbzKPMmvsVDk/BAmVnO9A0/A4BBUFBXRAk
	 vglvwrzHv8cFNLOica03Iq3sYGE6eNlFdiL20Bm1M7qe7BylzqWUweFe6uH7MuYmktJ6R
	 AhIY/RXRTtpEk2QzscUTPPV3v+tn/jcffndQXU5G98FvqMvE85OImk75PDXQaqcbXrv6V
	 UkR0b3/JHbFkIG/ihhS9F1xXIMUI27bP8VbCZXL/NhxNTaIuK3UtR3Epdi64KLVnYnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 139D0606A686;
	Mon, 30 Nov 2026 09:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139D0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 4A80624282A;
	Mon, 30 Nov 2026 10:16:16 +0100 (CET)
Date: Mon, 30 Nov 2026 10:16:15 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Will Deacon <will@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	"open list:IOMMU SUBSYSTEM" <iommu@lists.linux.dev>, 
	"moderated list:ARM/Rockchip SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"open list:ARM/Rockchip SoC support" <linux-rockchip@lists.infradead.org>, open list <linux-kernel@vger.kernel.org>, stable@vger.kernel.org, 
	Robin Murphy <robin.murphy@arm.com>
Subject: Re: [PATCH] iommu/rockchip: do not walk the page tables of a
 disabled MMU
Message-ID: <aw0-1_WfLFhltasz@8bytes.org>
References: <20261114133738.52817-1-tanure@linux.com>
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
In-Reply-To: <20261114133738.52817-1-tanure@linux.com>

Applied, thanks.
