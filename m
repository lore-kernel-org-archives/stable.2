Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221179;
	b=bzfYGeh5DAfKYebbOQb969vx6lDKmNHiK3Q1y4TEt9o18xte31KQR0/iz9j7ya/2jInL
	 HzXlFKSukvm8/LVO/pcSIIpVT180B1jhpHlLz3/FkjDCGgVZdU3M0pqx2MmGWx3m85LvL
	 RIaZTVPcp8qIlku5N/gpkiJOUDiX2uD0KpIex7ZPaf3B3Ju0tcH2BMUKbThLWUJYchV0z
	 s+lEbrIB0E0deErT+WpDaMwyi6LFAIZMJJ0wIKZQh7unHJk8ouumEh/zj3V1UtGXACz8/
	 IbQUVIDG74gUiy+P+ZWsvnyqnDubycYm/2IsEOMDFhsr7Wa4Z+RZNHyLQcn2jGp4seQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221179;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=x7i5Okg/sEEuZWKOxxJVG81Id/VRCgfeZ9LpamlSPE8=;
	b=NAyCG8cXZg8trByeOaLqDv1JNfzk+NMLubdANSssBzXklj16zmDjMQhXnWKZr82ccxJ4
	 WZLaD9fZWDjG7WzGs+DzI8g9GuvTLF0nrQtH0hniRGSGXNwhfU3Zkj+EYCkYZArL0a9r5
	 mZnD0wazC+AciA6IS1VwKZj5+SOt2/OsBdJx8YUhxni57LZjEO9HdZHi6Wf22jl0NEtgB
	 is0JjjU61d+DHx3LjpfQH9ivzmPfk4BDn9Ru1nOOuxF3NmIMS4utHmt5vWA2yh/TZ+6qd
	 jHw35tWcymA1omnaUjx3B7PCCrklQWa01Iq1qd87z03PThbLgK/2SE1XUt2Kwo2sB6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=V62V8ZsM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SGD5aSeX;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53059606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 04:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53059606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=V62V8ZsM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SGD5aSeX
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8DD2E7A00A3
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 23:06:13 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-10.internal (MEProxy); Sun, 13 Dec 2026 23:06:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797221172;
	 x=1797307572; bh=x7i5Okg/sEEuZWKOxxJVG81Id/VRCgfeZ9LpamlSPE8=; b=
	V62V8ZsM1mI3Oflypk3OEYJ9GYkoewNfc0/bpKeDmgPlAM8XM1ZndTKnREcjgC9R
	Sznsd23VCHJFjJLKuGjgtBOqLqgEqRbS8k1mgSr+MBtOVlAbHbMmua5xrL7Xbs7P
	jpL6NIoMPDeJJHZGtfx0d6JUKRqZHnJWpMJyEwcvBwjPVLfzm/J8g7nyHrJUDqz6
	iFROwbUlMyxZN8rJ/faeXsLaj8dzVDEr/Z/YxQ1fQ6NyB17aeK/x6AMFafSggCGL
	nBPLRiP22CbaqKrSyp2EZXpOpqdsmeDzBMrIXgy7MKSOUcaoJcP/sZj+mBHnuFTB
	OhOLeO3N4qrCI5dJ43OZSg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797221172; x=
	1797307572; bh=x7i5Okg/sEEuZWKOxxJVG81Id/VRCgfeZ9LpamlSPE8=; b=S
	GD5aSeXutQt0KlCpG1TGpXsveSCESv3Q3l3LImXInwPHlsxxeTp8Ln/OAitYZ6n/
	SDeXlcHNs3Lfmb24B6GNSF8AtV546l1VhMc+IFOumt3p9zLeZxH6fTMbBfFKtzyu
	G0PTh4h5EYXm8ZnKYISdc8tk6rmCCVOJwNLL25h1Y7cSWm7bRik658/+1wGKc7+K
	mML+4uEvz6ROQqKX+skXd4A+SDGO8zjJi9VLIif8hKCTQGCbC1CDZtKlocMroQgN
	f+z4EEKtwza5N9AdHzDKrJGxFBjx+oJc/2cLK8HAbvv3fd5cSgWq2kajHrYU+qOW
	KV9t2szm2ylNaA+klFh7g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797221172; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:M8Y8OWkEngBD/KxvtMntFe+R/Jt/gnB3VXjLrI/HfOE2h3v
	gj5O7UhPKjlltQYfrZwnwvOrxtRMAnNCLkrhYMk1QmAIztuRyoyOv3upLpnE/zld
	R0rxLz8/PkLqahb3FK1+nbNGUYFmKdkCX5EwonPVa2PNFvW2glke99gXnpuZHe3k
	gqFA4wAuC91zJPZ3IfyKmK8jyFgFSXguEP0hNF1jv8l1thLdec5khFmVXH2z3HB9
	gf3iWC3hYfRIwvLfKKAQ4/dpJluXWHO4oAGKTv/G60MOHfbsHzL8MYyL0CLp1J+j
	e6Bayyzeeg/+hCe2U63GECJJ8OQ9xFx95/hzYZw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:TA22jqS36c/Ge87UKOM8oK1Zmk06JiPm1VNFZludxJY=:epJPtFnvmZpMqLGnjZRgt1lR6cjQBu3hTYrUy55QhpI=;
