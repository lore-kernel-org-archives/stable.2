Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199413;
	b=Wq5fXuYnC2dc9gHqF1UZP6aY+dZWTMJnBFxKmHobZKj3Sb7wlo0BRPzzbwzBT3/c5YNH
	 tnEzZVOIq5na/0KrJ7Yh6Usw689yDbKofZTXEfdZdRRGpJmKe/a+2zoAAuUGigJx4PZ9Q
	 buRXUHPxfsc/uRaMV67UhBKxeZyxGqZdL2XiHcE+J82VOnCTqVcCIuPW3GW2sLQ+Dl45z
	 CVHS2VHaD/j13pm1l9E60mE7U5kbq7qKzUACZoGIQA32Fvf4havRTXIdx7aKO1CR2IxBw
	 szIagI1kxdsLWlE/wK/J5SDNBntIg9R0WecdAWVdYHB+7jpmf+glPbwXdik9GsngxIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yzu3yYcDfMPimVGeGHxuiY+2CQDGzYMuvZYbF0d7fOI=;
	b=5TDJXdpRtvrZhyofH56lZtuXU/UVJ3Zo7alSRuEFCSNTF/1H8QfRVjBfmvoQ4m0ENFrL
	 JPPnz/3zxChPftF8nIiV8YgJDG0tw74a1WEIfMVy+dU/3pkLasnHUcbc5SDY5Uh8rVlZ+
	 zMPrHBpSzd+8DbOKB4sp21olszsF1sf4ygbZHjO5pAgI4Lt+8+PuHH9+52hvGMyv1pvrA
	 0gvxCvSri6iQie5+yP8XnkMrMjgjGtWHlWBbiL6xLPdPzSjEgYujynX9fSCHgEwmMQVid
	 Pq+KwLhR+pKGHjwl4/o6CC3epImDntr+VNsyLymmUHLZZyrmsxjIYhbIJ42pmZa2S9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HITnVrXz;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA0F606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA0F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HITnVrXz
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ad5f20016so1729021eaf.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199411; x=1797804211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yzu3yYcDfMPimVGeGHxuiY+2CQDGzYMuvZYbF0d7fOI=;
        b=HITnVrXzgPP3SwWkSxR7rHwneo1QHKlLW7YvN8vnJaMackHtvVDz2HCU/lg1QLWhhQ
         Pk3U6XkSK1I/RDNI940/4Gl7iwjDZShSnIj5CYiV4hRQgzPXXTsp5EKSneyTbXSSJaEZ
         /HNvqzvQ0xyzsSMgQEzJ7pK7szznvy5wu/RMlKgFGPFyHFWrhkVCnf7BZ1pPR+2sIWXA
         8ApmomyGyiWT4Nw6qlyt0Eg8aoNNM5FAHbf9TYeICSmVg7n4Kt5tTSJetGTAC3GifGlW
         0d8wxFa1GzdQdIfglBWVSz72jweWuZdIKkxYqdUGYGwSWAlKr0fBEYYfyWLN41+nmb7D
         8X9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199411; x=1797804211;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yzu3yYcDfMPimVGeGHxuiY+2CQDGzYMuvZYbF0d7fOI=;
        b=W3f9iwVjUZY7r3/XnquFDgdNpeLqXf5RXFYDNOhHwMoN4BKQSR0vYesDEQS71Z4pAd
         mqGoJ0N4EvVGYjexJz2yKJJmPZhwq+7pnPvk5JP83DhcoiqABFE1OaQEGwm6QeyADqc1
         bYhuLhbzfHnm50hJvzsx630zcVE0AVCULRJQUE8JG11hxqnrlq9zk9ux1+snOdvGrSZY
         9k75rV0iWPcAjKrSB9wob4M7/glHMIVVQXwJP2+rntZ6/rtRF9d8BX/sB/pGxqhc1VvU
         syodZ6JdSj9LEZqAIWKlLUqy1Mo3zihC+yKlnLOKSS7eQ432mRfZq17vrurOYc15uF50
         yOSA==
X-Gm-Message-State: APuU4Z/oKpIf+59fGa/tQxm5Z1ZyWe79NQ+/d+kKXsWsH3T/f8MZVb8M
	puxxFEskIkBv+/PgmglxCcE44DFLuR7lXQGW5o6qKfkFhyWPjlaIu2aK9d1CgJPkluHsDQ9wS2C
	kujZ+V44=
