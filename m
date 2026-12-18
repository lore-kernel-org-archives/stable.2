Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600116;
	b=NzLgNjAzK0uSKW2dI9+qAc3NtY7hJfQTPw5aUFjpQInvXKli8Wh+9lDyxI+zjrFGZVgX
	 mnbpFs6azuc2HAc7yWoPvXMa94odLqSdYsJO0KTJJZ+gvYo8TzTmCsPpuoRxKj2qBwUWs
	 X63e3NL63CL0+Va2QKh7JS4kCiT9nDjuYRRiMbb7NeggdmXqQFOSOdNw4FMCTAMEwJ2N6
	 I8+xoyRbt+J922qJgr8d27BQJ5JihK6tr8mxdfboXsqIWa4EPcT5tRGKuYVh/3rXnTM2C
	 0xMwneAJGhurcMlsfVlVPMi/MHpSoQsd3hiof1i7ekrOv9tm/bqQxB2WXMq4uUDcutA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Xmdi2AApKBDA49uYVuE0kSqtB/mDK5PyUl99OYJUyYQ=;
	b=AqvSa0qY1yDHMVPl4PZMgGni7W/O4kTNUZc0v+DE9H3mQefXzN836OtppCABEE85K/HA
	 Ia1vmO510zhQKPEGbBAeaPad6YkYN111lgPCP8dg6eBxNm75PldAevfbQrPvRDawetvxl
	 PmFt2c43zaCdnTdWIUKMg38nfZ02ZdjryUw62olUWgvwW/nvXHk8gxHosNtuSc5MbkxB6
	 pPyA9fGPAOTbED/z1/0VPVzX30JY7TuzcPmGaR07HtOIo3AEkVigMMI7oOr0yjWOeKopJ
	 tyv771YaLk7TymFfBthx0A9bPzQRnwtDp9vh/MogTPqVz+jxHDxCJwWqETwj4GTBbsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="MWzBAU/o";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0170606A332
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0170606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MWzBAU/o
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf7625cso2641095eec.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 05:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797600115; x=1798204915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xmdi2AApKBDA49uYVuE0kSqtB/mDK5PyUl99OYJUyYQ=;
        b=MWzBAU/o4/icLb+ZZK7Gc60itAf62vHBxHgNwYHGWqgRFe7Duw22d7lBPwGjVtj2/o
         4ptwHJ1xrv2c3CTzVZn1SfyZRk/GkTFVJ84XvopGRnKDEe5xIJKbpAnfAiA8ic88rskT
         /zMU6kEeYblpEScCQ9JcnxaavQvwlVktBs+1ISMhkM+Q8/tNIeQboKfefsR1ASiSBwMI
         /0V6vXbnrGQILyuti0NwYsPZ8dyv3sxeHEpnHBp2KE1SEE+CID5pGRxkHCEwVtB906y9
         c/ffeX4rdP8EYvLsDYtvUfSIqBgbe6rPqjgCSxqoNqINwOCpIR0g0TI7poDouCD4csoS
         BwTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600115; x=1798204915;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xmdi2AApKBDA49uYVuE0kSqtB/mDK5PyUl99OYJUyYQ=;
        b=AqlQyekfqb/W5O+R4gKX1Hmoy/KfosMlflWfv59LYv3diXTlIhHUkO6L/1rJYFQIav
         899R3AlATLiw1MXCBa+HDKTu1e4MH6TD6c+TKsUE3I0QK5lfBgHAjVDsUlX+2x2cXvLh
         JMi5BjNB+Ao+/oSMtj2gNQ2h9ERVDYTAR/MPxJ53CHGqSgBYTcZztkwrFS/3wrhGQp0y
         9X9Li2rd1TVkK8M8qvF1HFb2OrG52tP9VOiUJomy7Fudee2l3lLpAVmJymIg8hSZ8xxP
         gIX6pUdv8Ui/25jHCHGV4873yQDhzhal/3LZlau/m14qoxNLvtsDGuPB6iy6IakwTqWe
         XZfQ==
