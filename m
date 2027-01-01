Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801868;
	b=YKj1jah3iU9etDEJm/oY+trJM7OOyISbsteWi7cP8Gm0tpBTY22ChAiS2sZUldrUp63X
	 LiPN8C1eEE7CO6FHT5TZTzAg12UG6uX6MZYGNwclS3A8bPUXPipodDwBotHGeeaplYd+G
	 zKDGDk7wcPmqDXb2b//iTzaJvCQYwDPesJpiQ8pFjE/NdBGcSFy/ntNuw9rbfc6ghULqm
	 EztPiTCNe/XULU8Bc/VjPNKSRq9+gGlC5xAnmw0yJmW7Qg/HsuHGplCkJXcYHX2cC0OJm
	 dGW4/JXObUu1MXa30os3FLByulkojxxlIou6QJwabk6W7NXXkHIYmx7IEeevtOAhn0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801868;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=BJ2UuTIEJr6UVrzTRvDWnL1yMtl4dgoLULIe6jqNbhw=;
	b=U/urSMMizlr1R68Jeorb61y+5faS4tDXMM2e8EQtE3zHEG4xsgmoF5SuilyvhRMvwj1o
	 rh+bAVLcQCKoBluuo1C5MflmTJP/paRcuKrGY+dizPSj5ZU2GcSl+hjSfy8BHxlKVfAn/
	 GNd9y8fHrOJVHRj3WrzXe1UgIDLjbpXNvdIU7WUIHM8JMZeUE6ApaA86U6hRJgGBkRK4H
	 9hYKxEBia2ddBCnPg2hYMDIV+uxVhbhYQr2lBVCp8E8WH5sca2Kk5QgRwHqJnGBhYeQYG
	 hsgGcqoj/RlEi7ALQHl7X0FVjxc6aNeAbiG7PkijDRKsP1TWsNdlN/BM7KEHyOB2idA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=XgXw0EGr;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B36F606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 11:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B36F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=XgXw0EGr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798801864; x=1799061064;
	bh=BJ2UuTIEJr6UVrzTRvDWnL1yMtl4dgoLULIe6jqNbhw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=XgXw0EGr+t23XMmJWDgXCLGinp2p1W4BVtHBnGylH40pKpvaiWaYndikoIbyEPyqh
	 qggTyh2SFPMN8P3q2B5m1w4nKgA3bZ9dfFBK4VglLvCIk1eFHmZvn4hkmXnu9qH+wX
	 T049H1N1Hq8rbCKcOKMQgshRigraZSzZ2078Lju73h1pclTmSfFioS2GDJewESFxDY
	 BigXmq0X4knrqX+FhaPpzRqVbWA2wC5rRiETjCPdZ2AMKkFwZl/9AgAvmOWzO2tQD2
	 el4vSk7z1DNB/oV5GwunFpH/kllH3uDuU2ATYekKW8j2HTsIdUrOwjQfcf69RMDFdW
	 LgaMxdP4Ogzkg==
Date: Fri, 01 Jan 2027 11:10:55 +0000
To: Sasha Levin <sashal@kernel.org>
From: Yun Wang <arsenova@a7snv.com>
Cc: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Zhao Li <enderaoelyther@gmail.com>, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: Re: [PATCH 6.12.y v2 0/5] Bluetooth: hci_serdev: fix hang when unbinding during setup
Message-ID: <zrEfKg5xM-EaG89cs8HCYuZson2up7ytgBb9QO4hz28SPfQ4n9SlcymCnsNEvVWMvSY1Fh4yNj4nKfD99I2rVWklqsmplR7bIflexByFqfo=@a7snv.com>
In-Reply-To: <2026-12-30-1-daily-reply-0001@kernel.org>
References: <mjDo960Edrk-ApEpEpPDNxU3JgaJ6m3yYhLQxHYvi-ocfRrny8YvCImbSQCMkspnAcpGh3uTe5udsN76UBmzkQ2jEtJXWkYNHwMtOOFHK70=@a7snv.com> <2026-12-30-1-daily-reply-0001@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 97a9627318b227d134b32b5b83d21da4782be1ec
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thursday, December 31st, 2026 at 4:45 AM, Sasha Levin <sashal@kernel.org=
> wrote:
> Yes please, and a v3 for 6.12 as well.

v3 of all three series will follow later. The 6.12 one matches the 6.6 seri=
es,
without ee43bade37c4 and 62fd917f6d2d, and with the fix for the
HCI_UNREGISTER race.

> Could you also report the hang to linux-bluetooth with your reproducer,
> or send a fix there?

I sent a fix to linux-bluetooth:
https://lore.kernel.org/all/20270101110226.3329362-1-arsenova@a7snv.com/

Thanks,
Yun
