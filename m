Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272944;
	b=3rUD69kbJhy3l+sngtir1luwK86Zp2WyyOfy187Z+Oj4Q7kpHt4bn/G1xkl2YZmByOAU
	 CX8UZ8Ndg7ZjEc5fxNHmER1VtLWHOW57GFzdPj/hReOiy2AANN1fWH0I4439pmDMujckQ
	 U8Pj7lfM/BQn2s1/kW2bIorOx3feZhl6CYDc1dEQqmAT6dSPMckFS0/OqAhwDQqm+X6r8
	 CtXmlk4OArKMIHAC8cFrzQNeXpPGSRgexHyezRcB15rBRNM026zdAcFwQR3xgOwLz/J+8
	 Vpo31BHVbtSVXD14bsI0WEv2oWPR70Q3YC6Nn9Ytqmj2JL8MseZGT6Md0RQRVufudKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
	b=ICQ4c3JiL7rTGYkC3542DauS6hb6GtC1Ya8Q6u6aimgyoCnEowcGafvn0wbwhqcYqMW3
	 e5plcKm7IuYb4mNgPUH0D7uQx1uayMFpRyweTfI0Jb9/Yyk4yVYx1raMZ+QoW15wnkFQF
	 jAX29PCwv8b67AwNVP1/TOIDejg7sCCma4hs+PV814617w/w3cRB1QHNyI9krxvhb2dqY
	 qLfgooXJDzudqtRP1e2NY5ppFk4pIXcYEdUpa7KsmOEapa5MC28EF3dvlt5J02FqH8D5W
	 vwi+35QHk9s3dpuyw6grO0HcvArwycHdLoeJXs6UEagQMqcgEIgUent+P1+I+u8n1GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RS4e4eJi;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9826606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9826606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RS4e4eJi
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f1900fdf04so18591945ad.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272943; x=1797877743; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
        b=RS4e4eJiQhOJsZgFE07JIryQT0ANIP58LOPawB4tOxf2QFB2pwR5YeTUE1BPjh8taV
         B4Prkm2yt/Hsgwcb3p0OjLn2YlxJmTKmQUoWjb/+oozTbE0trPqBjjwbvLR9Gq0Aw4Dj
         JxVjaYNxOZHwD+32LK4Ricnis/Zgry/id0yvmVZ0wIA5rlByItcCLBJ1xQOxNsiteiEj
         3Mjj93obv9vdGJZxDdaCMtIpjbsK6KQvWS0ZAC9RsyuH/lohwZQNELepU64hg9ey1yaE
         sruOHC6cpqfuIH3tpz70/NODyLUx/s41VGoKi3GuhDgdzH5ZLX81sj7jy27FqQDelrtE
         /WEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272943; x=1797877743;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJlM+1CfsIQDXWbvef55xRB8JTYeXSs4CBzxHYYfVF0=;
        b=kldtQ2rgDbxqNR0nqGxeoVAv1I9jlC5SqMqnENwstazszKmuxZQjQGBePnDLSi8aE5
         BhvTAbS/UA2qemKVren9YoGT8Di6aGxqV+RrckhU88z2a1R/YzrLKtl+0j5kIue/pXIs
         A6EXtlCkwTUjZcDzUBF6UP7QeTJyu7gZwVmqUfcUata3PwfRzL5XPM6Mm0XK3W6RnYX/
         Oi4q3yXsUm3omiiM97PWdt97r60mDURR1Em0vaEvix2p6QmLX5SIKwWkZXP/r33SAE1c
         d2UZfGiHIYNtz4M4se3jiaY0ArsL5HSqpdAdlAbZndO799ci9V0HDRDJmdKnAodYmj13
         d/3A==
X-Forwarded-Encrypted: i=1; AL+hErEopk1ZQ3kXHiEToFQzKasAL2QvD1MjGlgUeUlPqKHO2VJYqAsLYsMhnZHpMp5DLGPPhcfbBqY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lLc6G8ZQrEIf/OiRc88dTFTyZCFkb1oErsd+iHxZGfIEpeJXW
	xgCRQWbKKHX7EcUG8wcGmfAsvwIq6jAuDEJfw9XoYARSR5nEA+Ign29f
X-Gm-Gg: AZFdTZfDk8/apQOK9Lin2uhd/7bCjHeuNMyLaLe3sB6yo7gKuYDufcq5bbIb6RSz8lT
	cLGc5sZHx4y/jVUiiBRP+Y2WywStEuCx5dilXlW5qBlEWLayY11DgecchlK8DUR+Kz3OGTJPI+4
	2a7rUL/LA1TWAdf+7DOOQRVN7w9gsJMyO+C53dQU5ZjTU74/noAHLCFVVAXe8nVuRJSPB0fpKcL
	M47O2dm3kXEfwoL+2oK2Kyj5oCNtotRI4iL7ZoDw7y2a9teDtjjw++zs7YYKIykJRMshhvSt7e0
	XzhTl356OV7h9j17x4YWzZntJDuj+7JaH1ITe43D9nLJgkezIMVUhP3GIVYS5x+t745anBd8Z86
	6WW0jRkSc3UonjAxdRi/26zIA3X6ykGRYH1qG1O7N8vLpvU2ByaPLRZoO03RKP459xmmAMA7qp+
	EgKWDvAN2uVk8Fbeeu7ZT0BEqd/5Z5/G2WGDqPMM5moISP9iWJQahf1X034ggSX+g5StO8PhRIj
	g865YsksDBGrNxVkVmDRk/YiW+cPK8TfWkpC+eE4TMLV/oZjWbHLCOBQQh3gugn/bXOeFh/nDb6
	HzWd+BxGdYP7ovIsNctuHPKkr37/gjVNi41UffjkoQMVWrCzE+D0C7u6RCD/zxtfQEzdB6pXEk6
	YjLPgWxkwymtp1SMdCllZ3cK/f5sB2WNTIMc/Kz0kCu/X0tjhMC0lRKCMqXEBcQ==
X-Received: by 2002:a05:6a20:3d0e:b0:41c:945f:7083 with SMTP id adf61e73a8af0-42342219548mr6497547637.60.1797272943142;
        Mon, 14 Dec 2026 10:29:03 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:29:02 -0800 (PST)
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
Subject: Re: [PATCH v4 4/4] mm/damon/paddr: prevent address wrap in stat
 walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:11 +1100
Message-Id: <179727157154.129.11956166063088750168.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-5-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-5-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:48 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
