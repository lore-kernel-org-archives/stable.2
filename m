Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479842;
	b=5hmMp9jbl7WHR9T4rLTomuhbz+0rqLNpIeSPxEH0upurVD1baWmdZT8evbsOuobU3KQa
	 wdUS+dGRXki7chN6QjhpD2lf/nqY59I49DPPh+CZ+brfz2InHpkqrEijCxorQsKj6gr1u
	 JxxfMiLszb8N0fLcwsK+tRoqtHkIwWE2nBXDBYBH1CQQLLyJcZi8x1QAcGM8ObyXJ8BVW
	 yQjWbFQvSYZdkj2RJ8hvD2f9312lSNjW1cGDj2kHhujZMw+86SnTwWxJRXGD7bIT9Vdml
	 k1oXj+ul2Ot9rsmDRDW9V03iZAJuw7iZyjZZHlTFX6/GrXamkewcj1RW/9GVzc9NfzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=bu3yDbTxTk1SgzQvtn+fPvxbR45cFAlfGDp4ZGKYPT8=;
	b=iN/OKkneg7jk2x84vcLeDwMtCZRBuQvEZGK1A+jqLlvqI64OZopYMuEjFK5RGY6RdI6u
	 sBteKQ5H96XZInBi+F+bFXo4wLHJmTv3dqWxwzXc6iw1EvigrGvFL0YVfr9Ib4547T9yy
	 yqwRbUQaS4JhhhWO6lC4G+N/uheIYypo+jmNPGV5XVwkAvT7JY41TbN9qyVSgb/8q4ale
	 M53dd8H5cqmi8nR/Yvnoyx8KqVyc01/OaKGnqsqh6b0VkLnx+9djOt3PONRICTSATAX04
	 uJp/kQ/Vlr7dBdftX3qVOxLXmjIZmuMwMkRwYVQaWvidmpHgNDOwXBzfbbBGeVrZMaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ekQFyRc2;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C18E606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C18E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ekQFyRc2
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so10388363eec.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798479841; x=1799084641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bu3yDbTxTk1SgzQvtn+fPvxbR45cFAlfGDp4ZGKYPT8=;
        b=ekQFyRc28ddyjg64ffDYVgvulRR2R2CNeq58SBWdHVNtgPXNOZl9ssogE0BqxPRpVl
         iQn9Z3l3xuyxMAljTsH4A7JD3KP2QtTJXBCGVykpGReSeDDsGl1B/u4nuyf4sK5eyOrO
         ZOqK80EZ6gb8c4dmwZBk1Mopl1n/nc+7CmoeZUoObc/jSEl8chktBDAXIHz2nbdg4gle
         TjOJdbG8stoD0lbRQ7DRAbLk2e5ODuEfH8s2M8EIW9Jh2GhqLl213Vyxs7vnbe3Y/1OY
         Ewu+DGp8vUCr6Ufr2qxXjAEXrV7N4ci9fP9kXCx2F7dY0xupQQCp8r9peEskyhszuPBr
         WmUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479841; x=1799084641;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu3yDbTxTk1SgzQvtn+fPvxbR45cFAlfGDp4ZGKYPT8=;
        b=tgnu05oNVcIwC8PGU5tPkXEIiHNY1EYl93ElcdsNsSYfD/+v+M/NDQSRel+eZ6nRw1
         lw3q7ZLAAATsW3UT06UZEhn0+vHpEfav7+hMeQnmdrxM+CWXql+Ti7dwxLlWFpIVcStE
         UfMLEooB/mDcy0DaLGbEtgmuhu1ftUQ/sSZ1gtoocasJ6g5j1bgWbIWvILSLFTy5f5ZB
         HG7CctVqWAVnqpvdS3+r6Kj2AKmmleAvkkB6J198PmtCEL+BV8GRl5xc2UcoDk7S26fJ
         y+H8pCC4xhX5lV9UxXhYYmuRVbMFNhL+jO1GV0o9ZoAq758r7wU76TuoQKRywHqRvzTc
         Wihg==
