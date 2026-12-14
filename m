Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246624;
	b=NxZYzbGxWOhRZcTTcZJmIVFzDvU79z6Y3G6i3BGqsfyeIlejl/N9ONGWWNMP5RzgDkEu
	 yAMaFHgLiEhjCrU4SL3iMBte0tPkSWUs47rCip4PtRyjxhdadwWuWTJ2VzUWrTeVh/bWV
	 LXrkuv8XIaIRZekepvxQtwam0YSfw+2EAX5QmzklI7V5fr4CQhPTY7F2ReY3frLj9iYx5
	 QFEYpVcZjO/G7MRxK9/1Vp7/QmcSLZ3ioFHKaLa2y70nyubQoTTGS8gEnJW0ioYgLYjmv
	 5tg03iqSZeLQ0b9de/0NmI+ekIAl/T3MEXTW6nsf+u0xg5wbkzDNTnhovkz+yxTSzag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=6ovzM1qcm39XgtBR+mgdUjA33XP7Odc/M3ZMv0vem3k=;
	b=Bqa0+wuO7ICmCUsbnE2DW8Kgj6IUHfmL3WSHG2vCgICBb48bkkKprNlFf3MIacyCHCdj
	 9WpH8t3sry2e1bG/Tqoby+dVS88noZhCx3IZ17nyYsq4Xs3lmYs+zlhqdR7x7y94PnZm9
	 Jp1PVnkaDQuGKLSFyNUICq1v1m6ZPq2XADkQZobxbW8qToTLHkK5Wz5GD2R/n0bkdDXUX
	 oV92B4n1A4R1Hm7VO6hmfYfPNvY0Ute97n71OGdbMJ6jXOCpUwrS2fJbjUmwa9F3hnkPN
	 bcXX0R0YCNYYtzu6MEiqA4RG35vW9dCkRmtut3betQK0Tb4WiW+nWMIFzm8ioN9WAfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YWx6lvAP;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088A4606B0D2
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 088A4606B0D2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YWx6lvAP
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so3305097a12.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797246621; x=1797851421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ovzM1qcm39XgtBR+mgdUjA33XP7Odc/M3ZMv0vem3k=;
        b=YWx6lvAPPwauTv9A8CNfuvSMVyHLYkcFlKSYmwg26cWOOTkomBQd7CrsIT7G2xo+gN
         8cqdWjKqa/BzZpMt6JBOq/BI7OdQc8q+WtyJjMDhzbhmSW5acJkTs0FQdQ2slz8Onv8e
         XJ99bgWLeekozru4YGpxJWEGALPCW+SWOl9oZKLYrEENgWHnrBzzfaCT1yv4QKEvtU/7
         vVBI2cWj/PIM2ejqKWr5xkpugEJBewJAi7f1ER3jt6u4IeZcftnITZX7iRNxoisG69aF
         NKu8uTAUmsjFMWQZ0B0/lwRZJSbWdicLl9hL9Pf/gL/xWlxGMdgbyhm90esDikvZRpml
         v2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246621; x=1797851421;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ovzM1qcm39XgtBR+mgdUjA33XP7Odc/M3ZMv0vem3k=;
        b=iAE0wHX9xqK7IVF9cJHxJAsb7+jKvnCiQVJdUSr1lrMzhL5XTTNFFxYOltu3vOnnCf
         E+DfZNzlVp9iP/PxW9B9q+8Eu9rZ7uu3OH3G4cTMs/GdUFeBRqXBx1KWAQBmk/unJgeY
         D7m8YEENeuCxtnXkKDc9eFlOjPWB8q493rM+MqoJznfS8/EbhSCOIC8D9D5Ji/tZcvrZ
         nBji5OJ3y/mTbLtY16IiMsaiqrc2e+EdjAlEWrOtZhkztQ20FL4YJvBiHQ1VtIRAutKO
         hN8u5bMiArO2UMjJE7qU+sHTm5ppH3/MjXgRPeMB6rEtbI3rTu2E1UnFlSsXXnvxns6b
         2dbA==
