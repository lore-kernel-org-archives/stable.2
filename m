Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.101.131.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993518;
	b=da/tiS2w1hIzOyy2WBu9MDIQMRguxIh9rZRGxIXJNrrHezmrE6qIFDiQrC0XmcZbI66p
	 PbGg7mDBQQ9+EEB113tFWWG5aBJQcc3k6zGgTjAHgwlvPOuTow0b2dkF2Chce5THjDFxg
	 IJ3q7TtBifudASP8ay3G50wlyQclO/YjD4QpbqisA6njg0Siu8S/WXlqHfKPXFpL1zha5
	 CG+nfx8i9q4C+konLc3GV4G3y8A1llSxgzt0h+aaB555ki90XFOzaDaUpXnSoD31Y0GqD
	 U9gacDVabyo3TA23uvSCaSQyDyAQzFzkuPc1Ikm6dI+5gTJSBgC/2DQTkxJMGmDOP2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993518;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yH3nhFGeOGcJNkwjMZgWosLZHD0L+DmTrCvx3N8ZeCo=;
	b=1IjdwdXSHay/xi1s92hiv+zBRF0sjj+/muQXiRWT+62Wss/mqrwqmoUhsTNXRFjI9RDd
	 cGZ8Wwtx1EOvebt1Ld6QIChiJmbab5MtHhpAAaP9Yk8rO67CrBRRdzTn0cLWuChxz+mMm
	 VSDo70XoLU13BsuPMAh/Va811iBTxSCEEKzknxzU/+G5ibLvLDRuzhd0fkuOFW3CVEzBu
	 EbQ+6cj/xXsKLLL5CQCW9PdGu/mY7X0+2xMQT+vJHrDV8jmPHp24HUmy6TVAFKd1/YmvI
	 lCigUM+PNLu1V3dYnvxLY82W6W3moN1HqeTJfN0yIMqoECadDKlP4urtpMNGD7+6DDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	arc=none smtp.remote-ip=160.101.131.9
Received: from na1pdmzitismtp02.tibco.com (unknown [160.101.131.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08098606A31A;
	Wed, 23 Dec 2026 02:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08098606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Received: from cdev-nkg (unknown [10.113.40.46])
	by na1pdmzitismtp02.tibco.com (Postfix) with ESMTP id 2664785C0108;
	Tue, 22 Dec 2026 21:36:07 -0500 (EST)
From: Lin Liu <lin.liu01@citrix.com>
To: chunjie.zhu@citrix.com
Cc: boris.ostrovsky@oracle.com,
	jgross@suse.com,
	lin.liu01@citrix.com,
	linux-kernel@vger.kernel.org,
	oleksandr_tyshchenko@epam.com,
	sstabellini@kernel.org,
	stable@vger.kernel.org,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH RESEND] xenbus: Avoid shutdown deadlock on requests to a stopped xenstored
Date: Wed, 23 Dec 2026 02:38:24 +0000
Message-ID: <20261223023824.1388030-1-lin.liu01@citrix.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261222083015.113261-1-chunjie.zhu@citrix.com>
References: <20261222083015.113261-1-chunjie.zhu@citrix.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 22, 2026 at 08:30:15AM +0000, Chunjie Zhu wrote:
> On Fri, Dec 18, 2026 at 10:22:20AM +0000, Lin Liu wrote:
>> +/* Set by the reboot notifier: a local xenstored may never reply again. */
>> +static bool xs_shutting_down;
>
> Nit: this could be __read_mostly.

Thanks Chunjie. It is written once at shutdown and read on every request
before that, so __read_mostly fits. I'll fold it into a v2 if one is
needed for other comments.

Thanks,
Lin
