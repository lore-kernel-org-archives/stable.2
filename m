Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648545;
	b=mZCVJJbholgcfRc/+0MdSfS3YVj+gcDW0Kpz6/QiUB5cotw+4M83+Lg/bMMxe0VSuVL4
	 roDzE12LM+ENFbNsq2iNdeMSF+ht0upYsumJh2RozV6FUxVrSDkOrRBXX7DNH7GdhXWRH
	 qkBhOPcf+OCIvK4EBdvHS56YMTSHjrR/MrEcCCj3wxgRD8QQoe25Wiv/rjl08quG3JjO2
	 Rmm1T7CAh+mkD9AG+5P+Zmwk2KdPm/E3OSJ2Fj8dWqfH1Ik94PgIRrar3NFpTxQfl/1Ns
	 DTJ7WK1ePBjqSX6BhrFeO2LMVyNPgKh5TOKVsmUbohBRq5dvKXiL1unaSPzUkhEoANg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648545;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=I5ohfMDh1DnW9A7w/pazoFisCLtkmBVsBfI3sL4jXME=;
	b=Ntde38Fu93pmB7LkarAhL6xbtXuHDIayzjwvUsHXbAzbThCrDV+3y01X3CoI2M6/0XEl
	 SLlFt7god0ZwaFGp0kuXlP9sOyPJT5w6U+Fjw4h97PzsVFcVgGEYH6OKFOi4i4hn8lJ9l
	 mgV2NS0g/9ucK+slnghA8AKqd2r9gLM3bIvRFPtIUr1aAel+xJXW7KBL1gDeasxdbLUaK
	 /i+Bef0v3R2kNlnA8FAW1UI+fUwQHAG3x3Jkhs3JSO4sxz5W0Me4zXf9cM3r/6iesqfoL
	 yM9sK9hL0Gp87cSgI4T4Sx37SNeSX6qm47csBc4YpDFnumKV43dVFov9DVVhzZh526g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=hHUMHOdl;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB1DE606A6A2
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB1DE606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=hHUMHOdl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798648544; x=1830184544;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=I5ohfMDh1DnW9A7w/pazoFisCLtkmBVsBfI3sL4jXME=;
  b=hHUMHOdlChkvJKr7YwnfnMfBEMzEUlX+5bDVOczHLQrdltMh7N/Nj+Pj
   fVWD8rUOt1Otdc97/TkyRxHezDHHHP/uVeNC443KszubchLlEY6XFy4Xf
   tKBcEJ8/h/TwK51gpkDc6lvYksQlbzIIn/qhILOGxk8VWSnsFrtUy2ZIQ
   U4pGYJangvf2OSL6YA3iTNI9kFo6Ug+PuS6eVdR1ZZnG5bw9LNOzjT2OK
   x8SVWvu4lmRirfE5QNTHfamaa4EsTrg24Pb7M/qraui596DY82T1wZHyv
   U2YtMuimz/Cy5Cw4NJ+doXqPGi+PePOP1um1Eyu+x7T+Rj1c1VB4BBQUS
   g==;
X-CSE-ConnectionGUID: 8w5Gik90SU+BKloT772VSA==
X-CSE-MsgGUID: 77t0r2X8Qum1ghY0xjmu6w==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38396603"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 16:35:44 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:18673]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.171:2525] with esmtp (Farcaster)
 id cfb39bcc-0bf7-4806-8ca0-423b10701b19; Wed, 30 Dec 2026 16:35:43 +0000 (UTC)
X-Farcaster-Flow-ID: cfb39bcc-0bf7-4806-8ca0-423b10701b19
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 16:35:43 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 16:35:43 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.6.y 0/2] tcp: fix request_sock use-after-free during Fast Open accept()
Date: Wed, 30 Dec 2026 16:35:38 +0000
Message-ID: <20261230163426.644252-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Also in this series:
  - bc2550b4e195 ("tcp: fastopen: note that a child socket was created")
    from v6.16-rc1 is included because it adds and sets
    tcp_sock->syn_fastopen_child, which the fix's lockless check in
    inet_csk_accept() reads.
