Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798059774;
	b=gQpA5y6E1mJm6AAqTbllopQ/RhdxdJInrIsha9rtEhV5nfgtZ6asqc1mhg/BjAvDS8Bz
	 ZKT1skbjEk0cziUHhef/zHL4CJSCgBPj2chkH+k/CBh8959V2HUCyPXCILBbmnH0N2XEk
	 OY2zudOFTzUGRpzEDgUtgdH0iFnA6JUCm/dUeTyXmEJq5xEpHKMpt+X5L4mItdcb7LXN6
	 l7WU8gQ32gc6fsD6aWb54qA7COGWTHcdGggfPenYWC4fOGQn+0jeCaDjDyCJdnZc80BvA
	 dsMGKsvUzjKc2qTQHdh60101CES61iCOhHry82rcKJQeWBdT7Z7XV/zbKlXJynoH4Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
	b=X4AX6I/CWy0aU/ZYCqsovdBE50sR+lRnkZC9bVo0GLADQHmcwI/MTiw589paL4d7IWq/
	 A7tIFIqHyh+umnejkRhoVKb2BqzSNeHfiJxKBwy1RTfBm80CibLVsJQo4q8hCxgWdRXPG
	 40m3EwHREOChPaGoXRWusRQCtjd8+sJzqHKu9XGK8D2qF/vM/M7KqRNzsOI2ZodwLUc8z
	 zVEAKSETFP5POit+ELO0zu/6Pc8jQZjcXOPJKbhS7ORBhWhI0Vr1h8Z9U+DObRYDbu7F6
	 20XPhIhcX5Hw5uwRUf8hUAPcQYWRdEuX5VeUyLNPw7oncM28UeLN0gwKKAThYiHE8Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrtIWJdF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4FC606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 21:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrtIWJdF
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86649c36fa0so2002241a34.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 13:02:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798059772; cv=none;
        d=google.com; s=arc-20260327;
        b=OeLA00UL48ESWGs1fp+eZJE41GV5NrFr5H2ngeobXSLhwh3YB3lTBVHKN8TmbUeTc/
         FZV2pa9VHe7QVP5toaBsJxbpUIOeTHaagVSWcK5vKr2K1KXR588WQNAj3FvT92K7gAZy
         gOzgdt6XPjkCog5Lhb6GCwHPaqtAjvgaCu8/aCK5uo66sQFQRLqfvWPmuLLB9lpytU6Y
         E8un5FMkvRqWXZszs9/zBicRTtscKIhSgjopgGmCJ8fIl+bZKWOx0OFl7VY/lKpe3aCG
         9FEc7arlJjY6cGHUsxFR9Q3ZczbJC/P5eWxVICFXTZRq3S1j8UNNcLahlFpXwVKU8Kh4
         4OAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
        fh=t3HRLcNU4+kU89D8ikzZOa7QXMVEGBj3NRLOwQAKqtE=;
        b=ozhTs1W/KmjMH4xT0Jb+q3FIegF/GTW/AoFqXUM2rOJjj5hw9/nGfQ9ghIpY/k6s25
         YdYp3nwHtlW6LiecAPb36FaETTpzm7AcqrRlolI8H6ViHKeHs+7g6L+QbNgQLWFVuD/C
         UUfDJZkDP2OwCXBnzSqh/DLr+u8/1jaFFOymUphAXQg42pvwu2ymeqA5PTLWMBUcKs5b
         vJZah/hMg6ljeNe+rN7733jeK1NwqgQTL4tjXh462FkG+qoIE5FoLN3MNTR5WxcQrGCk
         4QmlmEy3RgN44jPpMptdX3eiZ7HQ4jwUEIyyKw2XEWaAhgAU9pJMs5IoM/By8XOb8Vbp
         I7yA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798059772; x=1798664572; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
        b=KrtIWJdFiN9DJIGjLNOIIR5DG5AMzIPszd7ajAm1J5uWmZgLCrv1YtFqPBMyLZT6IB
         yTrFZQlUdC296hng0PIucO6fTKOhXHhSvS1Vuk7wAzzg6/tm9Ql4iMylHtmVaOzVO8Cw
         LSIY5nA2V9Icr0mzpcWue0Gczi/S2cTIvUyMkqcxHqoy9QVzz0UT12Wy1l3+A7lUMpGq
         a8dhQmX2e8HFt9QWHVbJ65fLfFlYhTEWYPLOBRFTWzeFg2iZjVnMHoDYohvk8ce57vrH
         /JeENQRExVllarWHoF3xlA5qf9DFfldH6bzg80FcZakN83Og8ccGTESQyudUVXCMnUQh
         ASFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059772; x=1798664572;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=edbJ/zIY/YtByRS7dpHXNcWhtEUhwjbyCj/dX/KZMnI=;
        b=1exRCbRQVPeIKOiUD7+jwplQx3pwGAP1f7GEqE/BX5/MrP1SOgpsl54S+OmU7xAPL7
         Gob+znQ8PdwbKu6gJ/11dYSm8lBVa63fQNiv3WcBM3nht2Y49HHz6fT7k8OgwBdI0efN
         UH2TC2F/peS1ZdeXmxkhfTThz7wUwv/xLiW1EVIqiAIOZ0x2k8R03rqMf2yzLqR9hMU/
         +n38Is95E3JTNM/CEWBtgQgouJVMA7dbmxj3+l2nOq6xcoWMBvDs/9dBp6e+tEYbzxeU
         R7DAylBBilDOq0bIstWAMU9kLRGf00fxEWYDyZ0mWMZd1ybW9PrdO5SFyyRhFNXOhj10
         Rvyw==
