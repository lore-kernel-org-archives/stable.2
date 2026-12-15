Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298906;
	b=IP5iItTSvPWxVm8Jk7FJYI3hke0Kl2NRYNHbUQelY9aCXfIWCw0wH6RMw7fvH2AxQ1n0
	 Fxzzz8R1ryAS+sPN7CfWrA3iG8vFuTP9GtxVPXyHtQ3fL40az/HLm1dGX3LPmvcWG+qD2
	 xsbAptRz3IfLGEROfg1H5DgrOVO6KRi7BZGzWpmRdkDZLsTOSqIUl5/tgD0OUxcmqzhXB
	 HyOD1mgDVge8aFrdRRZeJ0LPkPeHAcE9BUqwsFr51hRGTgxpjpk39eIqHfjRg0fZYxaTX
	 j38Xug9bFm3Jwv9FNerU9//JglyRGlFvwkjeRCnqtqwzgZu7s5m/cct52rmpM0O5dAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298906;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-OQ-MSGID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4OkNTVX6ZQ1Hdbz6Wml8O2Ip5XDgMkmDt5FSnj7UuRs=;
	b=Xs0qfffclRDsRC3ALRg+D8uueU5dLmHQUIQmgmsMZnctD0cQgwxYuhcBd59m6PKQ1zIB
	 gCJ4qfuas50YTRQEksbIxY8um2TYsFe76Pzz1IKsw9mEc0Nd4QpDDhEIoRlkgpaYc+Zk2
	 CT3Tj0wl6ydItfbts+4REelYm1ojYoMXunPmAZZJd4x6xDuYAQQNKEbxt2XWbEbk13JCv
	 sDSbjEeYHyVSabfjAsl6mF3pd+yTmIpfA4LNWprP+zgOtvqNw1h3RW5QQMh4mA3DjodZM
	 9CQe2KFDBL32PPm0dVR40dyglf7sFwC2nvVnDO/33usEZOKeNB+3T1sY76mmhQ5cRjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=ikJEgeDp;
	arc=none smtp.remote-ip=43.163.128.54
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16D4606A327;
	Tue, 15 Dec 2026 01:41:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D16D4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=ikJEgeDp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797298899;
	bh=4OkNTVX6ZQ1Hdbz6Wml8O2Ip5XDgMkmDt5FSnj7UuRs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ikJEgeDpruglDFxP8URqDhlTriXK0cyFo7IDh+wP69RrUN1CM5LC+/1w9lUw0OLit
	 meKzIcG44s520VHrTklhocdzWrazg4YpYxW/tjspI2xi0fEqsgPDFkTAir40SWd1B5
	 9HLSs0P6s5LRtjfBItFLMFccL86SP6i7gV5ngJLM=
Received: from [198.18.0.1] ([58.206.201.31])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id A64B608D; Tue, 15 Dec 2026 09:41:36 +0800
X-QQ-mid: xmsmtpt1797298896t2o9io3ar
Message-ID: <tencent_7AE2E27E86215FC05474F2451FB051788E09@qq.com>
X-QQ-XMAILINFO: No7DFzN00JnR5HYTuJZPlS2LcIc57PeD536+BA27IEviLa7YVbiOFYrgm2BYen
	 ce587qlZ+4Q2FzQ/ssWHLl8M4rsLrjmj9S0wJBJNIHhSVH5MEzoTdBYJwS2a5iUNBLEb4fJY/3OM
	 8Ezv6vLsN5YWiL6/8OxntF2kQLpq2+dsTffphSsbH1bKhJg9tpF/pwkSd5ZWcJE3VGKV7JeEuTQT
	 V2WRnzg7k4YJv7WBSM7Tvqvc8Q1P3Vj44LM20E+8gG5dvFyDMZ0g+XEjhAwichWYLiOicB0ot+IH
	 by8iGr/N44WuQ7WWG6lnmO8U8Crw3mHjI08alA9iP0MH6+d2O+b429br0UvfwPLP24PWIhs8/NIW
	 RWaLAMr5wMON7AoOQ+lKUXfFupvjFFfu2gNi52uSIUtDa4Y/71G3pzzkdiZ5YyNNH5yqfJR66tNS
	 fDdYGL8GuavJoKHl2BnHcVVdT0b/FnNRKYWaUZPjoN5mEQOYj6ny8x6io+UP77VcybiPD37WOaUo
	 TvA82Wn/jfd0A8xdAXWTPQwtPQNl9ROqP56SyWpwt42Ke83YqTYirT/efXBF2KE3Yo95toIluwM3
	 DKc27QTYkiA1/LGFbF84DSCxjcKE04RemlskOhP6S4H5Dj0Y1JBeNU7x0ayNAvxBFZ1e62gcjaky
	 eze480IpiYr9Lb1X0oBZDMgnne2JAf72lhRgt11hXdt2VzsSSzDnZcKVdiEE/5vo8UtOQ2V4i3j3
	 KFHVcYALWtBrHHpgFvUGv9YtW7x2R7fW3lF6a+BGHdzKYSEdwez+Yt5YWqcEMZE5soZgcTGbet9e
	 WIIomq0RxZgXP+vsBlq24E5rfY0cOY/uRU2/GpMswKvVARr4wpAyf0LRcdNYQmbta4wO2RDtG5Y6
	 hciUGjQ8RaNyle6bzU++1suERchDTSYnk5GOMA35lDqrz/QKzmAIVRquAZFSjEgDWA4QwiQJikJO
	 otTs+Z6FLK8eRw4Ewg3Rr6TPyAH6xdUlpcNR3TLaFA1XVc2XvlpyxS/B+Ii/Km9FySlzSBvAKR96
	 oVSKtZQFaLCTpEzcfhkOK7bQKBqCM7V3iSXdKukVm4A02zTu3h
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-OQ-MSGID: <a8967088-5520-4739-9974-2f18485ec4e4@foxmail.com>
Date: Tue, 15 Dec 2026 09:41:36 +0800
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
Subject: Re: [PATCH] ASoC: amd: yc: free the parent IRQ before removing
 children
To: Mark Brown <broonie@kernel.org>
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
 Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org,
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, stable@vger.kernel.org
References: <tencent_15CFB0B379B2E20A7EE02059C19874024409@qq.com>
 <179727106616.34690.17902930593799479153.b4-review@b4>
From: Cheng Lingfei <chenglingfei@foxmail.com>
In-Reply-To: <179727106616.34690.17902930593799479153.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/2026 1:57 AM, Mark Brown wrote:
>> snd_acp6x_remove() unregisters the PDM child devices before
>> acp6x_deinit() disables the interrupt sources, and the managed IRQ is
>> released only later by devres_release_all(). An IRQ in that window
>> reaches acp6x_irq_handler(), which reads the child drvdata through
>> adata->pdev[0] as the teardown frees the data and clears the drvdata.
> 
>>   
>>   	adata = pci_get_drvdata(pci);
>> +	acp6x_disable_interrupts(adata->acp6x_base);
>> +	devm_free_irq(&pci->dev, pci->irq, adata);
> 
> If we're switching to devm_free_irq() in the remove function shouldn't
> we just drop the use of devm for the interrupt entirely?
> 

That makes sense. I will send a v2 that requests the IRQ with 
request_irq() in probe and releases it with free_irq() in remove.

-- 
Best regards,
Lingfei Cheng

