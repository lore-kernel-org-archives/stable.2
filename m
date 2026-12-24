Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075809;
	b=KFkRniU/vkmraDrndPu6Out0ywJIXYy3fYTEix8okpxA2PsRoisACzeXG50vTf1DaQqL
	 d5J2i9TT0PT+kuaGgL5WUGLrYOin7+CdQxeJEhBOQ+gqnv47GWPLyNEvbq4afYgucqrTE
	 pwys51MguNqLtIlyugHfwr9EngBMga8zzvrX4dL2nFA9hlUH57GTi9x80hftKRLanZhfL
	 +xnTEidbebwd03BYUrYr8cwgihpTFiI41CSfarPU6L7xsakln1QuigW9oc4R/ETSwuXZt
	 7a9eUHefZX3V6jBu6U85EjANGhMQAS9WdyUDpTLJ7UaTo/FLJ+of4R5BNVCqyEWE69Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mMu+ryPCozmgYEngU8z7Jh7wUaGV0teBQzN50J9hUrY=;
	b=wYNhLKD3uxsg5I218qY4X5o93cXp6d9i51JSZtYuct4aYph4WGENDT2hDKVoAv0DmiU+
	 mUS53uGJuGyC2UVcuzS9BBt/gb8GmhazU81KSRwu+tvyZRQbEU0/PgK+WIHfkCqTVn/0F
	 Yud3VOmWiiiZkr5JYEtu6IRTmnOdyc7Bcf05AKalmSEAQUQ/jUpb+5fL4y5wlFbuO8kcd
	 m/3m+QvjLx/WTnZN8gzdNkLVfQoEIiA9+nc1j1iEFySM6TImp73fFIC7WRm8ZcYQifhYr
	 rFuxfhfQQ//Z3YwMeqfb04YNfFDefymC4efMWI5umHnbOYwRtVIcrP0S+1ODmRjx34g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzSOltsL;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7F7606A336
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 01:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7F7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzSOltsL
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so22921595e9.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 17:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075807; x=1798680607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mMu+ryPCozmgYEngU8z7Jh7wUaGV0teBQzN50J9hUrY=;
        b=dzSOltsL11pLm9M6IzvfGsRQp2SC4lXjLsUdbHchbvbHF+ZOnNhA/MPB28OiZfW4RE
         xl+VWW9Cb1+YpZ6PSt0ofIIOwA1ZFqSnTv3eDzwdOA43t5yUhQq7/c2HfVfZzzv8dD8E
         ESCBuSUvWufzp7J60vjci3go8c89Yc3JWI5aEHLF5M8zfCMzQ9ToAS0BvZKf/1Df08Xk
         6GZXH6DFYLGkOGIbCw+2NSoL/ZIxsdRppk25bjYZ7jJsBQo+IK5iJmUjatxaOl/s52cC
         NlpyrxSWBhm1y2lxiTt5ZYCkX6eLhlaBRnSQE5dfC8+RiJP2pSXpZF3ZSucBGDgCyYj2
         DPzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075807; x=1798680607;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMu+ryPCozmgYEngU8z7Jh7wUaGV0teBQzN50J9hUrY=;
        b=iLflWhq24XfjEwvtbiAcKQRcL9E52G9Vxc1gRIfPqFKEkMUysNmbku9qH/j7WJBW+m
         CnmfMu2lakrohZNS4vK4tt8QWIthxwio3WHfn71I8uGq5Xw+sYkGLba9uQG0oBqJWxH6
         UAiLzZl/B75RY/8cDMkNVxVxOuTsO7z6ushSsh1NNJlvsuqnRosGE9bWipDcEhS0eK2o
         PfNE+n1NCqfHf9eW6uBGubPQ/N1JadfCElBWQpSsXTWTgfDx/ns42F/CHj1pOVD1untW
         JiiojGnvudCHHsMVpjfOnBHCIuReTnntkTnOMaXXG6hWq7zznvOcFSdyT855WF6TaYd3
         rhCA==
X-Forwarded-Encrypted: i=1; AL+hErHLFsx4nCktxzXJDuSEqyyAuX9RBAmIcFwy3K0sum2mUN/xPP9R9Mk1uZNKPnQAUA4HouWoqRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8saAKTdJfnl4nJBNycaU1OWdM3HUiJ1cBo/H6vgpkFHSysrZD
	betMosvjGU0/WVkUxV9aGnRUYJVRB7NdGdZiCf7hNyE3ADQyYIWbQHs=
X-Gm-Gg: AZFdTZf3Lpi24I9d8CvcFpU8kBoA3JrQPDQwsqst2Dp+HhQVUvcD809t2x35ek+rHjF
	rVUjiGfCnlFBxu+Hlmgwq7ZfTT1USYM2EV6EyJ5PQjT1RJ0hepyafKQbdjv7jiPMB5Pztkfn21n
	OMvCnfi+mVveETIJq9NSNcpxs9Fr128v4yxyDqUDHFSdSScTUp3hnRzln0yakc/5tNNOGfgymmP
	lpLknxCX4SBEesH1ynZBIchQ4LLFVvpQ5lBim3ug4tj6pHMnWuQjY5ZC/2+72NhSDcUN9fIiuwm
	Q7DsvuXrLjYpPjszPE01bd/KYi/fKrEvHGTuE9uNSylw+4t4cj4mTHICRs0jW05HPLJhBTsLTN5
	uk/lHl8QYPH8HlQtnO7sMscGwsxlvKg3AQFhUCDqYKb9bXNHw/MjFAskKqZH7y7gwMQiATkGE+S
	H+mgw2qiMnYFhB4/rJ3UdIYEPBJgqzfOv+RYkwp9NNJ0+KWfAs2z1SHHDYmMFC8L+2E6YazmVrh
	ye3SCErrvt/9LKcZLKMDk2EsC3VjM7dVaWc/qlBUBPyayYLiZqgKRk+7ml2pSWSclSpIFF64u51
	Vt0Pof06yzkhlJJScHulAepHzJY+BVV+H22+
X-Received: by 2002:a05:600c:870e:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bdcf8ce606mr118573805e9.20.1798075807097;
        Wed, 23 Dec 2026 17:30:07 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm396382845e9.3.2026.12.23.17.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:30:06 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Chanwoo Choi <chanwoo@kernel.org>,
	MyungJoo Ham <myungjoo.ham@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yaohan Li <shunsheng1218@gmail.com>,
	Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH 0/5] extcon: cancel wq_detcable delayed work on driver unbind
Date: Thu, 24 Dec 2026 01:29:58 +0000
Message-ID: <20261224012958.2464580-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261020154119.2568395-1-tristmd@gmail.com>
References: <20261020154119.2568395-1-tristmd@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Tristan Madani <tristan@talencesecurity.com>

Hi Chanwoo, MyungJoo,

Friendly ping on this series from October.

Yaohan Li independently reproduced the max14577 issue on v7.4-rc1 with
KASAN and confirmed the fix (80 slab-use-after-free reports without the
patch, 0 with it applied):

  Tested-by: Yaohan Li <shunsheng1218@gmail.com>

Any feedback or concerns on the remaining 4 patches?

Thanks,
Tristan
