Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592411;
	b=GipLFCJCmhWm7vN0nh8PnquvHW1c0cOSfCv4PIV6EYc5e/exFEHuNHbxMJqk1Znhyedm
	 Ez5VFlgon4ZFl3clE7YC0qLJG9YO3+14+4MDwaSGyEFkZ8gLtUCFtFSNYwRYhmgyJCaTi
	 xtsML/PVGUiIjGhJEvb5DglS6/0DrcDPTYxb0xi3b1ow4khu/tBJYWDcCY7p+44EcMbgs
	 d6k/3zug7HImlLlgFilEf7BUk6sNqvI6oWZ5LfQZ8FVlVNNEvdReYOUZxTCB1e1gpQQLq
	 laWdH1wOQprT7bYytU4+ZvWJcnHLbSi3c9jtrTsNUASwel8GiMT8fm86sL1+Wgqge1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qcZuc8P0vO9G8bdX54uC63Vhg5hNv9OZ8rslleRqqI4=;
	b=axqR1Y6oc6LmB4UXy0XY4f4SRqJz5TWpYlyVbafamb/PTboyS8/DSyyHvcRTBwLeqvad
	 +WAc/SAl2a/NTv3oTAVxo3cr4UlKKJqoSmzeC9MlOPgJGka2tg8rjgF5XnXat7q4FDZad
	 Gu9jvUPaZ+YFE+jMPIA+YwDOqHcpQJbpC78Iuj1W8fqxY40LIsX4TAUaUIk60XY5ht5GJ
	 rNj07SeJlambdI+V01AfSOL47sfmbbn68IJaMxFP7Ug25qbgqbt5mIvqhmcxk9gGUdNn3
	 Pf8GTqxs2cYi4232On6HUQbnEYkM/yVcTwQb+Cu3w4JlfvmjyHc8bg5s0MCb70n7SyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zP7Gg0Iq;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01034606A339
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01034606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zP7Gg0Iq
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so340322f8f.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:13:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797592409; x=1798197209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qcZuc8P0vO9G8bdX54uC63Vhg5hNv9OZ8rslleRqqI4=;
        b=zP7Gg0Iqs4AWWsXvIRL3+0/sPbEvn8IMp2vs4N2cxpKejUlZdoQlqYXHuef224PwqW
         WM3t1kpd8We+TOH6dChStELXG0E67znnSJuokLjnhF42ESm5pc8d9+Sjk848ZOlJvcQ+
         S2MuwURqh+3HQBpIPvgLRAm7kso+YNorxsbyq+90Is96KG1543YUDf+MJk4UHI2RtaWz
         NU3akykDPf7DiR74CexzPUM0Eiqc+tPKwR43rEynO17iNamJyhSCENgeOX4KpUI6OKKd
         BctGPfXFcSYpT4lCEebqBoJE+wfv4FjftJiIM0dyGctX/vBI5OR+M0tabyNv4UXD/JAx
         RsIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592409; x=1798197209;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcZuc8P0vO9G8bdX54uC63Vhg5hNv9OZ8rslleRqqI4=;
        b=U29NCUnIwc9lDB48E6qA9yZTI1e8tNV4xYcV7wkbhEcWe01RAEBygVmpTVLkZqPatl
         wXGat/0Z/XLnGAvlzpJZujr0T8TWqk1ngTl/WQO4KiCYDLHUv5Yrh/2xtXeQZQ9D+PpH
         1VowWEpU8oyub5DSGQb0XcHy7zbVrkI2ZGokRVkz49wbr9EQopHA9iczdT9IGzTuLnS6
         9vvik2XIoI/jHuEdoyhaJQQdr3J3xUU/TCylheitXqPfR63vGKwSedi1ZBZXMpPZje5Z
         uUO2BC8Yrejzz/Wx5ERgkIvZMmGbdoVwEeajCXAZsDcF9n2ekHBrSnbwu8mo53qwpMEA
         E1tA==
X-Forwarded-Encrypted: i=1; AL+hErFnMWqts4c/3jg3BZVQopFZvVmSqchLlrl5xJEM/wNVeT/JEFWVbYd7UkV5C4CqYVkkFNw4V/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFW11AwwpYd+xRptJUnuuNTBej1+ClvKeMa0wCbIAmFbBYR+EFA
	E47B9ZrqSZ+QxMx6r9Su4dmXwiNBepO1SwM4doWWF/FvF6CBPUIJ+kCymCVFz+lltsA=
X-Gm-Gg: AZFdTZc8Lu4kEMKLTgMSDAMne3zCEAEIX06WEhZPF10x4C7tUGVOjjlbKOijpXPYMiu
	grcVLM6X7l1K1LA1nNr/CQdV/u099inoTmgcY3oCzZSF1HP0Tf+PzgbutXzIPshBprdBIV/8Svx
	2w+JRvuw5rddZUDRccWxVxveGW5t4VBow/ImwS+GCxAFei3IRUTTw7BivSFqM45p2gVe6bnmB35
	M1tFPP6fsW5O1q5YMcO/sHKo3exsBwHFSWZjfsxBiWmZUZCfeqVLJJEMpcyG/qmkR6BXAP11qOa
	4euXaQwDYfaV7SQUL8ybVHQDlFfLWyxR9JFieN0NuTc1aG+FEhv+1NS3uVhhuWm7u7gKnqvnD6V
	o6zwRMeBc3bOUGje8+YAaPvAPUrfdHLggeReNoCnjdvTKWeyukDIaFpH7x8xMT+s7xQrL+1/JRO
	T6ANA7rxGexFF69t2amPAZTHUJhLxqj5XvGU9VUh/sDenezBYTnA2clFK4RQIPsEkQ0Ru1QLbjq
	mZNdqoJCw6rIf1H++XhuIA51PzzV0SkYcalSaWvyRM1MKKj4Y7LS5SgsG4qGArHprETWQrciJoq
	chaDH7B1Bf9arSEP/avXVpy4wOZkX2ws8zqwYMsFMUl9cnPUoLuNboNBfHOa9g==
X-Received: by 2002:a05:600c:4c17:b0:4bd:8d60:42e0 with SMTP id 5b1f17b1804b1-4bd9900e904mr86327365e9.11.1797592409268;
        Fri, 18 Dec 2026 03:13:29 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm14210228f8f.3.2026.12.18.03.13.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:13:28 -0800 (PST)
Message-ID: <b2e9692e-2849-448f-b977-edb6b26e772e@linaro.org>
Date: Fri, 18 Dec 2026 11:13:27 +0000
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
Subject: Re: [PATCH 2/2] media: qcom: camss: vfe-17x: Fix out-of-bounds line
 lookup in wm_done
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>, Depeng Shao <quic_depengs@quicinc.com>,
 Robert Foss <rfoss@kernel.org>,
 Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, stable@vger.kernel.org
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
 <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 09:14, Wenmeng Liu wrote:
> vfe_isr_wm_done() has the same bug as vfe_buf_done(): it reads
> wm_output_map[wm] into "line" before taking vfe->output_lock, while
> vfe_put_output() clears that field to VFE_LINE_NONE under the lock on
> stream-off. A wm_done IRQ racing a stream-off can therefore see -1 and
> index vfe->line[-1].
> 
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
> 
> Fixes: 7319cdf189bb ("media: camss: Add support for VFE hardware version Titan 170")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
