Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993463;
	b=IXQ3Y7aYyYNDSvrB5beM2Y/ePOfU2nPhkBIPB1B46raQghKaXORVocpgNQf7ENKZISZp
	 ProQscPBPQqlLsvLpPyozfCt4NUbPp3k2SoKP2M6DofSsZeu6QRvLh768A61ESgzzey3E
	 MgWBhvSz/sm75Wn9Oc0fBYP9+hVDy1HPxAute7Y/9vS7v8kEG0XLYbmKzTfgOue9mGGNK
	 4oLQmHwk7MIjP9PBpBwd0Quu4h6u50GJjN+j+scmIiBQnYRd+hyh5sQXKrKouh9P0TaHG
	 DkBFqcQuJMOVxtq4/nHxE2ZZVisxEd2z/qwZyiL0xtjOPC3AVE6c/DQ367CW+9CzuUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=SWdqTkZ2wA4m0GxlvHz3bY/luQ7/cxQpCOO2yib+aZ4=;
	b=D/MkwUWuAhfTJRn+An9SSIP57GdKLwEBiQeDZd8/UDgJiIJkAxEvFXjhNSOjwZgtVsl2
	 MUSOgBP11mPXjlNFTLqr6rBjvlGTsTtpAFT7yKXrCYGL033f5xB30Auy0Tn0eq4bV2Yrw
	 QXrfVui6S7oJCzTP4QoNcdaX/Z7VJiIA4HcaTkkwboPYyj5QFRcGw0IQ8Ml5Yc9bo7rIg
	 I+QKzYIGJOOjPv2oClONXDVdBMT8ApWv/gB1CeQaV3Ju4MNFxaogfLnH+YBAxCbXAr8q7
	 S3DolHpSAucTwTW6bZLTYR9PBOUicUun0gmSrPClMm4GVUofXbKXR92zhfw3J3+5quA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjCXNpyf;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962C5606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjCXNpyf
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d03109f4cso1119519eec.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 18:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993462; x=1798598262; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SWdqTkZ2wA4m0GxlvHz3bY/luQ7/cxQpCOO2yib+aZ4=;
        b=JjCXNpyfMjWqlT7+/rZ+K9FQX2Uwb5hdWeA1A5k6velIP1Pu5+M0BFWFCTylPVmu8r
         ZxhZXXZwAdugzgMeb0i4VNvhyX6ijVo25iFZiPBT/QP9GVw0zXBIJi5ua9tTXixRFLyM
         C2kMOtW+9TjWzLvI0j0HwYFSAf8WLZH5Uiun0VCntziw4AvHrRKEROJAsxK2mToGwtpQ
         O48f8TlnhiyPMVy0ebewzPvXlTWamDcqBpnV7IfDUitPkGmW1chutTMCQMsXcIfWYRe9
         K0QOzz5NYOMFCFVUJ6csRg1cTr2Rl6vU5Z/xBgVgFalbDcO2Qmgc0h5rwL2pIr+2DYFF
         0faw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993462; x=1798598262;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SWdqTkZ2wA4m0GxlvHz3bY/luQ7/cxQpCOO2yib+aZ4=;
        b=KcAd1e6blTZRvniVrQCoATVFdEF28awXZCdf3Vm5BFUxRHwzDjIdw8+Lt4ecRo+DPT
         vSHrPa18CXFnLN2LxmC7c2jf2hTYZ8ZvRwc2wE8+HP1YcH4wGLvIqkZaj1lUyYo5hv/c
         MsM118rUPyeL9i+q+Y0aGOk4thpCVbrVoixhhOMRy95KwoSseDdM59B6f0gPJc5v+kfs
         /4UwImMc1AHKASNa1AuBTH9BRUVBOHQ98A9ir8tx6Nm48bkomNOdO2GGJ0yjFMShlX+S
         300EvRncjEVWE8GMb8EqO4gRrJl5D2g8WGa3RjmJizD2iuyCr4hMz67pBvOx1h90L7fI
         4KMQ==
X-Forwarded-Encrypted: i=1; AL+hErHYt3+KcFCx5f8oTdqODP7KUeie/jd7dlKvjDfRwyAeOOxVp4YYh6uiMkB3WvMjBaDcE26JD7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/qEtpgFoCx+bIDIQK7qrEY8D+g1e5bCjI7T87sZ3uy2hLz1hB
	JjtsqoNVa3A7GAqXgvYavq9Uh50Bs/lMzS+SIxM7OiOjxIQucO78sKos
