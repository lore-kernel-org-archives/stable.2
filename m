Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565840;
	b=ZuxrV1k1riJ30QXoYGfCCWTGZ2wew7LBGnIKLr6ODySvfQcOnnvlTCQZy5omIeOz+E7S
	 05aeAGWLKijaBLiaEBtMcnXpoKZ9MTnhdaU+wb8D5ho5vHVA7AdlpTOPBRvXkUNZ5vvtw
	 a6N7xtnXP/IzsvWbAgyk8koS6HxbFOd7jDU/mmhHIV4gE0WdYJix+xVnRz44XEpKoOgWL
	 fCZorPibOvdcLTHGYY8o/IjwPHTiPyV3TsHNtTR7pQ6HABklh1JthQhvQ3boR/5dTfE4C
	 3xCSzsxP1McXJ/xinclixmeb4C4Wioal/GWTM64Ythmgxk2SkVeFkLIY7ZQg0SqvZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565840;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding;
	bh=D9uZ+omLpMzNcNFAwzrrzk8B4OIR23vthMEdpX2iMhw=;
	b=t6Zf4teWIt8TrPXggfSQP2ayJjQQFGzw1kGPWsVScOZbLPDahtwq2w9EbGa3zVGHIuoh
	 BQ5RV+goW9/35m5wIo6X8U/7TvbyH6SOoYDga0BSUHUyo3JTeXox2xBEZhZ4d4vpMWGrw
	 lpG1SIn9bEoaSvczkUaQiwQEEfv1qcxNTvuRClXHtZ6reI24JyEvpP0btEGsVD1Y+AW5A
	 UCIvzR4S2MycZW9BeZXfC9d3vo7xMnLM7YipbR7zAIMn5zvrMgMf5hxojyHk9YgILG1Kt
	 P3NezKwEHvA9XI8swmPXtNBVirVq9YAQA01vzO0wK91GIJxgr8i1VhtiGJ2Y+bePgmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=EZRPB9u+;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A00A606A31F;
	Tue, 29 Dec 2026 17:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A00A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=EZRPB9u+
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 354F783930;
	Tue, 29 Dec 2026 18:37:11 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 744VIYsl4hj8; Tue, 29 Dec 2026 18:37:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1798565830; bh=b04k8YMAaqBrNOyrjYrVLks/VIkhx4h9cpdVwm7HNaw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EZRPB9u+1+6pqikt5hZ03XnQGS4sHEbuTXj27xvj9Zmey8gip8X1jyoaMdklT7Rfh
	 PhofEYcymTwu1bonvqYqaCKf6Yf2I5D5/JlMraqwv/YrigDJ/a3UsrXPXqPsI+OCBC
	 OeXTy+A9IlEcEJ11/tWcZfnJ8Rplwg8oCKR5fLae491gXcV+jv2ln3KxcfZ2D1g4LV
	 akBAyzf5uXvNTCnsaRZblX1xpToboxjjqq7JiCAwaMj1z7wZWPR7p/1CBdDvCyRTXk
	 WEOQyN1+Wah2IRBkv4jsBZw12e6rkiXAxLN1SP2iCko4NWFHE7xNwpDUpjIYvAdYjo
	 Eg2qj5qdxHUeQ==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 17:37:10 +0000
From: Rustam Adilov <adilov@disroot.org>
To: Dheeraj Reddy Jonnalagadda <dheeraj.linuxdev@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Chris Packham
 <chris.packham@alliedtelesis.co.nz>, linux-i2c@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] i2c: rtl9300: fix lost NACK on RTL9607C
In-Reply-To: <20261228134134.2873864-1-dheeraj.linuxdev@gmail.com>
References: <20261228134134.2873864-1-dheeraj.linuxdev@gmail.com>
Message-ID: <661904301541e2b59696080024b37f87@disroot.org>
X-Sender: adilov@disroot.org
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On 2026-12-28 13:41, Dheeraj Reddy Jonnalagadda wrote:
> On the RTL9607C, a transfer to an address where no chip is present is
> reported as successful. Reads return the byte left over from the
> previous transfer and i2cdetect shows a device present at every address.
> 
> The NACK flag (SLV_NACK) is in the same register as BUSY and any read
> of that register clears it. The driver was polling the register to check
> for BUSY and clearing the NACK flag in the process. By the time it
> checks for a failure, the flag is always 0.

