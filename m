Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272902;
	b=tHgKjlgRLSXFXxGrnFYAtf0PJfuBjUknhRF0TXPbVPUB1LVIqfpuGE5MOlW+eMInWBpY
	 +XYXpSrPFxYnWQaWIHjHLxJshN5w+7c4XZVQul0PMd2JZ8dNvFvo73cj4yqhKrf4PqVcZ
	 LxghZStQC8pJw0O1eDGWiQVlDUdZZiQuTP4LsUsuMfluv7MSxUPCUo9eFOtobdhN9/Ayf
	 45K29VHxNbUQ8htNd6oJCCjFdMsrLm4HE5q8PtmzIsyDpGIZwBPosq02HkPOKHQUcatDF
	 GBYcsWuPTlU6Q2Fi9HYJ8VClpHAa5jQUtGK8lFU1490AkcWcaRdsDWjAnJhsjdXr6ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
	b=WbLpSe7MUx6PEKrnbrAhJZQ7HlkCCHUbURPpSZLA7UCAbFTgFwVRjIDdC61ynfzdfMoG
	 RmT8T1xF7G93XOEFUQSlRPIUQm/VN3dyu+Jy/pp1Kn/UWTk9Pjtlv6xtjVGKzmte0JTEE
	 975GUg6/Hx3a47IiSNZ6e1vBg90q2OJf6BO8Vp5a/fKkatqo650lURavon9xdN7/J1aFk
	 Y86qOdRr+8d2Vl3GAx6U2rk1a/UHQBGGFU87TQrrco82KhtXoEMWlEtBFfdHPECnGIZ02
	 imkF9P6In9YNR+ZuFpz3oI6eiuSqJJXyRVqjO/uYW1UpqXGqK5f7qrvYCh8T/lWKLjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C/CSHk5p";
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FC5606A321
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40FC5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/CSHk5p
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1bc87b94aso208252a12.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272901; x=1797877701; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
        b=C/CSHk5pEsXAlDtWCMPvElNhsBlImAHUje44dyykaoROvsRlQfVfp0ppFhm2AlaWIf
         wzC4WKYfRRMRTJn9XiuhLWiJ9JmNhdRmjY7GSnkBaKMJIjOckSKEDOIQNAjWzYXh5/9n
         j3rBZCzFRxK4Fi86dE5eITw8bnsffE7RDP7Vbea4slrPbrMABWYB9GkNQhL6pUanhad2
         AUcuRzZ7FqRM00De+URBFVXUjOoz2nYAuAZZrDqyfEP81DjHEtGT0cP6czGOdkxdFft5
         BZ1SAYIUcjDU7lQOzUOlJKEgjPzEfiAfsLpw6Ygg3SgT7c4RjTeKa9R1A4tyFz/e3DCk
         S6dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272901; x=1797877701;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
        b=hLZu54Xr6C3WHO/+mOYveMhTxki9o6mx4V9+wXvBTF4ZheS9wzCXxKZ2H7BGenUXu8
         hxcSQM0Jausn1BaWcA62YaoFDxzX6QlsEhoRCCU5SiKkom2ri0DbYUn/JADHJqnMjiWC
         uYy1k7lRIpIRq7r7THvPfw3a+vTMIUv4IJzR0hDfiANJ97bv8LP/e4lfV6w7kVUYVm4y
         vdB8QPVNaGAUM/7tDIIdTaP4sgfkE2RqWbSpnI9p/JGtLAE6FnZLqHF+LAV8l2uAeHgD
         Se83zxOJ7rEDdaRrRGwu6vf0mreIp1pbS7MNDrCU0AIvruaecrnGMzas5N/tG/WAnjUN
         KrFg==
X-Forwarded-Encrypted: i=1; AL+hErHbiaIkcF5LzyMV/oxsU7iyocwIenGY5DXWz5WtStJbufQi/P+KOISzYw9c0NCF9gffw9LTokg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8b11NDGWFZvA9vn4f1hrugJfkwybuIuKysFcoFchkUaXVvwYIM
	LTSU/lmWC1nIjsKRX5Yhse9cpTZX2vrXsNA0VmjrHdZJEWVPenuZSHjX
X-Gm-Gg: AZFdTZeppHM2kG4McKxGA5/w/KZblLSn/nuehNdd+MyuZgshpE2HrgCWEQIbXY6Ng8f
	FYAgpoDItIz0h68dSF/mNVIvReGGZQXyS3b3aS27ba1I+npm0KXwUYHvneyFnONMNJV2CZX2l50
	IvIwQLByIEGqqiyHa49W9B4IA0xizQFV4CL3simX9bGnhQSUkmsIhZd29yx00PaCPVd9jCzcJKK
	RAEeKeWMn4n0lEnJ8rZ2gamDPhUKs6iAR/ulkh16wq1zz8t+7kIftzEK7ItIHBLJmeIZjfM+swd
	NbLncXHPk/TP+6HoQr72jOwrQeefIXzYV+w3fFLyOFOpkD9q9N4i3mrC51esALQ0F8/L/JXyQvE
	wJajv8xUBQnCza+Wa3Dlqz63el3zSgPN5u/RU5YuEERLysZ3gz/5QTKuZMJc8r+qjGa/jq2Zezs
	dJ3UnaDalSgZ/QsDjLocVNWFTIXK4tbPhgntbPjmucEwZ3YSkq/zKiBFk/aTH1voYicJmrSGM+3
	TBOj3H8xB/VeDUkl5AHIVUFFx0p4PE6o1KpL7fmRmGzNlfg5w7jTkXmazv4pbGUoKjiF9C298CR
	oRojetVI2wcl/7eALjSS6E4qLzX7wSCWkdOWQALY9MnwOHFmgjIGrA7lLlQxBRYkw+6jV1HhmYC
	GDxv5ktLw2txOqtmNyhXPG1Y/wunwY4/ATUq3217HWju9ZjDiwws1WRhQ7krZkw==
X-Received: by 2002:a05:6a20:c915:b0:3e0:c955:cd5a with SMTP id adf61e73a8af0-4234241134cmr6598342637.68.1797272900495;
        Mon, 14 Dec 2026 10:28:20 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:20 -0800 (PST)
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
Subject: Re: [PATCH v4 1/4] mm/damon/paddr: prevent address wrap in pageout
 walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157047.117.7813381870772802393.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-2-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:45 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
