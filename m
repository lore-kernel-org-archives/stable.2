Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949163;
	b=a1IpbY9Zb6vwyp5Vrk1jT+0M6xL/l6QUPgpD+gUDO+6aOYtdC+y720R3TYrB5r3c/5Je
	 s+oTciM1AqSBTRzzFLIFbZOfHHKrGrDjnZ2fF4y09IpoxEW62/uHHjkMb/Q2Qn9DSMDsb
	 eCdcd6vwCh0yrOSO3MPK7n7WhIfM61SHfQf9IDAkdLZl0HA6URFBFY0GE4wErnxTgMy/I
	 n9vx7VwXGQqXxDusDmExqGviAPkXe4nLHHJGeoDi+HDmfeg2mV7xxQYoTl+Vnvzx/A+wa
	 rW9uBx5dEjbgxPg4snxycWcV/gfQks8HODwoN6D5O0qTtQYWzGkKGZyQ28S9c/PjnKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KwH/tpvDViKMG8FgMo8Z9Q/n0xcZVdVyTpOP57vAfsA=;
	b=QmyQgfZBnvR7WJVAdkBsKrLK1F8W44a4p6EvDnAYfjNIjnPHIJW64QEjtg5L6pOFGj9W
	 heGEN9+bzLRIrVfIXIWmDkeum+7dqYaS/w49thtwN8fnXe6xDH9KcPbGQz63rjZtUUCRu
	 +AXD2WXflpLE2+AV/bkiCqdMNYWFINFXN9sIOUEBgt9ny4GMkjZdX5+fT3E5VzwR2nnZz
	 ApxucomEp92HL6b0/CGeN1JNpM38hRPr+n78x8qeXip0oDbX1Sy1b9MUY+YRPm29V8USN
	 ZlO64b2G8Bm50RdyT+LEPid8xJrtzjRbaAlzz2EMRa+W90F0yo8mCAQsOcOq/el/gHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PpD9FoGx;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FCA606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81FCA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PpD9FoGx
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2948c65dso1241085e9.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796949161; x=1797553961; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KwH/tpvDViKMG8FgMo8Z9Q/n0xcZVdVyTpOP57vAfsA=;
        b=PpD9FoGxKCHZq4z29BL40a6UBBwQCEfl6iZZA3reGN1qUe0IV8OUq+eAOOV9qZpkq4
         fWapW2f8zcaxXapWi3wP2797iQKyYMQ4NoLFvZMTLZmfGgDH7oWCjS3ABldZQbs4TdVh
         jLb/NQGmaHGLrFEnpWmRC2zK9YHoXv5d2sgZwFVU0Us8iQ20qay5Um8OIG9yHX/nyNXD
         sgsJW9i7PC3nAN8alG1nckzrbKoj46t3wUB/eSrKcfzeXzw5/pegwR+APzJ+h3qXUe44
         /mR7mOzBm13V/Rw2inmAwsdU1BjQ/TlEF8nk+DCPgBKdydcNUPL0DIFRahowTNHJcaTL
         Ki3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949161; x=1797553961;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KwH/tpvDViKMG8FgMo8Z9Q/n0xcZVdVyTpOP57vAfsA=;
        b=1uSNmBH64F92HNYFqlCoaRmApDPrDVNxVXYTckqgMLEceQooKTJ0Ih78zeKC85NeML
         +4MsHzlyNj5KqQsFyrlW3jl32eUdzbVwSN+3CcB2dDwlItmO3X3kaJqFQbVMHBXwNoNA
         i+rs5/d6yrsj+3id8EZRDF2O80hdCjuuCg9sMooZPXKqp29n6bKgeuOCW03gKdcxoCa1
         LWqFhwrOzsZetvsrrCU5bWPTb5nM73ZD9pMpYpcMMg7oFKcMzoA3oRJ9/AjO+TZ4OAeh
         LINByf1pGe1PKkA5jXL5byQv4JXLEmVtO4B1F2Lu2+wn2Vazcv7pX8n06DjW/DjDCzBz
         YEqA==
X-Forwarded-Encrypted: i=1; AL+hErFNUm7UTiUt9zuxF71cOVqpektRGiKTkXIXExLsCOIL7Z7g4/iAmpbSqZzQ9xHq3u5NpfcDtw4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9os1i4nOBvHqJzg4V6MCqSU4CeajFvU2Gaxpl19H+UvR/Ve4ua
	qp6kQPcgZOJ88NL/jLmCqk1BPvMImBxPJl15bqYpAs3Us0MzvkwIJEcs2rEDjRo3a+U=
X-Gm-Gg: AZFdTZfTSenSaW61iH0PoYkq9TXOZT9PjesHBxaZqkRIDN5SKCjXDWbXDQF9vEDei8U
	IkAaZxaBeVHuNUe9oPZh7jJFkkbAPnFQiq6At8od68DL67tbO0dnHzuLxEtDwNj/fa8gIQpApP2
	/56fkS4C5fxG9FKSwAt+ks1f8JC11sbKb3Y0Dckz/bA3ilVv5W6mqQqT6tb2fMqmAVaqICkZZ6D
	gs80hSPZ7vT+9IAiEgQ1ZfPp3X8dFQ7kMkl8V36UYPfsQRHyQTpBmYPaM6apORXLayHy9l2cJK/
	028xJt5265u89ycyzccSL0utbYfXARxCyQ3bdqHTdEOBOjrYHc1L413sepckqvSq4jAuDUVIbjG
	J+/3REu8+fMTraq+j+kifHBAg4pMU0G38diz0G5cen9bvsQPmGeSKKwRIVIVpNWgCbhjnVj6bhF
	+3dQEIW9UOED1fAOd8kev6cJk2reneurqBwhSDLj3+1Xbyqid6/b10V7NEI5XssKvXk8KqYT67/
	70eHxR7UGyZERYssBux9Qpg4J2cTFdgUOeeqDpZfeiUIiXuT4ZiJaKYl3Pu4cbvxmBxzA0UTpEq
	1P1wEJ5ej6ifFestEaWP7bOTTLKcHjYickNE0hUU
X-Received: by 2002:a05:600d:11a:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bc279fd684mr12080785e9.11.1796949160838;
        Thu, 10 Dec 2026 16:32:40 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm13771185e9.0.2026.12.10.16.32.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:32:40 -0800 (PST)
Message-ID: <3f01185e-90d2-4dc7-8cd3-4db849a12a89@linaro.org>
Date: Fri, 11 Dec 2026 00:32:38 +0000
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
Subject: Re: [PATCH 3/4] media: iris: Return the real error when the m2m setup
 in iris_open fails
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>, Vedang Nagar <quic_vnagar@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> Creating the m2m device and context returns an ERR_PTR() carrying the
> reason for the failure, but open replaces it with -EINVAL. User space
> therefore cannot tell an out-of-memory condition from an invalid
> request, and may treat a transient failure as a programming error.
> 
> Neither function returns NULL, so use IS_ERR() instead of
> IS_ERR_OR_NULL() and return the error from the pointer.
> 
> Cc: stable@vger.kernel.org
> Fixes: fa186c97e3d2 ("media: iris: implement iris v4l2 file ops")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
