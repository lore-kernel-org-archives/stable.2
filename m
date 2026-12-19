Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687532;
	b=lejSdpyBdFFzAwVB1OU5U/Zp5MvOEKFO9Sw3WMcSGI/xw5mzmhNt0T2avptJpd07x5sN
	 F6WY9St/QypnlhkHrdx8m2zR5NmWvMVZj2jVkRigfXh47pKOqu2uqzsO6GvJmGf7G/Owt
	 0dfzNxmoU877ZEDqQM7DSd9UnkKvtNUTp62DOgx/A2/59Nhje73eSoYX4Wu3QgJ46H0Eb
	 s1JdMaxUGqT8d7VMOtKsp421SPEuxRGz0AkfBa9/NtrqQWcQBCqqIfCy4w7Gtolfea8z7
	 og4uDdZSXmVHc6JREXyBIpZbyKcjk9rtrNzpD8pkOeSZaVndv8Cdm0MxKCX07KWXzow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=keiK1Gr4QSOefWHxCf0aHuyW2DG9emDQyGDDMKQ3LX0=;
	b=rL+QcpG6oYpvGPcQbMnONl4c9YzT0I2Nz+/R4jAmfmcDTR1E2rnWOPDP4faItVkQx8nu
	 4+Z+O/cwcreVfTvvHPcXS/n2kp1pbibAfy7f/ldC2ta00t9L68AO9g/vGvcf2v1CbCCT0
	 A5xRyBxwekjA55Jouxf7MV5gplm8GU95TFpjkXMCsup673ASntuMwvmwOKIbNWXtaThMs
	 97Ti2f6HYEILJw4PCK53EAxNJk5W3jzXslSh/Sv6WFVanYfzBCvo9b0uULtkZDzVh7wHD
	 xAOLmQ2DRn5i1lCCIRP1EIEsGOIwHdaNpTQuzADDl98FsFI11JGWZnZZ9DDIFFvAY7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="vTY6li/x";
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D65A606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D65A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vTY6li/x
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2682473c88.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797687530; x=1798292330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=keiK1Gr4QSOefWHxCf0aHuyW2DG9emDQyGDDMKQ3LX0=;
        b=vTY6li/x7cWZx6ohgtAwslkEnaUDAS7mdbvP5OfFUSmN5zVu2qZx3Q/+SFKWPoB430
         ps4PFcSulbybV1wiLx5sc65l0BMhju1uC55c8Rit5tplKs9y6IfRwaprFHA4goZ5Niyy
         SfDe/vtRdYAXPKPjepTYqNm3maQzLpO75vKaf8QUBG6PsEDcFSDzbV6okQh6g84mfgzV
         fESXaKdTUCTYuZKsvYZaAHvM+0AOHYFp4LlYbOr5qsTonAb10uRlxTXqVYPVgG7McvJz
         w/FlaA0pu33nMcQSvlgHFiyjSVQCXOf5Nk38EV8M5yPGLFo3El9TMvwfcXHi6WiLPI4n
         FZDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687530; x=1798292330;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=keiK1Gr4QSOefWHxCf0aHuyW2DG9emDQyGDDMKQ3LX0=;
        b=jwiAbGaNRXc366HW/uSNQdm31w5NxtBs4b60oYCkL0VSXzPEllpBuko9bYXzr9FwAk
         xbV3BIfnyzyXnuspG+KpMzbDaWNt55nzKENAzvs1tE4TgeMIIlX6bTAYmSgMh43ulmu4
         WYebNM/HhbGZ/Or+QWOEpC696ooss4XGCdZRgICVKcwKvfey0ra3ftH3FAM2H1JT4w8g
         PagL9L46lhyJO2+Vid7mVLlTn/ZXdBBttxzKj582/0chUJpLuiRg3wZ2iBNZHIUY9G+I
         AwiFWFoLNfN6j8sD/4sP/j7W1i+3ETjcLgrnWiJfSnTYCt1//5drlfiy8fGkaCSn9+qg
         hbuQ==
