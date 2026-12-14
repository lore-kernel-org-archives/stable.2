Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275897;
	b=I3BobkkgBZcowK5RzCZ3L47wHxjbhO8s+NoGBxUwe0iONXVC9HWgufCZzyw48LIshuuf
	 DsdAqkz+o7aNImuN1ODKotq3V3/c5jjFx2UJBFAE9CCSH/BUQarqPlC9vwY0Xj2oGCDz9
	 EwVvQ2ZoQu3/4573PcmR0OtQ+p8Xc4GpzTom9uw0QmGvAzzaitKzV4PcQod+VvRPYp+7u
	 b7aI9poivvYyti/KfxZZj+Z/6zrVrf9Wj6XTdmlEino5EjS5wbsoQKzX4CuIyHmOHjsH8
	 +mjMsPP7YxqctbrL8jtZlSGF3RdFJKfJtlmRzYqmUhGGsYj1s/KaThrivLzPE0v0kLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=J/xKoaswNQ9oxDnNcKEfzKZE1nsi77T66Xp2RiRLuxs=;
	b=0+QNX/3CSasp1Jr2STBw4KB5S6hqBfH9qF9dopV2tShTzzjuaVh3j/yZ/zymeOntossB
	 WwBYl3uuLGTwP6LEgiiImcM0bCpsTeZX2TopEqjWu1F7A5J21KcVIDIq4baJLGsHvg0BE
	 Y0J4pgGhREmk02vM1OSigy9b2FVFyri8+YHM2+agwWSlFPh9r91VblRIW/+414/PjMO/v
	 AtroYmxw6v/jvMurWagn2a7bvdXf2oji6xga45IK49DMOht3Ue8pvzY1982rWN30cZDRK
	 R+PSvG03YQiYbHDehey/+QzCa8nG8P3LzlknPI/GPkhorXuvDO+YvreL7lo3BNu9YSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EDC606A321
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 19:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1EDC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9070d53a7so671746a91.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797275886; x=1797880686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/xKoaswNQ9oxDnNcKEfzKZE1nsi77T66Xp2RiRLuxs=;
        b=cxXp3z1r35XTyI4XT6Ei+MPFEPW2In/xagaZ0VkQlTveVZRTFEAyQEu58bKJK6GW3U
         QkvT4Kdh9qbx+RcMqTeLd3E1xYG2+GK8DRGRW/YOiwLu6SCGTahChZvvSr6N7Kon9Y8i
         ruZCQ/TB/hW5q9qUpk5I9lu2hBCmWZyHgcMyUkTeu8lh5EeuGzrze4b3+85Uu55ZO8mQ
         VTQRQWLTwebIg2l/LNVRUlEYX4pl+Q+IG9ZiPyFouGs1mSGRAjeWHQqSyeynm9uGYtV0
         zk57KmWkqZOrMJR9RTgvTzgjliFS0DLxlNte3Da2OPx3lDDuSxdBLhK440Pij3GNktGe
         twxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275886; x=1797880686;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/xKoaswNQ9oxDnNcKEfzKZE1nsi77T66Xp2RiRLuxs=;
        b=F3ykOXBTL9kNKZal9dqvF+kTH6EErYYgHlApcoqkiUE806OcZB+fzC5Zo2fYjueE5A
         AwOq+VAAwOcsnRpNilzd9SRGMuKva8VUjt43qd/AqcmznWvQUTVwo7q7zIZud4+JXopf
         G13VKw5ukpaKbVt5gjAH0SlSsDKIEn8DE+bihNo6QEvXufuUuACUXudBc9p5+TUu5bWI
         yInZdNp7NfQpqVpCJy4CCZ0+Nv/kBpSI96Ymb1mwKwXCubgLNrmkN0jahF1J78IfixvR
         Dr/2LyxSFGpuECL6wEVnXAHt3Cfi/NsQFgi04DDVnlLbVfbiX22Km3dnAZ3t86NbhjbW
         jdkQ==
