Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910653;
	b=j8Nmwb0I3caQy042wC+AAc8bgaOUMlZZwjkhBxqsu0yj7Up5wePiRgU/H3v29/pdzf7o
	 Sym8ilRkRrEv2nVuqUVlLAjVNj7G6RPWkhCcvq551SiMqaEr1/SMiV5YJmhTqTboXEaYk
	 a4jYn2Bi6EMMtdhduU/YMzj2L+zaZVUSiAmEimhfGSR/2iP76XNj6UARjme4Rz9uth7NX
	 gjVOtvWWQ3JtOaucjNBbsNaA+DPKnk8nE97KFRb8Lv8SLT9wJF3LAHXgylNBd6wCc46uR
	 +PKCC3l6Vq380HEQ8zlnK1yFib4iLhbjatDdbAg3pyBuMFvaPXsSS19/hu3+3A/vgEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eXSs8TC2HSUNJYtemlDjjLvH8paf/yM/g8faqic93xc=;
	b=FxvsuLm6+3BY9+EHaeLWL0+cKg+MBnPzQc66dhXGmiqJGsQRRrwh3vd0EHqP9BcbiUKq
	 HiEOH3KwbNyalztUgPyGBH6by+9bxZIedh9yv6XHkCa8ROf/iLHb7Bc6hI9BNbrrrBq+0
	 KqBTbqq6LWk03bt3EwwnpYI7rq55AjO34IEPrjrMtk6QmoEUoO4P6eYFOQ0iL0ldZvJsI
	 BfvcajFnvMlZBc7zllktWBjdrue1TnmxRSeUKXf4FmukWUDlCv1ppqhA//zHjrGWEcno3
	 Sj74m+bX3x+FyFmzcsUi7CtuUK3YpLx8D7COuhQ6ForzuftTEZJRnMRvw8t/mxUlGew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kwcIelxB;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C73606A32F
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C73606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kwcIelxB
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8633b750a12so1089717a34.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796910652; x=1797515452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eXSs8TC2HSUNJYtemlDjjLvH8paf/yM/g8faqic93xc=;
        b=kwcIelxBaXKCwq1OMpNxHvYHbgkPn3fIXARw4yd7oKtskcmCs1HClBxDgBlfYISKGg
         tnVuYi/K83aJwRZK1UtL02zzFzPZL7XzDl5o4AqffC9QeVxVVBWZKQkHtKtKKUTM1lHp
         gnx3WZC3oMCBwfqkMaTLtQ85X82k6K+F3g7t+KfGYrsRY7IZAEtkZxChOx4lihUve0VC
         RShp+q/ZQZ9xQ6EQ4w/upCNRZ8I2SAsNH6lz8oylNOZ+cRieDTcC7v5z3C347UUIXeEY
         BwfcQNSBfNDaUAwZYjFQXXHhLM11v5v63C4rVnzwEzUvHYEt3Ums3TAXgdcABNhE2iiH
         afbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910652; x=1797515452;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXSs8TC2HSUNJYtemlDjjLvH8paf/yM/g8faqic93xc=;
        b=RujdKvgaCQDXRgzOVNvyuzJPUtL5W2jrcOlG+mOPKM1AwUA5cOaUnEADVkhrsEskH3
         d7v+ldNlv6IeC7wAYrhWK8U7LeerL8xiw6sdY77s7PjvLWiNBqok3oWMREpWeNME52lF
         oWCohUXvQoAE16ItwPzcZrVmQq2G+XFtODv2BUnWVf4gBhYrZA1odi80Ff2vz5j9doWW
         CljNFRy0cdGB4434J5rawoD0CrbVJ7mlzJfbaaK8vL+NOujFEI7cC9c7bSIjr5kiPK2f
         JrVrO8CFFFSiVwodnb05uceClEku4N08wBwyW3IjVSXKITjVYPw7H3Q5S/6riPiB9lZt
         BY3g==
X-Gm-Message-State: APuU4Z9vv6dDiNiCel8dHuqXLnxQNKbHLcgkEuD/nUbO2/7yPpsaWx2a
	DyZ+EOAlGdE6ghsiIPuace79JxQskk+OJH1/ejf8DDOZ+hJLiToz2EoTCjwmNNYUy3mVv38Ti4G
	aOCq0ytI=
