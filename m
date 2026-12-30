Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637862;
	b=u/UoX3HtDTPp8gQdDtX/J2zn1Qn0sDnzCfru/sh82H7Bgi55p5HYnFcz8fET4El9DTJz
	 jDRazQ5/dRzgJsHMODbhNTU3x7igAIW5G1jZ4Lkh8KrKmSBVB+GJaepWdzq9pzzowKxTr
	 tJHMY8yT7IkrTDO/9gyJbSYjYE9fIMpR645vfvGQTFYQ0ZETH9Ojkc1kpF8FXxqeSJli0
	 /5KgHtlfx4zNwANTrhoSdo9cwPX2+8KfYYpbWrU4GBgTogwbDoFXc/8lC7rXeA2+055M1
	 JmC4B8MipflDzajs24ituBwYVMZNsBrtPEprCIKxk06w/mqR0TRoSXyGuOYqrG6BwAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=BUB4BmoCFS7Tdy4x63hBgIH7ro2iOekF9uyJm9e4Cbw=;
	b=S3JAfSzV8SgIls4I5CoVUwgMyt045oEtdYtfXy4SUnS8VTBRlYhuqfda9BzvT4kifp9u
	 53qqzAjFtQV+Fum4lfUJrSsrWr/lXQ9uODytpzpS0g09qmtnC54NPn1PQ3tnhGc6sMwcg
	 WJCbjZr0sDA77R6L2xuhyn0+czYFSZplyPHfHdLJrY4qdv6ne4u0uyY4QdrNZPDKhlxQS
	 6CH4KfvytU5/dCzuHNlmzks5QXYJi2SkmAaJrqN3lfRbl9TbbUshlTUQV1J04KayPsaRa
	 IbzyFsjdn+BYavdTVmVeLYpwaCC9XFJuyQwkzyH3VMqDAlogREAr7NbpL9ModoFvgjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fBr3cpr5;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEF4606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EEF4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fBr3cpr5
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso13761569eec.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798637861; x=1799242661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BUB4BmoCFS7Tdy4x63hBgIH7ro2iOekF9uyJm9e4Cbw=;
        b=fBr3cpr54H4IXNSlPxoSc10f+NujJmqBYvSe+J78GDg/vp2f9fxAWUfIj9LAwa6u1V
         vdkheTyYXhcsyLuvOR0YFpoBsly5EIhi+3DkA92RcnYr81cLal3TXFUVxgT2YWTz0VBi
         a0tsTzfrz/Zje9X+BLYJKe1qKyE30zLR6GAimFEx3DlKBuqjPK1/nPdUco9No2ibly+k
         an0c5PEfQ0xsqw37JboygyUt/zuwuUbZt8Em8t4mqKJsaYwHZtkce8uF8m8ZD+aLMy8t
         AsSpogCfzdXF2+HRaad4ds2Tor5vjMndplDoee4D+Wzq36cHTSFQs+Cw484+gws2KDji
         VpDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637861; x=1799242661;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUB4BmoCFS7Tdy4x63hBgIH7ro2iOekF9uyJm9e4Cbw=;
        b=VeKRpgWpOkSIampsOZsNuEy30fHMKs8EAo1f1pZ1S63Q2SlcCJurR6trarDIdeEeeY
         e3tfhGoMibEAQL3MZUnHMMgs/cZ5JFS+wNSqvD4xeJm1yYN8ZzNJhC2kX8qQRRHimSfY
         QoffY2BfrXjoRXUtqxK6liT0vqYGNpeofNffqxwsuhvyQeMBtfKHPjDMWyy6ZEA7HO1F
         TXpr9fQOwyawvbrY3fSVWP2auERDNg+B1gC8UC+PFYQMhrFCFfNvZnfS2u7JST5Y4hSB
         Cpf+y0RjrWwL7A9mmsC9S3Pw3yuzLY47igF1PrIOWtjci2mm8Io3grvrqCngF5qhYifi
         qSww==
