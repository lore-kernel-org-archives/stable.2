Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054232;
	b=QR7/RWSngj/ANhwehVfv9QgIKgdpfCG3NTPUYZogBFTv8NBdDnwxVYjEFRUiK0b94ANg
	 6dnlEy5qbjJ7lI2CNeJSO0NGvy9uYtJpgKXauyMKFBVJbtUn/FxDLA0iDI6b47PUmKvN6
	 vjjZ77KhKs15LkCbskeVlBVUadahN4ryIekx+QVEIahzdNpDx3hld76lrtwrBiZfi2FV4
	 LCR++SwEX+BoziDB4HTUPbaijTBR0TGZwgJAW5C59Yf6euaDuoK4BYVX6eJxxnGSOwgTN
	 ndHAaxGllI4OZjVNgRSwL9A4h8e3X8M8+FVsLAo86xhX8o5ivbtbLaL+kWuXK0siXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054232;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-FB-Internal:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=lun+dOU401l6PEH6Ada2/63dacdWV2wI0RLflBWrTiM=;
	b=1qBuNBZz7n1xI5lr3x33bx39mM5E6RADecAWwMdgAKUqa7NQm4XA1ECGruJpOAsUzUH+
	 uOWioV3MSyEuuULwV+bnyBeeAbGilD1W6Be4cQne8Blx9HjCRobVHmIjs+acqDGWpaRg5
	 j8tw+GsevaIAxcimYMEgES7lqImwx7YFXLnluJHz6kM3BgKrYi3ZCe3ne1Yo9rQ9cKwjO
	 7hCof0G6ONTQSD7ykhE4SKsBtiMHQ7orhBNvdPdSetHPxcDQ5ImDLI0lg+1Q9kLAQVkbg
	 aVAFiuOmsZqqI+Cpf7DLelKuUu1jHTotTx46v5QQJvnAIfj42JxnvzUpaJqLC02rG4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A53606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A53606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjUcp2528988
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:57:12 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4j7wh498ey-9
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:57:11 -0800 (PST)
Received: from twshared83988.15.frc2.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Mon, 30 Nov 2026 15:57:06 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id B5B8E2FCE29D0;
	Mon, 30 Nov 2026 07:56:52 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
        Chaitanya Kulkarni <kch@nvidia.com>, Weiming Shi <bestswngs@gmail.com>
CC: <linux-nvme@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        Xiang
 Mei <xmei5@asu.edu>, <co+018500376d4b835e@bugs.sh>,
        <stable@vger.kernel.org>
In-Reply-To: <20261125160418.1518007-3-bestswngs@gmail.com>
References: <20261125160418.1518007-3-bestswngs@gmail.com>
Subject: Re: [PATCH] nvmet-tcp: reserve connect header digest and align
 PDUs
Message-ID: <179605421274.2842583.3103974109744726177.b4-ty@kernel.org>
Date: Mon, 30 Nov 2026 07:56:52 -0800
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
X-FB-Internal: Safe
X-Authority-Analysis: v=2.4 cv=L9iI0OT8 c=1 sm=1 tr=0 ts=6b0d9cd7 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=PAz_-FQ8hEVmOPYdF0yf:22
 a=VwQbUJbxAAAA:8 a=tMflFmxbIHpO58c918IA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: LzL4wswyXgHLqRpjJ-laxSkiQGVfQ9IM
X-Proofpoint-ORIG-GUID: LzL4wswyXgHLqRpjJ-laxSkiQGVfQ9IM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfXx4gf1N0Y1DrA
 J726yhhp6Q4IsMoD7x1J4fcFfs1+yedvP8+P/Usx9kcYqD+ukWYGCbfVq+b2fCX8uNTN5yP7r8W
 heSpiflTxQzsvtQdXphQF77fwe+2v3SaCLE7kTDlJvYdAAEzafZclLNJmZWVZVkSVAH/NL8Wx9F
 ivf+j9hW5R+y3IY1tIVmgIrrpUtdA4jWXpNi8UMl8oTx+/C/IA6DDg1hvIoJc0UcFBqnHIfpB8D
 2LBFeV7uSjrQKMkhjEyUnrM7EA5/t4Fw/EWwCSvngqNapWMlZE4IKvaH8FiULwH17XxqouIqKSh
 qjiSUm2SHleGaYzQ+yftWUtU7MwhfyZGvxsbdfhKOJfGHcaFsKkODnRaHFcqdZKEckG7BHzfO4f
 7hQiaE1EKIzxFiyX92rCVyCO7zB7A3XH5QwrlY5Yiv4WDvD/VMStVUnqX5xAO0kva/yJ/Hnj+qC
 PgsZiUbAH44M4jpJ6Vw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfXxTR2evcZFyCT
 Ksl+9vmQjMRe3BaHT9Kl+lmfLu6CALs2jdSa9Yoa5MTWX+Lk4Bq9Cxw/Q3ZQY4y6JZXohymXypT
 uhpCf8csQkwGVxS/nz1UyoX1ZVT7hos=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01

On Wed, 25 Nov 2026 08:04:20 -0800, Weiming Shi wrote:
> With CONFIG_NVME_TARGET and CONFIG_NVME_TARGET_TCP enabled and a listening
> TCP target port configured by an administrator via configfs,
> nvmet_tcp_alloc_queue() calls nvmet_tcp_alloc_cmd(queue, &queue->connect)
> on accept before any socket read. At that point queue->hdr_digest is
> false and nvmet_tcp_hdgst_len() returns 0, so the response, data, and
> R2T PDU buffers on queue->connect are allocated at 24 bytes each.
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvmet-tcp: reserve connect header digest and align PDUs
      commit: 04dcdfc5a636ae63f5674dc03703c2bf7b8b027d
--
Keith Busch <kbusch@kernel.org>

