Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722621;
	b=x7r5+HRW1ZjGNE6z/aQbX42oIC4cl585mtsYLeOVoGKY9VcxfrSn3lcpr+jkObYURX02
	 5JNkD675DdmvdiVWhb7Ytxp+DdEy3LCoztt36s/S2oWv0qfP4HCBT8gjNoDmNAgU/Vhz3
	 8gfcvhgV/TjC5fFEqJyRoLeQbJUlIf9sE/ikbKjIpMuKyxnjgd8cy6O7jswGWr9DTMByi
	 Xsgo5TgCZnWz5a+M2ehBevOpaqeBVVkdF22AQ4229H82NZ6aRSyIPkt4QdT+82JlcdJIG
	 zgTKRamGRdlfahcPcwOFQwuQ/06HIJ6uEMVXL0vAVA5uNFSpVR/56i+w1gd3cOZqVew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722621;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=W25G0RyJmeMMS40+6ixuN5Wa7pCjrpBpFvAaHm85Piri2xTTbz4s7j15XO3ZMmQCZi/X
	 wywrIPX6o1gGEnhoB4LR79CNqIvmde544Kbc0W/pfCXG+SxNjmOARK542yL7ynXv+4yJt
	 xO0NSVbkUeIOrqVL2rSqae4jV3B35hnI44L6XZ1kO3X8nNlmkEU3EKF0tqH5MQwDo8FLq
	 +WbDQqg/mJxv5V+inEiJpC3Ck/gLbAj3fj95fQtddXuoqxXaeMgLbsktscYYj9784DFiE
	 22gmWtVrmr8NAdr2beGEggRBpqO7m6pxBrDA9yV8a9f/cDC4TVtc9ZX9dStRwUx8Qjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985F7606A682;
	Tue,  8 Dec 2026 09:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985F7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id DCEE468CFE; Tue,  8 Dec 2026 10:36:54 +0100 (CET)
Date: Tue, 8 Dec 2026 10:36:54 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Jay Freyensee <james_p_freyensee@linux.intel.com>,
	Johannes Thumshirn <jthumshirn@suse.de>,
	James Smart <jsmart2021@gmail.com>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 03/10] nvmet-fc: Preserve SG count and handle DMA map
 failure in alloc_tgt_pgs
Message-ID: <20261208093654.GB2592@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org> <20261207145416.3697979-4-lee@kernel.org>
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
In-Reply-To: <20261207145416.3697979-4-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
