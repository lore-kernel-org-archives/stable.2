Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589344;
	b=P1Jj1PJOo8sjddac4N/QqItXt68Zdue9x5FTRcQ2B2PV9ajA1vA5/UbTGw0aly8D9kfk
	 dA6NUfbshqJcNC1NyCNSD9lyZuWmDbO93/oI0RArzFQa1XDEdHmSIexrxx9rAXkU3hfJx
	 lCck7JOdF66iE6mo/2Y/l8ncmv79NKJ/M9z3y0aO+FUu44Exsd76mJQrbWZ9bMBCbQ2dR
	 /+nJ3WRyVRdt5wzY4Bjqpj/S8Aqa4Y3HJHyu6F1IvGDA0U8DyKcPylKiV6+lZCPvGTM36
	 E8gtH8T+pvpk5JvzWta1Jx4MchIFCm3QSV2PIz7ppTgR87qrpCqFjy4AQEdD4KGez8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589344;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x5gKAHic79i4Lgqpbp/hZHo0SSPTD2bpNUKvU0k25DY=;
	b=3kHo0APRKRjUkrW7/E/pZT/tRV4e/bcqTrJIxHhS3nPK5rk0Q4vrBY206YeuSPHK8l8M
	 ECEy+BK+QbDjFrylSk1mLGZzi+SxF0GhsO6jjJxsOOlfKaq7QY2/yTOkqeTUDOtZUFFjI
	 fRw4f0TPrxYZMCcUgFTqlE0DPlq7D24JfHd/cLVnXUQH30MbqJAFDhIF7NVskL4eZxzBs
	 FFK9FomgI7O4cnZk9ahubyPTM1QCQX5Dzw78EAXNqj2hYIIRjlIpPzv3Q+3G94Ylff2wx
	 ezXwxTJswywRzjUI0thmm+qc6ZvpYCdYiRuurd49rxwWFsUsuITrSPtiXB86QUfm1iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2BH4zIn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B015F606A689;
	Fri, 18 Dec 2026 10:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2BH4zIn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A8D1F00AE8;
	Fri, 18 Dec 2026 10:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589344;
	bh=x5gKAHic79i4Lgqpbp/hZHo0SSPTD2bpNUKvU0k25DY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N2BH4zIncDxoabzMxMoWJmJBJQ3m6WT9mtUyNOOsBs1mL4Ig7A0fvQU1ppNZevsfF
	 Q623KqaMk7XGzjhso3qjaEcsAn096v1RryeFxQ5LsvqW0mCDviGjIaaPOWoGVLiNyb
	 esV41Y9opPrM4iSD/LHNWJdCro4mdv4GBjItZeDtXH9wSaGUyoDAkmfA5rlKcqUNs9
	 QTPPGqsNNrMlVi9SlxsBsWqqi/OReoN4PIOkOlAkC9YrLUB3Vb70+tyFe4hJQA0f6W
	 2E0MpkAEf07bSR2wrlqJ6Zgc/iiTEBvO8pL35/SAAJLsvVVNq04ZtRXqUuWP+E4Zp3
	 jsXWIFxUd8HyA==
Date: Fri, 18 Dec 2026 10:22:19 +0000
From: Lee Jones <lee@kernel.org>
To: Sumit Garg <sumit.garg@kernel.org>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>, linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 01/10] tee: qcomtee: Validate all parameters for
 TEE_OBJREF_NULL credentials
Message-ID: <20261218102219.GC13269@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-2-lee@kernel.org>
 <179758846734.13118.8308294436420697910.b4-review@b4>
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
Content-Disposition: inline
In-Reply-To: <179758846734.13118.8308294436420697910.b4-review@b4>

On Fri, 18 Dec 2026, Sumit Garg wrote:

> > qcomtee_root_object_check() only rejects TEE_OBJREF_NULL on
> > QCOMTEE_ROOT_OP_REG_WITH_CREDENTIALS when num_params == 2 and the input
> > and output object references appear in params[0] and params[1]
> > respectively.  Because qcomtee_prepare_msg() groups parameters by type
> > regardless of slot order, user space can bypass the check by reordering
> > the parameters or appending an extra parameter and register as a
> > privileged QTEE client.
> > 
> > Scan all num_params entries and reject any input object reference with
> > id == TEE_OBJREF_NULL.
> > 
> > Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> > Closes: https://sashiko.dev/#/bug/linux-c6fcee36-b47f-4110-a829-00e9a88dbc17
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> 
> Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

Thanks for all of the reviews and comments.

I'll go through them and get another set out shortly.

-- 
Lee Jones