X-Forwarded-Encrypted: i=1; AL+hErH6hYTNvqzl6Gg/FbV2FQAVGabInQwERvVP6qWgSlTn8yQItAb/a02H4eA3ckwsYV00rejhXU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV7I5SXL+qTH64Y7tR07lZN8X2NVgflWokuY1K2iTB4/gmTE4g
	huTRGecA7f1LrgHJ1Dvrnfw5dl4F0zTlEM4MwzNAga0BDL6vBw+9JQA70/xPc8pDaTiAQv0Y2v9
	Thx2I4GUMTui5ZceFjI0cuEm35LgzdHk=
X-Gm-Gg: AZFdTZdOZ9tg/1CBW4cuiwxig3xeNfTbfB0wzmNhwGbDy82/UYSG6ec4kwL/r5BfWYO
	fMPl4JuYuTfjdIIRMsykRrm1BOl3xWe0KfsRMsYzAWkgGfHPI2R+vHmmYo9lye1Kv7RhGm2gZo4
	8f2UsmRbqAak4LZfigVPYyJk+I7f36Nixu0vtHc04vbzu09XL1h2K5oFZHVfiehmhPMejJzqyBI
	fZ6sv69yg4k4+2SmpeIrZsAJR+mI5bfPTfVJBqoPds6s0/PCwXfInmbjtYQ4w70FwJjkWDLCfAc
	YEUc5mNsQO91OfJKNWDUTP5in5uT7iSgbutAbKPgoaHzWQ+FeOKdiFSQ5V2W3/Z/7D3xIHOILkY
	1zN1Mcb8xdsCOYAHSveVAM2e8/V9z8lFkP1dpNHJXmoC6AHyadWQdcWtM0UUo
X-Received: by 2002:a05:6830:2304:b0:866:6de4:e98b with SMTP id
 46e09a7af769-8667b641f7cmr5133573a34.31.1798059772017; Wed, 23 Dec 2026
 13:02:52 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-324f82bd41-slimbus-qcom-0@mail.sdu.edu.cn>
 <20261212105538.1061143-1-fabricioakio@gmail.com> <20261221133116.1013170-1-liguangshuo@mail.sdu.edu.cn>
In-Reply-To: <20261221133116.1013170-1-liguangshuo@mail.sdu.edu.cn>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Wed, 23 Dec 2026 18:02:15 -0300
X-Gm-Features: Aa3M54pAoPm9PwtsEuGJgRsn6ABzccertgNtVOonjfiHJH5iaMpVQtB5lUMJgDg
Message-ID: <CANxzQdGH1rj4zJcEDrD3p9wLvYyjO12bOE50g9CeAXxcbMa9BQ@mail.gmail.com>
Subject: Re: [PATCH] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: srini@kernel.org, gregkh@linuxfoundation.org, 
	bjorn.andersson@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, dinghao.liu@sdu.edu.cn, guoshanqing@sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"

Hi Guangshuo,

Thanks for the quick fix! I tested the same path that crashed before on
my Moto X4, an ADSP crash during playback, and now it works: the ADSP
recovers and sound plays again.

Tested-by: Fabricio Akio <fabricioakio@gmail.com>

Fabricio
