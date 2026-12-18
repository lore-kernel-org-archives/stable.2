Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593584;
	b=w2WPkwYl8gtTuWdmqaMKzGk5dUkbIEKtn/+3y+e+Z87phh+wIIonBB71zjK1n6QFyjzK
	 8AKh3ARyFYNXTQTdbgVNaqslTiEcJSgEWHaL/awgs0WbOkRMT5G57Euv40Cfdwu8eqddY
	 4EwzepzJLZuCCshNYrXycrtnpic0f11/p6ciCczoKB5ahJYuP778us7Bjl4/KqHszw1lR
	 4lkVXDmt/Y+pirPrUXUrShTxASCVcVln0TzyJfYnp2uvio/TiknFHk9reZxedD2pUf5rR
	 L+iYJHZp5NveB+UWKfhxsC8iWl//wmlLhx03pfT29UARheRfH34kK4nn1jA8oSfh3dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0N85l5NOTrehTH9kfxDwYvSdQKcWlgE42RmZKaP7pb4=;
	b=EWSSQzYiu0VOIc61wZwdF5ZFnmXaJg0IxqETTpoF7UShnc+ggKO+T1aIA2yZHZjzRg2h
	 xI0eyqQSQMa+O0LFHxW7+RugdWItJ03HE+EREsLP0mKjHkW8r6LruluzHBzUhyIMzsLJn
	 0uMiSrZYJqZohTBzj0qzZGyEt4Z2O1a0Zuc9gpZhnOHzm543ow1pnWxVoc510604vUnx/
	 p770aaq0+OM86U9j+jdFFsOzsXNbVYujcVsfCkxXlU7b1gLGyfHyGVaZPLoA9+TE8xCz1
	 3+3wsLkKBKzwcS1xoF7yo8MxxmN2J3cdaebRDa/tElw1CF/hAMml2pPhsOaeACSEN5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X562lsvN;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003C5606A6A3
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 003C5606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X562lsvN
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso409496f8f.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797593582; x=1798198382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0N85l5NOTrehTH9kfxDwYvSdQKcWlgE42RmZKaP7pb4=;
        b=X562lsvNuA9b/5C8UJOwZRKDLPRLZ05tXyQSOPbr4+kx9Lk2teyi6+8WnJrmzKTeEP
         CeA5zzR+tN765MgxoQfLd6PAi3rKZddbGVBUE4ZeGd0HjKOwuNAvLOzi/7EPQ7avnyIG
         4DDoYPw/ECjgjoU4pk46mAOHbyezKUxltvsP8v22sCxK6hYNJkcSVEsn6Zi8+vZLXWal
         nxQ5mKd2Z8SOVHpCjVHa8hJUp8x/13ygSjZf/MV3++oZLxDTTB8NLx0lA+1Etp0OH2sN
         qsUANfleOLkf3aoDUNqiqPLz8OT9ltRSmLGMQwy8ZetXeeZND5Ho4WXFeGl9LtKeL2Wh
         lbSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593582; x=1798198382;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0N85l5NOTrehTH9kfxDwYvSdQKcWlgE42RmZKaP7pb4=;
        b=S3vDPiROrOk6cFwupH2LFktyECI5zj61g+OXJsR1TabOiCTa94HnmU170w4m4tvhEh
         nbHJuXEuO/QzA2MXzxkJrhbVuRs8X91TA9pCYsMritfPPS4rgFmCOyI5UpFsK5M6BLa0
         gMYf8DQ8xDYaSpfTRAXgqYHb8kYwf+FAUyPB8D3MsYT0gSrK1WkauJJ5SIUYWuG3eX+2
         yLo5uRBupblNnwvFF9r/DyUy+316XoeBidfpDeQ7sHIiYEncdUiNSCVH2zPdaLigA3jb
         vSHXmVm/u6pd1IqMlBZzwNp5RSx7FlwjlyC6tNs43Kr7VDnt2M/SiphIsTqiVhA+DPgH
         BWQw==
X-Forwarded-Encrypted: i=1; AL+hErEs7tDjTZGNPvABKioan/fy6/ZcPtd3LsFVAceENsrZ2cOHsFZIfZRRxYtptOMsM1T3LmoeTMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmCndhMK2FzfIyCCPL+jPSkOas2lnNn2eMIR1tx8AUDV7bd/s0
	iFc19wRbNmxSjs+DqYv+WuIHnu7mNKz8OAXE2n85Ffud0Xdc2n3Gs4PeQWkeQgPoU9k=
X-Gm-Gg: AZFdTZd5CW5ibV0OUM/EwQzDdRpwmaLbYcg//Y4XbCzss7fGUGzHVN7YFNFMewMyTCM
	spnePaPy4Ki2cYAqraYu6mIyObe1h2cxETV410H69xrj8Ids6cz0UETRYH1mcWveNyf36aM1zQo
	wh0+wQWh1b/HbO+CCHsSb7HroDGpadgT5BhH4PfVRjqOo6v2fbeqNQK9GONdkGekr9W6gUfnAmb
	XLeUJi0nXRc3sYayRrMxaO1rBzAoaNUJiGP0zGL9SMbhTUjATXdzuZCkrIhRidPtSZLSabNQTAp
	q3uHuGiYuHBaUOpQTNRqMKk1okO7jNTGL0KrbfSorJ/N1Uo2p/4Tx1X0hhQjVqZKZgmB2A3ebEA
	5sBkln1YAU+sxlkdiz1axbyiB1RCO2iMjfIM09YOTsL8G9+vGNkH9v9FUg+AD0upZAVIDrSVpjt
	9kOdJ+oX5m7kZamOxEO0xs7IVWvIlxrU359Rv1T4qdQx9uEK+6DIu1G4X+CtqkeO+xNu61zl3VU
	KcQYb/di44LHKlTtu40TXeUIlCMW/ydORQGn3OM62O7udW9gNI7tvQT/6zJqNe1j4Wfshl8Y19R
	6+Iya+1fmVSS1jAc9IyDto9qbbhLo9mUk1KzmoZOUPYlwLMn6Q064G82QCKIJw==
X-Received: by 2002:a05:600c:3f0b:b0:4bd:87f3:b2c9 with SMTP id 5b1f17b1804b1-4bd9e0f3097mr65421115e9.3.1797593582104;
        Fri, 18 Dec 2026 03:33:02 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm261089145e9.3.2026.12.18.03.32.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:33:01 -0800 (PST)
Message-ID: <50a39b83-ba63-4037-accc-ffea6489af2f@linaro.org>
Date: Fri, 18 Dec 2026 11:32:53 +0000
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
Subject: Re: [PATCH v4 3/3] media: iris: Use firmware reported count for
 output buffers
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vedang Nagar <quic_vnagar@quicinc.com>, Hans Verkuil <hverkuil@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Shigeaki Asai <asai.6265@gmail.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
 <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 09:57, Vishnu Reddy wrote:
> Once the firmware reports its minimum output buffer count, the driver
> caps it at 4 for VP9 and AV1. The firmware reported count can be
> greater than 4 after a seek. The driver then reports a lower minimum
> output buffer count than the firmware needs, the firmware reports
> insufficient output buffers and the seek fails.
> 
> Use the firmware reported minimum count without capping it.
> 
> Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
> Cc: stable@vger.kernel.org
> Tested-by: Shigeaki Asai <asai.6265@gmail.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
