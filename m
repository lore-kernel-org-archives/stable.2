Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893172;
	b=d5+XQthDXHoL0A4QOOeeXER1foTOcSneZLXP7mMzgo1WGZHEh/nXK8pfNrqV2TmlEigb
	 w3sSOYJFnr71mso8hbkTIEFzbIX9HW1/5qjWRhN+sBB6uhEye2+8kiNpMXHE8nt7MyTMq
	 cYYdyogYZ49T/oqLUhuAwWXJreT9Bk+mIzc5S+J4qpmIRGh5eE+jd2hVTPS427fdQ8c0K
	 tVxyATL9BmVW1xEhplZ771Yq331pnZYGc5bMVnvaQN8V0Yg/eSwNRNH+Ru7KJn9rnG3eE
	 +Wf7A3NqSsuhJ5/rcKLopxYxoXewoHRcQjeNNmyKpMrXrrrfJrVIAojiN2ZZafGjh2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Fz7eTkY/cQfDuQ8TtLggK560ob2DGsYc720APU7hIwE=;
	b=BBvR3Z27xlPtki7w4FuomzATwlVGcuYCjQ2rPGeXQGVLY7QMHdKO6Prf2QdRyXRPlron
	 C1hZ37UTN6VG2mNoHT0ZOuOfzZ2y6GIEFMLU3KEJz9nzE2Nz2v8Wj0NRsuI8N69FSperb
	 2qrCuMeJ3L6i85m2dgGJFyguzGWGAGGB7t18OwgnipBQrxYTVQTXIxdxeQIb2knvmd4oY
	 jjqR2TolI+7cI74D/nuMSzvoGsi8895yAkwn/Jyq1oKI64tbB4LzGdmDf1D6EWU+8xEgQ
	 3ISDB4nsqzWEAdYBW6YTXMhEvbvV3CYmIhbkGsO/wlbUJ7L6IAz4DiDcvNi4Yb2Z8AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TafTdZ2k;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D1A606A684
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 12:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D1A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TafTdZ2k
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf555918ecso128045e9.3
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 04:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798893171; x=1799497971; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fz7eTkY/cQfDuQ8TtLggK560ob2DGsYc720APU7hIwE=;
        b=TafTdZ2kQ1q8R8V7cGjbM0btDc335us30TavdQJX3mSbfN66dgr+Dq5HRFlAmHA+H6
         ti5oTkeVWhsJb6mc8JeoZEbnhm9307v/IwxavH/0IIrNhJJR4gGUqxd9oOmXPSlG2lPv
         7Yv6NlZj6qxzVeMH0vZpXMDJfnUuykJr2gAtN4OFECc4mcS3vYlUFZtMADWqKP5Q1zYY
         bsEREVnNqYzx9onaHElrIe+I+RtjC95ZhkvbxlG/jfgWQt1xR913fL8byrguZYCDevj5
         UuREQMoSi3z+fbvRLyCTwcCqH4ak2vd+LyB38oWYEW313TtouPvGdvz2JybgcfBN0DH6
         VtPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893171; x=1799497971;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fz7eTkY/cQfDuQ8TtLggK560ob2DGsYc720APU7hIwE=;
        b=nVcgyqKThM+zsTiHA54M+wvo/Fo3xxshQNmPzgQsqk9SjMvGS53kptYgkociufhi/+
         wLTY+rBMAu4Fb8G8fhE7tc7JO35oPe0Ssal4etqQXU5zGBpspkrXBC7Wg4eEbfD21g1O
         jbpLO+/2LVuMfvX2zy+8MMTi/q29hF3kUI3h8nYjTnq6VLKs3yHhiSfhqk2wl87Hsxhh
         49zy39wzC6RJzyB96piTqJ4MFz1/4b0jXoJgbsC/zV9jmmM8+tmRbpcWuKHTW5PkIo1z
         NTh15zWJgk6NJI/pi+QwpNNzQ0RKkRowVMW0CMUDLPMKjQFFVc/69IQGRfVfKAZS4AQB
         4WZw==
X-Forwarded-Encrypted: i=1; AL+hErFPdHrNOka5BJhyQ/iK4N0PloUboiBn47Qo/rViCCnFzN+bJfJ4KvkW0Z/nGCFidVMgFSBPzFM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2sgkVaMg8c8d3h057E+JgMuL13HAHPHfw2ROfhacfBeawM7pd
	e0BZQc0IGMFM2+fdY9W4tmf2kgfTC8ttGzySSFp2Bgj3AeXq09jB2+6N
