Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722693;
	b=nZqLzACHt4bALlF2/PKOXIhjcFZNGdQmSHHfVBs0kRoXvliyFV892fJjoo+DDVeY+CCC
	 sBK9xH8Ub8cxsAWvAPCZ+crSHL0LPQZd7D0yA2D+qfTmXEKtnKwttLn+XSMePUfKYl1HZ
	 q0LNlZO4wCu6l6tvJvifPwDSTBWs6EHI63xDhpsZ1MAlMqypmr3/ew2a44fZ0tpfYAxaY
	 H7qJnAkHhjmOFPnGRAqgeVCv12FojdsFAg9bjiWeQaUfWQnmiJNpMIKcOXsS+DA8d7LAA
	 9ZeH/L19Zks7oY/rQFbnaB0+y841xOO6B3NlpgaG2ySkR1PecCqbY83BW5fLPabU2jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722693;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=UUhyYpeH6aTNdB1HUXh+IBOZUFmCme8drhW7+2RAPqs=;
	b=T0D3adleNOI9rIVuHKjRbAsKBvuj61ny0Ly89FVlc3sp7Q678mJqlKBMwBgLeef+2qWm
	 e9yR+Xxe+KgD/GKHldG2ca3tREuwL3pwVBxS1YRnetEfav+1KaiakGTJPGt6Rb9/FJIji
	 vFK4UqULO3a7KCoJ1WXGOPB186uW4Ofv7BhqCB4q04xIkePRfUct8dwNRnE+MQzUuWrXE
	 +4P7P+p48Qo9rMZKyNVRKbezBmU/+JxXkfriJDNjOd9FpFgZxG2LohxEouY6yfDGldpek
	 hxn3jP1++9po6A4+6uvkrQeSsW5YDOak7eHm5BrNctIJpQh3bVTQEh23P8FcPc74Jtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB06606A31D;
	Tue,  8 Dec 2026 09:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 179D068D05; Tue,  8 Dec 2026 10:38:09 +0100 (CET)
Date: Tue, 8 Dec 2026 10:38:08 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart2021@gmail.com>,
	Johannes Thumshirn <jthumshirn@suse.de>,
	Jay Freyensee <james_p_freyensee@linux.intel.com>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 04/10] nvmet-fc: Fix use-after-free in
 nvmet_fc_delete_ctrl()
Message-ID: <20261208093808.GC2592@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org> <20261207145416.3697979-5-lee@kernel.org>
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
In-Reply-To: <20261207145416.3697979-5-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Look good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

