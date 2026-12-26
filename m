Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255019;
	b=oTww5iRd7T7I+b2AfkMNhuW4CnQGgw8dvt+9RKyj6pnDaG2rCvjEgSt6YtCWnH6pQm5P
	 Uqrew4LiMcSmQgV1Ufvt0ccH9msAN1cCz16dnn5wKXRZTufGmmzt7rrFrKlsoQzBq/tkH
	 CD8yToyG1XY0/tFntLZot63EJ8sBpYyGEMndaX7vFtSKznTfQT3R75S9yJsZZ6ptXlTQu
	 sFyCutW3StTp2okkYiKXc29oHP/Ov+5AtT+tU4mdejTO+fl8uGcpycttgx8RQzgfvU1U0
	 TJ+Uj34A8qsguqQymnoB5UJddWkenJ/owWtXHGbASg6yVvI69zQWGUAyY6g/saubHjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=puYIa7CruT2SuXzk0rkoc3aFeRafdCd1OIgzh9ScDNI=;
	b=Pm6CzdyfvG5RqoN6Rzg6s7dFpNbfi5lPZkVqxttTaUA1x/+TyzIDf/dltJV8i3DylOaC
	 jINYnib+w55q7eWdvdfqqrs8WxTskETkNqm4I11cc0ky+X8EQ+CXw0k9gnpJ3whq6p55+
	 WK4TpwsZlGYxbQICH+LZasfgftsyCg1oBRiSj0e+VJ0vALdPtmz3rCJhQZFKKT92VmwHw
	 zt9GL5KaBb3ya+zMfk2lzDYhOJksdbwUBfnqEhh4lXMKl98BTzyx2PKACgSHqmur+/gbb
	 gi3fu2KFe67ct728Vm5pWGCtkRoeM9L6HVDfUMX2SGnOOnzUAmvFS+X9yUFlB7v8hRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tVd9pILb;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 706BA606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 706BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tVd9pILb
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-866744e30b7so2386425a34.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255018; x=1798859818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=puYIa7CruT2SuXzk0rkoc3aFeRafdCd1OIgzh9ScDNI=;
        b=tVd9pILbmFJeQOQcc/DLpgdRlrmpzyByxXVQV3AubdLyqLFdDmKVWMLqqdbTV01g8+
         UECTAOZygHuLCTXRy64PhU3VmCpC/D1Qg+UDDz8YkFh5EG2kTbf0IHmqCfp0+HKyPDtc
         PXVfyRq0VpJTDDG457l+e5j2wg6Nbg6c2SXe7/xKMYOzHEDF0EnCs0Y4Z1pTR31FA9nU
         23xVXF+qJygDFIwciE2C7fbOnPT5v6pYXcqNDMcJFxqijNxpH7yIXcOqzbJ4pnsxbjfF
         qasGPv0qaIg7yOnHCU7eZRJyz/PF/VA7n3rhJt0idxbipZ4lKcSFRgqyrPyS98f1z8ok
         SSSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255018; x=1798859818;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=puYIa7CruT2SuXzk0rkoc3aFeRafdCd1OIgzh9ScDNI=;
        b=UWSOX359rVr3Oa7tK4l9Jwd8D/GSOYhagcKBT1ldxu4m27JXUFkVFDDbSV+NOO6k2f
         EOgrsOcwqRGN/stkast88LWA3p/TtO4XOQNFvtVRy/qFP6ARtI8UXX7cE02nF2yDsXie
         UrZQYyvPfE/Yav9uW6EtctoFoDHONJgWkfC2h91EDbepwBSQhbcF45ZAL3TnSqtyhxcZ
         oXuO6IluvUMD/JSY3ry72pUEajmg6w3maHQk/p9pcZCFh91alQJ4wG7UVYYeI7KmU71R
         FHASdLCNfH6tu+7iz4SYtY+61rLnVlnM/2pLZxV97R+V8axeK8vEDBRPfS5mJqj4kAKJ
         cKAw==
X-Gm-Message-State: AB4q+uGpiC6SfAPQEXnEBQoXyRMRVA7+qWxrQ7zH55rYpMb9jzmxaBM2
	rQHJrYjJSshauSjKPbVaYyAcd3Zy7MFtH4YEsEsZKZPYQziRG6l6blkT++fNUb9b5Aq2rOiFJZ4
	w3JPeBX8=