Oh wow, good find! I was not even sure what that bit was for at a time
and didn't wonna touch it. The code from Realtek SDK was not even using
it as well, hence why.

Just a few comments below.

> Add an optional wait_xfer callback and use it on RTL9607C to check
> SLV_NACK on every read of the register, returning -ENXIO if it was ever
> set. RTL9300 and RTL9310 do not set the callback and keep the existing
> behavior.
> 
> Tested on Alphion ASEE-1447 (RTL9607C) with kernel 6.18. Reading a
> register on this device where a chip is present at 0x50 but not at 0x30:
> 
> Before:
>     $ i2cget -y 0 0x50 0x00 b
>     0x02
>     $ i2cget -y 0 0x30 0x00 b
>     0x02
> 
> After:
>     $ i2cget -y 0 0x50 0x00 b
>     0x02
>     $ i2cget -y 0 0x30 0x00 b
>     i2cget: read failed: No such device or address
> 
> i2cdetect now shows only the two devices that are present.
> 
> Before:
>     $ i2cdetect -y -r 0
>          0  1  2  3  4  5  6  7  8  9  a  b  c  d  e  f
>     00:          03 04 05 06 07 08 09 0a 0b 0c 0d 0e 0f
>     10: 10 11 12 13 14 15 16 17 18 19 1a 1b 1c 1d 1e 1f
>     20: 20 21 22 23 24 25 26 27 28 29 2a 2b 2c 2d 2e 2f
>     30: 30 31 32 33 34 35 36 37 38 39 3a 3b 3c 3d 3e 3f
>     40: 40 41 42 43 44 45 46 47 48 49 4a 4b 4c 4d 4e 4f
>     50: 50 51 52 53 54 55 56 57 58 59 5a 5b 5c 5d 5e 5f
>     60: 60 61 62 63 64 65 66 67 68 69 6a 6b 6c 6d 6e 6f
>     70: 70 71 72 73 74 75 76 77
> 
> After:
>     $ i2cdetect -y -r 0
>          0  1  2  3  4  5  6  7  8  9  a  b  c  d  e  f
>     00:          -- -- -- -- -- -- -- -- -- -- -- -- --
>     10: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
>     20: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
>     30: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
>     40: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
>     50: 50 51 -- -- -- -- -- -- -- -- -- -- -- -- -- --
>     60: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
>     70: -- -- -- -- -- -- -- --
> 
> Not tested on RTL9300 or RTL9310.
> 
> Fixes: 40890b5fe72b ("i2c: rtl9300: add RTL9607C i2c controller support")
> Cc: <stable@vger.kernel.org> # v7.1+
> Signed-off-by: Dheeraj Reddy Jonnalagadda <dheeraj.linuxdev@gmail.com>
> ---
> Claude Code was used to help design the fix. I tested the patch on
> the router and reviewed it.
> 
>  drivers/i2c/busses/i2c-rtl9300.c | 38 +++++++++++++++++++++++++++++++-
>  1 file changed, 37 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/i2c/busses/i2c-rtl9300.c b/drivers/i2c/busses/i2c-rtl9300.c
> index 1130d241aeda..4a06873afc15 100644
> --- a/drivers/i2c/busses/i2c-rtl9300.c
> +++ b/drivers/i2c/busses/i2c-rtl9300.c
> @@ -2,6 +2,7 @@
>  
>  #include <linux/bits.h>
>  #include <linux/clk.h>
> +#include <linux/delay.h>
>  #include <linux/i2c.h>
>  #include <linux/i2c-mux.h>
>  #include <linux/mfd/syscon.h>
> @@ -68,6 +69,7 @@ struct rtl9300_i2c_drv_data {
>  	int (*config_chan)(struct rtl9300_i2c *i2c, struct rtl9300_i2c_chan *chan);
>  	void (*config_clock)(u32 clock_freq, struct rtl9300_i2c_chan *chan);
>  	int (*misc_init)(struct rtl9300_i2c *i2c);
> +	int (*wait_xfer)(struct rtl9300_i2c *i2c);
>  	u32 rd_reg;
>  	u32 wd_reg;
>  	u8 max_nchan;
> @@ -134,6 +136,8 @@ struct rtl9300_i2c_xfer {
>  #define RTL9607_I2C_IND_WD				0x0
>  #define RTL9607_I2C_IND_ADR				0x8
>  #define RTL9607_I2C_IND_CMD				0x10
> +#define RTL9607_I2C_IND_CMD_BUSY			BIT(2)
> +#define RTL9607_I2C_IND_CMD_NACK			BIT(3)
>  #define RTL9607_I2C_IND_RD				0x18
>  #define RTL9607_REG_ADDR_8BIT_LEN			0
>  
> @@ -325,16 +329,47 @@ static int rtl9300_i2c_prepare_xfer(struct rtl9300_i2c *i2c, struct rtl9300_i2c_
>  	return ret;
>  }
>  
> +/*
> + * Any read of IND_CMD clears SLV_NACK, so check it on every read while
> + * waiting for BUSY to clear.
> + */
> +static int rtl9607_i2c_wait_xfer(struct rtl9300_i2c *i2c)
> +{
> +	u32 val, nack = 0;
> +	int i, ret;
> +
> +	for (i = 0; i < 1000; i++) {
> +		ret = regmap_read(i2c->regmap, i2c->reg_base + RTL9607_I2C_IND_CMD, &val);
> +		if (ret)
> +			return ret;
> +
> +		nack |= val & RTL9607_I2C_IND_CMD_NACK;
> +		if (!(val & RTL9607_I2C_IND_CMD_BUSY))
> +			return nack ? -ENXIO : 0;
> +
> +		usleep_range(100, 200);
> +	}
> +
> +	return -ETIMEDOUT;
> +}

Do you have to check RTL9607_I2C_IND_CMD_NACK every single time when also
checking for BUSY status? If it is cleared right after a IND_CMD register
read then it can be read once before into busy poll, right?

If so please instead introduce a new function like get_slave_nack which is
called in rtl9300_i2c_do_xfer before regmap_field_read_poll_timeout and a
new entry F_SLAVE_NACK to rtl9300_i2c_reg_fields that is going to be used
in that get_slave_nack function. And if there was a nack then return -ENXIO
after the regmap_field_read_poll_timeout. Or maybe before if it is never
busy in those cases?

>  static int rtl9300_i2c_do_xfer(struct rtl9300_i2c *i2c, struct rtl9300_i2c_xfer *xfer)
>  {
> +	const struct rtl9300_i2c_drv_data *drv_data;
>  	u32 val;
>  	int ret;
>  
> +	drv_data = device_get_match_data(i2c->dev);
> +
>  	ret = regmap_field_write(i2c->fields[F_I2C_TRIG], 1);
>  	if (ret)
>  		return ret;
>  
> -	ret = regmap_field_read_poll_timeout(i2c->fields[F_BUSY], val, !val, 100, 100000);
> +	if (drv_data->wait_xfer)
> +		ret = drv_data->wait_xfer(i2c);
> +	else
> +		ret = regmap_field_read_poll_timeout(i2c->fields[F_BUSY], val, !val,
> +						     100, 100000);
>  	if (ret)
>  		return ret;
>  
> @@ -640,6 +675,7 @@ static const struct rtl9300_i2c_drv_data rtl9607_i2c_drv_data = {
>  	.config_chan = rtl9607_i2c_config_chan,
>  	.config_clock = rtl9607_i2c_config_clock,
>  	.misc_init = rtl9607_i2c_init,
> +	.wait_xfer = rtl9607_i2c_wait_xfer,
>  	.rd_reg = RTL9607_I2C_IND_RD,
>  	.wd_reg = RTL9607_I2C_IND_WD,
>  	.max_nchan = RTL9607_I2C_MUX_NCHAN,
