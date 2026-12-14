Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207143;
	b=A7jaP0VhWYyAiJGCxfa2Eq83H/iYigagKnWYuhDvoRT49NHbcm8qL0NXK0VkZw8SJPfV
	 eEyVgJXrXT+IGcWoC4cB2phJT8qdPO0rS856yy3gisTtmK/cmv85f4O/AMM5GV8JTgkUT
	 OO3Vxo6Sxtj4m1wva/eDi29JGeTVjv8vBL0UDlyBcgpPFlSbbVduaNIEnxh679LtvhLJB
	 k7PWBYCWWM7DCsldvHT2C9Qp2dxSp0Y/IzlS20M6gRp3kyYxPkFYaAUNZOVGUTPh/N1Ex
	 hEUljviewn7onoMlT904PGQHADISaO75QSxd+ki5HEl47FPAXBMLY4apYnPHYV6wrbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=TB2jVunvvMzixAmslZTbS2q6ShUs4oetwSNjYiJ/oMc=;
	b=mJKqCraNylWPTkRnBB8XWMQcblrhHslmGz77hq/kLYUuD1eYWEpFKSgtizBJNvv3m0pt
	 9Qk5Mep3+nDrT8u7N+JI9sPp0ug5Jx4O/hZCL2WVXjL6TpPFP/r8I9l3N4mR4yqDZsyWz
	 AzH/24LCxXNz18DhK3xofA4gv/JX6uFnEPhGz3hYkQnXS28jfhlgByKHqau2lG/FZ4RJ/
	 LiWESjdUN9Ra8TDSRdRCvqdWZxXmuNmWcxGryIrE73ogaQgIv+ETw2KpGIZzzW3qEUKXa
	 KE8ooz+eurKAFwIGhjqFkvOdZiLhXpUDTV2PqxhCFWHtwNS9zwtu+XI+mJpnlRieA5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1d4duju;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8D3606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B8D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1d4duju
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d60183f9so4156445c88.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 16:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797207143; x=1797811943; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TB2jVunvvMzixAmslZTbS2q6ShUs4oetwSNjYiJ/oMc=;
        b=k1d4dujuUwc/jsD5yoMo5oW78cbBLwWJY2aZy6dpNntYxizs0Rr26SxZq2RwBJJFga
         OXej6Zi383hokqQHQ9pZQQqSKsmmq38rsfyD9RjJMDylKlcJoSrOwIAYFZuUAz4SZsWe
         0SDfNole7zNgGVV3iwAL2Sq+kKQVAZMoCNyT99I6JrNjbgUsO3aQyYuDbWSKC+cPcovs
         /Sd51pzMkirfqWhCjhaqok89xDk2VpPBXcg+showZGTh23frgZPc1oO2FYTauFu5Ri4s
         nHZ/IlJ2gxuDYRmp/H9k7s9G0y7uT5K4mSYU2jsS0halarbuLe8i844aSdJwFMIuHiZp
         IWoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797207143; x=1797811943;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TB2jVunvvMzixAmslZTbS2q6ShUs4oetwSNjYiJ/oMc=;
        b=ZTmcG9mboqzAKB9E1GiqDlRmfBn/xpIabMxiNa1MU12VXnDfLw83CK5bO7go9ehLqR
         JKoW1lE66EhqLmbP+qgA0GY5iJf4uxx0rExrWWgH3YL1lV8VGeJtLFar5MslZUdPXZ7w
         6+/uIOaZRWlfVafaK7ZdWfXb0kz1gtofgAwWPFZtcn1bsl25hP5mXDdjRny6fbbe01YH
         +PzfDQ738FSVSgqzntyvfoS/Szts1dd1HvSQReV02KwaeWr7uuPMJaPo4tjxg5Nr9vTp
         9SmCZHgg5ssOrDCOgT2OzDDYUcb90l+fTgZzHUPWoGMgHCkCEOiU7AR35Ol0PBnRiUS2
         veiQ==