X-Forwarded-Encrypted: i=1; AL+hErECos/gMJpGlavg/ZNBM73+vTMiO3EP2UoSCAamOKrZALOkhst8t6FPC5gNuvkRQRDTlc7nY+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7ORNT90bLSJ+f1FFViCITYTEZqPQKW9Pll9HpbU8+ZvUbBGNU
	jQLUPUrmsQwG5mHYoq3NOUl+sKvhJAzo5zFakZV2j22jdAUFJZ0JRWZ+6Ab3qRleQe0qAYgSTG+
	tfbGnHoM=
X-Gm-Gg: AZFdTZcjMEBcJ61RISVYYScVGQ6Y8Qs+oCb8sand3DNf3A2TGfNu0K1upmziX1ovmqe
	/GENUQHu0EHMCM4yi0STRn2rjpIbU4QF2Sy6b2hqDD32hRux6XipBdVtRAY1Qvhx0xTMjBF63vS
	2fzfO6nWgqYthLXeR9Q/bsDtxdPyUcPl0/o21o1bqQoNoTkdXTJNJtQRSaYVtjvKtaTqVOWqtiD
	cu89vecI+x890XN0V7HPblEbCko4jZGBrUP9PEy0RH4KyTf3N/4KDy82fNkOyJQmPjbRX/9cCRK
	d9Lyrcr64YPCZ0Vk5Nzup9y4Mlsa8TnTZUIWOd7Y76z9d6dpR/SCLPUgpufzvjCSL/y1M+X9P1T
	1Yx2SB8F5679G1OUbm1v5haaQUqtfc99YvnMmVsjxpTCtxZwaW6cHzRuyyDOoLdJOXIFYIuC9EA
	hC2RxQhMtfykMpduvMKcHZ1zQTap1AL2KcHQqoIN96aDVX8d3d17oWSEYMVrfxTYi0gKCnowwtT
	JnjopKUKv8QbYlrzeSVs6KGxnMA91YBJ0mdA05hJ/kRcSCKbZmpQosq4fEg7QwUQENQXwdY027s
	Kdm7rJvKaod+Hr59t1z8Cs6iMITH/jxoMG9qZxdU2hGB9OzbGPu2MTQiVIrBrUyfiI52P0UDtqu
	r7zIu+tTvariFMxkQ7WKN4FTquCUuF2c8tAeavO0k2U4uPP7nzJRbKRnTJHw52h21bluSkGfPXX
	ZG1nBnqB7qgYf+fakF
X-Received: by 2002:a05:7300:8191:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38a72681dbemr6797531eec.32.1797600114847;
        Fri, 18 Dec 2026 05:21:54 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm28506037eec.5.2026.12.18.05.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:21:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Samridh <samridh@modal.com>
Cc: io-uring@vger.kernel.org, Pavel Begunkov <asml.silence@gmail.com>, 
 Gabriel Krisman Bertazi <krisman@suse.de>, 
 Stefan Metzmacher <metze@samba.org>, stable@vger.kernel.org
In-Reply-To: <20261217-samridh-seqpacket-waitall-v2-1-8b677b928ef8@modal.com>
References: <20261217-samridh-seqpacket-waitall-v2-1-8b677b928ef8@modal.com>
Subject: Re: [PATCH v2] io_uring/net: don't retry MSG_WAITALL receives on
 SOCK_SEQPACKET
Message-Id: <179760011393.623766.15526147910589860846.b4-ty@b4>
Date: Fri, 18 Dec 2026 06:21:53 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Thu, 17 Dec 2026 23:37:05 -0500, Samridh wrote:
> io_net_retry() lets io_recv() and io_recvmsg() retry a short MSG_WAITALL
> receive on SOCK_SEQPACKET as well as SOCK_STREAM. On a SOCK_SEQPACKET
> socket with records a short receive is a whole record, and recvmsg(2)
> returns it even with MSG_WAITALL. The retry appends the next record to
> the buffer instead.
> 
> With records of 50 and 100 bytes queued on an AF_UNIX SOCK_SEQPACKET
> socket and a 120 byte buffer, recvmsg(2) returns 50, while
> IORING_OP_RECVMSG returns 120 and drops the last 30 bytes of the second
> record. If the second record is 70 bytes it fills the buffer, and a
> linked request runs although a short MSG_WAITALL receive fails links.
> With one record queued, the request waits for another record or EOF.
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/1] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
      commit: 7f8ecf0eea7b8508bc0abe0d9460f9da9663ca2c

Best regards,
-- 
Jens Axboe



