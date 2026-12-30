Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622094;
	b=dXCGTHWhezNOW/V79xKAHa8VrJxTdqljsR3NCjWZaa3v7LS2B/O39QD5oJAadKzInkQz
	 kH9MFo/bCoXVjl2MtNkm2jch/M+8OLrbguvCQEPs5ThlvQiUeDeUDcVMwlxvui0WH8SgX
	 urCOZ1EXYZqWIn+9is9XVu95Uu/7lRHslJhlkT7Onoh0K+/Vzb7xEJrutnaysahmZRLP6
	 Y+lqsms9pKzm47gMxP9LaVNoJp//wsGEFr0jev4nOldO7vJbTinX41PWgxpXNmRU3ZpJ8
	 HGb/UoWwLAXGcXIQi//MLFeOpmPY3CrygJka4qdv1XzVYJlzbqnPUJss0pdZheHYygw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622094;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=xMHsU7Kig3GPbLmFe1kwcoCXGRnAbpGRXgLq/R7lGNg=;
	b=xv9ZnkVwmi/AIUT/QNUByFJwklOZXyRVeSUxsddSZtKiN8lhNJyjecLK8RDsPbCYkmuS
	 haueOCAfZDnRn0l7tSsp9BRPRX3pUVrV9wvOlcUS/nFb0XpZBlWHEajdaqdsaGnGqiua1
	 BDIk+ZPI7kAdGY5jkc/0AC6qAhgCQTVTa2MKXDWZ3HxHsnHcqVhsB+IF+Wjz6uAFTrI+i
	 tndcp4Dk1yJfElTPKyocIBt9bz1PvATyBq2otuwfk2s/KtraDD4o+VbfEEXyka+yeSvCv
	 0o75b5tTE9WhDAP4ucRBpHJ9nTDuMyQWjSVNeV06R+QmSI/LS7DIhEVjQamYM0pxVpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F6KMicOE;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A453F606A687;
	Wed, 30 Dec 2026 09:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A453F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F6KMicOE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=xMHsU7Kig3GPbLmFe1kwcoCXGRnAbpGRXgLq/R7lGNg=;
	b=F6KMicOEXl/tRz9+Pa5ucRyRYXrdNouo5SAwYJ/iX5qoSvruZ9+Aik/R5Jw9eR
	0EqRS+DueVhinmSST8GVWX5qLl/jeGPKMnIOfjfu1nq132V6qdSin2hxA4CrIhPP
	gKuspUoatVUo/QUPDgmGVFVsgicTCwKrH0PgcBy40XO5o=
Received: from NUCI9.lan (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDX30l7yzRrd7rxOw--.55931S2;
	Wed, 30 Dec 2026 17:14:35 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: vikash.garodia@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com,
 abhinav.kumar@linux.dev, bod@kernel.org, mchehab@kernel.org,
 linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH v2 1/1] media: iris: fix SM8250 HFI Gen1 decode EOS and add VA-API
Date: Wed, 30 Dec 2026 17:14:35 +0800
Message-ID: <179862207524.18980.11438632794213979815@163.com>
In-Reply-To: <lvbrzf4dhbqshivswqyc2j3rleyutcntxcvlpyjrs2kjwwkefs@okt7yzzfwqqb>
References: <river-v2-08-media-cover-20261228@163.com>
 <20261228162350.6602-1-riverzhou2000@163.com>
 <lvbrzf4dhbqshivswqyc2j3rleyutcntxcvlpyjrs2kjwwkefs@okt7yzzfwqqb>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PigvCgDX30l7yzRrd7rxOw--.55931S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU8yCGUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Bz5-Ws0y3yjsQAA3O

Hi Dmitry,

Thanks again for the review. I split the iris changes into logical patches
with full commit messages and sent v3/v4/v5. The VA-API/10-bit patch and
the EOS/drain patch have since been withdrawn pending rework: sashiko
found firmware-version/platform gating issues for the NULL EOS quirk, FTB
buffer matching and duplicate-EOS flush problems, and other state-machine
edge cases. I will rework them separately once the firmware-version
handling and state machine are solid.

The media series is withdrawn for now.

Thanks,
River