X-Gm-Message-State: APuU4Z+fReN/Jt6J3QrIJRhsJ6A9cbz5ajkLdXWYedC48hq6vDz3ukpB
	7rF+S4pw6xN+OcVsx4OtHayQEYGqul50gER2zHaLgWwv9vwDycPQFvQlWasIxV54L3s=
X-Gm-Gg: AZFdTZehcktu1mdUDHCDIY3AydoMpfXiSxekDEu95DaDhTDghJ+w9P1mPihkTqR1MDw
	49SR+9/qxLWDeuNPA0x5k28DtzZre+j705MXcfdIV/s/R/lqPlo+oJuFhhBfcR+n7UkCJSvO6Db
	0SGFT1Q0QidBHKMp1fm+uisiZ8JEg7zDIHzLFvJaQ/IUusnNuPxZ8txULksji0F4fKUbuOWbE5t
	BhY5MbNF7AfGx+Rx8B4X4+qVOdOxOrFcQZ5yfDtjeUFvlX1+HgfYQ0QHjSDxc+9gi0HBMboTyMg
	0FLB8drmqvFVd+EheeNTxn0Ijtbk5z6GzYsACSUNrT/2V4QGb4rG2AzgRWWdoGgfzb/Pj4Z9qN7
	i0xSpqzl4t2TLFwPgG4KtFgYKwj5ihFOMvcNVHIXuWy+eJvYA7Tzcq1kehIpZMsBFQlSFkgZVW7
	ygBTT41xGod54u+ODNg8Laz5ZZBRb0mkuaw38F6eTkCSTPeJAuqejqEPdAfec4GWD2J6KSiNoXz
	jherrnENXNGSRGNqFFjVbIYZNRsyQiJ9YSCDyXzSSSyJ8hPvpcv/TT1lzrs0VgCXbFd+fnfPN/d
	YH7vZj6oZBlyyFlTPf+/vQ7fXPICZHTi5wDVSpNbMDT0gxds3qQO0v4RqefM4Hi3Kw/KPf+qxru
	j3qMJ1PK8LVkPZ6SXGnnVXs+DRSJo/MW+g24jrwIAw9t64kdII2p/e+xt8awi4mKJFiEilr+W+l
	TLvDy4a49lBZiNQG9RQOP9sSICOx+R8hkKh5RdDN39EjM9K95p2HB1DKO83TnfdfGBBlWtkRVPk
	9wa/5s=
X-Received: by 2002:a05:7022:b058:20b0:18d:5ef2:1644 with SMTP id a92af1059eb24-1b621b7430dmr4030842c88.30.1797207142588;
        Sun, 13 Dec 2026 16:12:22 -0800 (PST)
Received: from runnervm5g69j.5lz0mn4j0sgetjgpn5va4d4zoe.dx.internal.cloudapp.net ([20.184.135.199])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b770a2858bsm6082808c88.6.2026.12.13.16.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:12:22 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH 0/4] md/raid0: backport device count and allocation fixes to
 6.18.y and 6.12.y
Date: Mon, 14 Dec 2026 00:12:21 +0000
Message-ID: <20261213-raid0-cover-0@ylh440104.gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>, Sasha Levin <sashal@kernel.org>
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

Both 6.18.y and 6.12.y carry the same two problems in
create_strip_zones():

  - the strip_zone and devlist allocations use the kzalloc family, so a
    large raid_disks can request an allocation order above MAX_PAGE_ORDER
    and trip WARN_ON_ONCE_GFP() in __alloc_pages_noprof();
  - the device count validation runs after those allocations, so an
    invalid raid_disks reaches the allocator before it is rejected.

Neither tree has these commits:

  078d1d8e688d md/raid0: use kvzalloc/kvfree for strip_zone and devlist alloc=
ations
  cf5963d6781d md/raid0: validate device count before allocating devlist

This series backports both, first to 6.18.y and then to 6.12.y.  The
6.18.y patches apply on v6.18.1, the 6.12.y patches on v6.12.118.

The two patches are independent: 1/4 and 3/4 are the prerequisite
allocation conversion, 2/4 and 4/4 move the validation ahead of the
allocations and drop the now duplicated check.
