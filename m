Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522659;
	b=0tGJh0KRI6cX0z46FK7UnoPQHBx7YLtaaqp/zVe/+nNy80nM9wA0a+1pAnte7Nac17kS
	 EPRuq3yCFEx8yJ/ydz4DFPSlqvwgRZ80jF5DNFJwTPBpBZCevTQJwSjYrbm0tDxgcyOsG
	 2QiGwO0eLkUVjtSqDaU6dJgVm38lFYFhi75R+I6HwTQoh806IQrN2OQ/m9aDhGIk687Xj
	 2JQWFjLE/dhd2Ymq/zzNbq9wv97uxYvhBvWDZQFzHpwAyFVQeMVfAIz7Eg9WFcuh4NhZw
	 Rai38iIqpnCtRRuUq4cqhEOonT9Xtwa+l0doNJqne+IHsb0mbz6m18PuLxpbAivbhzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=YMzUIDiWpJaZmSIjWUtvBIBahiMczyMnvYKtY4rtKGI=;
	b=c9ahmKY8Q5VMfJfP1Qx2WYYaExnQfUvsS+zV9e4yZDZsrov8a9X4Qp32gwBhbhbQPo9v
	 Qy/lE4VkLH+GOJmEqR+JBEJr4rssA517yK4eEwa2w7iKSKf2ZRripB550rPi70aVOTg7Q
	 bB8hJi1Ii0RNyYWnqYp3UH+VJn4DVoAoDoPn/fxi7zJOumEtVj1mmlHd2fErhoaUf9JXg
	 fO2ksMYwaJbnXp+yp+Owcp4eqJbAKy6vVTOMMh8VO+lxnaD0YBqnSpk13vbZJB1P1habQ
	 SH1Fj5J94xUEv9Xt5Znatv4UzuNutVYVy+u94IPnh7ioTZDJgyOOwkA+drru6yiIS0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=l4WKTqB1;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AC3606A32D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09AC3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=l4WKTqB1
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHF9NOx555349
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:50:58 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=YMzUIDiWpJaZmSIjWUtvBIBahiMczyMnvYKtY
	4rtKGI=; b=l4WKTqB15h55QqPV7Dd9oHCE6EwaWh3lMC6CIS5+tRa7c+pJge9Y4
	RhxTOPEpR8snZ4tHQ4Qapk6Ve8jMgfMf/QfOVfIjx4Y2LREkDE8r7DzlQiNaT4CP
	7MXJ8roxZL+6+717aRRV7laSHXH7pCUebrrbV4u6xA9j5US+22mRKwkJn9B10ne8
	ENEwHFhFzUt9m98za7I97cqP40TG9gTyH46rdWlCcyRXTKcn1i6d7WhCVE9qWtR0
	8aSTFZcT9HOuB0lOeKu6+p3NnDrXuN1MUc1OEFgPJvEwQ90V1AqP2luw81Lv+lbm
	/Ydmbv6Ub+HSgg2VujyOZykofG+v6Wbhg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm6vmbgcs-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:50:57 -0800 (PST)
Received: from twshared47110.34.frc3.facebook.com (2620:10d:c0a9:76::238a) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 15:50:46 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 85A8330D6EDD3;
	Thu, 17 Dec 2026 07:50:44 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <kbusch@kernel.org>, <hch@lst.de>, <shao.mingyin@zte.com.cn>
CC: <axboe@kernel.dk>, <sagi@grimberg.me>, <linux-nvme@lists.infradead.org>,
        <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
In-Reply-To: <20261122224829803Cnc907ditjVjp2YzW1gmE@zte.com.cn>
References: <20261122224829803Cnc907ditjVjp2YzW1gmE@zte.com.cn>
Subject: Re: [PATCH v2 0/2] nvme: ZNS append limit and FDP feature decoding
Message-ID: <179752264453.3006236.161924078110868245.b4-ty@meta.com>
Date: Thu, 17 Dec 2026 07:50:44 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
X-Proofpoint-ORIG-GUID: RmklEnI7WqFxNqSVLg0XXFq2cpzA1hHf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX8NbAzUJxPJaI
 lH2hk2y3aziRkAZ6BWDRMYUMA3DZIXcgMyEc9p6ardWJpYdY3kUbRFDIjnLNuHtQ7Y1uWgFSEW5
 ncnG+6sC4iyxP1QfNDIECA0D5N3vjYY=
X-Proofpoint-GUID: RmklEnI7WqFxNqSVLg0XXFq2cpzA1hHf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MiBTYWx0ZWRfX2OSh5OxNws7j
 LHM4aEZx2fPk0Pv3m0niaOkN6SoJ4PoM1r8+cG1FtbC8ohcxJUCPEzkViJoWhyd5YVvGBDNnUMX
 ZSgliWOW2vUNYKbkdrR44Lh5nW7n4W+UkPZU4vK1pl0aKr39isKSjI7qRy3tUk+x89uCR3ZWZ/g
 5zyQBQLIPPCqAhOyarnH0yp38n7dt3BZLKaF3X+bbpYp9k27+gGOKhQ3nKRBEKrL6hauORkPhXO
 1cmlUXVR4P6u2wXBhIqcC1SnsuV0fDop9BJULd8ivDu4AB+kauGfWhVpnezfIphJXe8VGwLPMPU
 49ygez8v1UKMmEY0gowfu0fhVUE36BGA23kIOpSFl7v7/UesWmcnotGBRg3S1MLswIu64dwbjkz
 mKwaspFC1X5QXxkiPEHOHZeOVwQC0gmhLRsFKS9271+wEPrRl169jnsRNKJ6VzME7fIrcUzbgS+
 TJgYlD3KnruV/R2Gkag==
X-Authority-Analysis: v=2.4 cv=YcEodARf c=1 sm=1 tr=0 ts=6b2404e1 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22
 a=1RTuLK3dAAAA:8 a=VwQbUJbxAAAA:8 a=1ac-sG6AmqdW19GXgkcA:9 a=QEXdDO2ut3YA:10
 a=kRpfLKi8w9umh8uBmg1i:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

On Sun, 22 Nov 2026 22:48:29 +0800 (CST), shao.mingyin@zte.com.cn wrote:
> Two fixes from the [PATCH 0/5] nvme series posted on November 15 are
> resent as a second revision.  The other members of that series are
> settled: 3/5 "nvmet: validate the LBA format count of a passthrough
> namespace" was applied as e52b8562e2ad, 5/5 "nvme: bound the reservation
> report retry loop" as b80093c7d0aa, and 2/5 "nvme: map passthrough data
> when the length is nonzero" is withdrawn, because reusing a command
> structure for a no-data command regressed from success to EFAULT.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/2] nvme: zns: reject an out-of-range zone append size limit
      commit: 41a438fa984676871f70ddf1c68a1a455cf95758
[2/2] nvme: decode the FDP Get Features result as a dword
      commit: d1c259851eed852156fdae285e9157f0e9ac8148
--
Keith Busch <kbusch@kernel.org>


