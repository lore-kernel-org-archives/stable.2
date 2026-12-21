Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881195;
	b=PnHkCPZG2iyx3GGFu+a0fp0zvXJXnxnPVHb5SmoEAcwrZlGqfeOu484S1mBWooL7MebX
	 qSTkwcapEQJfxmFXXyzrBPws6G6F405dXqmR5OKmDlFwaQdO9VG5h6LzlbRXxOsGFSQcN
	 puhPjhbM842Ntrp/L0NWQwuR8JfaJweug6hkkZQdjGHjYGECthNYqWVMFMM886Fvp3ZkL
	 8p4bnXcxrhAmn+MVWiTvQMj0cHqQ2CP3PK1Cid6zXIiVIN2O0EGjiphi+FKbYNcM5pEp8
	 8UtsJV7OyrhSBymcJx3ZRkSUP8uPobiVgwuNGz2J9j52jg+ynplNCujrEmHIEG+UAtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PEFG1rBxnDwLSkMKpJBvlCCbUW2au3Gih7xP3+qtRgs=;
	b=u8pNv20NlXd45CZQkv4V4ZGp/JjRug3bnh/bU+MwdDPyal+rwD17NESoMo2cjYDbVw0W
	 e9peUAaSvGtiXPFJYT2cs/VqHH/jcShtLKfq8+k1gGGA36SD8YTCbM/1On2sHk+c3sQp0
	 XxSpt8VoGff/cSTLO3lxIA7YQWyG22gt33SNcfOAVDPrmit3JVIkld8d7AmEYFFIb3awv
	 zxubnktH40ItuSie/K+4sRDrvHsXPkcz3HLaL88RJmo821clM89L9kxJmGGGVo/wwt+Sd
	 HLwDSr+GqQIZCS+gFxVqU2iHew7l1YEMoCE333nui236Emxwyb/iEfh4InRjcM42P+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=LbzUxNlT;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A86E606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 19:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A86E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=LbzUxNlT
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso897385e9.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797881194; x=1798485994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PEFG1rBxnDwLSkMKpJBvlCCbUW2au3Gih7xP3+qtRgs=;
        b=LbzUxNlTSOf+sJ7qQ3vut6tSCg1o8xyZlFhnVdhyWJWj8zoEP7eqJYLTSLm4HPE0AW
         XNEdAvXgTEFJb0AYliR5HNzIq6Kadl5e4PlpMXnKA6AcwLJZA7zAPtRJn6ujM7MnKhmJ
         hVPO0c03MGzkoHqH/0E8QJvQeGRMUFy2RCEESX+IAQGhCwkHg+FM2t7kBKzi4yPDQ+tB
         pYaUy0wx+wd6PxpCCxJ5ZrW6XNSxtUG4iWLO2z9YOveIHngxEE7PsWPs92lqo/Wg6jjA
         dIhhiXFSRDvQH1HWuZqve2IQP8Gfb4Nb7nSVU8XaosOO5bcJs6SpFjweOUgGXpt3/tZW
         GJww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881194; x=1798485994;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PEFG1rBxnDwLSkMKpJBvlCCbUW2au3Gih7xP3+qtRgs=;
        b=mKjwmVROwWzOoXtsx8vD0o3VTEu4N3DbySpASs7QbDaPFqM4VZrwTG2YprmtzUVRPm
         EOIzefmu7sl7KgDiLj/GQNWQi1PQvf0TBZtfA3v5i5EP2qOUOT65wuNS8ycd3chVBr7+
         6lF4xyMq+RMzhj/L5vQNFjLGm9jh77QYlLZszlF5urKybmYJy7I7db2Ne8wb5i9vIzzm
         j69lqst4cp7Auxb8Aci1F3xvy1ZTNNmk+MnBaxkF4H83s5Nu+M8Z84wlmhR57yRWktTz
         hpxPJUvV/Fo0jTPcOG6UEYStY74DHpr/5JeM3xSMEr19QR+QKhPrk0IrLhX86hQLvJO1
         GBoQ==
X-Forwarded-Encrypted: i=1; AL+hErEebVEUhf/vF9Kzf/2QOuGtFoBJfTkSZlW9Qh8KQBCFnfOh3ZZORuI3jh3c2JrB5OVjelQoH1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlriVy8YhWYmw0s0YqP8U7bDqEOumAJmfBZNW5vEMz2grPzWuf
	EiyuzNP4Wg6N7QH7/GxtQcj7ytkL40+6mbaaqBKz+ER+UcqjlaJxRQzYaMjq2zejiw==
X-Gm-Gg: AZFdTZdZX7QB0YhYr8bDIm5LGznh36vbU6W1DLmT/aaEVXmlVua/6YrqDm3eJdhwlzM
	g9dTxcnVuUs+1okRDf/adaH6hN4bHH/CLjfXbMRmj7tkKOC+iBVYAoEWViyKd/j/AXP+crS0Q/F
	e2/LTTySNw9VKMCO+0qzhBUpAa1KHIA22vQYoVfaZIYWxy3PJC8kQlBv7lyCtKMyEWere4T7DT5
	cBYetNAd6aAIZ0gwj/Fyv7T9u1EjwqN09EyI4DUGXLwXizULxxncWa6rBMAX/3uvx7raJFJf+OS
	fxvGu2ejOlgRUP+8a7JVwPGeGc2E53WjFkSoMQ4Jl8TmUQ85aHz+EY0GLJl3wO7t2G6aF1XfkIn
	RzQl8UUVzTpB8rrxCwCZMjp4ZwIaFpEIAAS5t4J7U6UCx3hEAYUYqLpHVwo9ztHQjlkHL7jqKIV
	/XFyN0vJMrV/D/1hjVgF905kmHHppFV7pY7F6JXvZCgTQJ4Csz0zjWX2DyCcZdC+0XDExlrZGg7
	lO6nQ0sif8eRoK6OUkG0evrNftwWiVY7NOQf3o2IUCDHl3UNktYkMzv3oVXk1myx8+wHHeaNqlD
	7BsurOPANCeY3qqzuo47snaDdbt6x81TdynKngk=
X-Received: by 2002:a05:600c:8b65:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bdb25a2bcfmr129963385e9.33.1797881193605;
        Mon, 21 Dec 2026 11:26:33 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm111575435e9.1.2026.12.21.11.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:26:33 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Sihyeon Park <me@7xz.dev>
Cc: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	linux-nvme@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] nvmet: tie I/O queues to the admin queue's authentication
Date: Mon, 21 Dec 2026 20:26:01 +0100
Message-ID: <20261221192601.2640792-1-mykola@meshstor.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221-nvmet-io-connect-fix-v3-1-eab7be900f15@7xz.dev>
References: <20261221-nvmet-io-connect-fix-v3-1-eab7be900f15@7xz.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 07:31:21PM +0900, Sihyeon Park wrote:=0D
> - Mykola's Tested-by on v2 is not carried over, since=0D
>   nvmet_alloc_ctrl() changed.=0D
=0D
I ran the v2 tests again on v3, with the same results: a client without=0D
the host's keys can no longer read or write, hosts work as before, and=0D
blktests matches the unpatched target, test by test. No KASAN or lockdep=0D
report from the target code.=0D
=0D
Performance is the same as with v2: connect time, reads and writes.=0D
=0D
Tested-by: Mykola Marzhan <mykola@meshstor.io>=0D
=0D
The tests were scripted and run with an AI coding assistant (Claude=0D
Code).=0D
=0D
Thanks,=0D
Mykola=0D
