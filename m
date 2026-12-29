Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525406;
	b=Vh0nS7W9XPBbL/f9vy+qo/nQosedS3uSXX46VAgvK7Q7HAmHsz5D3eEU6SANYppXsK5V
	 ZqMUzSprUooO4qZ6eLlZXtENQn1+pT2oABIjdrrtApZTgdiwMBwt3fyr53s6eg2EJE60h
	 1x1UsfxemRhT/UthsHIlbRa65xai+TdMlKBn45k3P4yrEcISQkWiPJbYMPT8vY7tZp8Bk
	 w+Fv7tkOZiBYP6+cmw2NalNXJ8lJDtdZQvXtTfhyYprgwy9i9DEPy1ilK3ad1VIzk9YH3
	 Vz050SFfOSbU3+MUd5zE6yQkAVm/FmvkYxvgQHc+jqaz2UuA+X1kWaNm52Sce9D4vxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525406;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=NAzzcqCD5cA/BoATuSDuarD3CMgHKFvWMAGVZDyqi7E=;
	b=UmlV+jqbxTu2yK0O5HnHVyWwHT4CxSHUprLoAY1IqStWYTW1WLfmVrOTtQhk9R9MvfrR
	 Es5Kdk6VX66MlZXbc2qA77yXP13XG7bYvI0Vsb04l8CUDGMnbmxhh4/HyCO+2JPFiWQ9F
	 JoBmNzZfiUrMdfX9xvHJkSFaUxnusdXlNz3XI4y5DLtNAGk8Kbj32PHJGooIeGA3EIRV+
	 HeRFVQup99wlfoa6+IQ4mVXDjyxxvkfU8+DiuMQQGWXkmHJ45wmoaa/Qt4SwVoUxtgMIZ
	 i4wMnVhJkYIT6AgFxVGgKN1+012sBnrI35+0nEi49kfzj4eTBaVD92pJDo5v2vdRItQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="nE/XgvA+";
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2989C606A31F;
	Tue, 29 Dec 2026 06:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2989C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=nE/XgvA+
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=NAzzcqCD5cA/BoATuSDuarD3CMgHKFvWMAGVZDyqi7E=;
	b=nE/XgvA+sIYp0ZR+YFGFiEoR+Zf5W0X21GMgLZ/FlIU9PDzCP/nADVN3JmAmEUkHjMIXT6rXw
	y1f/Rao31obf27Qe+izhOZ1nkv8xHo2p8w+FeU72CIyUJ/IxwjZHu0nEoUMVtdx/4OZVLZrYanw
	kWjbE5pTFXfndhosVKMTn+8=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jz34K4kLLzcZxr;
	Tue, 29 Dec 2026 14:21:05 +0800 (CST)
Received: from dggpemr200007.china.huawei.com (unknown [7.185.36.77])
	by mail.maildlp.com (Postfix) with ESMTPS id B97C340561;
	Tue, 29 Dec 2026 14:23:13 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr200007.china.huawei.com (7.185.36.77) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 14:23:13 +0800
Received: from [10.174.177.171] (10.174.177.171) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 14:23:12 +0800
Message-ID: <d4b0d7fb-f93a-422c-8620-a43635a8cd10@huawei.com>
Date: Tue, 29 Dec 2026 14:23:11 +0800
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
Subject: Re: [PATCH v2] ubi: fix out-of-range pread()/pwrite() in volume cdev
To: Ziheng Wei <zihengw03@163.com>
CC: Richard Weinberger <richard@nod.at>, Miquel Raynal
	<miquel.raynal@bootlin.com>, Vignesh Raghavendra <vigneshr@ti.com>,
	<linux-mtd@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261227144504.2042860-1-zihengw03@163.com>
 <6b8ec718-3e69-4e26-9188-7d3ee7fdc5cd@huawei.com>
 <20261229060825.2194665-1-zihengw03@163.com>
From: Zhihao Cheng <chengzhihao1@huawei.com>
In-Reply-To: <20261229060825.2194665-1-zihengw03@163.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemq100015.china.huawei.com (7.152.185.230)



在 2026/12/29 14:08, Ziheng Wei 写道:
> On Mon, 28 Dec 2026 12:47:08 +0800, Zhihao Cheng wrote:
>> On 2026/12/27 22:45, Ziheng Wei wrote:
>>> vol_cdev_read() treats only *offp == vol->used_bytes as EOF, and
>>> vol_cdev_direct_write() does not check *offp >= vol->used_bytes at all.
>>> vol_cdev_llseek() uses fixed_size_llseek(), but pread64()/pwrite64()
>>> can pass *offp > vol->used_bytes. The following clamp then underflows
>>> count because count is size_t:
>>>
>>> 	if (*offp + count > vol->used_bytes)
>>> 		count = vol->used_bytes - *offp;
>> Hi Ziheng,
>> How does the underflow happen if '*offp >= vol->used_bytes' has been
>> checked pass?
> 
> Hi Zhihao,
> 
> Thank you for pointing this out. You are right, once
> '*offp >= vol->used_bytes' is checked, the subtraction can no longer
> underflow. I did not word that sentence carefully in the commit message.
> 
> I had changed '*offp + count > vol->used_bytes' to
> 'count > vol->used_bytes - *offp' mainly to avoid possible addition
> overflow, though looking again, rw_verify_area() already checks
> '(loff_t)(pos + count) < 0' on the VFS path, so that change may not
> even be necessary.

Yes, you got it.
> 
> If you think keeping the diff minimal is better, I can drop those two
> lines and update the commit message in v3. Please let me know what you
> think.

Please only modify the parts you need.
> 
> Best regards,
> Ziheng

