Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746468;
	b=U6MW9Yuxt1r9wT8lZJbMIGVFs0SdUo1RpNSVaPKACZmhum1+yYeEbLqbZkP75v47FfaQ
	 KHC5VC2ZiwpOnAuioJQPFHelwSIyZSZvrAwKuGbBP+ij/rBjZUC4Wrawfl/KwgWDi6ON+
	 qSPWIkyqP7LK/5bLAh8KsPHYma2OFvW7Cx6lHg2jlmX140wNdA6d7YBHS/R9JzmshilI5
	 /s3Tn5dncI+xmqPPW0S+6ArDUeQTKY/Y+RbQA7bjm4mHwL7I3MPuQwkLEwGa23uL9HvKU
	 mzQOxObTB6NqFvN8voEhCC/YVw9BYkKdtwj3CySAF5KOWwoyMWHtS7TyAeaNP7RHXPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746468;
	h=DMARC-Filter:Received:Received:Received:X-ThriftRelayHost:Received:
	 From:To:CC:In-Reply-To:References:Subject:Message-ID:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=kBw87EV5YShxO40dTP72Quw838XcSB/Leplak7NeOio=;
	b=rPf2rEJg8ZrJyC3SYYVFwZowbGT3Ot+TytLoi8+tMdfZkvdbMb38TMlLCarPb+Th2pZo
	 85dDyHqxpTPyZwnz81iyhRkvzMw5HdEalZhdStq7LFZf5VTq/TmYh4H/uTjrVHqct51A6
	 XNasbvCaEhBmWyOvbu9+X0BIsypu3pvG2RX4rI/WyD0BxbANIGfGykwEuPPG4pJyMnPzi
	 5AhFF1sw/T4rpH9ZHrxCKBVtA+j2Z78vDZJa+D9I6t0DGzc0MI8mck7t2jr/+WGiz1EVy
	 APZfx4G4l6Jh1489c2xxKbw+bs8yeeXfy6TZHB2D0Ndycw6Ehdd8BvL/zU6szHuFoqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA61D606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA61D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Ejxhv520305
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 08:14:27 -0800
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jej9818hf-12
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 08:14:26 -0800 (PST)
Received: from twshared18108.01.snb2.facebook.com (2620:10d:c085:108::150d) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 8 Dec 2026 16:14:24 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 94702305D689F;
	Tue,  8 Dec 2026 08:14:17 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <linux-nvme@lists.infradead.org>,
        Stephane Thiell
	<sthiell@hudson-trading.com>
CC: <hch@lst.de>, <sagi@grimberg.me>, <axboe@kernel.dk>,
        <sgogte@purestorage.com>, <stable@vger.kernel.org>
In-Reply-To: <20261120233508.379363-1-sthiell@hudson-trading.com>
References: <20261120233508.379363-1-sthiell@hudson-trading.com>
Subject: Re: [PATCH] nvme-rdma: don't free I/O queues before cancelling
 requests
Message-ID: <179674645760.1809732.15467160772713059708.b4-ty@kernel.org>
Date: Tue, 8 Dec 2026 08:14:17 -0800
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfXwZCayfbrTaoY
 Cxz3Ibfz+AHm8iClTfJaAdp/3EeUW+XyvqrUMaK5N5wvPlxbE+OUpR5GJyjtXiB/NBKvCzxNyqv
 cp4u6988RNrrL+r7iJ/h5UxABkahDvQ=
X-Proofpoint-ORIG-GUID: heh7Aaq-MPzv89olUmmgBgO4sM1J5IJU
X-Proofpoint-GUID: heh7Aaq-MPzv89olUmmgBgO4sM1J5IJU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1NyBTYWx0ZWRfX5Z2W0SOBnxpA
 9Ike/qJ4goktz9THIX8J4rtR5Bxfb7XLzRlYYrfyJsEGHnXYkIb9j/L38uV+l/W6VxKjRYGijNx
 2SRAMKwhJP95Ic5pKN87o7pCi7ul08qBIAbTNEAQg187uxth25LnTjcEIoO4qIFQGi/eCuJuW9s
 +4/DvGjzh8mHyBMdIn63y0HBAUIzy82bxYCotsmbPxGZLGlWTyhGLE8WrFBq/VFla+sFi9cyG4D
 +WRvqf93T++4Z/Ixb5JF5lyJw6KEHTW4jE9aN6lW6xKpB9/UUaGbvhozEHBsmRJm1eYjpf3HLc6
 SCqoRxqgng1zpeuAV6r6JAOR0PwByKT8iK7YvqpZ/u3OioaKi+MnQEY7eBxZSCX/462/WZcs8uZ
 1sCZqlydWE2Qbs2/ZP7YYAIuuEmDEZ1ZriEso0FuGjt6Ez9rsx8yWuz0h/6SyPhDEVwA/F+xqK8
 +7TyZPYxp6uhyKgjwwg==
X-Authority-Analysis: v=2.4 cv=fZo4WEQF c=1 sm=1 tr=0 ts=6b182ce2 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=VwQbUJbxAAAA:8 a=JSr4ExRfInaOOWpeRz4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01

On Fri, 20 Nov 2026 18:35:08 -0500, Stephane Thiell wrote:
> Since commit 2a8513091d2f ("nvme-rdma: parallelize I/O queue allocation
> and startup"), the error path of nvme_rdma_setup_io_queues() frees the
> queues of the batch. The caller cancels the outstanding requests only
> afterwards.
> 
> This matters on a reconnect. Error recovery leaves the I/O queues
> unquiesced, so a queue that went live can have requests in flight when
> another queue of the same batch fails. The QP and the MR pools of the
> live queue are then freed under those requests. When
> nvme_cancel_tagset() completes them, each request with a registered MR
> ends up in ib_mr_pool_put() on the freed QP.
> 
> [...]

Thanks, applied to nvme-7.5.

[1/1] nvme-rdma: don't free I/O queues before cancelling requests
      commit: 8ebaa6e846f2a27edc99450d16f62f485f7fe68a
--
Keith Busch <kbusch@kernel.org>


