Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757473;
	b=PViz39az5Uht6f7k+zrMQE8rh3Badj4pUaxDPFQbIrxmT6p5gD5N5ku20CFvyEWDhjYt
	 rk9dHE2LEGLTXmfCC6qenY12f3O25CQBSah2Sim/A7dJbiDFagYYJztQVoBGyCqSewTi2
	 wFEuptw+qqLyGAbZVZgJcIFNpkvWc56Q/QqJEuPsQAWiaTmQOVcY8B71lTtBYvcyW4ivI
	 0wqGau4tytoiK2VxPfGsps5AHZQeI2o59Z8OrUB/0vP3hKWuPeNMZa4wyWfA6RKb6ynKo
	 1xGTSIPOcI3HKpAn1VUCeCdrWEKCPvu/eSOV6Ip2E0FnqOA8LYDkMACBmTcNXS9uesw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=NPlqDS23bpmBVck42Ls/2uP71xoJGpve92azWAlLLO4=;
	b=k6B4hz7WrmSrC8+fsXU8Ss5ZN2ZNc/85NcNboW9hLoh7Kww+fK3QjAjDMvZHzf3xhIIT
	 wrbLi8ZQmnfh61NJi5ZdNKx5TouRxAPJdgoKHo97Kit/xgZZ56goAwSSuFhQlf3Xo0klo
	 StsY9KOC+8YBI4Qvgd586drn5xoeSiQIDxlJliHqtgtMS7gOzeI5hqg/+blOicvD0AYpO
	 4MZwZHnIrcGejkbhNXv6Zf+89CcAnBGnsrc1sNUDUOcCYsDsg9DPiB6fCGzq8csesbIq3
	 bXIDU6vpDpVC/uh1Pdz+ZMgUuuq07C7BbPPLPtPnTYrkipDd1wQylBfENhEQFYBsykA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzzi2XNU;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AADB606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 09:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AADB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzzi2XNU
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a2a394335so4252703eec.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 01:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757473; x=1798362273; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NPlqDS23bpmBVck42Ls/2uP71xoJGpve92azWAlLLO4=;
        b=nzzi2XNUhlKfibUFD73ZADYU0tbZCC2WcAcDcltb4l04XOpfvCNCQIVShMrueJ2/ek
         K0y/i1HDjuPEfawE0GPHJp91nKBd894jD7o8Wllj/y7spKe2UYJGJwdbIeOg613uK9q0
         gNAdp2aS/2oa0WGX77dIWeGoLjj4gXswVFruc51T47847wyfRTu+8H2q6mRE3V1v79Yx
         hGPfyyW43I7DoxWQc+1wS3dcN8yGMCg6HuKDN+oqUNJaMXYNnAS93myUouHsrJ2RgbQz
         d0oMszEV+61Bw/WvpM63NIzsfj0tqsAG13fQtmb1dbHbcHGHLsaH6cEpN29rGgA+jRH3
         UwYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757473; x=1798362273;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NPlqDS23bpmBVck42Ls/2uP71xoJGpve92azWAlLLO4=;
        b=JnwsSsEgM/bGSg9KGUa1frr8a79Jgz0nWxyB071tcq4n8ltrqo3h6mDtcV6eHDbhXd
         nitPvqvtveBa1OYk48dMNIGhgk6HG7Khngv/AieP1d6PS28WSceIG1TvVJ2FKlGJMOzp
         umhLtZ0/J1ayYfYhu7hMnaubKHjy3qvGXUzOT0IHxKtN+729Jd2JGrggPVtusWtYKauN
         JN8DKbQHYjQejs/ImIFKjM52mslFmKDbUdHKAMUJ7SNIqav0AQv4bc+92AGxd44j3oU9
         TkDSfWxJ8SwGDBDV4iq4S6xsO45u2IPd5obSG3vRtCiG3lASmh8WNJ1cg5ImXNWCOazX
         VlLA==
