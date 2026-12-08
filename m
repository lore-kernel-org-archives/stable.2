Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722843;
	b=n6Qj2bBb45Wb0znAodhzy/CjcR7MBS5qgr7fGhRyUjUR7E+WyAgZvhKhzw44XHWSGZA0
	 NSxdG/+OVRNHzVpJEdB9mGuHMXTwVnG40dba6ImleCfo9cvwke8cmudVjyMuUpI+sk6Sq
	 A++hdZ1J1aXjjdgAAiggZ3eYFOaE1FhTgp8/HNKtYbLB/RDv9J3HJ36zPuZaIXd3zrYyd
	 05lkbrPrhZeUATSTdrXlJtJtpGvCxKiKOiuAayBcQebIGuYAj75M6Lad3A4lC1MJru6eJ
	 v862zcmCXmTApE4RkDFGQ7b5z01vQIDsQ+0Db1AoMoRmI9mRhgMYeWPnSny5ZPoOqgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722843;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=wmuRgEiGfu3vRgO6wdstbmNSIpbEBHMGondNELeXau0UBwrwb+MIFogj7efSNhPbdBCt
	 9wtiu6e3MKSUcQNYU02JaRwX1XEh8qfW4mWGBplQDTNL/HasT+upHwAGIUVn+RGxXCeN/
	 FBU/6TsR+dfwa4I07Gotw7DmligZzBlQvk86CVi4BJGCw1PVt4WtOY4gcjeHdCHenTtUK
	 xkDniwX6kpCK6CLqabQhMDAg8e2hzd/jCNYKfEF0GG18cbPXPIcxhbxTpjls2Xc2KN58y
	 O6dURiqhbcyKagcNWMpWCBc1+gwVC1W1BE9Yt65crOaT3ruegYmo63TcO3Qf6FTfUIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67446606A31D;
	Tue,  8 Dec 2026 09:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67446606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 16F8C68D07; Tue,  8 Dec 2026 10:40:40 +0100 (CET)
Date: Tue, 8 Dec 2026 10:40:39 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 08/10] nvmet-zns: Release bio before completing zone
 append request
Message-ID: <20261208094039.GG2592@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org> <20261207145416.3697979-9-lee@kernel.org>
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
In-Reply-To: <20261207145416.3697979-9-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