X-Forwarded-Encrypted: i=1; AL+hErFbHieHhhPsPcggJGEyKNXhgyhHfcTVAzvF79+3I/fZNkDKfqYXybfKROrQYfnjgOVFlEn/8Ro=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnON6ZjxIXHkd8y+d6dWE1f+0Xq+TideRWkVj7RxuuwkD5b2Z5
	Oolx0RNat+1+/P1B5ksxbCJw55kowkQEAGTI5OgTCWj+UXA8cR/A/hwaNFZqp90+csc=
X-Gm-Gg: AZFdTZd9gFfSmtoEtQ/UnBgRGoTnigq4C+ky5SqRqwk96vWacVSAW0v+vkrgZ2EjG1w
	Cj9yiFq1+OrRCsfHI+fwWHMGpql9y54jiMBOz58REDo3qGUgcCradGcCLG0E7DiSOx44Lhv7qnD
	QQwRQzXvHTFx9KNOaCLSr8SKySwCaOs39MehuXZ2ZfGehUH+Sn8LZtcAjA5Rq/uWMndimg59XJ+
	hFQ80omGZgmom+BMb8H9cE+aBLrbFLTg16jmZ1aea9rBWQRT+LkQlZm1ornJKrK1vfmPouITdLD
	jSLloNaXVoeUcJQS5Som4zlsF5Nc7kkzq/pUf4SOpHEoKMTcxIIZ1Jn4+waxzynf9tD5FsMqLTu
	Cu+vZRmQy/lJnAwta/19QwCNebDb4w1heoTDwIiQb1ja7ynLorb4CmGhAMx6j4hv8juoqMqh2ru
	Js+KgTysOR/tk2iAOj1R4a9rJExATpabhpCI3KMmybd8xy83iatc6+shyM3b5GXk4Uk+8GNFTC7
	OKD5tianOYT4Wi6nmDbr4N38weG3hL6HmM9FDxEK5EV/tL2UjermGw/ehWuEILYzqyhfEa8TY40
	FSOyelCJYBW3CB9lGbss3DTzx4AL0puhqwjM7SUPbq5N+zk2iKQZZeEZUuRGlJe34BcATYVPieG
	oaux1Vq8kdPqAbwXTyEk+pD6ghUToLOYscFaZQR7JcJC0kmas7o3NW6L+lV2ky58ckWke2Q==
X-Received: by 2002:a05:7023:c9c7:10b0:1be:3e02:fe94 with SMTP id a92af1059eb24-1c1512497b1mr1722643c88.29.1797687529783;
        Sat, 19 Dec 2026 05:38:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm6330538c88.1.2026.12.19.05.38.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 05:38:49 -0800 (PST)
Message-ID: <efe495b0-2d97-4661-af92-a938316e1afc@kernel.dk>
Date: Sat, 19 Dec 2026 06:38:48 -0700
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
Subject: Re: [PATCH] block: count integrity segments across all cloned bios
To: Greg KH <gregkh@linuxfoundation.org>, l1za0.sec@gmail.com
Cc: cachen@purestorage.com, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>,
 stable@vger.kernel.org
References: <20261219132150.2175111-1-l1za0.sec@gmail.com>
 <2026121928-frying-sway-3d84@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121928-frying-sway-3d84@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/19/26 6:30 AM, Greg KH wrote:
> On Sat, Dec 19, 2026 at 09:21:50PM +0800, l1za0.sec@gmail.com wrote:
>> From: Haocheng Yu <l1za0.sec@gmail.com>
>>
>> The integrity scatterlist mapper traverses all bios in the request.
>> Counting only the first bio underestimates the required entries and can
>> trigger the segment-count assertion. Sum each bio against the lower
>> queue limits and check the full count before storing it.
>>
>> This issue was identified by a tool developed by our research group,
>> which combines static analysis with LLM-based analysis to identify
>> potential bugs in the Linux kernel.
>>
>> The issue was identified through analysis only and has not been
>> triggered or reproduced at runtime. The described failure scenario
>> and impact are theoretical; we have no observed runtime symptoms or
>> corresponding kernel logs to report.
> 
> You have done this for a LOT of patches right now.  Please slow down,
> reproduce the issue with a real test, and then consider sending the
> patch.  Otherwise maintainers are just going to delete all of these as
> you are are just throwing them at us with no feedback at all.

This patch is also garbage, so yes very close to just blocking this
sender.

-- 
Jens Axboe

