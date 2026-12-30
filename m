Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.3.242.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654674;
	b=ow9nWwT8lddm5Ny2Oer3nRp1BeqmwHBGFwFEQEvUaMoHlQGA8fC3zcpR0aumywAWUdye
	 TrX6s1AvglUbJN/4I3oKQTWwrt9Stzvz7YaiprkRy0lA25CVzgNKFGjmpPXTCb7ZphApX
	 XkCBa2BgBTsFZcchdhUoYagK4g1QKNMlUgMPntLm9uCobYw1Fxc4aSB1ScyDubeBnf9sP
	 UitE/nnsvjFvnsyN6Pc5h54GnCUKF8JOYKJrfhKOq/4QnQgdNR83jlnzlR8ClBEbzC1N8
	 JnYY5wsKoyoAArPYTlO8G9S2dxRWNRCUUCK813O97sD0Ir7hfAGZ87gS62xzCJ9fosw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654674;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CO-INDEX;
	bh=4zQBzaY1D5gfAw7Wv0R6UaBG+XYrSixQZE1dXaM7OQY=;
	b=4zKXhKtxv7FxI4aX3HLQ6110mgYo+Voc4QKR1qljRS8IuKwvP2WSexsW3sORwQp2nYFR
	 pn0owu0IQrnFCFyn/BsIc5ia28oNqS8wPnNfJU6t6BUlseivJHqnSPwS1UPV3KxiOk6fv
	 9RqPhTswFtBWX1MKCaxP+t6FyYgw8nkRdqPnCzLI4N+9MwpGX+tkc4tupkxDodvrdtU9s
	 OdcKqMoAMonMKK93FMGsjenMFtaSaafcTHh0oxIA7G9OAVIM1LwUvcQCGErmOB1YFJXGF
	 71Esh0mZNJhhEFh43nb4KpWvxTHqIvloAEIjKUt46v6VdSfB6DEpgs0VoDhi6WXfmRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailfence.com;
	spf=pass smtp.mailfrom=mailfence.com;
	dkim=pass header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=Dkl+CBwD;
	arc=none smtp.remote-ip=212.3.242.97
Received: from mailout-l3b-97.contactoffice.com (mailout-l3b-97.contactoffice.com [212.3.242.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BB9606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51BB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailfence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailfence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=Dkl+CBwD
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
	by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id 1EF7783C;
	Wed, 30 Dec 2026 19:17:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1798654668;
	s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com;
	h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From;
	bh=4zQBzaY1D5gfAw7Wv0R6UaBG+XYrSixQZE1dXaM7OQY=;
	b=Dkl+CBwDu6P3OxmlD+rBYTujkqudWRiKNuCTFoD/sKbGTLk/F5Go1kIRausE/hr3
	p0skpO9SNBopdtGmW51KH165T/Vm+N4ltjlicI6D5lJtkx47K1GvoMpYhPh/+QaHZre
	nEfC8Omg3NrmTa4rCxG4uXyvOjsb7k+oiFkzERgoySmdYZPI6FQZBjhb4hYYPn7yE12
	0SXd6CfF8JvZ7DqGl3AIFZyMG9ZVy6KOHxMSumksWrpGXBBnn4sw3ofyMXhy4bJumxg
	kJc6tbfzJDkekI0DPNVWOZStNap2Ylp1G3uR9jPRXNvqtR+x/8JdIEst7U/XYsx224D
	gJftfKRaiw==
Received: by smtp.mailfence.com with ESMTPSA ; Wed, 30 Dec 2026 19:17:46 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Keith Busch <kbusch@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for Kingston NV3 (2646:5025)
Date: Wed, 30 Dec 2026 19:17:48 +0100 (CET)
Message-ID: <20261230181735.217162-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <azU-cEW-5RJ8btLm@kbusch-mbp>
References: <20261230033352.10149-1-brianwitte@mailfence.com> <azU-cEW-5RJ8btLm@kbusch-mbp>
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
X-CO-INDEX: IrN9jhlpLRfW+G2Nk9wZKakTo+PTW25BhvlppH9Fx+c=

On Wed, Dec 30, 2026 at 10:25:04AM -0700, Keith Busch wrote:
> Duplicate of this posting:
>
> https://lore.kernel.org/linux-nvme/20261228161632.188571-4-ptr1337@cachyos.org/

That one is 2646:5028; this patch adds 2646:5025 (TC2201 controller).
Kingston ships multiple controllers under the same "NV3" name, which
doesn't help on top of the flood of these quirks lately.

> But is there any chance anyone is reporting this protocol breakage to
> the vendor? I think they really ought to know their devices are not
> compliant as this is not just Linux problem at that point.

I just filed a ticket with Kingston support for SNV3S2000G (2646:5025,
firmware P3BR0A27) detailing the DMA read past the end of a 4 KiB PRP
list page and asking to escalate it to firmware engineering. Fingers
crossed it makes it past the "please upload a photo of your receipt"
layer.

Brian
