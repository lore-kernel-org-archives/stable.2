Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722865;
	b=MqmBwP1UbJox223JsHrQWUFGxvR+uvvX84qAzXYLA0ZQGOam4ZWJketAwyVscJTL24FA
	 XmoDUTKtfO++jzJSWj45GpXO0Fxawr/1qz8cIbVzFhIicTgouOgTqZAM9GD9HSm7QXagr
	 S7fGKqL7/lfqFkLgTbAcNP44ewFnJEe8nQu46mmKTQRunaqgxtPPEukm2Sp8OvJ+zfsiN
	 7PbO1xfO6bFiyOuRYhCF/fXH30mPuEbD758wAvFuVzlkHvz0Z2KgAsYP2dBKaVN1x6jKG
	 3EnEac+7EcW1FcYhqbiSOBswFARCMybI1gS/dX4r4PuPPGXjCvQBwTjorpTglN2KORQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722865;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=q+BuCf9fyH5gHcbKpfDjuyPWKB807WVmHqHSTVroBNyQE1IZWXdsASdwQRLLvPYCxq6G
	 rXoZV0E838Ac7y2+5gCocC51XrpwTlJ4qu0MQjXu/eSDOg1tPeZemgIxYao915lSa91v7
	 AZpQwBNy2VEWRful2lWLT/FKiTtF2iFSpc36sgUYWsoieTWji0Sa+Rx/OwylxzQ93U4MX
	 WMXN8G5pZlisCbmCl6IRk1TDgPpWGtSrlL88SL4gVZ2C3+ZxUBtw0vIG5VVeBXvttdrLU
	 QAGU/oLQEsbm0rgduuxNHMTqpdugUXmyVmRh/q5PNDCA31aHQ0innB85JNdCk6J1rPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA030606A31D;
	Tue,  8 Dec 2026 09:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA030606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 95F0568D07; Tue,  8 Dec 2026 10:41:01 +0100 (CET)
Date: Tue, 8 Dec 2026 10:41:01 +0100
From: Christoph Hellwig <hch@lst.de>
To: Lee Jones <lee@kernel.org>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Sagi Grimberg <sagi@grimberg.me>,
	Matthew Wilcox <willy@infradead.org>,
	Maurizio Lombardi <mlombard@redhat.com>,
	Daniel Wagner <dwagner@suse.de>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 09/10] nvme-pci: Free quirk list after unregistering
 PCI driver
Message-ID: <20261208094101.GH2592@lst.de>
References: <20261207145416.3697979-1-lee@kernel.org> <20261207145416.3697979-10-lee@kernel.org>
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
In-Reply-To: <20261207145416.3697979-10-lee@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

