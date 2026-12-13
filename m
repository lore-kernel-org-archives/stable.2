Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199403;
	b=4RTlQQr9A2M6GtjJtauSOLVBaGV9pDXKGqBM3cb8NsQrhvYuiCN15KPuJgojsrDnn8xl
	 NQxevnLYRkJ8O92MJAxZPjecQrcsNLu0SgSSTFwBIkXUmO5h0D1RMUeUao7wt9ad3y2zv
	 A8E0xElCpq7aaEGdhZX4cW3VT8HC5I0CzbtOGcy89VGAUDz/7W5fEzOLHWpOMkRAhxxln
	 56SACfz80OUMKe9JpJf/bFnSaymNe1vX0gc29DiuAaH2puNu+ApeyLTXArokW+sDLolyj
	 FhXpM5Saz+5N/mm03SPLgYRuerpE7A3lYeVZbPqTEq2jq52abb84FrDX5wAm0gs5t4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qeA1ulfZ24p/snykNCAI2Wh7mcQg2kpkdUUNcyxVuLA=;
	b=GJ5ExK6XmDamSo9WShUSS6jbPLUJBDYeqJU+Gbr4MpraYfVepOK2eS0y5C8vbNiCrOu/
	 aovl3IsM0bVkNtGL6z+4+fOX0kRY72D1Xan+0/7Tn1c6U7/6QnRacWA+3EPkogYwi05HW
	 JCnL3VgIv5VjXSPxOl6llq2s1dzO3k+5b41Vs0QoTzUoJmc6gdmYZHS/X4fZjS4BIoB6z
	 3101KNNcdqgZdJ7Pnjs4x7vV8M3XNjghKfUc6iPdS0BxwJvi6jHDgXQZtgQsXGnP5JUV1
	 0uBG0GIgtJGR02D7L38dgi9NuVL+x+4mzYJsUU7KxyXvtDi1cY0qlAfJPKwofjVXqZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qR2p9yN5;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0032606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0032606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qR2p9yN5
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-847ac7ccd85so2508512a34.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199401; x=1797804201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qeA1ulfZ24p/snykNCAI2Wh7mcQg2kpkdUUNcyxVuLA=;
        b=qR2p9yN5jzeFmCDqYTlM/ELwhoJrXq3AZ9qIyfB3nxQqXMgY6ha1geP/Nl2yYZZo+6
         6EqQgrf0eRvacc7AMHKdHrbZUnrEfbJ2usWmvqobeRXTb2AOYt/RJc0iGpSgbhHuyQKE
         k+dxfPoLUULqWZgbA9L+0hFfBQR3Q+2a30ikvKgHe4AvCCBjwD7yw1wti6OZP6ffpSgH
         b18rmetwxNqwTVtP96ssNMi8Y9SrY5X3UCFV7YnN/h20Z+AS98JaxLA5EzUlRogORx7k
         JCxocawor+BVDm+UATRe8tMsqdC3yI0sM2B31nietiQ5FYLz1u8iEYx/BFGmrvSjJRns
         uMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199401; x=1797804201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qeA1ulfZ24p/snykNCAI2Wh7mcQg2kpkdUUNcyxVuLA=;
        b=VJzgLswO3yjlVuDT1LTeocKLcZOdYxmG9FAcqFaly+M3ohWFnsiTqV011PuEkQcov/
         di3eWCP90q9pcgh7DfLSJqUJh6SVKVnUvnxKA2vJBZwF9S55joqx0HZ2fgRaLbRbQREB
         ew7lRNasvFcgKGAKw8L0Sm/JqAU6RHApR0OnKqtYnLniFnKgYRvA7oCrWyDs/ROMiPyd
         cMuNUa5Oytde68zm0PzIZH5MIDn5hersoLf3v7HZ8EyYNTzkKe+XkotF06MGFVKvIYVN
         oIdrSmOhLCgGv859LwhC+g6PLy2E+F6dmQ7V+vT7i1J2ISZNjUTMNomI/d2WBXrp/xxz
         Vnag==
