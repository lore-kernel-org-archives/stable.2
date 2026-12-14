Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291048;
	b=BOhQn3J8DVPamZDqh1jKXV7p07r6FOxvkRuVt9zjNjaxmFGUkRGgMHJGa6G8tblwht4x
	 FAvGoaevbcOqMrGWUxQOp8+5kDOQ5Ezwm2nPuq/Aso4pgAbZuLwxYNIXmABmUQuFwsYdQ
	 HA3zOM+pqAETICFZeXdBBMTOKhY3gmwmnpHXayXSp3WGyOBQUKu8gmvNTHjXbcvw+XSR7
	 neWPzolYLUJCkInZiHioJWMj0pdCaZqZIYTgLHEySNHUXwhC/kMYZRShUm4vXKt6i4TzW
	 7frFJKJA9+JyurUZkButciF8wwLM4oV68gA8UegzlVMHHhxd4D6o3ShYMBqU+6sUQfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=PMABJkznZckiRVEEn712K3SnnU3canUp8OiZh6W/wR4=;
	b=kUZVgNVLqmarzq5ZX/Poa0zshS6qq9B/OoOBCgxHCq2k6LtGMG7IWE9czkzNBHsHjc/C
	 VhkR7/cmlUI99mp5hkBbC/MtcEpPUOuhuU9TPpL93RvpjzAbNRj6Y4bVP3Y7upepX2NRk
	 qVLgJMwmhalGU1EOGhAGSzzySsHu4VrV3y+hmEavxC5JWHMqS81Duyu35uqr8dax+ZAmk
	 zyN+KFnknWkClM7kfAG8tfN/wtDx9o8gFlrf6cbsGo2T82UHLWwWGunw4Rng4VL52WRra
	 U4Pm4yxLELSY7LIilRAyBvJ3eHfyzRrEt5Y4EcBTmMM4P8DhYjNFpqEY1KeDmNJjvxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IEuN/D8H";
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58604606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58604606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEuN/D8H
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-70b875f6f1fso132639eaf.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797291047; x=1797895847; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PMABJkznZckiRVEEn712K3SnnU3canUp8OiZh6W/wR4=;
        b=IEuN/D8HQE/mEuZlBFiI3HbUvI1dRCTOxed7XzQSGtWsOFI4Qw0PpzFtTzS9WWA3Jg
         16oTt1/S9iyhk2BypQQkFK04rYeuzV91oai7lYjQbnSwFO6saUnOeEa7cR/AzDi4m2v4
         GvBThl0eSJOYl4/nhSBYtx5iWhKtU3JYo0v4oBfZbS4MTQ1DyunI9Jc5g2RZHZY3/m0S
         YOs+fMzk9M3XFcbb9iGO2+ZK8wv7KNCMsfF3ieW4mS2ARB2U9C7qsJOd1WaV8KAyBRqf
         eyqYXIl80Hm2RYO6bGP21ytwMr6An3EccVgwqGV4eeryq+kZ9kBritF3wKZcyYbeMUgI
         aYDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291047; x=1797895847;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PMABJkznZckiRVEEn712K3SnnU3canUp8OiZh6W/wR4=;
        b=NHDPvFWbGwTjSeRWnCsOGmV9mrJJEQ7tVOu5uc+OZz+iMS0mXRQtbBj9oZrhmK3U7r
         pamryb8pdoFCylkyyIPmJDeKDBEV4jBQ7mWItvuPPYrnQMzpSeQNjhM4C40S72MZEl1I
         mKnOrDtp+vQJPwIMSl2+l6ENZAC79M6X55ngK5IhnRaCV7of5Do1elGTRneO2rshYn+3
         /+lxz8Ag1mAPVhEHw1DZtvYQ311yyn8dwjpt0FguImWlvev1bG0MhCoeZrKQXJ72du9N
         mzQad1lZ36Wx1QCKSHuGHfZlGOIvtYYpA2Y/LeTH1Nd/1dWybEaJ+S/CwqAIM+zglp7Y
         G/BQ==
X-Gm-Message-State: APuU4Z+zQr60NWwvSjGL694VOJ5B/H/tFdFprHRFPm3ZSnvmC/EwwTAs
	03yQHMhsDHderM+FoHyQCIRMj3W99GazDrgP0sOcs1sRBs/TGjJ/fB2QbLfV3PZD5YM=
X-Gm-Gg: AZFdTZd+rpEWeJY1obcaR6XcycM+h97IC4RmAzxJLSOBl7mBPt3ZEeZJ9D0VflpX1V1
	cG0OUwfZW8tT5PawsdegHLvbOp0I5cdXVyUYCZGm+vW7vlnjGF+hkGA/S6l0lmOVIYJKVK1KdH+
	Bf2FCPPeoB0C16j6u3/hhWuQUneWQjS296A5OKK/DlRsCBeg7MVQQUN4foWU6skzCNJUu5ZALMv
	trx3QgmTOP4LnfsUEzYL6Fu6kJIiaDw+J9lEuyn9KJXExqVnXy8Bb3KO1uOHUO5U3y2Wi7SRlB4
	DyfS5UvUN5dZ2vVS+3KYH6y5gT85OlXT/HlKvnDrpIupKzVXx060HbbkwZt9pLZZ1mHsPuWogPC
	A/yeT0sJ3EDZfmcx6K+9i35R/0xJOqE2GNFhAkNk7vAr5LGRJ16gkeCZe7xy2T+iwhO6fUaUcNR
	6XGawbwMGh/Hnsjc68xXZMXDgUD0y/le4xJ2U6R1zQSE2xQpXnVfMbPZViTxBvp0f2cUCyBS+8Y
	aFNlc4mF4d3/JenCw4E83ACAN12HKOBKeQ8dUlLUQgOVDM8X0lc0cMpCa2JkZzJ4jQBDNCRSRQA
	n07JUl9IUv81EyMzZ5EM89sOsBuyyMEASCKD7j/BluzmE2gptBPXrflnfTo7d7W2mVwmOtS9b9F
	b1weaf3+4gVBGu3OP9LpHFB0f2grKqrEsgR7hyCWHg6jMLYunNGTYz8f+9GSRuNKlHyVyYgVb5s
	YCgJPklPBUDiRgX0W0Q98CZKWRNQtcsVFSucwjw7xtwmZGggGJeBx8BxTly/UIwJ5/xpvilj6lc
	Q4tSUk=
X-Received: by 2002:a4a:e906:0:b0:71a:d76b:fb2f with SMTP id 006d021491bc7-71df9eb966bmr262927eaf.9.1797291047175;
        Mon, 14 Dec 2026 15:30:47 -0800 (PST)
Received: from runnervm5g69j.npzxs5s3xlbexc54gj4s3jfice.jx.internal.cloudapp.net ([52.248.46.161])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961473cfsm250311a34.8.2026.12.14.15.30.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:30:46 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v2 0/4] md/raid0: backport device count and allocation fixes
 to 6.18.y and 6.12.y
Date: Mon, 14 Dec 2026 23:30:46 +0000
Message-ID: <20261214-raid0-cover-v2@ylh440104.gmail.com>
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

Both 6.18.y and 6.12.y carry the same two problems in create_strip_zones():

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

Changes since v1: 1/4 and 3/4 now carry the full upstream commit message
of 078d1d8e688d, including its Link: trailer, instead of a shortened
version.
