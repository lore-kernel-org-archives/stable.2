Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255002;
	b=RK9STzYWFmYO5bDsDSu4Tw1Kxu52P2wzpgS3Fty2bYP7MIVpN14J9lR5++TGrCjzSTCL
	 DowTHBejrDT69zJi/AHgRqV+OIyqhRPFa4+E2UlsUUZubo79Usjq3bZrh1+6Ok0rYtkBD
	 5UkuAtVPraQNiUpRt8z4bhjXBY4jSlcftOF4GlsYHVTME2vuhX7+dCM+QqY7OXJJ0g1vE
	 +Mq8FK2WzbEGFBaEPj45dT5NKDTOVz/ulBeuQW+zbvygs1EvJ7QkITgWczVqP2PzAJMfy
	 kODmRrWoz3XO2kXyy5LsN7mN3ub9c22Trr4vIxcc1idYuiozwdf4CriFyQzNU7YlpQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m9Z6kkk1Fa2rE7Gz6UeHZcDiKRzeH80Ib8O0+pN8YAI=;
	b=HmhJfmQZ8CBn+x31Sxww3ZOYMhfte34sA2HJcecs0YFRh2Fu3ClCmFWDJKKuig9UK6cw
	 4X/stCkiffqro/x/08j3YJgEVVQ4DMta2hZbY0ivE7h/EzzUrknP5ajb8R3pd9EGiy6Mh
	 AVbERa67CEEh3lPu9jVmOEyfwwEk5wq82LDsr4oE36MOwC+Q69XbKP19e9938yNODdHj9
	 X/A1xaCvACRCr0IAYjFIVdlRQ0Alp582SUIzBXRby1vDeWIE/5dVVVu48E0+octt/lpdd
	 LJVWkKcMgqW66GGHfLmTu9jimPVdn1AFKudabOgxaFDgtsuhUguKizDn4dIn0e0VlhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Jryfp9ud;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23230606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23230606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Jryfp9ud
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86667bee4d4so2232377a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255001; x=1798859801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m9Z6kkk1Fa2rE7Gz6UeHZcDiKRzeH80Ib8O0+pN8YAI=;
        b=Jryfp9udJYAf/y2gEjQZB2LnYaYioZZDkMYcFTD2+7fT/Mefz4nmlf5QXNDv0c7K+b
         u/XHaiCsoQjs9Qjys3o6Ax8AYrFWmVfBrwnV6O/0xGFCmRoKWbSDIiVcncQXqJoO5/zJ
         /tRYKyUKAw8DR3tLQujD/bqSFPJX1JsI2R/K+6E7CgBNawB1UC2y8BrVRm3q6ed2kxGn
         tAv+RrBiIhd9s4S5DZrnF8qVER2te7cdqZ+7sKYf3Fs60nIV9x6B5Mtb5sjHIBZyo/sC
         EV5SJbDR4W6bXiv7sdyd6f1SA0COzYJvSn7QHeqz5N98W0fWECAVfndtt2edO45A5oNx
         Thxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255001; x=1798859801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9Z6kkk1Fa2rE7Gz6UeHZcDiKRzeH80Ib8O0+pN8YAI=;
        b=nMlcYAZYw1QmUtSPg0GS2fLnyUBOI9BruezM13qX1E2opIBSCuTdsTFm9LgVmKMy4Y
         t5LbcZXuhXsRJA+oY9wcTxNzb8v93d1V+RxR1553wSehKHdDMMpz6/x+B3SfZnAM12ts
         D22imTKmaVNQ0Tx8VVcKPKvBlRaOTqYfqywc6qyc7+qHcXw0wtRf8LAX0YILkh1gAN7F
         qbhgOC3C37XVDLwx1zjCAvCBdWhmJ3IdGoPNifjGY5FBAAJnYIUEQD+xutwMucy2n6yc
         aZ6PKGJD/Bz1CwKfwMRo/07wcYbNiSFXBczmJPXCBLq7Nj37NCQV5+2ncb/I+s2ZP5sl
         n25A==
X-Gm-Message-State: AB4q+uFEF+I0L5C7Jn3PMJdH60Oxb+E6rqZF9Xdhqsbn5T60twlXu2S1
	/3k91Sr423VcGVV4KLG+A3mLFNpwdv8pCoFlcG1OgVRBEpsAE9n9A/DYGFLUG/R7kN/BMbYKtvA
	4z0LWrl4=
