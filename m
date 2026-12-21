Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868098;
	b=vyKBfxQnPBdRm/9+tAnMLKsWI3ujS6HkQ/hKTygY1TaUBEmKdvWXRExrxe22NDtBhI37
	 sQB+TEnXJeztkErUXWsJZo2zD5ETn6n8rGGe9Q0fhR4g+RdQdgpjMHI7oVy+REOkqB1YH
	 hqu0wiN/DeWDcyMk5A5TEncZJVJKtaB4F9l1reWSGee1C4/GDags52VYN7nE4VvkniN6n
	 CQBprw1XzKYZiTKXCPJ5fZntefbqXB8iF1JXdbyY41joC3iaUcTB5sOCyB6LhrxcGMIUa
	 ib4LeULmmW8A8TBsUgjFyjXalN1kvADO8Dpo1D1xULAroznwy2TGCiQjfrsUAfs0vNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868098;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=tG1kWwfBAKwKarBYUNA3HsM9fhrfMsBUHzd6oOMLzrw=;
	b=lkKAhwEXBVBARm911WNPKUUEnAvhzyyknqq1TL1YM8NROaHjoPlUMegd6TmfR0tNEU2A
	 wORWp+bn4PHA9vUP3q6/R2pKh+/mocUkbNbfwHPIp2SOUZf75SApBTRVvqbP5Scgh4NcQ
	 ZBlWpLDOM9IRiSjgIlMXgScu3IUQllCSsIppdt9Qg0T9krXo7+J83loD0MvcNznfI6nws
	 bNr2YXwxPiQAvP6NvvU6Qpcrbvu4E07sbTLgphAcM5f7fkP5Sv9hG3nxlPk5U9IelRMtO
	 KtxTnCOey3JS9WkZUOPDwm43BwLC/wM4rJc8bpAKxdEjdD+rVwpIpzcYcMJYOakf7cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jW6YKqU9;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C122C606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C122C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=jW6YKqU9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868097; x=1829404097;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=tG1kWwfBAKwKarBYUNA3HsM9fhrfMsBUHzd6oOMLzrw=;
  b=jW6YKqU9ivLlzJGXso8n2Inw0GjGmIAqXrqQmvNfgIDzxWfnOpQWvPZN
   Th00yYpizPeMxG2nYf7+gGVWVSMpgBPlQvlNcl3eR6js1SrCpAloboTXN
   nBa48O+J+MmEBGAQmYL9eWBVrujgvH5ZPYdpScSgi63L0u3KeH68Nw+nE
   E89YG1nNCEai2WDRLU7Kc58OYiNg9y4OHXi7PRKQNyZ9YORdLNdeJSdHV
   J+ycH0FdI6aGFG/dxtWGKhPZAhduC1K1pTo64gz27e1FUfKkjxTeBOS+x
   qFLcu2LB52SDPvR5fTXi9uk8cF7lMsWJsxHBV6ntYvNuFG+YSQUPg7SVg
   w==;
X-CSE-ConnectionGUID: an9hNcQ4QK6BKqXJDN4hwg==
X-CSE-MsgGUID: 090H2o9YQ+C1Xwry2f9lvA==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37419966"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:48:17 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:6367]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id c9c0b1d6-81e5-4f80-972d-9b1edef08a49; Mon, 21 Dec 2026 15:48:17 +0000 (UTC)
X-Farcaster-Flow-ID: c9c0b1d6-81e5-4f80-972d-9b1edef08a49
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:48:16 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:48:16 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.18.y 0/2] smb: client: fix out-of-bounds reads in CIFSSMBRead()
Date: Mon, 21 Dec 2026 15:48:11 +0000
Message-ID: <20261221154118.463639-1-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

The fixes of the upstream series https://lore.kernel.org/all/20260902104207.1820332-1-diego@bynar.io/,
in its order.

Also in this series:
  - 5449fa133d3a ("smb: client: handle zero DataOffset in
    CIFSSMBRead()") from v7.4-rc6 is included because it fixes a
    regression of this commit, which rejects the DataOffset of 0 Windows
    sends for reads at or beyond EOF.
