Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332528;
	b=nkd5tu9uWB5FcQrEIGUdCNDfBTvVid2toibb05mgCKJEgXMpfm7wMv8eiKZb0ZRNQOwN
	 3TKH1QQ2Yob8CKsAQWryWRVTIJ+5uRH7JCvCS5UXZJBR8R37yai/2u4fHsHqOj4Fw14+Y
	 ZANCuBVA3Trf4iOdzFxUEpSxkou8NF2UlQWTK/d/+Y9AZ2KSUkwZt9KRQN4limvnk7fzx
	 PkSMlPef41NN5ykCtR4BDlPxD5WSuoD/vMWrkRY944W6D9tGbTuJFv0YwhrMZmdcHHrcj
	 DM9pultT6pJalubU3K9TMmjHFpE7onZJgR+ph6wModVlbkLCdmDUtz4kCUvQX0UCY5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332528;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YVBh7EWYgvTMwJlltgyMnodZZsLi30jbSqPmUSF3eio=;
	b=CyADXsDpExuGi6VJ+BkTfmFYeDXUsr0liuo+WOzt3g8oZWN/fG850G+RRzbV8pw1CcCo
	 Cm4nM1xkqEXRMOeQSzJCvskjmA4ottnxcQSUqZo5QlWb64wGJTrw33Z22q55PEkiYJH8Z
	 NPzcrR6mbLfg0x68ezbBpiiOzsOYBzaz79+v8jXVh6hm42GpPldjIoUKFOwtUQkxrHyIW
	 +9DF1AhbyCe2Xr3clHoMOCyvfZX3ZNCYmoHppiftry9I2LjYiqYXFUzP7aWB3/Fybb6Kn
	 Luz7qdjNCDYplpf7MD1O3SJkCreraGWcUsWjG/NnnDUGA5rV0XnDnXONqWbjpcVSf1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5O0MHFY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BA8606A32A;
	Sun, 27 Dec 2026 00:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5O0MHFY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8027B1F000DE;
	Sun, 27 Dec 2026 00:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332528;
	bh=YVBh7EWYgvTMwJlltgyMnodZZsLi30jbSqPmUSF3eio=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b5O0MHFYpg+K/4hpJXMf3O8WqD5V//sF2PorrYLBJ3f6ZqsmYgI9VVq5lIF2tg55r
	 K09jkL1LRFG8JIcgFOmtN/mDqcyIbIetNtuEH4IyHf5wl2OCQxjE5tzEaWGyVH5Y+l
	 8PLB7Z6Vn5HS6ldOLyrSP0lfLIZD3YppNPgykY2UqYnroc/l7603Zjf7LqIdMOyUB6
	 DlKO+2HpCBQ4dotP2bLwakTn1wEzaN/IHkigisnaC+f2vSc3FwRsbzU6vJDKEvm5SE
	 VkhfI6YuSBheOu09icxb3w/iFOVejrRlHs/YttudcNtVxA3p0JhIjSTCKLS/hj8Ten
	 3RUeNnxFPBDSg==
From: Sasha Levin <sashal@kernel.org>
To: Jens Axboe <axboe@kernel.dk>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH 6.1.y 0/3] io_uring fixes for 6.1-stable
Date: Sat, 26 Dec 2026 19:48:35 -0500
Message-ID: <2026-12-26-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226031650.3147419-1-axboe@kernel.dk>
References: <20261226031650.3147419-1-axboe@kernel.dk>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, Dec 26, 2026 at 03:16:47AM +0000, Jens Axboe wrote:
> Here are 3 io_uring patches for 6.1-stable.

Queued the series for 6.1, thanks.

-- 
Thanks,
Sasha
