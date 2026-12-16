Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437546;
	b=aMOOmfqPxMDmAH3Rl99R0nlZEMQkQJwCA7x/6g34cNbACSC8JCdXeLJAbIXIkoOXqi2E
	 YM1Rbf36a4giUx7aEKIBsqrFA3aS8jb6HlsNjIsfuZFqwO1/OFojKId0wqxZlacDUgJKR
	 Fs87nJazlUCzXv39BAvDzBIi7RHrVA2LVYMF8RTzCisshuvZFMMdILz7oG3aOieOizDlp
	 3y/cdfKy+2Hekph3xiIo0aJM4evXSSyMy8z8g510jh2SHMnkOywqmDnlIat47wCaWIT0t
	 p5mE46/UjXdqXRQ1qh3waGw0RO5m6YADd34J+77jkDaFN59uYW0Wlrpw6/biyMYcD/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437546;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=FzcvtZO9JRUSsu63pyW9aYgcSN6YyVs/49lw0PzjYHQ=;
	b=FVWbgxLMsv2CQk4Hw65Vp7GquszFNy5mN0yrPgqHFX+j1iSSL9WxO+BkT9Fph2C/bUer
	 kssUs+W2LKkmnIEh9Qa3+h1bzmyao7Ox0WzHLKnUMwkc3CSLptGgTtwJH1mJ8uA4mtTXu
	 Or2X0O7VSIo6M/tSMiqXFqejPjaXn1d0vYRKtlpi8aoiVwLZfC3QRY/jXteJ5NJNuNLFp
	 6tYR+e1SZjr2IGzGduc358HAixidZvUxQgQhyle0tpuE413x/vNfnXlMWVrQ990h6lN9m
	 herzMsSTF995hZvRoxB5YPaNkL/SVCvFwS6ffOWESBNIX6Rm1axRTPrT9M/N60aQv7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=qGuR21rq;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9756606A322;
	Wed, 16 Dec 2026 16:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9756606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=qGuR21rq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797437545; x=1828973545;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=FzcvtZO9JRUSsu63pyW9aYgcSN6YyVs/49lw0PzjYHQ=;
  b=qGuR21rqXm0uCrYRpkKjc3BYdz2Xq6O4dF4VhI8Uq8n8IIG116yghpXe
   L7dqRwxRgCPBPmSLWhLg10VrOOtIaJ2XD2Fhr4c2HhfSvyAnLwyA6K9ZS
   cClVoHCbhD/UIw+uiZJame5cPJK7+1erd1GeNuOdltO/MQe4/DyEZbCXS
   GQh/jSsISS16EuDKiHeQpKuLt0jz8SPbUBPUs1F43Z5lYNlvS+0MJH1fm
   Wi9uKW9O5xZoa0AR+90J4iXa7Sy9GxRPyz60WO5IeGx42H1GOzgz2+0fE
   3ayqkntlwp1scFA2luQw5u6RKLpWP6hpFqI147DESP6DP+IE2PdxCCmPj
   Q==;
X-CSE-ConnectionGUID: GSMjABgNR360HYeRwmVr/A==
X-CSE-MsgGUID: pJPg7TrsSSqYctT984W+0w==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37229935"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 16:12:23 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:12338]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id 3106ceb8-f36b-4edc-bfef-258d59caa2ad; Wed, 16 Dec 2026 16:12:23 +0000 (UTC)
X-Farcaster-Flow-ID: 3106ceb8-f36b-4edc-bfef-258d59caa2ad
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 16:12:22 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 16:12:22 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: <netdev@vger.kernel.org>, "David Hildenbrand (Arm)" <david@kernel.org>,
	Willem de Bruijn <willemb@google.com>, <gregkh@linuxfoundation.org>, "Sasha
 Levin" <sashal@kernel.org>
Subject: Re: [PATCH 6.12] net: skbuff: limit folio refcount when splicing from sockets
Date: Wed, 16 Dec 2026 16:12:09 +0000
Message-ID: <20261216161214.1253459-1-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216154731.936918-1-doebel@amazon.de>
References: <20261216154731.936918-1-doebel@amazon.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi,

please disregard this backport as well — Sasha's two-patch series
already covers it for 6.12.y:

    https://lore.kernel.org/stable/20261208174829.3242454-2-sashal@kernel.org/

His series first backports the upstream "net: splice: Drop unused @pipe"
cleanup (1024f1207161) as a prerequisite, so the actual fix applies
essentially unchanged from upstream. Mine instead carried the extra pipe
parameter through the adapted signatures. Both of his patches are queued
for the next 6.12.y release, so there is nothing left for this version
to add.

Sorry for the noise, and thanks again Sasha.

Bjoern