X-Forwarded-Encrypted: i=1; AL+hErFpAmRnVi6WvMnQAHe+04MSkMCFv9bvRAH1DOKN97oGKJT+4b+HzT2fpUb+iHr/Ebt8gTSyxvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxqJNG/5HryA3sMYmx28VHjmA+PFwXBWu7f2VGRkWWnRNILoMd
	hb5ep0VTlL3z/IOdYj97kx9+yBNFJvsU1DtnpY9LRDaVempnp9aFkQVA9IRC2T5DF+NnLXEgLJr
	UXGdFPDM=
X-Gm-Gg: AZFdTZeNLtRzFEFnAHzNwHBsqM4KCt6XoMrRv+ftuVh0yH2ZfVbHRsxxnOdZSojI687
	rnn3LA6xeD/JRSYbwgd1xJ9fuZTGtWAHMj2kFOyA5oJyrZMqlSZwUs+r9bTfE676cW1bQu3ZxmT
	6URhsYgvG6kiJvcSLags5sVySfqRYs0RCjIRcIeGp3sq8setnbRDmPN//YQyD0D+IJ+llrKTvFQ
	8ygbsr/OrLEW9k7s9kJ7PbIAOPqwnXlCECY5B++YsE5E/zNlkaCLnm0BCeaqXXyptnntI3Js65H
	ZZq+/m3FN+cx7w+3EWNhDBLXszZOcnMx6dRj8AG62xunMgqsIMyXCEpxQ8wcpvJeu0+9Q6IMLO+
	ceg4hGom0LaEmN3C4HDfn67kV5u8yElblVktiMlYelXPqGeKO6FfELY6ERm7wrctYESxCp6VdLv
	LXuthNVOPloo0S9gNOFIwX1IKNPxYzhF20ta3T1rMiGQnOwhXkGGB2GJtK+iip705+0ztZuH1T1
	CmigEGLKtj1unMN16Qd3llEc9LHWGE9x64fpPjxLmL8QqWmGUpn2gCjkshmstUA2bqxdBC/26JE
	9gh9L6jC8+18/mXzDwvHoPyP3RCQG57QIxkLl/8c6DycAQKXgI7W6mg/ZwZ6BzIp2ORp97TlnLb
	xjjzNJErZBrG5itcPrmm8/eM+ITlIz1SANG9FxOK9H+GLisI1
X-Received: by 2002:a17:90a:c88b:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b8e9fecd1cmr5192476a91.27.1797275886025;
        Mon, 14 Dec 2026 11:18:06 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b558459sm1223321a91.4.2026.12.14.11.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:18:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261214-byhh-waitid-cancel-siginfo-v2-1-37fe34ef9997@perfloop.ai>
References: <20261214-byhh-waitid-cancel-siginfo-v2-1-37fe34ef9997@perfloop.ai>
Subject: Re: [PATCH v2] io_uring/waitid: don't copy siginfo on cancellation
Message-Id: <179727588520.139483.9675752484488909643.b4-ty@b4>
Date: Mon, 14 Dec 2026 12:18:05 -0700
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Mon, 14 Dec 2026 17:05:38 +0100, Tomás Senart wrote:
> When an io_uring fd is shared across processes with separate address
> spaces (for example via fork(), SCM_RIGHTS, or pidfd_getfd()), canceling
> another process's armed IORING_OP_WAITID request with a non-NULL infop
> pointer via IORING_OP_ASYNC_CANCEL or IORING_REGISTER_SYNC_CANCEL writes
> 24 zero bytes to the submitter's infop virtual address inside the
> canceling process's own address space.
> 
> [...]

Applied, thanks!

[1/1] io_uring/waitid: don't copy siginfo on cancellation
      commit: 12dd1aa827e4273f4305ec541bb71225b0990f70

Best regards,
-- 
Jens Axboe



