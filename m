Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617406;
	b=csrYvY17ybckGjPlI4Al6cid+b89J32H9HaGX6/c/9cDB0zYliQwZLXLKOe9OzAWrdnk
	 6rw6TQGwgokRmRMf+SJH3AUZUb63p1bwVrMbBBZurK1HVAdxMr7JGQhqGAdtpsaMirL62
	 DKF0DgcSBXP64H5+tVmJf8kUa56Wj+tEy2Ip4dt1nv1DbqJw2OGIa3JC0y31OhGfT8J9O
	 29oYh0FyQayzVsT8Wyx2P0b8/0as3uI8xY9fiavR5zxcXGZKwct4sqFD+O6loBvgQjkwZ
	 eBoOa0yYkRBW+INZTXXccah3n5YuR0BA75WjXsHBfzFtov4qQNizZ4n4huO9vxT0QoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617406;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=bKo8sEGqSSWsQvTTPqLh1UePiN1IoVDTfxeuv/8mfho=;
	b=iVq8S7Qo8X9F6mCfOKlUMuWjd6SUlFfO4TLGbIkt9zdJxj2JuJvxsMHroOBz+W2n4WSB
	 KmTmzI1VimRFJIjfLL+7bVBOO6Jp7p30p1M4LBFQTwmnkjLBmjF4TVg/kMcNnf32p/31V
	 c1ara9tLEaVNLCwNmVx2USuGtAzPxXsA7tdwMiJmegbphuQjkXTt36bL7OoqNzQCDNeut
	 KOK2+YbYStBXLUhN3gsXRsd/NVTdvTDLIRF0+9NoSMl4nsQ91GzizFnlAbtKsG6jJZdbC
	 EiDw00xbbIcdTZHzmr4DfQMTTM2pdNY0UUx6pb93QhuAgABaUJ2Hn+R+xv7bHFepreA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OWKQxCiL;
	arc=none smtp.remote-ip=91.218.175.187
Received: from mta0.migadu.com (out-187.mta0.migadu.com [91.218.175.187])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40D9606A33D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B40D9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OWKQxCiL
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=f7epo96mIBbLNYUdAt8/x+McVE+mXpiS3cb61Ow3s/E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797617403; v=1; x=1798222203;
 b=OWKQxCiL3uinIT83LcdbDVc/9WT4VHUKx82sr4HC4OkAPGeNYPDaUUsCMnIeEVvUk1atr+1O
 1Ve3UQV0fnio5/duu7HnnkNTiPGEz30Iz3oea/hEX5xAOdas/IGxhwQ/n4z2bXTnsEeSTAYnzrm
 u+vhZj8RhRUergigZVlsM22s=
X-Envelope-To: stable@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 9deddafcb5016c22;
	Fri, 18 Dec 2026 18:10:03 +0000
X-Mizu-Trace-ID: 9deddafcb5016c22
X-Migadu-Flow: FLOW_OUT
Message-ID: <2b4700e8-0b03-4b33-833f-6d008030022b@linux.dev>
Date: Fri, 18 Dec 2026 18:09:59 +0000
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
Subject: Re: [PATCH] scsi: libsas: Bound the host name copy in manufacturer
 information
To: XinCheng Wang <26031212453@stu.xidian.edu.cn>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Jason Yan <yanaijie@huawei.com>, linux-scsi@vger.kernel.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>, Shuo Qin <23159100078@stu.xidian.edu.cn>
References: <179758374445.5948.6748716032853142323@stu.xidian.edu.cn>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <179758374445.5948.6748716032853142323@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 08:49, XinCheng Wang wrote:
> The host manufacturer information response copies a fixed field width
> from the SCSI host template name. A shorter name does not provide that
> many readable bytes and KASAN reports a global out-of-bounds read.
> 
> Copy only the string contents and zero-pad the remainder of the field.
> Keep the full field width for names that are at least that long.
> 
> Host SMP processing introduced the fixed-width copy from the host
> template name.
> 
> Fixes: b98e66fa0b68 ("[SCSI] libsas: add host SMP processing")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: XinCheng Wang <26031212453@stu.xidian.edu.cn>
> ---
>   drivers/scsi/libsas/sas_host_smp.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/scsi/libsas/sas_host_smp.c b/drivers/scsi/libsas/sas_host_smp.c
> index 2ecb8535634c1558b53772423daaec75fe6ee247..4bb390fc53c646c72bba4a0569176c02d0e78554 100644
> --- a/drivers/scsi/libsas/sas_host_smp.c
> +++ b/drivers/scsi/libsas/sas_host_smp.c
> @@ -267,8 +267,8 @@ void sas_smp_host_handler(struct bsg_job *job, struct Scsi_Host *shost)
>   
>   	case SMP_REPORT_MANUF_INFO:
>   		resp_data[2] = SMP_RESP_FUNC_ACC;
> -		memcpy(resp_data + 12, shost->hostt->name,
> -		       SAS_EXPANDER_VENDOR_ID_LEN);
> +		memcpy_and_pad(resp_data + 12, SAS_EXPANDER_VENDOR_ID_LEN,
> +			       shost->hostt->name, strlen(shost->hostt->name), 0);

since resp_data is zero init, would the following be neater:
	memcpy(resp_data + 12, shost->hostt->name,
	   min(strlen(shost->hostt->name), SAS_EXPANDER_VENDOR_ID_LEN));

Thanks,
John


>   		memcpy(resp_data + 20, "libsas virt phy",
>   		       SAS_EXPANDER_PRODUCT_ID_LEN);
>   		reslen = 64;

