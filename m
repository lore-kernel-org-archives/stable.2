Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614652;
	b=LLs+gIarJf86bOYfHfZl7wk5gCeIx4TmIseoewM357emtZDPDibz7Z1box/EotieUuMh
	 LPLek2KW8Ks5FfkYH743iL1bOOgLUIPTNnU2B15NJOfqN58S2t/Zn4WLcFYHjiiggQpT6
	 jpRIp5KbojKj42gWF2QeZCPOVpywi/dNylu4Lv/qUTENoxntxBlV5x+ixw2SbGdwBKGam
	 O/y2JV8wRelXt8s12r7G0939ZvwpNOdJEQa9egHn8LM+OsKehhX2TS3FBSmg/FEZp5chN
	 rekdyIQZoGQySoRKq2D9CtE+hliQeLe9AYHJ0WRmGJ9yAZKWACNn/TVhDNH10yUTDRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=J/+sb9fHkoun+FR8h9Y7dhjQ+XB0iPSN+iZFwXs6S/Y=;
	b=K19QCt+chj+CYEuMdRrAS1Q+u6p5QwhedNnMikEu9jE8VNdviVKBgQnbUNVQ2mEEFvgO
	 kua8E/ETD/70K6lis+gE+j7LX6IWC+AenSXcHT7jj+9CfH7m20WqejtT/9rfJK1mEZbMI
	 mNtXPlrUZc9MUwZ6wlNFy3s8FM0O65AJK1do1RACfy2kyR94W1drXSImsiwUDqW9L9rGQ
	 TgCTOH8A+EQeRzshxWErLqRMnkl7OV6UTgZpOnXn+ZdtnnqSz6lO/0aoyxnOWc8Siyn2M
	 7H2B0sqeH23T810t76fJY1IO52HbcNDfK0UJGhnK3bdaKYWsIhiY0AgCeqTCDp/gsMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JhcEuHLm;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3A0606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 03:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B3A0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JhcEuHLm
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c71feeeaso3703272eec.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 19:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614651; x=1797219451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J/+sb9fHkoun+FR8h9Y7dhjQ+XB0iPSN+iZFwXs6S/Y=;
        b=JhcEuHLmZM4NMTCNq9LEccxzuv/LZR6YzwNHjFLB8GqsIW0L4Qma0GA5SnxqWJLcBY
         IsRDZn5fIjzMvmzPwlQBO41e9jdJwTebeSomfaoYL2607qA9yXwVbhDQbP07pvUFOz/V
         959t3GVnuU71WdWvLm4nQSbaa6it0M1Qm1J0mNApTq2rOIwn79gIcveOi3aeIJFkJA7H
         o2CH6N8urdBBfLRivyGa0oQQsSU1h2qPxQgVlUzyfjG5N4rfzfy16hKcISx0IsWLP2j+
         +fWRqzGi3fUoupUvS+00JvTsWoCtWdabTbUne+HHbwLY/HMm6RYtjQcAmFRKJUyGznfB
         /DKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614651; x=1797219451;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/+sb9fHkoun+FR8h9Y7dhjQ+XB0iPSN+iZFwXs6S/Y=;
        b=B1Uv7KZ9HZXtFqGh9i0Vafqcnj8+rJnnd4Em+SZq3pN9NAgPnGLrqZuJ3qRSaYOy2j
         YWz0NXs4LKgpwtQJ8/uMP4DHbd69IeO48fAdMf5FyCPRh2O6htEOkqy+F/09YNlyc2r7
         7lhjTXLQBr4L1g7Fwcqzgu8BcbOOH6l9Yom81rwJ4Dn0vMD4XILAvXhnndqW8DnMd4Xf
         8Fdr82XPowqXQS1GdOsuxDfNcZL30ZaQf55umfEfde0kvC9RhCZqegzH3zTk9dZP7f2E
         DTEuovcLbGI1ysuWT/c83GzThoPIbk1gNKmGi2Nl0MnmYybw71iDgjbjkx3b7FpkrYQo
         hWzg==
