Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199424;
	b=uZQsVKIo9bO2NfQ/LEfApkDRAXmDPbJ7r3ka0rRi9RzuJJe3BkbMpm+tI/8TiPkRbIYR
	 tcHd54xxCJwcQus9JKOZ7DK1H/hr8ivFtZjOrmEMSfrOW33CUFDmMRgFY8ymAiybVTuGc
	 PXW7h+9E9DwGzNln224dJXzBx8I2L/jgxu2FK3xJlVNBg6LEveegD29mfOH8X2rZLg7DY
	 i5Iwb84AHf+1u/WTrVtdd1DOsvxLAdBMmqljzO/5x5h99qiqBJCIrpENiBKZrwUKK8Lt4
	 hjXxnqdyck8NdEteuzrtYRq+YEzE0oJVUE/R5cwiQSdtfRJ3Al7fsCYSo0qQU6k0yjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wHqZGQff2K0JbjXt5jG2PO7fdPmlhrLQWdr8gZjtpd8=;
	b=LgaC5XhQqKdhAtqdkKzk4/J4/JotJrlKU9QmAQTaDv7Pbkv49S+ZxElXmkYCcs0KdMsm
	 u3gfNs2Z63HI5aOG4sTIRbMHcsk3YBrfSaqyPgBgsby9CDKwBwQbC8yd06L/ZeHyijwpN
	 RYakMPoTjozOA+viFq+Pp40wklNzdVpD4yTUBY9cOtsAm5vh74LUiKFxmVaRrCFAI2EeK
	 wpIxd/oV0QXsiw2Ln5JESznQC6r0Mhj9pJTLD0GgZHUhTYEzIvcXJawfxGVytWChFBGKc
	 xMK+vHVye3kNvDDUJ6v7NXbbjLEHbNGFUBxU9pMVclW9w7boi+jOmOOBUj29SvgPkYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PP5PYrsW;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059C6606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 059C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PP5PYrsW
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-57728d859e9so1730752b6e.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199423; x=1797804223; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wHqZGQff2K0JbjXt5jG2PO7fdPmlhrLQWdr8gZjtpd8=;
        b=PP5PYrsW5OkkVAxgd+2KBHHdHjlnixakzm36JRtVNvK9tbRn1cHIbTw1QC04bWfwDy
         rirPSU2KezQBXJVdjEvJnp8EURKWy66CJkBx9jGwP4V9P+fivHcaJyyP6G57uMMCXFzy
         dksFklH6JZYFm2SGSItrriFA3ibNblxa722c+eYa0RqTzSht0xaAFMDHJdQAT28LfX+y
         P9TN3V9D4e3E7C00UV1FpTmoN+bb73DD9hIDjVH4gdt4KjSlV+bavS7gjrKmxURdjO4W
         CzrP8BRqCtoX/zzOlmhm6qcpLfWQ4MCRk7F6hlkSfQBkNRGpjrt5TRsZN4LHxw36HqaY
         kINw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199423; x=1797804223;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wHqZGQff2K0JbjXt5jG2PO7fdPmlhrLQWdr8gZjtpd8=;
        b=VMWdyA0nALpsBfFkZMdlukl5TGp/fi2PDYaQsWbsW+ilDHvTTp4PXyMrYmRE0rHVT+
         rZHz+pZXPK1Amqn0WCW45hU8SwKkIZaIz6fi+uOha6Hm3bEPPB+jAbPhQ1U7Uil3WgdL
         gVAF+ZcYbyY6xoMSqkxVw09ZWOF1neXfmtD4b/2zhp6OjplVjU4RvWOKEgDlTXuG5nU1
         a9LzLuTOzvMBX3QuNC/sv2/aZLpS3796SlK6Y+Zj4AkG6iZxhK5Ic5agzyahtKIpFvhb
         G3tLURBnouBtw4b1GutWzdJzpIobyb+l9gov1rKqFbwOf+q5lsQFYMjYyRg1LRt8Gs/j
         46wA==
X-Gm-Message-State: APuU4Z+ajGKThtXsuJ38GSVwjDPEazswpbVfEEKYGkREmp1Jb7He/Dg/
	x5WxllyA2C9MoWga1apfEojYHu/FVQ86hh3El4sy3tQgKQ+Yo7yMQ4slKTmnT69MHvzF4YVQvfj
	xTu7mpXo=