X-ME-Sender: <xms:M2sfa42DxgMUCwmFrT32VTSYgZHGc593ZVTBpxJMFI9ubktH-Ejwjg>
    <xme:M2sfa-4b5D49CCS6CRgLVRFJBUmwZOynjTguzm_d4wtj-vFcjJfX4AjonsVmvrd52
    I79ORtdGzwAxucn0xSGKcm9FjdVafwQGZuYeoz3n738d5pSHQHD9tu7>
X-ME-Received: <xmr:M2sfa8Tx8KP8o1Ljo_NLQ0mR7EPkluVNFd_AtR5E2GX6AfPaHok-SL_akuFIQCQxaGeHKgTeZtyKhTHZpjXechLGYCA9SIu1>
X-ME-Proxy-Cause: dmFkZTFz45CaMxG4A8054Zb0u1uYlaT3sQTpYJ8Nma+5OuvW+BishGPpz8oDcwnGRNoQ2H
    sU3dgGgx6C9t7P9HbIMxecQNmR0/aNHZhHzF0nd5FjizVWmN99oNJeEqoodc2nDWeatbzs
    DNHkhvLmbP48Viy3AUu2wzCpAz7BRfu+j6uxNQGQrCuFVh2UITO/k/YrSHhrjuEf5iSZL5
    0L8IFR1O5OsgsJD2iFVAm1ReOJuozM/nIVjsk84qtgiw0ExOxAB/AiCUufd6etTWUCPXLQ
    u7WbezVvS7lupCbilIT+1IOnJCoyTVwgbY3fkdaLXdRIZl0K1xrzVYacDLLa5JiZhlhjSl
    onAOPkCEy1CLrpibr55Kw8y+8CNP0ykEDn7uhOYsKwv2J5IyXq0izCKO3lVE0LGOrFS610
    eLtfkkgmLBNFIZw7/ObuI5fCt22zyIZeK0DHwImIT0vssgkigZL5hlJM7OW4cHApzrJLf4
    3lkbN0Q/dBUfOcLk2tFJMl6OTXjss1wSez155eNybuure0pNk4/pbiswmk2Wzj479K5Pq9
    JVnYLjDyWBkqiIk8ZvEcyBE1QRkZPRR7blds894q2tl5OtFgpvFLXkaRsppFcM6I9+uPZJ
    mw/VFQk37oN+XWxDfuwpymnh4eHPzHjhrurQU5OkiS+AdrsmEMjfBO/zqMPA
X-ME-Proxy: <xmx:M2sfa7VFK1Lhjdt_HMVMR2Kx17RFa4tomLin_pPqgocF5MN7TQAFfQ>
    <xmx:M2sfa5Hic1woLxosPzMsZJYeE91DSUsBnGUcbSI1hOxXvDcIv6wtMg>
    <xmx:M2sfa2ePkEHBT8_4RJJOZ5SLNJHQc96d_ziZI8E37RmftTsC548ouA>
    <xmx:M2sfa6qm8BnuHi9m7ypSl7nqJkDvnrwE3xpMdvbacn_UPV2aIwvdUw>
    <xmx:NGsfa3HI3ihRP5RwcfHutHwmfPm0ihFvM58ax6FkU9adUQsul29T4zOe>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 23:06:10 -0500 (EST)
Message-ID: <2909f352-ac2e-4f51-ad34-5f614b75b538@pobox.com>
Date: Sun, 13 Dec 2026 20:06:09 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [regression 6.1.y] Linux kernel Oops in f2fs_issue_flush() when
 booting kernel 6.1.191 and later
To: Sasha Levin <sashal@kernel.org>, Salvatore Bonaccorso
 <carnil@debian.org>, Vivek Goutam <vivekgoutam2003@gmail.com>,
 1155086@bugs.debian.org, Yangtao Li <frank.li@vivo.com>,
 Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>
Cc: Julian Lorentz <zsiamion@hotmail.com>, regressions@lists.linux.dev,
 stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
References: <ba94d173-a6e0-46d9-9336-77f0a50d9c07@pobox.com>
 <2026-12-13-1-daily-reply-0002@kernel.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <2026-12-13-1-daily-reply-0002@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/13/26 9:25 AM, Sasha Levin wrote:
>> 6.1.190 works for me, but 6.1.191-rc2, 6.1.194, and 6.1.195-rc2 all
>> oops when booting.
> 
> 6.1.191 got 967eaad1fed5 ("f2fs: fix to set flush_merge opt and show
> noflush_merge") and 458c15dfbce6 ("f2fs: don't reset unchangable mount option
> in f2fs_remount()") without b3d83066cbeb ("f2fs: fix to avoid NULL pointer
> dereference in f2fs_issue_flush()"), which fixes this ro to rw remount case.
> Every newer tree has it. I've queued it for 6.1 rather than reverting the two.
> 

I just tested that patch on top of 6.1.195-rc2 and it fixes the oops.
Thanks!
-- 
-Barry K. Nathan  <barryn@pobox.com>