X-Forwarded-Encrypted: i=1; AL+hErHdwNu9WYUlZLJsFI/Iv3acNEXrQnDiNTvm7Mwj2gaOUks64/RyO8x3QQackgKGd2+leXYs7iw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz1yIAbrGnNsnnJIdkB8/nRNfk0ogrEqA/SQhGYTCg5F9mmbHm
	H94ML85tCreljJrt4su3/IP9sszd0lLqr9B9I76YoAyPT3y6QqX+7b5gil/gVvTIEy4=
X-Gm-Gg: AZFdTZfLX7m+mhoZJ4tzo6Qa/l/iI1SCqeD/l+YEiLzCOZ+o2ns0ET94Oh23xbCjjKq
	UejAY97U4Kyv7QDnL0y0giYITbNm8fdIia4IGN2+X/gOTrqCrM5E4dbn/0xEwE5cWxfC3x4hhh3
	q6e8DvzAqS27NnGC1OlHzoUTiErYAR0H+s10z6ZIBSNSojOd+r5MAzQuFvoRWTC8RueeBmmImCh
	2A5+mY89HyyCwy0Ft0znUm4yV1fl4HuNiumbjmYrGhCpwrdjNjh4VIn9V92iBISwHxjENAd4ro3
	DaneroR0kS0CGw7MSJyAqGX5PB4F7g00ofOXBxU8dsmZvZiWWRitJMJjoztQrTRsukEe4ak7ryq
	DJ32wuyXIQfdk8eGZV6s4OPIM1ba8T2Z5vYcSrDKKgqDDEBAVE+NmlFrtKq92LfuZ73cqbp1nVI
	0kBpOsloJI4xY1I5wCYH06wSQO0nyz8k4b3mII+WI8KN4czib9N9GL5gLx141Big7mGB6aJiuVr
	9KRML/9XIDcgDRAvyVan8QspTlDhkiORoThv9W/8oWp4jwZks7IZGp9+F7/605HxtPxBcFXExF5
	6EMqkP8oAPkIOyJkR+EwAY94ALvb1zooWWvH1W9vhSaD2jP9CtMZf+cIPcvmRfG4velb2UubSFw
	GmxIf15MEjhSbwFJa3ijQ8V+BPWU521KgrQ/U3Z3lgijjdTg5
X-Received: by 2002:a05:693c:8857:b0:386:aaac:7017 with SMTP id 5a478bee46e88-387521d5939mr9516715eec.26.1796614651513;
        Sun, 06 Dec 2026 19:37:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm35246777eec.9.2026.12.06.19.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:37:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Norman Maurer <norman_maurer@apple.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261206042127.2023162-1-hang.zhengyang1010@gmail.com>
References: <20261206042127.2023162-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/net: cap a non-bundle multishot recv at the
 remaining limit
Message-Id: <179661465087.273376.9652218976777955574.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:37:30 -0700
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


On Sun, 06 Dec 2026 04:21:27 +0000, Hang Zhengyang wrote:
> For IORING_OP_RECV with IORING_RECV_MULTISHOT, sqe->optlen limits the
> total number of bytes the request receives. The bundle path caps each
> receive at what is left of the limit. The non-bundle path receives up
> to sqe->len bytes into the selected buffer, or up to the buffer size if
> sqe->len is 0 or larger, so the last receive can go over the limit by
> almost a whole buffer. With sqe->len 0, a limit of 100, 4096-byte
> provided buffers and 8192 bytes queued, the request posts one 4096-byte
> CQE.
> 
> [...]

Applied, thanks!

[1/1] io_uring/net: cap a non-bundle multishot recv at the remaining limit
      commit: b5d802b5bcca3350851e18b3c1a1442affee24e3

Best regards,
-- 
Jens Axboe



