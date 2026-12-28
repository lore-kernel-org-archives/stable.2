Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479747;
	b=nuxkklw+WQLZtJhCV4fQf+q0B1HIBwbnVD2lzz5Y5c5bYmDAGNZL5KTNmeUvYIVh9WKa
	 A2mzuQsdRDLLgWTcyZ59RM5HMakOUc2zfIIrYcgnt6TaDIhAxp+X2bjBlFygJfFonmZM7
	 /nB05FUa3c3qdzHMpXO0IiNioBMGRQYxb/dxnoxsM5rAbKb971Sn8CmWws2hsbVXqcIZ1
	 li2+hC5c9cMEgVt4RP4chXkrrbu4eyanqBS8Esf6UEyThFMV7zKkzTRdnM3f2eYrBPSwh
	 eyOxyKItVG9b0+L7VsZzjSMCZ4HS11z6UxhiBnU0JYEPRjBfN9R2S+eg0v26hdX4ctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iMA6tNgtlcgjzguVC8KqKRkH3E9qT8Zpt5ez24Zcask=;
	b=CwFM4jl6Pfdcmj0H+lWMJdIAWcllz5fXxJYGwaX/U6M85JuNKr9UWCF9HllkltmBXMc/
	 bvoxR+f59MK/k08jlPB9vjllrDQFzvaKPDgCC5T3c9EP0bAc71bHE5cLVgMMHn9gzU4cW
	 lECaiTMRNf1BTx4R9ysJtW53jWVJcfn+WZcWXXqD3ZeOt/znIFfvBVmiYzOtxLVgBYL7p
	 gIbmGzbQTihmdybQGjBM6+ZRwpSyClq9F+OVAHBcr6vExBGi8pZyGdAzUVpbUrWjop7gW
	 zJRLLLdWPfGXbaKljt+n9UBJZB1+vV1P6IbXrTInehXiJ79rWH9239miZe+jIQ+LCZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hRd1ALKw;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BC5606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0BC5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hRd1ALKw
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38af265f23cso12168485eec.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798479746; x=1799084546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iMA6tNgtlcgjzguVC8KqKRkH3E9qT8Zpt5ez24Zcask=;
        b=hRd1ALKwJQJSoBpUoECfTVQL+TdYOKS4f3QNITGDbI5054tCnx+Z/Mb7y8B57RKZu2
         aOTVy/9wE6BH3sQ31w5h/mi0qn/CuGaEeOaoGgBI9Zh/oTdoQHeCcZO5jost/6mpRNVS
         ooV30LE1q3r5LTSKX5XoIGJnQgYsMlB5UlfKowmVNt+nBoSYnTmxFEYMpHieEASZY915
         WmTHpEaAmDejDRZTZtatQAO0q+1KiBDSqP0BBSEqOQxD4P9GKEUTDPODpLbYztedX0rQ
         M1yJCKb1v5mTGT9MaNSrISC7WLWG/i98DTXUZAeAp/V2YX9wOdtisexSswZXYijWOtix
         KgYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479746; x=1799084546;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iMA6tNgtlcgjzguVC8KqKRkH3E9qT8Zpt5ez24Zcask=;
        b=Y+m1L1rAUludAQJeTyiynYt+WBY6jnC0zwD2CqHtmIaYlqz6twEvhMH4c4c4y/rb3J
         UszivC96afPJMFaxYWvztHPyIgAZNbL8hB1q/a6pm1H/84R/qRPIj0um/k1v33f68ge6
         YIDl2kl9mNV5Mk9yz079Mr3j5TP9del5wg2GCg9IvinS1/HU0jNHk6TFR/ODSiv3ElPL
         ZHpcWg62iozwGSNBDHRj3qqqJ/kpeZpKlL54KcFDke1SAM0xraJFgtKTcP1oHYQeqyzv
         UodLNUS3Uq7HHSOTE+akG5BFitt1vB1tOCQiJYH/G3J3U//A33IG9R9u7vVBIjOtaGXN
         iXIg==
X-Forwarded-Encrypted: i=1; AL+hErFgA2l5qomDXuBmPSSAnNECDzX7ZR3cnxVQ1tgsZ06yCIMJYgYu+K8kUKIXaNMgT5ndBQwH+4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUXtZ1nGOo1c5yHWiw9CswIM3GzdngzKq7vTP2SiZ/Oq1yoGz6
	vimtBqC8JChymUl+guwW+gXGSvaEjmq4PYP7URbgTVzpjg8/dkiWXTsu/c7KavNgsE4=