X-Gm-Message-State: AB4q+uGmeCkMnexydj2tdoXvPFvKXwNKijIFH9JEXquX+xmWqQ2ICYL+
	zgPywOzfdeOhHht6DHRx5wtzA3XM+CkqNoAGM4YtnGcEWjtK+fAO/RVuhGAplXvqnzhqQw==
X-Gm-Gg: AZFdTZdqxLL/Ji37ndhftV+B74/RWjKpoR+7HHbkjszn7iJbWshURlLngmI9dZNPeGo
	tsSGV1B3P1Q+4swtU093g/Tq2mFYwRMcgjdnfF+D0O+kT6QqxPCqpZ18roKdydYtMdEtrufER0w
	Kvvtvqvq+Xm9o2VYOiJhMwhlWLeywY/5gGw9fVFl6XHBEkHwkTR0M20QwIGCBPpmwop4f7bH2m+
	k7PS0gxUuk0KuniI0ede2RvPQxtMmqoZRzh18s8GytufZllcUwkq7M5zlF0qu7J3KsFOswrXyhb
	mUJ7D9MSMpKJY7XhWQOM5/cIQjTFP6O3U0xamKgTjWQ8Dt66FcPyv8iiGhZv1om2L5IZ7hokucF
	t0L4jY3Wa61Ba0q8r0CiPhwEd7u1d5tGdpSMXMmeM8AdOmDBkTM0IpHVbF2Pb1T9cIDZ/100ixD
	dyKImgx8NecT0IwOrWMDOlF1x+Z1nd6oB3Zjk9geS4NP1mifXfx8nGGxk+SHbDRxMcmhz4Gojl3
	ej/HWtvikehBBwnxqYTWL2iLoOnxJ7PX0EjHpxgdPL+IBTlaoKFGC6IG0nIWUzjqkh/NvVsPeHs
	MOOzxh60fmA7GSEQndnEesG34mMfVL0LW6JiNC0n5TeUl3JpQhoH5kb8+Yc8Fzc44W4eWMUwlgY
	aPBiZ/SzmhVr5ip1fS3tPETYNrp7Z32ED8kns4A03/0Lzd4FMqGpAJivHWyrW7Is5FTUzLGnxWa
	z40JiiqxW87TmcBVXRDkmnKD3Q325sJeDqLb4Es1s1tdStQnFrNndM6K3ikIyhdps3lJvvHS+vW
	G8jrxwX6EfjBENTOAeV60JWofY=
X-Received: by 2002:a05:7300:4315:b0:38a:7bc2:f802 with SMTP id 5a478bee46e88-38a9a38f356mr5729668eec.21.1797757472540;
        Sun, 20 Dec 2026 01:04:32 -0800 (PST)
Received: from runnervmee2he.wvulikr3bsmurkkkxzgwhjvena.yx.internal.cloudapp.net ([128.24.160.226])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm16980183eec.24.2026.12.20.01.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:04:32 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v4 0/4] md/raid0: backport device count and allocation fixes
 to 6.18.y and 6.12.y
Date: Sun, 20 Dec 2026 09:04:31 +0000
Message-ID: <20261220-raid0-cover-v4@ylh440104.gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>, Sasha Levin <sashal@kernel.org>,
 Markus Elfring <Markus.Elfring@web.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

This series backports the following two upstream fixes to 6.18.y and 6.12.y:

 - 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and devlist al=
locations")
 - cf5963d6781d ("md/raid0: validate device count before allocating devlist")

The 6.18.y patches apply on v6.18.1 and the 6.12.y patches on v6.12.118.

Changes in v4:
 - 2/4 and 4/4: keep the upstream order, i.e. leave "err =3D -ENOMEM;" before
   the device count check, as upstream cf5963d6781d has it
 - 1/4 and 3/4: add my Signed-off-by as these are adapted backports
   (kvcalloc() vs upstream's kvzalloc_objs())

Changes in v3:
 - commit messages now carry the full upstream text with the Link: tags

Changes in v2:
 - ...

Thanks,
Yang Luohan
