Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331005;
	b=P0q02kfDJWItMnTbcBtuIBPKApOLkwy1PYFENwMmXOC2ajSylKcm92BP+L98CntkU7oS
	 7xxlzZy1FM+UEdeen3UFwXlwjdl4eQw1KHrj0XnEKiLjBjSitzLrMYXXoPHmHIJ1TQknH
	 4bU6tCeCLGr50j9U49O57o98oRW0A9YXpMEuAEMZ/wYR6R4kooSC+N7OUseALzBPI0wcQ
	 sWFc3YT4AGAlgitIV5euGjRlTtl59JG+UkfKvSlc1DrvKSBuVsDNscFaGAKNhvMYumVZb
	 hut9wEcbvhZ4yCgeTQoqa0kHRBGAkXQlMz6HSVu6WKEto6I2DcJiX0yNFCslirAA3PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331005;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=lQDmShcoBFxEm0SimBxtrIrN58eoL4JI1Mh3muWhzr0=;
	b=RS8Tq1aouiZtJAijLMT1Qh+RplZ+quF4nI2Ns+cIp0yH5YSeA4xW50JiqjCJl/fz8bNP
	 OT3nx+O6I6hEZLJ+qNcUJ/+zHMidPc89A4yvi1qdL8ISh0o8gptV70h+xf0QYL9YcMOsh
	 sj6aJYRI56aOoqJ09AlQkLp/8KYVQzyOAzTibdkbSkup6wYgMixVZZPOxX6O0abPRilr/
	 flhPJhv2qmiGYiH6+3B6TN7aHgewUXus+0IGv1rIFkTRnHZbfEp7VRAgwy1k966R6IIcR
	 nWsYf57fQ2YqZrkwwm/vi1ZWs9Oz390bBTjlWTduF7zbGI0FPci0PuP1/TNO7tNEYEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5n3UADV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7DB606A322;
	Thu,  3 Dec 2026 20:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5n3UADV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025DD1F000C2;
	Thu,  3 Dec 2026 20:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331004;
	bh=lQDmShcoBFxEm0SimBxtrIrN58eoL4JI1Mh3muWhzr0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=X5n3UADVA3xyMP0/IgHcIQp2UcSSjzYJnLowHVZEPeWQCM9u/H7dvRHJrpOyIvOBP
	 Kq7N3Z1srr8NKWVGExHujn7awIdi35MtGCNmVasyC4BLphir+9RkNHqQMqRn8fmaiu
	 ZKrlQMLlte51I+CP9Qns+vviLMu/ZNQDiqpuFKoRTPlxtYUSVKHkwoDQ5fd4XRDGT/
	 LV4mxtxpMQhiGFi52zUavoPcW4Laqpn5U5GfXlTdQ6c+5+JFypfWVpFk5ifi5ahjtJ
	 Jvxj/X1AL48aaHpJ/feJuF1fgLbLDrdo0CFSApuXM1IGzELRr7XMtvnQtSI5wcdDIS
	 IYBFKI7iuRV2Q==
Message-ID: <f626a956-8ca4-4ae3-b27a-f0e8a36213d8@kernel.org>
Date: Thu, 3 Dec 2026 14:50:02 -0600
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
Subject: Re: [PATCH] EDAC/altera: Fix Port B error injection in
 altr_edac_a10_device_trig
Content-Language: en-US
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: bp@alien8.de, tony.luck@intel.com, rounakdas2025@gmail.com,
 linux-edac@vger.kernel.org, linux-kernel@vger.kernel.org,
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>,
 stable@vger.kernel.org
References: <20261116131641.3064859-1-dinguyen@kernel.org>
 <20261125212622.GR2156781@yaz-khff2.amd.com>
From: Dinh Nguyen <dinguyen@kernel.org>
In-Reply-To: <20261125212622.GR2156781@yaz-khff2.amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Boris and Tony,

Ping on this patch?