X-Gm-Gg: AZFdTZc18GOCfHI8k4JpRaXqPoJ3q8kqQ3ajaWhC4PHnfWzeXMJUVJFAUABv8PiL1Nv
	egb+CrxnZ2kGjzKwwb04ANsSdIz1awTrDtG5A21C1PE12UIzJcl7YfHR/bPcdscowzGtwphlZr8
	fKzclTjV8oiGcZoIEIJpDqRqJUDo0aIlJRCxbnyaequ+g6LyuABGFhpKwq4o2j8QZGgEiRqA6SB
	M6NbD99IKOwVEAj2ni9NYd1BDad5qH4bHqO4dxxhVk8JJ754qPOwZ23zW1tV3+17xBQzf4MMtiT
	pZqrLywlE+07ZQmCEdtVjXFm5DnLP3JBekdw6Xv8n2q/Cz9ScbVsVx+g/8hqtoaUVAbyzE3ve75
	NN8WuNM7R/M3xqL0OKbCgTusGs9UwdNoUkKrQ1Q/ELC2fUsm/ambQUf7yhzd25wNMOuwxNT3AGm
	TK2iyUx6Z9f2aheoAodpgbB2usBEYRtBJi8XB84lzxd61M6fQyq4P5p6wO9oTm7P0c+XmM5mQtH
	B9UU+z/xVPvUhaQ+KvJU3BYicZbrwcC6Wf0SMv3sql5hFyrrmBP8NfX7y4FyPJnJTjiuzstfnM6
	PjAM+Ac3D8MYi4cf7zbRnviz/sHZrNCwCsecVQkoDTiZIst9DrGanPKu2bWqWQ/D6dnxHZYkEQc
	BSNssZGU3kv65VnxDSy4p8g2k6XU672MpChcneVXC4wRJE5LUpd+KrSgyMQ==
X-Received: by 2002:a05:6808:1b93:b0:574:524d:f24b with SMTP id 5614622812f47-5899d7b4002mr12510288b6e.11.1798255001178;
        Fri, 25 Dec 2026 19:16:41 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm15222319b6e.11.2026.12.25.19.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 0/4] io_uring fixes for 6.6-stable
Date: Sat, 26 Dec 2026 03:16:34 +0000
Message-ID: <20261226031638.3146773-1-axboe@kernel.dk>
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

Here are 4 io_uring patches for 6.6-stable. They all went to Linus in
the 7.5 merge window pull, for-7.5/io_uring-20261221, merge commit
902b6b938e50 ("Merge tag 'for-7.5/io_uring-20261221' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v6.6.166 plus queue-6.6 at stable-queue
commit c658a41e171a. It also applies to v6.6.166 alone.

Patches 2, 3 and 4 needed changes for 6.6; the [axboe: ...] note at the
end of each says what was changed. The other patches are the upstream
commits as they are.

Testing: the liburing test suite (liburing-2.16-rc1-34-geda5038d) was
run in KVM guests with PROVE_LOCKING on two kernels: v6.6.166, and
v6.6.166 plus these patches and four more io_uring patches that will
follow later. The patched kernel fails only tests that v6.6.166 fails
too (napi-test times out; io-wq-unused-exit, send-zerocopy and timestamp
fail), all from the test environment. v6.6.166 also fails
accept-cancel-wake and recv-msgall-seqpacket; the patched kernel passes
them. No WARNING, BUG, lockdep or KASAN report in dmesg on either
kernel. io_uring/ builds without warnings on v6.6.166 plus queue-6.6
plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/4 io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
      CPU hotplug changes the affinity of the task's own io-wq workers.
      The cpuset is still applied to every new worker.
  2/4 io_uring/net: restore msg_controllen on compat sendmsg retry
      A retried compat sendmsg fails with -EINVAL. The cmsg conversion
      only reads the caller's own memory.
  3/4 io_uring/memmap: give ring mappings the kernel's cache colour
      The rings don't work on CPUs with aliasing data caches. A
      functional bug in the caller's own ring mapping.
  4/4 io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
      Records are merged or cut short in the caller's own receive, or
      the request waits for one more record.

Colton Pawielski (1):
  io_uring/memmap: give ring mappings the kernel's cache colour

Hang Zhengyang (2):
  io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
  io_uring/net: restore msg_controllen on compat sendmsg retry

Samridh (1):
  io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET

 io_uring/io-wq.c    | 68 ---------------------------------------------
 io_uring/io_uring.c |  3 +-
 io_uring/net.c      | 25 +++++++++++++++--
 3 files changed, 24 insertions(+), 72 deletions(-)

-- 
2.55.0

