Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686945;
	b=Xl6OHeCy6TP/dxVGJi+i74Zvs4pSLBysdWRJRjar484StDwfEj5Jt4wsf1HP+FMtPOMV
	 3PpjoCXTG13aViO6Fp0Ucun21WXwl7XLRhsE0INH5DImVG0Y8bmy7HuTmI1zAjDxaF1rf
	 OuzMObFfUVa1rTxpstchiuJr1bgQXbenj0S+w/BNNQqKDicvluPd/ZqezPgkysm4LK3aE
	 LxQubKhO82spxtzi/O0lUK+lBEgQn96vPDaGnYjS3+5noK5Rsapk+kjohxMsV2leJ6Rin
	 HRj5qKv+e7Kw5hvViJ1zmgXw5fGhtjsk+R5mqOzpwOlflEBPDovhovsjVUMBmeV4hLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686945;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IQh7sMhnKOnta4uZg2MgntzqSdOhMoI6EsbgXaH5rIw=;
	b=SDZbugCQmpxKXdjIuiL7rfo26dRpLqPeWfOLQRfu6c2PZHs/bJJsWU7YH68VhQAhqHwO
	 09aVlJE/k3Pb3gPtZFI1tEBEjYBgUxthOvU5E5MIP8ep+6lmuV4t9jdlsl23Nd8IJq5/S
	 lENGEEy6+3kDuiVKG3ry/BuJejNRM2UFZEqWY3TwIrM6acr37buRMijBCPm3by3r8yVq9
	 czzWEWVVyPk5NNNCRGOo1KHiYlZxkuSXOHidG0fxFcYLeb3pR/ZNKuuLbPSygBJKG1giU
	 MBepqdU1Z/8J7QP+U/cC8CDU3+mJgKe2qB33yz5yaa5q7plArnYNEXTlxHKXWhMeu8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hNi+8Arv;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9020A606A31F;
	Thu, 31 Dec 2026 03:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9020A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hNi+8Arv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798686945; x=1830222945;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=IQh7sMhnKOnta4uZg2MgntzqSdOhMoI6EsbgXaH5rIw=;
  b=hNi+8ArvvTK3AhpdiUYdT5fM8nnA2vVhhUhO6mZXES+n5X/2rLLA21Q3
   JK+Pt6Z4gb85NkCYpkn6lRZXXJW6Hb26Og3c2FrX/BSSrk7AO0vwDPUuj
   GazGy7mWIsapWX3SmEM3Q7zr1zDNqzfhXNgFrQ99nrD+vEIBCCwYp5HfT
   +dFRoj46wIjxHDG7SKP1oc4anPatKbv1xs1In7ghWh4llp9xp7M43Wh/q
   Sz/qhO00rltxFJqMQBfQ/VwzE3J01QEKG1o14SC+S3pkH9yMvtfaHInkK
   oURU6zndmn5eKd14XzQ3/0Fvqz5Q7oypgahHn5i5LZ4cV4v+eoY1oPlqb
   w==;
X-CSE-ConnectionGUID: dlXbqt//TtiV2TXi+Q5AVg==
X-CSE-MsgGUID: IFCQRQhORxe2NOKBG8r5eg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7459838"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7459838"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:15:44 -0800
X-CSE-ConnectionGUID: 8CquiVdtSGizRETYhMHcwg==
X-CSE-MsgGUID: kT9qhz2HRyqYnKUsQSysTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20979267"
Received: from linux.intel.com ([10.54.29.200])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:15:44 -0800
Received: from [10.247.41.227] (unknown [10.247.41.227])
	by linux.intel.com (Postfix) with ESMTP id 7255320B8CEE;
	Wed, 30 Dec 2026 19:15:41 -0800 (PST)
Message-ID: <e12522f5-9cf0-4ebf-9369-74114ae503f7@linux.intel.com>
Date: Thu, 31 Dec 2026 11:15:39 +0800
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
Subject: Re: [PATCH 3/5] pps: generators: handle character device registration
 failure
To: Rodolfo Giometti <giometti@enneenne.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
 <20261224170008.2261788-4-khai.wen.tan@linux.intel.com>
 <3f664b2d-30dc-4ab7-be66-e344d802041a@enneenne.com>
Content-Language: en-US
From: KhaiWenTan <khai.wen.tan@linux.intel.com>
In-Reply-To: <3f664b2d-30dc-4ab7-be66-e344d802041a@enneenne.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/29/2026 8:16 PM, Rodolfo Giometti wrote:
> On 24/12/2026 17:59, KhaiWenTan wrote:
>> From: Voon Weifeng <weifeng.voon@intel.com>
>>
>> cdev_device_add() publishes the character device before calling
>> device_add(). If userspace opens the device through an existing device
>> node and blocks in PPS_GEN_FETCHEVENT during that window, a subsequent
>> failure of device_add() can leave the ioctl waiting indefinitely.
>>
>> The error path drops the device reference without clearing the source
>> or waking readers. An open file keeps the PPS device alive, but not
>> the driver's private data. A later ioctl can therefore access freed
>> driver data and cause a kernel oops.
>>
>> On failure, stop the generator if enabled and clear the source under
>> info_lock. Wake event readers before dropping the device reference
>> so that blocked PPS_GEN_FETCHEVENT calls can return -ENODEV.
>>
>> Fixes: 86b525bed275 ("drivers pps: add PPS generators support")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Voon Weifeng <weifeng.voon@intel.com>
>> Signed-off-by: KhaiWenTan <khai.wen.tan@linux.intel.com>
>> ---
>>   drivers/pps/generators/pps_gen.c | 6 ++++++
>>   1 file changed, 6 insertions(+)
>>
>> diff --git a/drivers/pps/generators/pps_gen.c b/drivers/pps/generators/pps_gen.c
>> index 9e1fa117a582d..8f68061b86984 100644
>> --- a/drivers/pps/generators/pps_gen.c
>> +++ b/drivers/pps/generators/pps_gen.c
>> @@ -219,6 +219,12 @@ static int pps_gen_register_cdev(struct pps_gen_device *pps_gen)
>>   	if (err) {
>>   		pr_err("failed to add char device %d:%d\n",
>>   				MAJOR(pps_gen_devt), pps_gen->id);
>> +		mutex_lock(&pps_gen->info_lock);
>> +		if (pps_gen->enabled)
>> +			pps_gen->info->enable(pps_gen, false);
>> +		WRITE_ONCE(pps_gen->info, NULL);
>> +		mutex_unlock(&pps_gen->info_lock);
>> +		wake_up_interruptible_all(&pps_gen->queue);
> 
> This is almost the same code as in pps_gen_unregister_cdev(). Can you
> move it into a helper and call it from both places? Something like this:
> 
> static void pps_gen_stop(struct pps_gen_device *pps_gen)
> {
> 	scoped_guard(mutex, &pps_gen->info_lock) {
> 		if (pps_gen->enabled) {
> 			pps_gen->info->enable(pps_gen, false);
> 			pps_gen->enabled = false;
> 		}
> 		WRITE_ONCE(pps_gen->info, NULL);
> 	}
> 
> 	/* Wake up the readers in PPS_GEN_FETCHEVENT, they fail now as well */
> 	wake_up_interruptible_all(&pps_gen->queue);
> }
> 

Sure. Will be adding pps_gen_stop() as you suggested as a helper to use 
for both pps_gen_unregister_cdev() and pps_gen_register_cdev().

Best Regards,
KhaiWen

>>   		goto put_dev;
>>   	}
>>
> 
> Ciao,
> 
> Rodolfo
> 

