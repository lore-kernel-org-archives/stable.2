Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082543;
	b=08h838/Utx2zWuoG34b0atLfgxv03cPAnLv5Iu397KSnixct1lXJlZOHKF+XHrdQI9iU
	 CIyOVvTari1/kFPWorhpUBeR+Jn/D3kefi7cHkY3tBkPqakYS13qEh5OcC/3+YVZgm+7j
	 +lWLn09G4sKzPJC39uaZHdrCIYG+pXWUcU9i0HCwXJoMX2LYxgi8xumgwrxwG2Vfszd0/
	 zEEfag85l/hGvnp2DGPpZ5tA0Liub6mwmSlrVvjVt1udwO9tyX7KXbKpDByVpVAV6ze8y
	 sYkijo/sbHV/SeGVAyk4JmVTFTzenteM7/FIjWfr4DmLdWTuwB9nTfC3wPngPZsq5Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082543;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ZVMYSM9KGixd2GNOrZzmq+OiimmueM3bNpEWbjKMtQI=;
	b=qC2AUq2MjIyXDWBuhaVg+oc0vPaPxBiONwKfJ2u87BcW6MInsWbIW52TKYQNjhaVjOMR
	 4Bh2O7In2WHq+ebP/py02j1hUKqQURw4+TvxJgw9iZNL2F/GpTusgbcUsuQBW/NGfoUqx
	 XKqMrJeblNIfLGQTkM4tD/BxcOul7eM4txiDmBQwwngqV7uZoPhG5PJC93W0T/uoZ3vRy
	 yOgMqTozJBdUZtCuLg2+zKWhGs1o1943kTcTlhXYqp4We//DUSa3mlhZM/wGwCV58l3ff
	 fWqmJY43irtyAdap6ADVW0ilXXX10PNtdlpkCqTWjw8KqnqIwiOuAftcFUl4cmokp4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bFB+pqag;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E36606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 13:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bFB+pqag
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:From:To:
	Content-Type; bh=ZVMYSM9KGixd2GNOrZzmq+OiimmueM3bNpEWbjKMtQI=;
	b=bFB+pqag9ANmEz9tcp+2c69V49NinwJOOM8S7H+t8irzE0xEMI7upJlVX8TP8+
	OhqA/3lqkBVIXXI2LYHiWeHodpx9N5hal0odwfPMbAyzQPYVctmxN2WmPmJVtc7X
	ICbFZnMVJL3HG/FJu6e+qGHViZSYO31tvlFfkTpbc0Y+M=
Received: from [IPV6:2409:8900:1a93:1297:e020:1c88:87f9:8bec] (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgB3UJONTR1rKWDCLQ--.10215S2;
	Sat, 12 Dec 2026 21:35:11 +0800 (CST)
Message-ID: <16cac9b2-57f8-4048-a990-e3e969a31b21@163.com>
Date: Sat, 12 Dec 2026 21:35:09 +0800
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
Subject: Re: [PATCH 4/5] ntfs: do not consume delalloc reservations for
 compressed writes
From: liubaolin <liubaolin12138@163.com>
To: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
 ntfs@lists.linux.dev, stable@vger.kernel.org
References: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
 <20261210-b4-ntfs-compress-fix-v1-4-e47c6b90a93d@proton.me>
 <179695136536.1302860.3681054584904657198.b4-reply@b4>
 <9fc7660e-521b-4b33-9687-6faaff523bf3@163.com>
Content-Language: en-US
In-Reply-To: <9fc7660e-521b-4b33-9687-6faaff523bf3@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgB3UJONTR1rKWDCLQ--.10215S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJry5ur4rJryfur1kAw43Wrg_yoW8Kr1fpF
	W5KFs8Cr45Jr10yr9FkF18ZF40g3yFy343W3W5Xr9FvFn8ZrWIgFZ7Gr45uFyUurZ3Cw4S
	vayUAa48WayYvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2zuZUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6g+YY2sdTY9rggAA3D



在 2026/12/11 10:08, liubaolin 写道:
> 
> 
> 在 2026/12/11 09:09, Ernest Borowski 写道:
>> Hi Baolin,
>>
>> This patch makes the same change as patch 7 of your large folio series
>> [1], which you posted a week before this series. I missed it when
>> I checked the list before sending, sorry about that. The reproducer [2]
>> gives the same result with your patch alone on ntfs-next as with this
>> one. In both cases the compressed write no longer takes clusters
>> reserved for a buffered write.
>>
>> Since it fixes a bug in released kernels and your v2 is waiting
>> on my delalloc series, I would like to put your patch 7 first
>> in v2 of this series, with you as the author, and drop my patch 4. Your
>> patch applies to ntfs-next as it is, and my current patch 1 (patch 2
>> in v2) then only moves the fixed call into ntfs_cb_cluster_alloc().
>> I would leave your code and commit message unchanged and only add Cc:
>> stable@vger.kernel.org and my Signed-off-by. You could then drop it from
>> your v2. Is that OK with you, unless Namjae prefers to pick your patch
>> directly?
>>
>> [1] https://lore.kernel.org/all/20261203040352.1161120-8- 
>> liubaolin12138@163.com/
>> [2] https://github.com/xerrni/linux-ntfs/blob/03b1e1d92c03/tests/ 
>> ntfs_compressed_write_errors.sh
>>
>> Thanks,
>> Ernest
> 
> Hi Ernest,
>     Thanks for your work.
>     Please go ahead with this patch, I'm okay with it.
>     I still need some time to test my large folio series, and I will drop
> this patch when I post large folio v2 later.
> 
> Thanks,
> Baolin.


Hi Ernest,
    As we previously agreed, I have dropped the overlapping delalloc and
  compressed-write fix patches from my large folio series so they can be
  handled in your delalloc and compressed write fixes series.

    On second thought, instead of waiting for your two series to land
first,I think it would be better for me to post large folio v2 directly
on top of the latest ntfs-next. That way, all three series can be
reviewed and progressed in parallel. Since the large folio series will
likely take some time to review  and refine anyway, I am happy to rebase
and resend it if your two series are merged first and introduce any
conflicts.
     Please let me know if this sounds good to you.
     If you are okay with it,I plan to send out large folio v2 in the
next couple of days.

Thanks,
Baolin.

