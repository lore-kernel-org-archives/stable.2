Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540822;
	b=t3AHmBwU37LrFPTtcQlgKY4yr3h+3cbTvqcPj/MNfaXKiNFzQ6h8MGlLC9HpLtB41uCN
	 doujf4gNn1gNcrIeUxt5kE/qP/3VhIh14/uDIt6pmxSrXpbneGX/pIcr0dPz/Wvo+ADKT
	 20n//KOFKymGXjGeuyEOMqO149B9sTUSetYbkxjHH4r4Q5vKkjNvq2lK1q/kzBbhe/Psc
	 4xM1U6EYD+XFqsbsUXwLmUio0f1IZElr45Lcpqbp679h0iN5y34yx57NsYfBJJJf0walC
	 wCqZe5C8ZvXAsapKZaumQ9RqIu8esuNRJA0jY6kwOH5DHLLDKbPkSuTWZUs0DHuHOtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540822;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=O7YD7+X0ZjX2xK/VbpkwBdn99OM791Vfh1jOZTe0HTY=;
	b=4x/JdlmaiLRqv7NdmmUoLoWpBsLn71zEO9ZjCqp1E1Ild7j3JacfdYla+KqBSqFLvO4r
	 91xdfvzududnn62RjovnUHylTCNUtehdeu5HNugWYGqomjg4aBakMqWtnGm62UKsmY86S
	 eYeoaFxsyhnTxKdG0MJZfdJbK+Ygufd5nQYeFIDRTN4E3o6ASYPPFMkrZams1EOGzPysu
	 rrWH1gOmmoxPMJ3Nn3RzA1JbLzM+PZO/e94PNT9NT4ia6AEnMYrrVkIlGhZABR37S1l8C
	 4D0pr/M3M6vWW/qh6wSiJ+5y/9ffXoGZLJIsCYeZdTTO141vRkkuzlFY1a3dwsOTf/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=kZl+qUNd;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6D2606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C6D2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=kZl+qUNd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797540822; x=1829076822;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=O7YD7+X0ZjX2xK/VbpkwBdn99OM791Vfh1jOZTe0HTY=;
  b=kZl+qUNd2cKujvQUFhIybFJkEHOKF/CUEEvmzOmtrU60x3AYjm6hBvKS
   Wi0cjW3jcZr4PbL5sVsmRXDaGphSrTxwIlCoS+QGLElCcT1WMVJe6eIQn
   zkJVP8Y19E16eIPwZ+G6egQCzDNPIVDE3KA+/v+BXMvd3AYH1iVU89Tnu
   4ARgDuzuKluCTQ5redB1sLTfoGXyuw7cANWR+udJY1jMfhcEJazS/Tv5i
   WoYHkdcufGQ3o6nwBWTiveNNsEpE2yH/tiHWzQTksnx8nm+931rTfR9Kn
   ID/EyBRzgpQ5EDRJf0kdgmBL0ua14bT4Q+sejJM1JtmtuFd/VDKEGik2a
   g==;
X-CSE-ConnectionGUID: a3wfXiywRruAGHSrFaauUg==
X-CSE-MsgGUID: kDA2znttQPeqOTK8i+lX1A==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37129785"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 20:53:42 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:16773]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.4.99:2525] with esmtp (Farcaster)
 id 16d706b9-7b06-45cb-848a-d81ea0e8f7ea; Thu, 17 Dec 2026 20:53:41 +0000 (UTC)
X-Farcaster-Flow-ID: 16d706b9-7b06-45cb-848a-d81ea0e8f7ea
Received: from EX19D001UWA002.ant.amazon.com (10.13.138.236) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 20:53:41 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA002.ant.amazon.com (10.13.138.236) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 20:53:41 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Mark Bundschuh <mkbund@amazon.com>
Subject: [PATCH 6.18.y 0/4] Bluetooth: L2CAP: fix and annotate l2cap_conn::chan_l locking
Date: Thu, 17 Dec 2026 20:53:31 +0000
Message-ID: <20261217205317.907476-1-mkbund@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA002.ant.amazon.com (10.13.138.236)

The fixes of the upstream series https://lore.kernel.org/all/cover.1788013041.git.pav@iki.fi/,
in its order.

Also in this series:
  - 608e0b7a675b ("Bluetooth: L2CAP: add l2cap_chan_close_unlocked() and
    locking helpers") from v7.4-rc1 is included because it adds
    l2cap_chan_close_unlocked(), which the fix calls in
    l2cap_sock_shutdown().
