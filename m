Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272930;
	b=JyPR/Sl6cU6f3X5qfZ4XcguuqalWBBKOGxY4cxyC/joLBGBWd7bc3cel8G8e2C8XI/iM
	 fR0h+8LDYh4kZ36lRDMjtEvqyL/71IqMShX4X3Tptupvx0EVWQZ5kX6zudpaRhAPwT3dH
	 6P0CMFx9hyrYOGDRGubQbcTd/PSOz6vYYAvKlhhFJ8m1t0vhFS/CbBsu+ShlKWxR0pAe/
	 +b9QJE33v8ueJ0VPWAq09mIAvtsyh/GOX0s1gJPb40CS+yRw5g9ZOCe1VbOWD6iKUF64g
	 9Y5qSp7dfuN1iL5Hr3iwhmsAdsPDFMs1VyRSbfxPNkm+u9wMUwEisn3EY+BuOr3U3gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
	b=xTJIDIhCeaXLOzXp7gSvvFb1A7pHrizKIKPmblRFxd2eT7DHlE9Dk2+BfTDznFKlFLln
	 7wBM/jmlbV2eAJ00IT6C6htX+ishaymElq6ZNyAkadQBhd9e6Ol3fvgA3GcGSx8AgsfiJ
	 ymXgQaI0Ar1JssaXZlpkMmtHdFe2jWbuJ0ySWp3kpSTSY/N+5DE5mskKKljnwqMFE1g0T
	 SpBy1syDyG+gRPkuqMaiXIo9HSekFibccay0H+mhJGsbuRG4iUmDlZ6Yfefj6fVcrlC2u
	 hf7xBi1OWcsHZ1kOjXGGCauGsxKdkzi6RZ4NN5uu2tKCx+83/hzY4IWmppW3nwmKAVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAmmd5A3;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B698D606A321
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B698D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAmmd5A3
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b497279bf2so321130a91.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272929; x=1797877729; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
        b=kAmmd5A3/L6pMkUBRfnACOYE/NSZSQuKrsYsDiVy/iihCiixztFoknhtAqb7Q9QtUD
         HUwbcT8IvenPloMXtkqST5UkjHZ087wPP1m23AZpIZjnfyCds3sRNuP657SNHehXdnC8
         q9Q5uEp0lKKTMVRhITuGwD7c6FwlXrBgDcF9/VIkbB/LaSjViZnWoL++66lvs5ynMNKW
         iy7DRO3MLMfZ6BaYV4y9jdgXNzWGcd0WKP/FiMfIxJdKXR0aMqmglPrpn9nVzB8cpVmd
         nBSIy6r8DwblAk8cDTInqTM0YeSoDnCOJhv8khUDxgtd9bs9NbaMmwMFPhAhHvy4P7hV
         XuDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272929; x=1797877729;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qnIMKaXS+dWPgeyO4Y0EKNw580INVS+2bgqIM/wAMcM=;
        b=IOaezFursWWFDrgznAC2Gwjkc/jcOfLrAuTFB3+sTntWkXwofZ8Y7F2fbPlVCZaT6g
         cMW4r24wDXqn/f0TL7cJIgdIg+amkUplP/puWf677fjkzFDROFGuyAWZyLFP0lPTzebG
         XLiDKlaCdf3Hqd44MDE8lovMwxZE+UrbPHEaMdH5FYHOkvWoe+KAbf59tUOSWXxWoqJG
         YzH+96uUdK1aTfsk3/hw2mYZYhQmpgIFSTK1/4RdUjpEXgS7bzKPSkKb1oG8zJ63vSah
         6poKmV8q8FD8JE8TpEqwp/H7TklTOYeuKaYgq3MPJupnGS9S2239sP8B7uYEuw8XyZoM
         Uyew==
X-Forwarded-Encrypted: i=1; AL+hErFW88GMalnYQq5G6vScX1JrwUq646a8PyAH/RLnHiz2gq9gkCEnUL2A8KFdRKfrgVxuuLlvIHA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9syGbN87yWRPA0jrnqXTF3dTtMfUjIgg6jXRRpI6o2PNpnKh8J
	QeRNO4WuzIqz6AtiV5sAjDloXeQq7rSyp9/DCmlyTJfzJglumqoWXjfY
X-Gm-Gg: AZFdTZdHKaf4oI96yU5r7g67cwvptGOCJHnuW6JKOhDFyQCmybLEGQkqbKWJlQ/qqSG
	LvRNwS5NhwmooQfKZwdL37FcWJkArqj4Hs13KIAKVpPFkiLIdBwfRisim5zctgajVgJXTjPKfe3
	b60bAsmG5VDy3625cIgqwDGthyV8iq1DK+hDbnuUF9CVW3PHg4GZB5QzM6Irn8Ge+UR4+oAEuRH
	xVErEWhhMqaCAMeIVY+35vYGt5H15KjlF7gqY8IkzHp6csJ+BixdzJL53xaxsEnR18SeG1artl8
	qjUBucm+8ahf1xiSiTD5VaYh7LHGhPaueZFJPqShCtfDYYKZa9FZP+9lcsCWhlPd0h3FeIh+ntU
	9kQHYmeqI62VBbpbX9gDn6wdkz/NJlGhFPtGJ2TlVTect7WAXVYoMsClsq5HLOFE5s7DJaQOF9T
	paMwl1w/ecmWU6atGJ4Eulfuf4G5Lnx8WcXX8KKe7BNwbjwQA7S1mycUg9pHzH8VwCnSQejW0Jb
	E/nyk4BR0glcjJ2ar1WRQB9Md73+FcpdLtYalvBOv4CHa0upDYt88TxmB+uK2QyaQ+bAnlkMkBD
	v/QNeFtjcJlvrR+TZUVpaK+zm5GHqFIqFYHqTXa97cir3F0QL8uTu4ejx5UedkDx7iJfWCco/YD
	mIr74Qg+0T/0D2FKDztRFM5ncR72bQJC+K9DqNN8yPedK2KhgNMXGPDGvyOUKGlk=
X-Received: by 2002:a05:6372:4587:b0:401:e4c3:7fbe with SMTP id adf61e73a8af0-4268b91b16cmr693543637.32.1797272928989;
        Mon, 14 Dec 2026 10:28:48 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:48 -0800 (PST)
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
Subject: Re: [PATCH v4 3/4] mm/damon/paddr: prevent address wrap in
 migration walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:11 +1100
Message-Id: <179727157118.125.16985240232662714689.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-4-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-4-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:47 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
