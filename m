Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619218;
	b=cqNoDxRoeEyzGoX0ztqDuC/4vaYkRqXfMtTLrJL9onqU+g4xfRT2t3kAvWt3qwhX8G5X
	 qIHb/CLhYtGZqaNiSul+idiyh7jlOUjvqIKao4xV69DkGOhh1643uhSdKbc9ED4FkuaIF
	 vQ+JLt1p7f2L8RZkbMqB65Dp8GWtOJhw+3NC7VuYJHXkJ1ULjNpEFYP4p+3lV22Jnr/di
	 SzyNpgE5G1WFnLhrCI7ShPlL1fU+CUTxAcaEVcEkByElDesWWmnqRTU8PLtyvpg3uaViQ
	 k053w+yVDU9Ev20OmXtd/z2qPNRrOC5mui4/S6DPRokOwKG5qIRn89UhBa3wPNI0bBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619218;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=apYUs6osOwKxmTSSTAMVSEq9KjnSduWJLi3MrV8gKTQ=;
	b=JohHLgGtmckTlLap8uK4340i3Gu/8pkSOmB9/sn+WaPDzGWJZNgkiTLM31TKNE93lZlj
	 P60Qx/QgU8zlmFdXqBTAFbCpuG7bPPKsOt82OkiIRINrMqXUZYq/hxzOygrqTUn0aaLK1
	 gzx1UzL5ha2c5k5n3VD42plaRqoISJlxB3Qr4ekc6vK0SU9/EPiNl4vflEBuBxHI2NBgr
	 LXUSoXz2MzdbZaZ1hfjAioKa4aiEQ+dfNgh/ihTmsql8+6ybNU59Op2E+EX+ly/0C88EO
	 KgFHi6Xov9aXzS3Gd5ZLAq9FBlKgoaLjBjjno5hvskBgBqnFuUG5uWpzh1jkxOr1fAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WqPjHhpk;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE405606A335;
	Wed, 30 Dec 2026 08:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE405606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WqPjHhpk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=apYUs6osOwKxmTSSTAMVSEq9KjnSduWJLi3MrV8gKTQ=;
	b=WqPjHhpkVlvmn8tsLLikeYl+AtZLJe71NIT6xz0Ln5vs8Dx7svQ2jIEOkPgBfc
	uli3QyC9ceOVdFLeg3dJHeCSnejP/yQStHxv+82ExYcmd4roEq2ezzrMZarBqWRp
	vMp4AaWketwUXxFkG1OMorHjnyN6Rn+Hi4o+lU34kogJs=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3P1I7wDRr4GpQSA--.25926S2;
	Wed, 30 Dec 2026 16:26:35 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vikash.garodia@oss.qualcomm.com
Cc: dikshita.agarwal@oss.qualcomm.com, abhinav.kumar@linux.dev, bod@kernel.org,
 mchehab@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 [PATCH v5 0/1] media: iris: fix SM8250 HFI Gen1 decode EOS and drain handling
Date: Wed, 30 Dec 2026 16:26:35 +0800
Message-ID: <179861919524.6276.1601401174261651784@163.com>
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
X-CM-TRANSID:_____wD3P1I7wDRr4GpQSA--.25926S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUwGQDUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xsmKms0wDuAgQAA3Z

This is v5 of the media iris series. The v4 VA-API/10-bit patch is
withdrawn pending rework of the issues found in review (QC10C handling,
platform 10-bit gating, DISPLAY_DELAY locking, capture buffer limits and
overflow checks). This v5 contains only the independent SM8250 HFI Gen1
decode EOS/drain fix, unchanged from v4.

The EOS/drain patch applies to current linux-next and passes
checkpatch --strict. Tested on the Lenovo Legion Y700 Gen1 (TB-9707F,
SM8250-AC) with Linux 7.3.11 and the corresponding board support.

River Zhou (1):
  media: iris: fix SM8250 HFI Gen1 decode EOS and drain handling
---

