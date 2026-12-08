Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722265;
	b=GguxRaHUJyGLfd/bUI+BNZZxkCH8RMhSlmKNNQtUm2NRSU3QXMixHmngFoxK0zyqNnh1
	 u/7qYNXB6rlK4MeKrBxYNehocaTnI9BQOoU2D/Y4p280dvnifNOyYah/So/SK0/KZVSQt
	 jbrF/KJ+2bJVzyp3jQsjif0y/jZlKHdS4S4HBU1rSiae+7JVp+HpWCpG1i+A424eprlHA
	 HmYO4vWoQzVELMDt36W7+qP+5cS8ciEgQ7DSU7UI44JBnCXp/6WF8exivYbjQ23qmVlS2
	 ihKA1BTSsStsoTx3f4579+eCa1Tww3u09LUEWwh41JWOhTmAVPXb7YZXSRXMModpW/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722265;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=re/B+czJh24Cts8EK0RS2PeBhglmCgtTBQjMIakZnmOv0yjrn5IlijOHLe/E1OBX/mmj
	 YfgAyq/uyajZa+m2I8TtrXsamdcX+IZydK/s1qxPPvJvGUaATkKqyUoTSWVe/sLxYVUFU
	 xXQu7EXYwrYUl0SUCUwb6oVeeo+DFBdMgfl+rv3FlC/5aeN7oB3aX/2XWBNcau2DoL0yW
	 wy3gYsdsiUvbocnL0fe8bNYOR06EirDPZpTaybgVS4UhprOF2AhZVaAeDlirRdf9iPic+
	 mVc9xeCbn6ZUTI4W8z/JCk4bRixJipQ11JCTAbXxDsW8v6muPRcIzlqa0srmoiv7e0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A37C606A31D;
	Tue,  8 Dec 2026 09:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A37C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id CC35F68CFE; Tue,  8 Dec 2026 10:30:59 +0100 (CET)
Date: Tue, 8 Dec 2026 10:30:59 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Sagi Grimberg <sagi@grimberg.me>, Chaitanya Kulkarni <kch@nvidia.com>,
	Rick Wertenbroek <rick.wertenbroek@gmail.com>,
	Le Moal <dlemoal@kernel.org>, Keith Busch <kbusch@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 02/10] nvmet-pci-epf: Handle ring wrap-around in CQ
 full check
Message-ID: <20261208093059.GA2592@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org> <20261207145416.3697979-3-lee@kernel.org>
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
In-Reply-To: <20261207145416.3697979-3-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
