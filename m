Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594626;
	b=hk6ye/z2oDtSxaXjQwI+UYIi4EwoAo4ERCs4g4I/YpmmJwJi1DxphFnrDGXwCZOtP+IJ
	 YHSvzNwOwFhm73izjFjEJIK2LIDj0H6/LwHZ8QBhLo54xzyqhBO6JP2rDC6AhSqInSg24
	 97s2fLrPH9WvcxYGR99zWu5L8mdOTMXKnQJ8+87LIWJOYEUpyslAoTnWmlosxlc0qWlDP
	 kJ8niDvaTZLQsCS+4/hfIIFuvxQ2we/cDqWHKWxOAxyhGT8iOwytGi2VqDSkIJWEa2vtx
	 8df+boAN9zvctZAYy0iY0sQlIGtwioXH35S3vX+PglsXWZ1wpWyfVW5+UjkqsoOPJgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594626;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D9uK27WCY/t9CNGyGia1OJoQxTmoPk7MngFjceWof7Q=;
	b=i4URgTley+sbcTj/WzYarqxnZHABPmGBkNQTB7GqX2B/6ILc2vu5hcLa250qUNYMcieI
	 YYGE4+GmTPpGl2aymVigJ2UB8WZBIVRCSFQttUIdHpdNv8CCKpV1HSJXkstxEpz+l2j9c
	 wuCdk2SR9WkulK3fAF6jQlf+4oNou0A/fcCN+KPB9HLd7KMtaoi6s0C7q7CRSYcaiHisg
	 rcLHsKKfSHEC9mD4YR6d5x/zgdibPHF91fDZL6CgbYmZEbVubtc789u9t2+Y05Ph7qgng
	 pgZf8jEa1LFm33+YgbJ1isTG+zVCCv791F9p7j7UTTWSORPU20NVnyxE1yU97mGg9pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ZfK0KpsZ;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3583E606A32D;
	Fri, 18 Dec 2026 11:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3583E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ZfK0KpsZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797594619; bh=D9uK27WCY/t9CNGyGia1OJoQxTmoPk7MngFjceWof7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZfK0KpsZYbFYnDS5n7VA8qS5BBUdHPanmhYUJipl2pxge3+l5TlpOKNQgr45cwkOd
	 bo1xXqIqWGUrxJhFonJCr+7zgN1R5LCZrg3sJJyv2wNTj/oGYkwOH0A/26m9l4qeca
	 4SjRw461Bn/ctRpDZ+OeJNxxYH53mRfP1awfbvQo=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id C8C29418; Fri, 18 Dec 2026 19:50:12 +0800
X-QQ-mid: xmsmtpt1797594612tfwb7h188
Message-ID: <tencent_52C233A145B5549DFEBBEFE82E544808950A@qq.com>
X-QQ-XMAILINFO: NmRjDopJZVxOV6nqifMYY9p5ZF0osgzyDbvAK4YGRg05r7dWe4eKzb1WImtiQx
	 hRkV7sEoDhFAqMOvCwAZhJyGdsYWpADRxCZKJSp+IGf/0o8xBcAVQRjU0hv/JA8+JB/6q2S1ZbFG
	 RkFyiEiOXQT7EqSsNmCWknIqr2bGw9uziY2zrv986t/AyDcI8p0nrDcQb9kvPEtVbYZzLgrF2e9c
	 FCyowdsuj1zISY2b8gV+dalQ2ss9HC8bdy9viMERKRWYoUtwKMtzz702UuOLyJGNBWAq1A75NAGw
	 tvqFrnCzWWigMyVLqSr1wwqNQRRWLdMqUcWuN4dYRz4T7zXjjoracjbO7k/foVPzm9AK4d5wzFDo
	 eY31SNG+EInq9y5Ar0M7B9Ohd5JsJmyQ4AoOk6tzzaGO7ma8aYpqwNTx4tCrPDXwP0XygVhq330d
	 VIzjUhu7YSQZABqxp6+Ig3lYLcd8zsVXshGzdV9uTgfvleT232c4qqKaJRbtK8ocREYrSM5xSIhh
	 78YTTTfps5RFAIFfBKJlKyTi8C8eh/NlQPBvxh+RBA1PXJLTboty4ikf5DVBp/tkfewYpB4LjZgP
	 bj2D3CDnjosWdHbyVxpvn9YHcnrTmJStwhFrjy01GiQowSOWhqHkkWh8HFNg1GvsCxYAKOcpB9hf
	 BgjBJ5YdkwufCLEDf5NY4Jv3DidGLTguPBCKx2D0nvcRsyYeGQBXWZIFw0FkTT36ATwnSfRUgava
	 l+pYResZVNQWZOrdnYCM2ZM+CiEXUZBkG85rmmVUUWtL9FW+On4j1eI22fo1Wg86KeegFXjVAIPJ
	 DkzYRyEkpBHpLCrWW+k+nQVT5tXorN4XmdEZ6H73xFscCy+XLry73Qbyl/lLbeTJkQIhwg3NZcWB
	 vjrJCqpUz9N4OhogocReztX5IS0dyXh9YkM1FPSgbxV0msOijg4h/ZTS6k4+vWZK7EyuRyTtd2aF
	 7+DUVGff1zP3MUAalRGrv9zC6UxF4r/KM1api66TAmf6c/b3ycmXfIzz6u02p0X5FsY9jR5K3cAE
	 elELCORObx2BMoT5PXGC7y7uTRZG8=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Jingyi Sun <1045704958@qq.com>
To: Sumit Garg <sumit.garg@kernel.org>
Cc: Jens Wiklander <jenswi@kernel.org>,
	op-tee@lists.trustedfirmware.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] tee: avoid phys_addr_t truncation in static protected memory pool
Date: Fri, 18 Dec 2026 19:50:11 +0800
X-OQ-MSGID: <20261218115011.1129-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206113813.9768-2-1045704958@qq.com>
References: <20261206113813.9768-2-1045704958@qq.com>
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

Hi Sumit,

Thank you for the review!

You are completely right: static_protmem_pool_init() is the only in-tree
caller of tee_protmem_static_pool_alloc(), and res.result.start is an
unsigned long coming from a 32-bit SMC register, so no current in-tree
32-bit caller can pass a pool address >= 4 GiB. And yes, our QEMU test
called tee_protmem_static_pool_alloc() directly with a >= 4 GiB address
to exercise the API.

The reason I included patch 1/2 is that tee_protmem_static_pool_alloc()
is an EXPORT_SYMBOL_GPL API that takes a phys_addr_t (validating it with
pfn_valid(PHYS_PFN(paddr)) and storing it in stp->pa_base), yet passes it
directly to gen_pool_add(), which truncates to unsigned long -- unlike
tee_shm_pool_alloc_res_mem() in tee_shm_pool.c which uses
gen_pool_add_virt().

Since no current in-tree caller can trigger this on 32-bit, this
definitely does not warrant Cc: stable. Would you prefer keeping it
without Cc: stable as a defensive API fix for phys_addr_t consistency,
or dropping patch 1/2 altogether?

Best regards,
Jingyi

