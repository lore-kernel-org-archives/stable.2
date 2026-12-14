Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251520;
	b=QO9/CAPyUI2luUdPqZqOPFNxw3QejKdVrjgyA9MRarve48JpmHjvpQStpqDr39B1LTo+
	 eC6axgx1wkalAJaX8Uc+Hd2/7hE9cVe/n6orwrXOLtAfkgs/xDw2HsXUuUacdlKZyvsg/
	 o2jGMHvWZzOM4cB+ZyT3ohjzanM2tUkUGR6hUt14oGMkCmUU4CXLePMI5gpBGVrE1XYoP
	 Day5MWfPVWQapJhJEonAWRZEay74jPXOBn65yLtVOndV7BS3KgZhkRa5rpSr2D7wVLRSV
	 egkyHCH68wsegzi0T7MpthRrHIMKp2N0lX4Il+F5oeVhZp6vSKTpDydJbZ/gIOwEZPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
	b=pB66prT1lgaR0899j7tkaLsts9eGFyl4NK+w5lotJl6UnNzlPuTcLK1ZssHuyeAy4nJf
	 Nl6cwJSnkPVTU10QwOmNwxEV2Ot66hyK9KKHqIJ5GcctRcYcDNtTFukfxWb/BHOdjjZ2C
	 gEkXO4ShD/R5mC1dzZ14D4G5/mSsogzz6LHemMV+Q6wkWtC6lPPUsAwOHaq12ef5Z02j5
	 HXQvPZVOBnNkOgmRyaaE8ldImAET5hCd4MMAiNgwBFT10GtYEdpxNG+9sF+Gtsp9QeKBD
	 NYTCwu7ZgI0bUOu3fBZhy154+nzWDJikHLU5DfhddCSvx7Fr2KbXKtWfG2cwfGXH5Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKyWRjAI;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4271B606A686
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4271B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKyWRjAI
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2687845c88.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 04:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251519; x=1797856319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=LKyWRjAIUaJX6RA/shzri3IecK/+tvYp+eKGZ4Mz5e7FuHX7mm4a8BCMizDeN7AUis
         oG9JWNkLfgUbxL7ZklR5GKrebSXHrQCVtz4z708bg/72iNw00nlS+AFyODAY/DiVfSxN
         qy2o0YNzK5l3CybdUS5pw6AUZL9gRawBhSIptsyKLBq22L76+Q+EyZ7ZvD/6EwrkGyxv
         hytq+yBtpfmgmSrji6XtZaDCAXJNrSKuvigv8UKMeMQRAnMzBwUyAQEHYb5M/t7gMpdV
         YuhdiqCBoWjiCoPgQbmpjvfeLlG+FORsPQM+HzmH0W81zZtYqRor1++RvRpKtwisoXSB
         eQgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251519; x=1797856319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZP/Q7ACUUWf7OOumK8PewUROPKDBXS9O7bqm4ervPlI=;
        b=r6lfKXUzQDHwd4oJf0y69LaHBDgGl62fnXesEdUnfTF9KkpvU70ClRAjMKm8LZ3+sW
         U3Xg9bbjknE8Mq/vRgD+muJQL8UBlpWUu7qxpzF+jxeu34Nwmjd0knnAyHj5nU0sj4Vb
         wUd4EnhyOZu4uZRpT+THwF8SiAKgcZ4nBdLrATCNujr6WSF1hQQMJGnQbwtvbGr/Eo+h
         H7lTuxpkZ8nYmMrNmWKUpgBNFM1ij16A0sI5MjBWJcECWGyVsYrFlbbHYNN9FkTPDK5n
         6lsDTfGeQGymc7XXeHDMOovcSH0u5lstTISnhwBjgdAzUEGdniqLDQ60ThYhBkvA9Qum
         fnaQ==
X-Forwarded-Encrypted: i=1; AL+hErGxNTcQ4wcgDRxW2F743w4QD/00zzYpLO/4k39Hh2HkZ5iJ4WCPERiQglU0q+ebcGmkc0+hUss=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wVVpJir13V7AAIEfHS9FoWMGkt08qfRy7ptOxkKAyLCWMHlSJ
	1wC20yTkppRvCXU/pQr3n7ei32k9Vh1u8d3RpU7OYlsE0fXFJsIc+e3O
X-Gm-Gg: AZFdTZcNBfRGfoc3LEKH09bYlz52R0r0nw3woongUdVGlw0pFkFAdM7d6fmjvbncwGD
	IrJmkqP+PIj6FSiUjAjZtwt7L7wL3lqrKj0CtNd5eCcgNTyy4HxCGHwsjkAmDWSiBDqNXMHJx3F
	VC8ShRN4HyoNagCeiyPQy7e4T3nJQvippYuE9FZLsXpWJi1HA82qV73QnsX/UykrU5x+WbW6mF6
	zy3ynmU99O6/SEE9YknLhTfp/FbAuptVF/kTm44QxUIYcymbqva1VvbIKFv71tHUA5Com8zaYhF
	8p6C1E1VvqZKa1i1LPBj2F5SO4ZImQvPlwZzAgHcKs4vlr6MfToz4s6IkUcwxwl8Z8DV+r2gZsG
	WLAz8zo9aiNPUZI+8WieDZfmbkG/Y891eejV7OeMYcMS4Wxg/ZgcNgtfWdeIOraQPBGcarFfpPN
	g8A5ydqBm/lm1eAqP8xa80PnmaYJSTEV6LLOwoPrLJt7oB/2LLRDGw9xT3nZWKr+vZlMKVo1/ib
	ZKMxnNpcOsXRkIhsTnoqeZppcj7G3H2vxVXY4W8X/HWL41g406TbeIKr5YxknvvhTzN55MWgQx2
	AtVixAEXulQG0YK732c3uaYZ9gMZc4LXHvn4pHVsnVCqveST2ZMtre2e2bt+4C6BbZinxQXzG58
	=
X-Received: by 2002:a05:701b:2415:b0:1b6:1656:5104 with SMTP id a92af1059eb24-1b621b93687mr4792979c88.41.1797251518650;
        Mon, 14 Dec 2026 04:31:58 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm21393173c88.15.2026.12.14.04.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:31:58 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 1/7] accel/rocket: Wait for in-flight jobs before releasing the file's BOs
Date: Mon, 14 Dec 2026 12:31:22 +0000
Message-ID: <20261214123125.1896111-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com> <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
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

Hi Arun,

SIGKILL during MobileNetV1 inference on an RK3588 laptop, v7.4-rc6
with the whole series: 40 kills with no job timeout, no IOMMU stall and
no iommu.c:157 warning (without the series: 8 timeouts and 7 warnings
in 10 kills). Details in my reply to the cover.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, SIGKILL during inference

Thanks,
Weihong