X-Gm-Gg: AZFdTZf0lmw1XG0RjUx8azwhp6ZJ5kpVRQLcJ2RDGrxvwmSOk8414w3QdVjq3gcbXz6
	QiF4I6xzWbSemaEd3g+LmOLJ50yFbf7jOmNirZt8IZp5O5caYdIYyN1/8lDgfraoT56xQYUjW2g
	P2GC6yE183Li6gtJSJqUZQc8bBb6Ixcuo2mhzCvYRIcAd0QuiGzn6aDT7kK8AGqPtcAaJ12XjkE
	RGLgTBuAStMM1pRlQipAyEwZI5SQNaKvrNM45F+RyT3wmubsMDzy7BIdHBp/KwE+CMAFjTsekVU
	3FAnxWRK9JkY5aAk3yW8Q1uSF7xdO/G2jlecISle5EkS/JECMziJHdkxZWI3hefKJS0MErK0S9G
	LtDUvI5YeP7RMk9CzT0ozOi1zsQ6Q2At69tWgqjquXOENugelV+PbC8o1llEjfsVpSFZwovSO8P
	OzC/vJLvCvBNfQ8Jr+Qv5sFbxYStHYgKIT3PAdpUCWzHVMecx+UWOsgVReht5u5S5czvAb4RR00
	y69MJR2jGFx/RUzF5XTMufAUbC0zWRQf5wi3be8VDqeh9OlhrWywSAmDuII9vKrTtplUJHmP7nw
	OWqouxzcTuXj2s94R/OBAsLfSTHLG0hzkk2gYsRrqWenxOqgREOvbgrMFG94gocgkFVas+9SmCV
	hy1nhdpbooxtBQjmjGO5qJS/b3w+l7qmzAPxB2o17DmawCXHMBzU32iJhjxXYZPH4SYlA3D/y
X-Received: by 2002:a05:7300:cb87:b0:38d:675e:4dab with SMTP id 5a478bee46e88-38d675e4e36mr470251eec.27.1798479745561;
        Mon, 28 Dec 2026 09:42:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm89642667eec.4.2026.12.28.09.42.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 09:42:25 -0800 (PST)
Message-ID: <7102dbf7-c390-439b-a62e-0f3c7b2cd5ee@kernel.dk>
Date: Mon, 28 Dec 2026 10:42:24 -0700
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
To: lizhenqiang@kaihong.com
Cc: linux-block@vger.kernel.org, stable@vger.kernel.org
References: <20261228092243.1976723-1-lizhenqiang@kaihong.com>
Subject: Re: [PATCH] loop: validate LOOP_SET_BLOCK_SIZE argument as unsigned
 long
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261228092243.1976723-1-lizhenqiang@kaihong.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 09:22:43 +0000, lizhenqiang <lizhenqiang@kaihong.com> wrote:
> From: Chen Liming <chenliming@kaihong.com>
>
> LOOP_SET_BLOCK_SIZE passes an unsigned long ioctl argument.  The value is
> then passed to loop_update_limits(), which takes an unsigned int.  On
> 64-bit, the high 32 bits are dropped before blk_validate_limits() checks
> the logical block size.
>
> After setting loop0 to 1024, ioctl(LOOP_SET_BLOCK_SIZE, 4294967808)
> succeeds and logical_block_size becomes 512.  4294967808 is 2^32 + 512.
> An ioctl of 2^32 also succeeds and resets the size to the 512-byte
> default.  An invalid size that fits in 32 bits, such as 768, is still
> rejected.
>
> The ioctl argument used to be validated as an unsigned long, so the high
> bits could not be dropped.  That check was removed when queue limit
> validation started covering the stored block size.  Queue limit
> validation does not see bits lost in the conversion to unsigned int.
>
> Validate a nonzero ioctl argument with blk_validate_block_size() before
> updating the queue limits.  Zero continues to select the default block
> size.
>
> Fixes: 9423c653fe61 ("loop: Don't bother validating blocksize")
> Cc: stable@vger.kernel.org
> Tested-by: Chen Liming <chenliming@kaihong.com>
> Signed-off-by: Chen Liming <chenliming@kaihong.com>

Don't put your own tested-by in there, it's implicit that of course
you tested your own patch, otherwise you'd be sending untested stuff.

-- 
Jens Axboe