X-Gm-Gg: AZFdTZd4ywHRLbNyqGCeveW+sNryCG5hBr8WyLVKKmjXXEmxVdkReYyHAqt3wWbeE+A
	XdUXT57EniiU9UcDVXEQaeEXnmGrRPOAItfZGV8OEI1yg7msSAGWG7Kc1wB1Le2xzLCmja9vhtW
	xfUtkM0kFDmSUdlL5E/Ko2xRMU6O5fI9YsXBfY4q0DLqGm47bGNhSR4IJDcY58X4CmAtdxGmmHl
	aj/qN696UDWAFXdJEbcbZ3z9zr9uLKQukGyhAaNBAYv3xM/c0MBAyaXFswfahue4u8wwLEKhlYj
	FWVdk0CJJVZ+EWsT6JltaXrjq9nFg15OaPiqrv+sP7mhR0csAtBZKlMK1FUtE8s+1wGsYn43TU/
	PvBIELqiJR+M0UbI6qaCP/WntK1f3Xh8MUCMfwj/+2e6wYqzb/NGeIYZ9twOlM/RBY2l+Vx2UxW
	wjlga2d9nXi44tVN4KLxPjwk02Ljt6C6DK+IKT92l1g0POOHaF07HHUYwvguRXjG7VywjOilN8I
	B0HaAmapgZNknagN+Tt+sgtmlMkw+ZD9BZDa6MACPU6RN7n6c/sGX6rWAgNl/RkMkzQPjhqrTnH
	VEAAG0CgmhiWKZgNV2NHLmLi/4p6yczQZwWCGJIXiwN3NPJUQ3DnneOZ+QeAzBYcD4uhaglwCm1
	dbw2UhYlpjw==
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr515584725e9.29.1798893170605;
        Sat, 02 Jan 2027 04:32:50 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm270611175e9.13.2027.01.02.04.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:32:50 -0800 (PST)
Date: Sat, 2 Jan 2027 12:32:49 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jingyi Sun <1045704958@qq.com>
Cc: Jiri Pirko <jiri@resnulli.us>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jacob Keller
 <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] devlink: region: use min_t(u64, ...) in
 devlink_nl_region_read_fill()
Message-ID: <20270102123249.4a9b2de4@pumpkin>
In-Reply-To: <tencent_FF67428FF0E2686D2D6BA74FEEACBA261508@qq.com>
References: <tencent_FF67428FF0E2686D2D6BA74FEEACBA261508@qq.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat,  2 Jan 2027 18:13:54 +0800
Jingyi Sun <1045704958@qq.com> wrote:

> In devlink_nl_region_read_fill(), start_offset, end_offset, and
> curr_offset are all u64 values matching devlink_region_create()'s u64
> region_size. Commit 28e0c250f17a ("devlink: use min_t to calculate
> data_size") replaced the 64-bit comparison
> 
> 	if (end_offset - curr_offset < DEVLINK_REGION_READ_CHUNK_SIZE)
> 
> with:
> 
> 	min_t(u32, end_offset - curr_offset,
> 	      DEVLINK_REGION_READ_CHUNK_SIZE)
> 
> Because min_t(u32, ...) casts `end_offset - curr_offset` to u32 before
> comparing with DEVLINK_REGION_READ_CHUNK_SIZE (256), the upper 32 bits
> are silently discarded whenever the remaining range is >= 4 GiB. In
> particular, if `end_offset - curr_offset` is an exact multiple of 4 GiB,
> data_size evaluates to 0, leaving `curr_offset += data_size` unchanged
> and trapping the `while (curr_offset < end_offset)` loop forever.
> 
> Use min_t(u64, ...) so the remaining length is compared without 32-bit
> truncation.

I'm pretty sure these values can't exceed 4G.
So I'm guessing this is a bot looking for potential bugs.

But, in any case, just use min().

Pretty much all the min_t() can be changed to min() but it is a lot
of churn and most aren't real problems.

There are some min_t(u8/u16, ...) which are worth double-checking
and some min_t(long, ...) where 64bit values might get truncated
on 32bit systems.
But you need to check the possible domains of the values, not just
the types involved.

David

> 
> Fixes: 28e0c250f17a ("devlink: use min_t to calculate data_size")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
>  net/devlink/region.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/devlink/region.c b/net/devlink/region.c
> index c22016f23a4a..51ce73120ff1 100644
> --- a/net/devlink/region.c
> +++ b/net/devlink/region.c
> @@ -813,7 +813,7 @@ devlink_nl_region_read_fill(struct sk_buff *skb, devlink_chunk_fill_t *cb,
>  	while (curr_offset < end_offset) {
>  		u32 data_size;
>  
> -		data_size = min_t(u32, end_offset - curr_offset,
> +		data_size = min_t(u64, end_offset - curr_offset,
>  				  DEVLINK_REGION_READ_CHUNK_SIZE);
>  
>  		err = cb(cb_priv, data, data_size, curr_offset, extack);