X-Gm-Gg: AZFdTZdOn1wTgaQR5ICj0BqCF13YSiABNdD4fgAQltcIEgraoc4iIwihm3rilEPBTc3
	9Rr5sELgDF53xmcHdlnBNKp2mPGcOVAMH5Dw8VGjsmnkkm1Atj+fpzX0OYSwt8tU2Y9zfXuZfwR
	KiV6izOM57RJfsz3+aXj6u1nGUvb+vuAkYVy+EoPXnsMgcviOR8nOPzdGy5JKXqhe29NMZnG7So
	fmm9d4RpellZ7KZAqAUE8JlytEAwW66AYxQE4rcpFHB/JwXsSw18meXFt8+67YRFpTxNY3156th
	GrJAYqOz87JLJHJxwlU7URYNdV3E3FvxJyHWkk3zKmaUFZeL5Z7HppuabR64/51X8VBpkT2wG3t
	S7mhF5sYQUY+bJ89uHhe8JOMA4wfz9yYr7UtQcOyOtL3jMmrTQnHgT6Lh6UqgAgDvdn44tr5lK1
	y1rvEdYqMU2x7FaO2y5e6COqOM/wHrolCXIihf8G7v7UN8V1fn8nd05NEqRoUsUENQjxpP6Hi6Y
	hAGP9x+0QeW5oQo3/xjAf5rP/AEj3ibqQyLXrmuzkZsOzvAWPyL9oOt1Pf/rlEBLwAXeU6plt1g
	BrZdQ+R/lICPOeE6wZ0hRFWEm8LhqkAUbkNrUXshjVz1GHX2rb1TpbK6KmsNZ9D658gx5bpG06O
	0dJnZE+HfKLdthe9v0ZaD1+tMt71Ogx85FfhD
X-Received: by 2002:a05:6808:1a28:b0:567:e971:200c with SMTP id 5614622812f47-57fedc790c0mr5995747b6e.41.1797199423062;
        Sun, 13 Dec 2026 14:03:43 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7137f67sm4774028b6e.9.2026.12.13.14.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 0/3] io_uring fixes for 6.18-stable
Date: Sun, 13 Dec 2026 22:03:38 +0000
Message-ID: <20261213220341.2620734-1-axboe@kernel.dk>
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

Here are 3 io_uring fixes for 6.18-stable. They went to Linus in
io_uring-7.4-20261210, merge commit f6e920828dab ("Merge tag
'io_uring-7.4-20261210' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v6.18.67 plus queue-6.18 at stable-queue
commit 9b23eebc5a2d. It also applies to v6.18.67 alone.

No patch needed changes, they are the upstream commits as they are.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
in KVM guests with PROVE_LOCKING on two kernels: v6.18.67, and v6.18.67
plus the io_uring patches in queue-6.18 and these. The patched kernel
fails exactly the tests that v6.18.67 fails (napi-test times out;
buf-ring, read-mshot, read-mshot-fuse, recv-mshot-limit, ringbuf-read,
send-zerocopy, timestamp, vec-regbuf and waitid fail), all from the test
environment. No WARNING, BUG, lockdep or KASAN report in dmesg on either
kernel. io_uring/ builds without warnings on v6.18.67 plus queue-6.18
plus this series.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
  1/3 io_uring/sqpoll: report an RCU Tasks quiescent state from
      the SQPOLL loop

Should not get a CVE:
  2/3 io_uring/net: recheck buffer exhaustion after bundled receives
      The caller's own receive ends early or returns a short count;
      no data is lost.
  3/3 io_uring/rsrc: don't coalesce folios that don't fit in a bvec
      6.18 caps a registered buffer at 1G, so only the offset is
      truncated: the IO goes to the wrong offset in the caller's
      own pinned folio.

Jens Axboe (2):
  io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL
    loop
  io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Tomás Senart (1):
  io_uring/net: recheck buffer exhaustion after bundled receives

 io_uring/kbuf.h   | 12 ++++++++++++
 io_uring/net.c    |  2 +-
 io_uring/rsrc.c   | 10 ++++++++--
 io_uring/sqpoll.c |  6 ++++++
 4 files changed, 27 insertions(+), 3 deletions(-)

-- 
2.55.0

