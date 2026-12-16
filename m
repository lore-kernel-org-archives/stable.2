Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435408;
	b=Ydiu/+Yl6Ko7tZCZI9VRVgIiyntdT2vLKCYiwI/KPhInbmq0mLuGwfc9mKwKVheGjspm
	 k+D+Uq7ok5TwdRcGoLnr3sF5sRse7uDfy3niItjjNQ6nLlewB/q6xe90CnIzalZjM+Gnr
	 wTYG+PLuNfX6EFeePk0yF36i4mvJWMOW5CzCsoQSQPT30RC/q/UZJILzu3Dzl5bZDS4YP
	 L7S5BtOLf0S+J18/m6gXW/0grii/vogC1Nd+JWtLvc1MQI/+jbJgo9yNUVa23mCAIFPLU
	 3wtjJ7Nqjeqm8Zi6bAocC19g+kOmSMXQw4YjXTkjg24Om/uGdXVTea9WABl1bFKVIbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:In-Reply-To:References:Subject:
	 Message-ID:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=EpjyVfebrq6p1OA4Hoxtih07NauHXrLQfEjNhYiJOU0=;
	b=ATx90GzTxRgD6OhTj549E7ge4C9bWI3N3NKqbS93oy0ksFLUhKqw3kXXGwosZKFYCppN
	 YGe/K7dd5AQidkfF+1YTVuSFNI6wH3ttc0MCZZ//JGqPd64wSY8VEfQVx4Zh23gUT45sw
	 kk00NXAYx/82JiNwYcUDjUZ3JODiPV3+qS30OakhELOTPcdPx5DT4ETLxA5km0AbxBI0s
	 IS0T4wbSoEsCOgoRsBVe8Mc8jTaowJ8KtFQqgh5xmrAbmJPcfjY6k6wCAFe2xWOJzGqJM
	 zXBZrVMi0VykOZxwCGL1CJiHq7wOxapYGEcCyFfFUljrF57/IQ23Z6GL7uSj8TAKBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="LJy/JKmy";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA12606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=LJy/JKmy
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBdJOA1213977
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:36:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=EpjyVfebrq6p1OA4Hoxtih07NauHXrLQfEjNh
	YiJOU0=; b=LJy/JKmyAjXLyzSfGIKdFQRBV/09xdjWQuHWI0w+cZtnVSWMlBkK5
	aDj7JAQURL6aH5oaGZ5cCKr1vOTyO3QrSWEiqltjTmoLo3aV/sn9jzJpzGF1o5qX
	G0nWOCV4DCBdD8XnMi/3Pn+/syLmyDrVPA/Bc1NrbHJfumAObC0n1+U0aNzWsqBL
	oBezpIc1NBpeCWgEcK1YINSLER5WCqyiF+8aDnVN393+ku301z/5bkV0n02L3BIO
	I1RDsxIUp//QiCxVq1gI3YNX/8VZqz/NCEhNnJ2jibH+dZ/ojjatN7exeINB+5AC
	kZbWNQAbdy1dh3XBWo0Qqu5KBS2XbagFg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jk5sshe6x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:36:46 -0800 (PST)
Received: from twshared16294.02.snb1.facebook.com (2620:10d:c085:208::7cb7) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Wed, 16 Dec 2026 15:36:45 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 088D230C8A45D;
	Wed, 16 Dec 2026 07:36:40 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>, Chung-Wei Lan <zwwe1f@gmail.com>
CC: Hannes Reinecke <hare@suse.de>, Keith Busch <kbusch@kernel.org>,
        <linux-nvme@lists.infradead.org>, <stable@vger.kernel.org>
In-Reply-To: <20261215191826.110245-1-zwwe1f@gmail.com>
References: <20261215191826.110245-1-zwwe1f@gmail.com>
Subject: Re: [PATCH] nvmet-tcp: use an aligned buffer for the TLS record
 type
Message-ID: <179743540003.1990787.15002033304665616833.b4-ty@meta.com>
Date: Wed, 16 Dec 2026 07:36:40 -0800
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
X-Proofpoint-GUID: elVklXcNz5hxwNyk8b2tYpBF2lgEWInE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX/DjnjZx5/uoF
 hyyAJp/3jgxnHAClTAzLZw8iumXUSS5cWzCI0dFyd/djN8u9JZHq3saumOatTwotH6UNqcB4p7q
 IqXW9b4XNl29HJDLDVgY6P4X9RvbxpgDMMeUdOFIlLVbkvFQKxRvF8Rd3zjuT5cKjEnrWk5fi9e
 QV1E7X0dha9IwNtDlRuVY2hSwmBi4IVvh1JgBHTO3VDxt1e6iQWSnYk/T83QHRxsvDXt9ab9exi
 8IKim8xYf6TdkQ4ba0gAqeW/v1pvr4FQwfvqtTZ8iN3JTufoUAP9YRURfPOZmhlrQilw528oDz2
 jSj57Nrbg4Y9p8IfCEKkr+2P9UbaX/CVHdqC6Z8fzupOqp1hLGMXNE8U9X649DOqSkyyKgXG4L6
 2vR+mKvXO/JVswQ4Ii/A0OCbPJiWqiK25McFLxO6lAoggGcaoPdP/VxLXHZTJwdxRQxZQij1KwS
 g7iFLWg+JQhu+bCsSHw==
X-Authority-Analysis: v=2.4 cv=YeIodARf c=1 sm=1 tr=0 ts=6b22b00e cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22
 a=VwQbUJbxAAAA:8 a=P5PeRyHCSY0NnE5sMf4A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: elVklXcNz5hxwNyk8b2tYpBF2lgEWInE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXxV3FIBhFRBxn
 wXsPiwQ7nuTutt1pX4wIfFqkXULK48asGiAh3Y0L50W2UC5irNcPK2faAYrN4IfeEtJrgEZtcyX
 pAMdsWNsXT/kbQIkF0V7bYmQTjJPCvA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01

On Wed, 16 Dec 2026 03:18:26 +0800, Chung-Wei Lan wrote:
> The buffers that receive the TLS record type are char arrays.
> put_cmsg() and tls_get_record_type() access them as struct cmsghdr,
> which needs a stricter alignment than a char array has. The buffer in
> struct nvmet_tcp_cmd is misaligned in practice: recv_cbuf sits at
> offset 516 of the struct on arm64 and at 508 on x86_64 (defconfig), so
> every receive of command data on a TLS queue stores the 8-byte
> cmsg_len at an address that is 4 modulo 8.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvmet-tcp: use an aligned buffer for the TLS record type
      commit: edca518f8a5cdfd79dc0ee0052515006f582a42c
--
Keith Busch <kbusch@kernel.org>