X-Forwarded-Encrypted: i=1; AL+hErHidmdIPsNKWMLGvLvX1rGDcEND/GS0koOV1Uk+R48CiTWXKLS/jojZkc5hTef4z13Ws9mMyCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1nn5AhYz1wSI0izMF/2GIbC+Tdb6V+IsZNpT2XyUD0GgHvFRn
	MPYTXCjT8a0DC2rflhNU58mlYatG9LIGr2qBGFQixmF3H5kIU44jp/BjJfMHuUvBLkM=
X-Gm-Gg: AZFdTZftLA5gc6MTAVY17TKCHSxZNYNjbyImAmrH9gHcrHS7NlULKA2VuGGAW2wS3WH
	oIqb6bWDxID/dpy17bll9s4/zIqyUZ/8KpHlmaetkr4A8usYCBKvqlLA3hV7tAAUpfowJNF4mKZ
	RzhrxaCH1FNXDlnER2Vp/VJmAoJkJ+gE1Kf0yUQIoVcL96C0Y3cuNjZSjD/yeYFtLraoSexKe1E
	byHSt4F9gzyaREAkrMTnvE9L7e8XrocpWY5nApHR4CR0S34dybRe8R13UJMaUJIRwfX9JfuGIvN
	3UK0cOO9OIMd02ujAINhj/XtsFi1Vq4hCe6aDmko9euhYkkDFIpUTSdAZ2+T/3cEvy4p+LTCRAZ
	fdnc8eXAHFoQux5qYtPyb29qiewNHA/A3G6mchKcY4idpCBVcdXa1Kyr05jyi9cvsWU7U9I5DOf
	nNmLgL1xzxc6VWIddHAREVQkxNpliEp4AcNgLe/Kz/Me0aoZN9xAEGjJxrDlmv4KMsmeNokujyI
	xwlImrZ3ocpWig3vbaO8Won3JnA0S+cLR9TOrgqy5YMyE50UK/jsGUmSolyqTdHcVXgB2qdUpnc
	oAcWYYdb+9pu6iVxO75oNZXJr2Jopn1xZC0ACyD4pl5AHZ1g0bJMR3IoOo8IgCZ/8Okb1RlA72n
	7Z1TFCn4Vh2BF2REBiQWrpiq5SB83DI/ncoPb9rbX3el25NyslyaqJvH8OHHzaEnfA/Ragrx/hS
	I5iw6iF/aLlwKXtG2XXA==
X-Received: by 2002:a05:7300:8c15:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38b278b26b2mr32074945eec.15.1798479841297;
        Mon, 28 Dec 2026 09:44:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm84242315c88.7.2026.12.28.09.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:44:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Damien Le Moal <dlemoal@kernel.org>, 
 chenliming <chenliming@kaihong.com>
Cc: linux-block@vger.kernel.org, stable@vger.kernel.org, 
 john.g.garry@linux.dev
In-Reply-To: <20261228061038.1944650-2-chenliming@kaihong.com>
References: <20261228061038.1944650-2-chenliming@kaihong.com>
Subject: Re: [PATCH v2] null_blk: reject invalid blocksize in configfs
Message-Id: <179847984057.34675.17911173403346922560.b4-ty@b4>
Date: Mon, 28 Dec 2026 10:44:00 -0700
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

On Mon, 28 Dec 2026 06:02:18 +0000, chenliming wrote:
> null_validate_conf() never validated dev->blocksize.  configfs accepts
> any unsigned value, including 0.  With memory_backed enabled, powering
> on such a device can spin forever in copy_from_nullb() or
> null_handle_discard(): the block layer may present logical_block_size as
> 512 when the limit is zero, but the driver still uses dev->blocksize in
> min3()/min_t() progress calculations, so a step size of 0 never advances
> the loop while nullb->lock is held with interrupts disabled.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] null_blk: reject invalid blocksize in configfs
      commit: ae90a09801ce7aadfdaed19c2bb1053faa708279

Best regards,
-- 
Jens Axboe