X-Gm-Gg: AZFdTZcVGvwkIN/I9eDAqJvlO0kzaVMpUIoON0a1hkLGJhv87ztoSRc2iMWhtgGUShv
	h7habN8az8kOOBxrz6DrN48NFn38fDT8IgNe/mR+8U11frMmIRBFryHwZQqQ3dMd8pfyYoEhE6E
	CueXtMJ6vIuBm2lpGBuAxIxhzyWhIaxQRc5hgOx11+SjDzVB08ukq6P+4528CfBZcp6G3jhxpRS
	NuWctp9ZfNXhwrGlrrskbaTkXcAXpnjGPqJiszy9kutMoVVPoCV+/OOQcbdoZWAdi5kkxB9SJ2G
	u0Et0fYR4ZBL31gYoVQKP6xF8AYgpVbHQKLL6SvpgwGY27Qt9GjnZahocxvoBYVUxNzJLqGcNe/
	yiU7RHIf4NlERJYjKBtyGrObRGGmrsBsLIwDCGk9D7Ey/HWjYo8g0A4dQkjZxoKDW5VimZlCaG4
	LFEEbZBKOY0SU250IqZzH6FHG0ZOC5Yhe8MB+dxT7YNg9XXUm669DonhKrJxgcuzNC4CUmOpto9
	yuB/93qrWUqK43T/xAG9lhgzUnyvNWiXb1mDgDVVLJ6pSN/wiN76+df7trckVxmeDknje19fLET
	/rsQ+Kzp0jDZW/MpZkc3M8P4I+HESMyNplmcWi7FXIzUy1Iqk5t5vTreaX3YnxN//XmJK8u9qO+
	gPI/ywKiDxO7bx9w=
X-Received: by 2002:a05:7301:6589:b0:38a:cc6b:bba4 with SMTP id 5a478bee46e88-38b277e5eeemr6065247eec.26.1797993461711;
        Tue, 22 Dec 2026 18:37:41 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:805a:cc78:fd7f:8838])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm37592920eec.17.2026.12.22.18.37.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:37:41 -0800 (PST)
Date: Tue, 22 Dec 2026 18:37:40 -0800
Message-ID: <f7d6dcfa3f01144da8b357c9990fe5d6@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Nick Dyer <nick@shmanahar.org>,
	linux-input@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] Input: atmel_mxt_ts - reject a T5 object that has no message size
In-Reply-To: <20261222084013.895547-1-liuwb@xiaopeng.com>
References: <20261222084013.895547-1-liuwb@xiaopeng.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Weibin,

On Tue, Dec 22, 2026 at 04:40:13PM +0800, Liu Weibin wrote:
> T5_msg_size is derived from the device-reported T5 object size. A one-
> byte T5 object yields T5_msg_size = 0, and kcalloc(max_reportid, 0)
> returns ZERO_SIZE_PTR instead of NULL. The interrupt path then writes
> message data into msg_buf[0] and beyond.
>
> Reject the object table when max_reportid or T5_msg_size is zero.
>
> No hardware testing was possible; verified with a userspace replica of
> the affected code path in QEMU.

The info block and object table are already protected by a 24-bit CRC in
mxt_read_info_block(), and this is an internal I2C controller where real
firmware always has a multi-byte T5 object.

Checking only for 0 also leaves other overflows open: T5_msg_size = 1
still lets T9, T15, and T100 handlers read past the buffer, and
max_reportid = 1 allocates T5_msg_size bytes when
mxt_process_messages_t44() reads T5_msg_size + 1.

>
> Fixes: 9d8dc3e529a1 ("Input: atmel_mxt_ts - implement T44 message handling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
> Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
> ---
>  drivers/input/touchscreen/atmel_mxt_ts.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/input/touchscreen/atmel_mxt_ts.c b/drivers/input/touchscreen/atmel_mxt_ts.c
> index 35b7eaf12ae8..1cccd43ca304 100644
> --- a/drivers/input/touchscreen/atmel_mxt_ts.c
> +++ b/drivers/input/touchscreen/atmel_mxt_ts.c
> @@ -1833,6 +1833,11 @@ static int mxt_parse_object_table(struct mxt_data *data,
>  		return -EINVAL;
>  	}
>  
> +	if (!data->max_reportid || !data->T5_msg_size) {
> +		dev_err(&client->dev, "Invalid T5 message object\n");
> +		return -EINVAL;
> +	}

reportid is a u8 starting at 1, so max_reportid can only be 0 if it
wraps past 255 to 0. Checking !data->max_reportid misses every other
wraparound value and logs a misleading message about T5.

So I would probably not bother with this. If you still want to harden
object table parsing, please bound T5 size and reportid overflow
properly and drop Cc: stable.

Thanks.

-- 
Dmitry