X-Forwarded-Encrypted: i=1; AL+hErGxLNJTSUbx9fihD0BHY3d6iLvSZBlyGBZhQmtEyQscKXtUikTr5iH8A2TzDS/hQJFtBnFAfpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYdRg1MAYtASU+BzhcfbwtDsHn1PXEFNj28uzAST4BqDIIbwZK
	sspISg0FdMBvdG+5/K4eEpY3qNR/m35y5XjKq/zGBhcbEG6przbvzzahECujJMqPqACGxiWXKaH
	+m1ofGHs=
X-Gm-Gg: AZFdTZdSctqG7MxakEf+754C1QnZ/KOpEnfmHXwrJIp9PVKs8vhV+bVT1++0WUTNt0b
	m5PYsBPeLmAoXoRLMQPs1DNz2PRDv+dn7xAUyGUPTZC9R3urxdm5uRvsXlSs3gvcv7XVZxXtz/t
	hXte9miRuLy9QFPI8NSspvqvNV50Mf6GrShRqehQuD+/25rd7s7NckrnK1mPhF18SdrXs6NG0BH
	CkyF+gEvPnA95eci+gp4rIOG2UwFEVLrMpeQjKqql7b6VMmcIzDEkSTGIKH9sKW9WkpNhaZQbmT
	O5DrzM2csQFO8+3gwOUKLJPeEC1VgsJVsZHqpVFY5f73ZjOg8ppz/0ef05FZArMjO8c8fEf2GsT
	cY2LUj9GKUzL7AoogNQsJYJm9LJNB0CZYutvNOSPRHE4Dfsvmm4SPjPTKSRWvME+9tDvwtwUPDT
	3XsVmthFic4DxnQpJjzkZWuSz8oEuvJyXNaVs3/7Nd9QqqHKq1zgVXSU7AlvpR3p9tqkhmDtG5h
	v/nKUiUVGxK0FnsYDuIC//o0oVo0Oon3GLrsOWset9gfmGWF2GQkeKa20lMPslgzWoBY/Oqr065
	s6QMcI7QVy0Urp0pq28oMEEA0ZcMBxXQE5sZHuEI51hMn1yoPnPCyQXn5fHsKOV8NHHLkv4Mplp
	Blatf28pc4cS/VLkpjhiw8LIb6Nv0l4bQza2LoeLEniTeTUAVJY1DcboxbfL4IdNXRWncvki9jz
	rcH57TJOgIhSqzlywLaA==
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr42867683eec.3.1798637861200;
        Wed, 30 Dec 2026 05:37:41 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm61581607eec.22.2026.12.30.05.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:37:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Dom Huh <domhuh@google.com>
Cc: Keith Busch <kbusch@kernel.org>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261229205822.434321-1-domhuh@google.com>
References: <20261229205822.434321-1-domhuh@google.com>
Subject: Re: [PATCH] blk-mq: order rq->deadline before publishing
 MQ_RQ_IN_FLIGHT
Message-Id: <179863786037.30729.10713338752872513824.b4-ty@b4>
Date: Wed, 30 Dec 2026 06:37:40 -0700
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

On Tue, 29 Dec 2026 20:58:22 +0000, Dom Huh wrote:
> blk_mq_rq_ctx_init() resets rq->deadline to 0 with WRITE_ONCE().
> When a request starts, blk_mq_start_request() sets rq->deadline via
> blk_add_timer() and then marks the request MQ_RQ_IN_FLIGHT with a
> plain WRITE_ONCE(). Concurrently, blk_mq_req_expired() reads
> rq->state via blk_mq_rq_state() (READ_ONCE()) and then reads
> rq->deadline with a plain READ_ONCE().
> 
> [...]

Applied to block-7.5, thanks!

[1/1] blk-mq: order rq->deadline before publishing MQ_RQ_IN_FLIGHT
      commit: aff61315c3c87b15c7066e764a8225da8be27b64

Best regards,
-- 
Jens Axboe