X-Forwarded-Encrypted: i=1; AL+hErFN7r41UQngxf7DAUglhaAPSZ+itdd++tW6qHP8yFdlMtE11ljZeXy69PZ9PJ+/4gKAEXgeYz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9Dd3J5n0YTJuQVgMH8s1yeLtZuiF7sUlFAJWULA4x4SLrhuJj
	bywOMIFHjTNCXukKMLGFhv8e6WzP/FHqAaYAkiwGT+8hHQHUU93ceqN2BKPcDQez1HI8Pha2Mve
	JCXc6
X-Gm-Gg: AZFdTZfQcZQL7n95pQPwMvfcm3iBEhzU5dRUryYuCpSkmdmywksvHOaJQhD0RJkaIsS
	A5tDfgcQ4tbB159G88aXS4f2sc9t+/FIwB0Y2vQF4kFHj+P6qaybWg8ABH5Io6soFo9v8FR+fbs
	HM6E8DJbtHMkr0TCBd3KRXVvhRalnLB1gO2QBfv9H8OnC5p0+5eF/pKGopewSZENjaUILBZ2NR9
	5meQDZ6SUiHZtzHC5Z0i7iyOPVyGUtNwOsoMTXaMtRBpYrbh7+/DpZK0nQnNwJNGGbp2hSmjKZj
	hJ8d1b+7HLsb/J1zKa5qsJK5j8geNrwPEPyMbx255aMGUQ+gPdT6AXqcxgxVIP+LXQ1SjGoRpmN
	61YG2P6wI67FtP5O4Z/fxyepuG2bUbmIz3W/9/Q2LEyJTYe1rJtOeVMjMzfXu5trssiy4NVPJhO
	TrgA5DJZDCgt3bZP+eTvffD08zOUC0rKqSrSiclehpn0L/Kq4a718CKmHXg7QP9QNc6Gzk4cjP1
	QW28adfIWbezeUnudOgiE9HXay8wLbPCUQ0tj8zHY+ulhJ8UPAIEei7QV5EsWMXtrsbBh9ktZdq
	OfaPp/0d3rYCpQn34F/hOrjgOBB1RRjEJqBgGr0KAw==
X-Received: by 2002:a05:6402:1592:b0:6c6:e89e:ad1a with SMTP id 4fb4d7f45d1cf-6c6e89eaf9fmr547346a12.23.1797246621417;
        Mon, 14 Dec 2026 03:10:21 -0800 (PST)
Received: from [192.168.0.167] ([93.107.68.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0f4fdsm1900157a12.22.2026.12.14.03.10.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:10:20 -0800 (PST)
Message-ID: <7f2b2857-66bd-465f-930c-89b16ca17c9d@linaro.org>
Date: Mon, 14 Dec 2026 11:10:16 +0000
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
Subject: Re: [PATCH 2/4] media: qcom: iris: Drop PD_FLAG_DEV_LINK_ON from OPP
 power domains
To: gollusciolorenzo@gmail.com,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <3kohBtzXggM9M9VMu1xoctc9V_FNvTZR20WLRI0lc9zrD2GxvXBrO7x8wa6qePWFl9XDuwnFQRtL4AQVJLKjwg==@protonmail.internalid>
 <20261213-iris-pm-irq-fixes-v1-2-f056af12509f@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261213-iris-pm-irq-fixes-v1-2-f056af12509f@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 22:59, Lorenzo Golluscio via B4 Relay wrote:
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> 
> iris_init_power_domains() attaches the OPP power domains with
> PD_FLAG_DEV_LINK_ON, which passes DL_FLAG_RPM_ACTIVE to device_link_add()
> and immediately powers on the supplier domains (such as MMCX/MX) during
> probe.
> 
> iris_probe() never accesses VPU hardware and enables runtime PM with the
> device in RPM_SUSPENDED state. Because the device never transitions from
> active to suspended until a video device is opened and later closed, the
> OPP power domains remain active from boot and across s2idle.
> 
> Drop PD_FLAG_DEV_LINK_ON so the DL_FLAG_PM_RUNTIME device links keep the
> OPP power domains suspended until runtime PM resumes the Iris device.
> 
> Fixes: 38506cb7e8d2 ("media: iris: add platform driver for iris video device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