X-Gm-Message-State: APuU4Z8pniAGyDeNdTq34qsgBT8vhwRCW9ASSIWPGMr2drRTR+F1uzTK
	cG7LTqsBp4BNhHEYZ9AvwjxdSx/MOHpXkznegb/bg1jgEyaOwa/h7xH/3uXseHkM4wJ0r6vAmSy
	uTl5QpGo=
X-Gm-Gg: AZFdTZeszvsg1igAk1+CslOQR1AEcGxpRJwB1/FmU5D6/MPfjHMO8vZMC9/Jqry2bpw
	e6L0dvBifew4yILbzwlHtgzRFpjO5LNTppiHsUNEtkRN00QzvrO0rSPGPUv2NmsdeovYq0VKH/T
	SNySAf8kbu65X9QB3JuTdRslWK+zqKXw+cXSocRALi8zTV8LYMlOiqbjXTzgY4L5ljKzJ1MRExq
	SBWUQ685NUgXTBovfAxnhVmHF3ks+PK6SxCGA0K59zGorc8frjmCm25U2AtgyKNxPZKlIeqkUF5
	DnlWNVbuCjERqiVO/P5GuhBkpMcascePZCXgMzNam8gc6U+FbN1iraSlJM8Y/sLbmwhz472w45X
	8VJg1SRSE3Xd3JtZetTs3rqrpq7B49+7hizwsqHXHUaPuek2+sWW80eLR7elHC5hX3EmB8MzffD
	8wuFSasoguspf5XrW+XFs89V5Nfu5lswEHbTPYmplnKHYNevf7/CQs1WYo2UWNjHAYyGOUPb55o
	XAwfxFHWkx5Q5LOiVqzXrdDZPJn9BEmFSW5s5BizUu667iikGo0KLcsd1bzvi5z6yMzt2IHJsBP
	jxSdaMMrL1OuUTY7+Nvv6mI7XvpNUFCzdH3kgkkPc9kV99Pm1jLy3nPyG7k70zTOLb6YbNJHkto
	rMtPbphrXeWT3U+BVXwI0bUwFwhby7tawocV1
X-Received: by 2002:a05:6808:c3ec:b0:539:4d53:170e with SMTP id 5614622812f47-57fea1b1934mr6577933b6e.43.1797199401542;
        Sun, 13 Dec 2026 14:03:21 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71b0e78sm4156998b6e.11.2026.12.13.14.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 0/1] io_uring fixes for 6.1-stable
Date: Sun, 13 Dec 2026 22:03:17 +0000
Message-ID: <20261213220318.2619562-1-axboe@kernel.dk>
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

Here is 1 io_uring fix for 6.1-stable. It went to Linus in
io_uring-7.4-20261210, merge commit f6e920828dab ("Merge tag
'io_uring-7.4-20261210' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The patch applies on top of v6.1.194 plus queue-6.1 at stable-queue
commit 9b23eebc5a2d. It also applies to v6.1.194 alone.

The patch needed no changes, it is the upstream commit as it is.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
in KVM guests with PROVE_LOCKING on two kernels: v6.1.194, and v6.1.194
plus this patch and the io_uring patches in queue-6.1, except
"io_uring/io-wq: apply the current cpuset to new workers", which the
tested tree did not have. The patched kernel fails exactly the tests
that v6.1.194 fails (napi-test times out; cancel-fd-userdata,
io-wq-unused-exit, poll, poll-mshot-wake, send-zerocopy and timestamp
fail), all from the test environment. No WARNING, BUG, lockdep or KASAN
report in dmesg on either kernel. io_uring/ builds without warnings on
v6.1.194 plus all of queue-6.1 plus this patch.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
  1/1 io_uring/sqpoll: report an RCU Tasks quiescent state from
      the SQPOLL loop

Jens Axboe (1):
  io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL
    loop

 io_uring/sqpoll.c | 6 ++++++
 1 file changed, 6 insertions(+)

-- 
2.55.0