X-Gm-Gg: AZFdTZcBpBuzrYrZCoZnhMQe81tczmhACFNAtnxl2UueSSydcIs06dYoDumsQlSbBRn
	hSzQOiwNsLxYSwyap82Ebb18hwyDUGNo3LA0jWMdvb+fD4zDD6xVMIwoPoD0+FtVbK7nQ78Xtbj
	2vM6dUeTE4G0LR4RJfoqALpJIqdLYNzOjvRKi0rIY5rm5yxZuid8WesciO7gXgMzS4tfIu959rw
	0Bn7cb1tKJucoYsV1s4J33QmwKEwHlGva6ZL0cE6dc/W9Syc65oySwRykzonvvE9RAPu2Kpsdr0
	o5OlaKHP+F5r8ArsYJK34JFqXVzUO4sVUNgXyurcKTLxHyjVnI3e8PEMJM9ZNQMsyv6HcDTebCe
	17ZoJl45t9qsPEUUO2LmikhzGG5zR/aJJTDovxrYaswUGjFC7DVfJpai61qQuhZBUgeXMXR9vd9
	GlGJcqT5/zp/ggLtV+4+qL9GTWEuMyhK0iLMMi2xIqHQQeTXIJUb3duJrICDAccI3L4YQTsKRQS
	Y2exAUmn4gYR9VVndaNmFn7RAPwDQQti0ODYklgGsCsFdbFgofr4vtUrotMH2nttkmYQCqzKChg
	BS0nL5cnHB5c8ORmAXNfeAufvpMMWsyDyIxuQziabEC5fvIzx5/dWqJCrwDTGBZ5FxvIhyHSav9
	RwKwxeumnnklYwKAf1FlBlE9jy3ObuA0VPLh5
X-Received: by 2002:a05:6820:998:b0:709:529a:478f with SMTP id 006d021491bc7-71c623cefe7mr4594084eaf.60.1797199411559;
        Sun, 13 Dec 2026 14:03:31 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd10225sm4220173a34.6.2026.12.13.14.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:30 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 0/5] io_uring fixes for 6.12-stable
Date: Sun, 13 Dec 2026 22:03:24 +0000
Message-ID: <20261213220329.2620146-1-axboe@kernel.dk>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Greg,

Here are 5 io_uring patches for 6.12-stable. Patches 1, 2 and 5 went to
Linus in io_uring-7.4-20261210, merge commit f6e920828dab ("Merge tag
'io_uring-7.4-20261210' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

Patches 3 and 4 are older mainline commits (both v6.14-rc1), backported
because 5 is written on top of them: 3 splits the folio check out of
io_try_coalesce_buffer() into io_check_coalesce_buffer(), and 4 moves
the single page check into io_sqe_buffer_register(). The Fixes: tag of 4
names a commit that 6.12 doesn't have; 4 is here only for the code
movement that 5 needs.

The series applies on top of v6.12.121 plus queue-6.12 at stable-queue
commit 9b23eebc5a2d. It also applies to v6.12.121 alone.

No patch needed changes beyond context: patches 3, 4 and 5 had context
conflicts only, and all five match the upstream commits on the lines
they change.

Please take patches 3-5 together, in this order.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
in KVM guests with PROVE_LOCKING on two kernels: v6.12.121, and
v6.12.121 plus the io_uring patches in queue-6.12 and these. The patched
kernel fails exactly the tests that v6.12.121 fails (napi-test times
out; buf-ring, io-wq-unused-exit, read-mshot, read-mshot-fuse,
ringbuf-read, send-zerocopy, timestamp and waitid fail), all from the
test environment. No WARNING, BUG, lockdep or KASAN report in dmesg on
either kernel. io_uring/ builds without warnings on v6.12.121 plus
queue-6.12 plus this series.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
  1/5 io_uring/sqpoll: report an RCU Tasks quiescent state from
      the SQPOLL loop

Should not get a CVE:
  2/5 io_uring/net: recheck buffer exhaustion after bundled receives
      The caller's own receive ends early or returns a short count;
      no data is lost.
  3/5 io_uring/rsrc: export io_check_coalesce_buffer
      prep for 5/5
  4/5 io_uring: don't vmap single page regions
      prep for 5/5
  5/5 io_uring/rsrc: don't coalesce folios that don't fit in a bvec
      6.12 caps a registered buffer at 1G, so only the offset is
      truncated: the IO goes to the wrong offset in the caller's
      own pinned folio.

Jens Axboe (2):
  io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL
    loop
  io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Pavel Begunkov (2):
  io_uring/rsrc: export io_check_coalesce_buffer
  io_uring: don't vmap single page regions

Tomás Senart (1):
  io_uring/net: recheck buffer exhaustion after bundled receives

 io_uring/kbuf.h   | 12 ++++++++++++
 io_uring/net.c    |  2 +-
 io_uring/rsrc.c   | 37 +++++++++++++++++++++----------------
 io_uring/rsrc.h   |  4 ++++
 io_uring/sqpoll.c |  6 ++++++
 5 files changed, 44 insertions(+), 17 deletions(-)

-- 
2.55.0

