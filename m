Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437219;
	b=pWkaQBjRLCGnQ0LT1ekt2hBIAllXz6oOvSromCWALFo/Ok9IQLkLjSxwEWT/K3jifNRv
	 M8JpSZhmP+RqUShIcKwnm+tDf8a3jqktEFp4jnbRP8zSkEnXJXU+/Sh2NoxfVaaYHPysF
	 OZ9zXD/mtT60FXckih8fVcZn3+KEXG2dr8yMzy+AsN5bMPJGnDozQyGNn8RPI4+dBeO64
	 KSO52JqvClyWwYfL0XDCaW9eh9Nkw6N8Pn5NQ5vgU8vaLeUfz7ryO03SmBNbQhXb8LznQ
	 HhIoRQRILIKcMRwsmYaOvyJeIKD25mdKvSCor+m63cqo4+PZE+V71InRIcQZN74rKLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437219;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=aFzyMZNM4F42bVYSZKRXqjeESZuwsEgVkXLlvCfJfKE=;
	b=vqGi0noGxTJr230UFYRpNv+s2TBXLpzNvhIpJY+jUAYosr0bONZC7hcejPWbTrUitAkJ
	 77oic3kgBF/xHpWlzywBkU8VYRfKAqVVu7WUj7RZd2EA9glwZxpPbkj2MvyC8cTGalCBi
	 SeJWsoB5jH9iN2aNueXGXU8GB5JsvSk8l4ska5rnUA/814wRGQA4sXf20MKWzI/RKYhuz
	 /jVJ9OaMjUHkreMgKF0g/s3HO0DVtYTw1dAhqwfgew/sJSEMa5RwTM/oQfj/8NbsILMtW
	 4jTYTP2VOv3O/Z+V4B2ZOw/prQogIpi4tNxMg8abqJRsVcPT6r8EOquOhhfvTxpUt0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=dLGehH9E;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F92606A332
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F92606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=dLGehH9E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797437217; x=1828973217;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=aFzyMZNM4F42bVYSZKRXqjeESZuwsEgVkXLlvCfJfKE=;
  b=dLGehH9ET5Ts7ZZjm21ngUCOletWnAMmiMWa87K3Lg2kW2ZGraiHM6g3
   NpKDaPDGbx/6wkro06eZCuP6n4eoIYyxIOtzjL78lk7d6IqqOU6YImbLd
   3mUMlOBkSokOMICJy3uR80GPgW0G5AxTDtw1mDH4oHy5YTk5Z3VSozBsf
   LZbOaxgdMrjj5DDgdgN4UITx7C6ZZ3Gji8SMjJ5vhPouBvJ+i97A16uPb
   3ZSc8OGDzsV321EHer/bypX12aQAoxLh3N3BiTx+rmKwZmH2AhtcQoPPs
   G4C4T4xRxTIMnAoFWEv+rEursoXrBEnUSU+/R9STBYEPWSCM2xHhMMzLy
   g==;
X-CSE-ConnectionGUID: EpejrtV9QMSBheGAa8LTNw==
X-CSE-MsgGUID: OaTFz7y1SiO/WmNPCwKoEA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="36986471"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 16:06:55 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:4082]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id c6155a5b-d6c3-4934-a0ec-b5f11aa13166; Wed, 16 Dec 2026 16:06:55 +0000 (UTC)
X-Farcaster-Flow-ID: c6155a5b-d6c3-4934-a0ec-b5f11aa13166
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 16:06:54 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 16:06:54 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: "David Hildenbrand (Arm)" <david@kernel.org>, Pedro Falcato
	<pfalcato@suse.de>, Willem de Bruijn <willemb@google.com>, Sasha Levin
	<sashal@kernel.org>
Subject: Re: [PATCH 6.12.y] net: skbuff: limit folio refcount when copying skb frag references
Date: Wed, 16 Dec 2026 16:06:45 +0000
Message-ID: <20261216160646.1234091-1-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216153735.892473-1-doebel@amazon.de>
References: <20261216153735.892473-1-doebel@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi,

please disregard this backport in favor of Sasha's earlier one:

    https://lore.kernel.org/stable/20261208180842.3281525-1-sashal@kernel.org/

My version acquires the page reference via
try_get_page(skb_frag_page()) unconditionally, which is not valid for
frags backed by net_iov, as those have no struct page. Sasha's helper
handles that case and stays closer to the tree's current behavior for
regular pages, which makes it the better fit for 6.12.y.

Sorry for the noise, and thanks Sasha.

Bjoern