X-Gm-Gg: AZFdTZcfpYUaAKJgOXEA2B9AaLlFNbmgDWBjhruGBIjzbisassePBzsO/ZdeJoyTJxD
	U7Ev4khSOxSGDCgygGxZfDxKHuR6EDbIA42hKNDch4+BY9ew3EJbjwOsqNn/Z4GbY59uo+3b/ao
	c8eolYvmyg0LQK0kkYl2vgZs3v923kYIQrSk2fPsa0GUlHINxGz9yjbB0mjI8YRn/x0p5SmU2rb
	Fz/4u7YzJDCDjdrj+6ux8NIdhyale9NQPXvsslExWHEl8DBvi5SYWtDsz6CNn2bNIO+KhsmtCtG
	m9U9Bp+vTLoAJpLBcyC3VfAZ9KAjAm3T1XX+TieYTierpR43oHen9QrZKS9x1helHnQVFPkWLux
	Vg2PLPGcMcdqYl2Ldvsz6uiPynJNwe8LNKvd4zP0uOtsQDrWFzE7rP4Q33NlZ0+aCZ6Hyt9Gd89
	2zL7NPoRVQR++cnbLkO4b6xZiFAxvpRSzYqOQ9GrqxveHXk2wMw7oEfOfYNVqU2Edx6wZFcs02w
	5LBE7BsmdgJxCBrAuCiCgt7hn/10x/ZJPPKCh0kWvK27lU8r5N8vf5V7RZzU2Rg7vBj+vKGUidi
	A5f9+FwYGVFC5yfkaxIbxdHX1SXLGUDTYcfHmZJd6qB3z7gj6vkc1VXQLcMHSfSpA5mw/FL6Yvm
	TTFGU0Vhb/DslWIbz0MEpiOzkU0bn4GSvbLC6z62r1dkw2K8taBCHDG3Zcg==
X-Received: by 2002:a05:6808:1905:b0:57f:446f:836d with SMTP id 5614622812f47-589a2d3c51bmr11111857b6e.27.1798255018394;
        Fri, 25 Dec 2026 19:16:58 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cacf9dsm15522647b6e.4.2026.12.25.19.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:57 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 0/3] io_uring fixes for 6.1-stable
Date: Sat, 26 Dec 2026 03:16:47 +0000
Message-ID: <20261226031650.3147419-1-axboe@kernel.dk>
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

Here are 3 io_uring patches for 6.1-stable. They all went to Linus in
the 7.5 merge window pull, for-7.5/io_uring-20261221, merge commit
902b6b938e50 ("Merge tag 'for-7.5/io_uring-20261221' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v6.1.196 plus queue-6.1 at stable-queue
commit c658a41e171a. It also applies to v6.1.196 alone.

Patches 1, 2 and 3 needed changes for 6.1; the [axboe: ...] note at the
end of each says what was changed.

Testing: the liburing test suite (liburing-2.16-rc1-34-geda5038d) was
run in KVM guests with PROVE_LOCKING on two kernels: v6.1.196, and
v6.1.196 plus these patches and two more io_uring fixes that are not in
Linus's tree yet. The patched kernel fails only tests that v6.1.196
fails too (napi-test times out; cancel-fd-userdata, io-wq-unused-exit,
poll, poll-mshot-wake, send-zerocopy and timestamp fail), all from the
test environment. v6.1.196 also fails accept-cancel-wake and
recv-msgall-seqpacket; the patched kernel passes them. No WARNING, BUG,
lockdep or KASAN report in dmesg on either kernel. io_uring/ builds
without warnings on v6.1.196 plus queue-6.1 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/3 io_uring/net: restore msg_controllen on compat sendmsg retry
      A retried compat sendmsg fails with -EINVAL. The cmsg conversion
      only reads the caller's own memory.
  2/3 io_uring/memmap: give ring mappings the kernel's cache colour
      The rings don't work on CPUs with aliasing data caches. A
      functional bug in the caller's own ring mapping.
  3/3 io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
      Records are merged or cut short in the caller's own receive, or
      the request waits for one more record.

Colton Pawielski (1):
  io_uring/memmap: give ring mappings the kernel's cache colour

Hang Zhengyang (1):
  io_uring/net: restore msg_controllen on compat sendmsg retry

Samridh (1):
  io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET

 io_uring/io_uring.c |  3 +--
 io_uring/net.c      | 25 +++++++++++++++++++++++--
 2 files changed, 24 insertions(+), 4 deletions(-)

-- 
2.55.0