X-Gm-Gg: AZFdTZdojvd+WvesWQzX++ht/zeLFqnBfaiWHmFIjsBuz4Mec6uKAIpWkzdp8b3PepV
	Oo6xgWCrO9Uktb1svnlzL42glNHpsDZetg0DG9gChEnUB0jdB56VuUiPCH777CDAFuAEw+Gelv5
	YD+AQIevSFYYyIgMg+2LFsllGA1Jp9J99iHdHsBvvckOi3VEgtMG+uZtA6tPq9TaKvq6QEHcTfH
	hXAf/bbNB2lbyBxaQwKGp4fxB2xH9wIUqUVPV7Hq65IXtD7ng80rKoIQ5iG7Ku6p7OIO6884tz3
	IPtwLD60QuTSX5nf9rnMqYJKeXH9+p7NFdeHS/6ERfI3FbW8gC0icnFZq1n8owepwqbNBqU2Evz
	pYeLUPh8ce1ODIjgua4y9tJjYVqCF7GTPZSlwTGjNw38Ep7jV2UiVIlULOVpgcBH69YyXUdOh1A
	WBRle37KfgtRMvrh58bDqH4npwyIFaQWtbXMbiXFjFeaJsxlIepDm8plcquL8hMF9vIwWZztOjj
	jDqw21KkHZmz8By8Bh+1tCu3udJfiyCUBWMXrQ8mtLSDju1ogAO5l3cxge9F+toJ7daVnhCNVxh
	xpQ8Vu9snUtz9WG8Ok1j0CwIc2QgJug1QkVncNU1XE7+5n2K4LYlfuPGJ/V8aqLVlOq3S2znEwd
	mX0tP6toyF/pMLNa30ZSJXnHJEUbikJZXX74x
X-Received: by 2002:a05:6830:7192:b0:862:c062:392c with SMTP id 46e09a7af769-8643c4ca7fdmr5900129a34.14.1796910652294;
        Thu, 10 Dec 2026 05:50:52 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d98032fsm5315117a34.19.2026.12.10.05.50.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:50:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 0/1] io_uring fixes for 7.3-stable
Date: Thu, 10 Dec 2026 13:50:49 +0000
Message-ID: <20261210135050.1301970-1-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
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

Hi Greg,

Here is 1 io_uring fix for 7.3-stable. It went to Linus in
for-7.4/io_uring-20261021, merge commit fa899d500a0e ("Merge tag
'for-7.4/io_uring-20261021' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"). It has a
Fixes tag but no stable tag, so it was not picked up on its own.

The patch applies on top of v7.3.8 plus queue-7.3 at stable-queue
commit e962a576858c. It also applies to v7.3.8 alone.

The patch needed no changes, it is the upstream commit as it is.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
in KVM guests with PROVE_LOCKING and MEMCG on two kernels: v7.3.8, and
v7.3.8 plus the io_uring patches in queue-7.3, this one, and one bpf-ops
fix that is not in Linus's tree yet. The patched kernel fails the tests
that v7.3.8 fails (napi-test times out; buf-ring, cbpf_filter, futex,
read-mshot, read-mshot-fuse, recv-mshot-limit, ringbuf-read,
send-zerocopy, timestamp, vec-regbuf, waitid and zcrx fail), all from
the test environment, and iowait, which is flaky on 7.3: run 100 times
on each kernel it failed 19 times on v7.3.8 and 3 times on the patched
kernel. No WARNING, BUG, lockdep or KASAN report in dmesg on either
kernel. io_uring/ builds without warnings on v7.3.8 plus queue-7.3 plus
this patch.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/1 io_uring/memmap: fix non-compound alloc fallback with memcg
      accounting
      Ring or region setup fails with -ENOMEM for the caller; the
      short bulk allocation is freed, nothing leaks or crashes.

David Wei (1):
  io_uring/memmap: fix non-compound alloc fallback with memcg accounting

 io_uring/memmap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

-- 
2.55.0