Thanks,
Dinh

On 11/25/26 15:26, Yazen Ghannam wrote:
> On Mon, Nov 16, 2026 at 07:16:41AM -0600, Dinh Nguyen wrote:
>> From: Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>
>>
>> The INTTEST register on SoCFPGA only supports 16-bit writes; a 32-bit
>> write triggers an SError to the CPU.  altr_edac_a10_device_trig() was
>> already using writew() correctly, but Port B test bits (TSERRB at
>> BIT(16), TDERRB at BIT(24)) live in the upper half of the 32-bit
>> register.  Writing them to the base address silently truncates the
>> value to zero, so no test interrupt is ever asserted.
>>
>> Write only the 16-bit half that holds the trigger bits, and leave the
>> zero half untouched.
>>
>> Fixes: e5ef4cd2a47f ("EDAC/altera: Use correct write width with the INTTEST register")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>
>> Signed-off-by: Dinh Nguyen <dinguyen@kernel.org>
>> ---
>>   drivers/edac/altera_edac.c | 16 +++++++++++++---
>>   drivers/edac/altera_edac.h |  3 +++
>>   2 files changed, 16 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/edac/altera_edac.c b/drivers/edac/altera_edac.c
>> index bb95dab847b3c..37ce2a87443e2 100644
>> --- a/drivers/edac/altera_edac.c
>> +++ b/drivers/edac/altera_edac.c
>> @@ -1741,16 +1741,26 @@ altr_edac_a10_device_trig(struct file *file, const char __user *user_buf,
>>   	const struct edac_device_prv_data *priv = drvdata->data;
>>   	void __iomem *set_addr = (drvdata->base + priv->set_err_ofst);
>>   	unsigned long flags;
>> +	u32 mask;
>> +	u16 half;
>>   	u8 trig_type;
> 
> When adding or modifying variable declarations, consider ordering the
> lines from longest to shortest.
> 
>>   
>>   	if (!user_buf || get_user(trig_type, user_buf))
>>   		return -EFAULT;
>>   
>> -	local_irq_save(flags);
>>   	if (trig_type == ALTR_UE_TRIGGER_CHAR)
>> -		writew(priv->ue_set_mask, set_addr);
>> +		mask = priv->ue_set_mask;
>>   	else
>> -		writew(priv->ce_set_mask, set_addr);
>> +		mask = priv->ce_set_mask;
>> +
>> +	local_irq_save(flags);
>> +	half = lower_16_bits(mask);
>> +	if (half)
>> +		writew(half, set_addr);
>> +
>> +	half = upper_16_bits(mask);
>> +	if (half)
>> +		writew(half, set_addr + ALTR_A10_ECC_INTTEST_PORTB_OFST);
>>   
>>   	/* Ensure the interrupt test bits are set */
>>   	wmb();
>> diff --git a/drivers/edac/altera_edac.h b/drivers/edac/altera_edac.h
>> index 9387056fd65e3..fe6d0289f5c35 100644
>> --- a/drivers/edac/altera_edac.h
>> +++ b/drivers/edac/altera_edac.h
>> @@ -244,6 +244,9 @@ struct altr_sdram_mc_data {
>>   #define ALTR_A10_ECC_TSERRB             BIT(16)
>>   #define ALTR_A10_ECC_TDERRB             BIT(24)
>>   
>> +/* Byte offset of bits[31:16] of INTTEST for a 16-bit write */
>> +#define ALTR_A10_ECC_INTTEST_PORTB_OFST  2
>> +
>>   /* ECC Manager Defines */
>>   #define A10_SYSMGR_ECC_INTMASK_SET_OFST   0x94
>>   #define A10_SYSMGR_ECC_INTMASK_CLR_OFST   0x98
>> -- 
> 
> Overall, looks good to me.
> 
> Reviewed-by: Yazen Ghannam <yazen.ghannam@amd.com>
> 
> Thanks,
> Yazen

