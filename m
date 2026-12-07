Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629506;
	b=JVasJsaDGonBUPk+hRxADEEudh+dwSI9tPJwCqiALcOEpwI1x8zyNlq1vZjom47egV2p
	 9zVIAE90zCfdxhAmi7OGqi0FBHWaXZktUJjxlUvm7TaQ4k/4pTcq39hnRr70EL93OS7Ms
	 MMcIxY9lExLGS9mHoD2ppoDbDDrSIxtASqnFXcZujwF3QTRyMHv17y52FOMEve7y+w80q
	 sixQr3VXHfJ+7ngTZ/9cqFHavd5miNE4oGSMmr0HjpFcLwzSp0unjd2YDVzMClHAQjTkA
	 0HVIyiKl1TiEUYvKZsSdVDKEGvQQCyi2nYXBcbwJLBbGergD9gKjqFLbT5gWd20tl1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629506;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHuXjtnGIwA8Zzr3bT7RPQh03xIe4TvMRJ0gk9Qtcas=;
	b=VzvsSBmvKFTPdSkv4sl3LCdFH0w97VEUIA/XsrwugY/4WKFKgHucXtt5yQ2ERhFYZYPK
	 h5NwRUxifkVz/avbehdz3+C4xDk/TiU917NVFhHycDsAezZAH8O6wMWaZZ2hndqYoQSQu
	 O9i9S3lEg30kZe7vJEs7pvzAWgUSz36WxgdPAQdVqCI4DZKlmPsV2ecwbvBkeOpPyFvXO
	 xBoHhVc4SsBS+wUB4s6VEhXS0F7zCh/xy0VQwGaRBgeIQKpyOghDxe6sAqjEILJPshCxL
	 iqhBSBMgdBCY8xedkOxoPHE8NFrjX9VaCDpi2voXUUkZiRxMoUCAxxUbsDpp58oCCgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 202AC606A31F;
	Mon,  7 Dec 2026 07:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 78D012460D0;
	Mon,  7 Dec 2026 08:45:04 +0100 (CET)
Date: Mon, 7 Dec 2026 08:45:03 +0100
From: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Ziheng Wei <zihengw03@163.com>
Cc: Yong Wu <yong.wu@mediatek.com>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, stable@vger.kernel.org, iommu@lists.linux.dev, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] iommu/mediatek: release frst_avail_smicomm_node on error
 path
Message-ID: <axZj8p0yVqYSvDuq@8bytes.org>
References: <20261204091133.1768448-1-zihengw03@163.com>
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
In-Reply-To: <20261204091133.1768448-1-zihengw03@163.com>

Applied, thanks.
