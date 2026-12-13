Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199432;
	b=ZA8R9IKB0h4tLuJWvn0f7c3qfLUP/D3WYe9N/ZPfJqqQ/Bd6fZ8vNLxCWbiIHV7Uvw/B
	 cE/5MWNeRuAENOzjd7qYvEJrKUZJhO2/E8l1qFLAo3gcpoBetjdyVEX+DG+ERHHCvT4UO
	 bzXq8JSt6bN1oR4cPrPlduDpTzvUCNroud1vTMGMZWX+0WTwxEbHIyRI4w9BX+C+oRQPz
	 VCeUyh2KuDrnnt68tOwC5lMx2/5FLLQDetfpMr5x+7aluJsIlbyuevbxnT9m5mR2I7OwM
	 fOa5b1gO2VzkjoH0P3YsMNXWA0WMusZUh7XwnBV+2FpeO6ogxspQxkGlCKYfgsJY7hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dAaRRQ5f3uZ3kBaT6AToVMqYnQlJXHAytnM1ZrQfccg=;
	b=zNdZrpcJuVkEVcvIqB6p+Vv78Np59Uz/TUSiDECm5xP3fozWbeyj3QOLQIXZfRBnYd7e
	 tKzuoiXdJ+ZQpkSCpdYhZ7Rd9rSeAb75bJYHK6Hhmfe5TC+VN7AkJOWKpDoMAlWC/8lf4
	 p8KKLxDH+pk6amhgwutMqbjXlrWE5cTIKDWGRtgbm013X+iHpH+zMXpsYZJuypIsNXnqK
	 0jmqdQ3cIXYkVo8k7ddwKJKxxdCkNFkdD0OdkMZ9CcsxGYvGfG2VUasZ0kolQGbe0eJ/A
	 WEi4zZBWzpJmPzOMLwuUVuoUPLSkusm0jpYyN4gxTIX2LUb7rEm1mu+zoz7GYvRMmvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=b7jRdgaf;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07575606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07575606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=b7jRdgaf
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4d198f1a591so3320888b6e.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199431; x=1797804231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dAaRRQ5f3uZ3kBaT6AToVMqYnQlJXHAytnM1ZrQfccg=;
        b=b7jRdgafK6o/AM8xdoFG+0+M5rAbxtR2xPgXpzKxVg0tDsaVQfNx+tqgRvps0yNhU+
         EBRUmcbcIPsGCJd9ECkrh2bXherXQuWQV5dOJxo9XTkduq2wwxYzboYrYciLSUmqMBef
         gUn/bhD7dc+qd7u8LqfnQctElJJGL9/TyvOi4oP+DM24Awud63aqLdOMTHNpOtItEWt0
         bTiet4vKXJl0509JBCiAk2JmHqK409SuGB6sYsdWq7xjpZcJ8yTIIos1GB+gjDBjYUHO
         gHGrYzNPk80/nLk0tADTxi5fIQXRjd7XPsH08I3mSbEIsxPNHugnSt1pySWvT3lL78V7
         NBAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199431; x=1797804231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dAaRRQ5f3uZ3kBaT6AToVMqYnQlJXHAytnM1ZrQfccg=;
        b=cxZqD0sxkfgFz6C1IIZHLymuNhHbcVEzFuYHTkhXKtG1DnuLFGHCmgNgZJxAWrj+lM
         jxsAHfVu3Rg/m8AST3p3Esi248DAwC3Ue3rSBwbbgepMQdxNhUJ3rD+8srYvGpSew0Jv
         88Cz90obhTXPF7z03w3JB2LLIgE9G8FusWZjuH68UTYwcJp3Lz9//mAFTjtdDNkfS6vx
         snl88e8obn6wt3xBUGfYY7kX1FjzNKiC2Tb58b5YCciYtmGV+P1fZFaRvvMpxpF6rmAQ
         GdbH7dmsBS4ndh+nbj4+cykpjiHOuHOKMAnE+gihM1wSGhxUqk/Dk59jogNiK6tXqAZf
         lYOA==
X-Gm-Message-State: APuU4Z8iWheIKSoj+0gI/AzgIR0PLCkOKLhiZpTjsg/RRtqIY21OH8Rd
	XDN00+4NYqDvbVs2tZ4JDnNHr2bUlM/C9q+Ch03n6aF8sfe4rlCFqVHyr6iq223JTIYK5XRmQoX
	jNf7ispY=
X-Gm-Gg: AZFdTZfTTiY4WS1x+TAv8UJ+RiAeQBdYgmhgv2qZJR1wOSuPjKy8U1OGHZ1f0irfqQk
	rPav7fR/hixzqiXT98Gzbm/0ENg/y7k056QkLJuLmGh72g8JoZ8RSgpy22l3gSDDDbEIGv4X2Kd
	0Lwi3DgFmUmPDP7R1Av/2YTGDel8UiqBdxdvIdM5CabCVuC0NwSrcNwdxJZPUPrZcPIAUO00cD3
	w6nj4AzfSSMmrYkReUfwtYPEC4zA+f5LbPFYcxjfb80sWZlRpHubAX9IIBwT7KYl0A4iZq/vafK
	Mh8HfX76vTV5FqMdky/qHT/cfbHhmbT7G9S8frYZLgBSoVxiF+yUO6teS9ZUEkXDjn1UTHRwc+F
	rw7d5oy6K8Wrm0Z+ErJmBHnWFBFG2NwO9dfA+iDQGJgGL9yIPcnqztMUu19Z4wjIibJhoVAitJW
	fMA5oqso+zyVl2ER0xwAZ1yRiMAxD0i8fSSl4g8MbOytgRVVQtfD7uhrRE/o1w1IvlV/lAbm1dI
	drpXbQEw1pfE3FPkkBnQW9Hl6Qqa6IUDwUMzz18LjXJBCtbIsHT2ioui+h8OaN/tL0NuOf3Mvct
	M/X4IDL04t3+1xZj0/9oDEPBGjPcthVYCzhVZ2D29xkLBNQ22DqwF8VMhFwqZ+WQ34l2JHb/H9q
	+65hGqNJ2J1dJAHoiH6ra17hpfPLwVqGDftJk
X-Received: by 2002:a05:6808:2220:b0:55c:844:9904 with SMTP id 5614622812f47-57fe99c3a6cmr6514211b6e.17.1797199430993;
        Sun, 13 Dec 2026 14:03:50 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe712f71esm4293822b6e.8.2026.12.13.14.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:50 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 0/1] io_uring fixes for 6.6-stable
Date: Sun, 13 Dec 2026 22:03:47 +0000
Message-ID: <20261213220348.2621347-1-axboe@kernel.dk>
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

Here is 1 io_uring fix for 6.6-stable. It went to Linus in
io_uring-7.4-20261210, merge commit f6e920828dab ("Merge tag
'io_uring-7.4-20261210' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The patch applies on top of v6.6.164 plus queue-6.6 at stable-queue
commit 9b23eebc5a2d. It also applies to v6.6.164 alone.

The patch needed no changes, it is the upstream commit as it is.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
in KVM guests with PROVE_LOCKING on two kernels: v6.6.164, and v6.6.164
plus the io_uring patches in queue-6.6 and this one. The patched kernel
fails exactly the tests that v6.6.164 fails (napi-test times out;
io-wq-unused-exit, send-zerocopy and timestamp fail), all from the test
environment. No WARNING, BUG, lockdep or KASAN report in dmesg on either
kernel. io_uring/ builds without warnings on v6.6.164 plus queue-6.6
plus this patch.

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

