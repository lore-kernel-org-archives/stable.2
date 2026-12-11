Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.181.193.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980503;
	b=wjDerXZQCAR/yR3ixHRbcf05oV4/DCDtFcXzqAudIA4VHA6hcEwQnz2p7AfQsrWnYb0H
	 ARlGsIdN31Xuunnk1DnjE6daepWo+J2qgRgMO3CYAWs66ugYZfE/DxckZTOlKiXfyLknP
	 GtxXEcRGWtSd3cVmmBCu8nr9hglgsEDlOpWYWeemYH51vcrxiJ2jN8n3+JQ1Ctv2iEyO3
	 GG2JbQMzjgl5USZwUdYVu8nY1eq0maHgT1l6YE2NcqFKlrEp8Hogv+mvIhfyGvVFqEyZ0
	 YTQ0fXTWhF9pgUyfahihAm3eGl4foR4whfFYnf2h1helnzJ/aBAldTxsXHJpCmjKXxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980503;
	h=DMARC-Filter:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=d4rWAtWN9RvkWmuO5fNiKeSwp0Zu+TJSAqu6R6r5IU4=;
	b=Ngq4kzAbo1AhO3aCRQ7xILPRZcZsOuukfAgeFuyKn2VvahwpaqErLAj1AFWt5QSO6h8k
	 1zng4vmthnGmjVnG9kGljlx79wTL8u+uU1OPf0bxI+nSzDn7TqpZY/M3m2vP2vthjZddL
	 un36j0w8zi9Hml4EPUA9W5xBI4w34jVjqXuolPwgMmKkaksArtWXXZrGh3hGnXKN4br5L
	 uKPbwMSsfSuVvX/FLwyJIzlD6WNbKxVzYmkNktxI8uqkopT5qvgRA5Evteg4aEmA7tmuk
	 0OnFw3i4QCWJHiJlTbtyYeyFiGkQxIVHv3VLkFlAaIvwKq6REpt2O1b4CYwYdN0fIgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=auroraos.dev;
	spf=pass smtp.mailfrom=auroraos.dev;
	arc=none smtp.remote-ip=95.181.193.9
Received: from mail.auroraos.dev (unknown [95.181.193.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5624F606A327;
	Fri, 11 Dec 2026 09:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5624F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=auroraos.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=auroraos.dev
Received: from pc.tailf8c421.ts.net (77.37.240.142) by
 exch16.corp.auroraos.dev (10.189.209.38) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.1847.3; Fri, 11 Dec 2026 12:14:52 +0300
From: Georgiy Osokin <g.osokin@auroraos.dev>
To: <jens.wiklander@oss.qualcomm.com>
CC: <sumit.garg@kernel.org>, <op-tee@lists.trustedfirmware.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>,
	<lvc-project@linuxtesting.org>, Georgiy Osokin <g.osokin@auroraos.dev>
Subject: Re: [PATCH v2] tee: shm: don't warn on oversized request in tee_dyn_shm_alloc_helper()
Date: Fri, 11 Dec 2026 12:13:31 +0300
Message-ID: <20261211091330.114504-2-g.osokin@auroraos.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <CAGgiveUr_1OX3qvq=kH9sdVggtgK8LyiSF5KDtCfGwqdxkRXew@mail.gmail.com>
References: <20261026150345.284404-1-g.osokin@auroraos.dev> <CAGgiveUr_1OX3qvq=kH9sdVggtgK8LyiSF5KDtCfGwqdxkRXew@mail.gmail.com>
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
X-ClientProxiedBy: exch16.corp.auroraos.dev (10.189.209.38) To
 exch16.corp.auroraos.dev (10.189.209.38)

On Tue, Nov 10, 2026 at 02:21:14PM +0100, Jens Wiklander wrote:
> I missed this one, confusing it with the other "don't warn" patch.
> Looks good. Sumit, do you agree?

Seems like it got missed again, so I decided to remind.

Regards,
Georgiy
