Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702240;
	b=Q3aTn3o8U+sLB28U6cL+t8j5q9YQhInzNIUpEuYCQZ4ldguytVToTqM9TU671YRq3JRI
	 Gr777Gn0gHDzJNP6eog+1j6YgBHj5BSlJ96/2pXoHZCmgrbj3lXwEdzrGhKk8AiwQwc32
	 oq035YsphVHr/yyX3YxaYyKZf/OjoXA8EKWpf+J9WS2NZjdSl5GGgfhmQf1+fRs+2Hq/e
	 d78AJjZN29nitM2NwjgK7UHYE/yJ71Tv9yMJa0E/HXDlLz00lndh+T+Mnn1EeYECkgtED
	 DUEFxo0193/cD2QLFnuktZsye8m3z2r65W1dHGMxt5jUXN5XMpE4mWetS0ugHEzcWCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tk9g47olsWQ0KIRIeNMYGHlCkrXRXoi0gd37v4YX4Bk=;
	b=3i7PdQWIXWDg+pJINQHIvtcWBTNKuPnnJ9jrINSoYUXoEk6cSVz3MJajckrEX1ekAt/3
	 lQ8AGUqMtvyjdvNOTGJ5uI2oTEA+rkvU+L8fOI6eNvDd7QlHMYvklM0EtW5hRAr4yVomG
	 +1w3SWef/NrgMD16iMlmb9uRymvNHlwt0p70tGHQfm8eT4GuqbY6+dH10m+UC5JPmi9jK
	 rsRveG4sEUL7qCl5q+LCnZa/Y7k9bJQYM+VAvyhLSA60QfWtT+5qsb8I07jVdg1gpHNob
	 n5QBq0iJtybSNcTvOsApKa1FdCMpxQ9lm2Al2F6wiMoB1z9QCb7hN98LD0LonCA9z2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nC9ucEOF;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E56606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E56606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nC9ucEOF
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b035644debso28243011fa.3
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:43:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702238; x=1798307038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tk9g47olsWQ0KIRIeNMYGHlCkrXRXoi0gd37v4YX4Bk=;
        b=nC9ucEOFn93x3+4tr27dB+AFF1u23Fe5uY8UChhnwCjh3dVhhB7pQxzJl0F/O7ca1X
         aA7Ux17R7VlmPXGH/KxXy0OAnK7WYwzwUgm/rDbGQrpc7j3lprLnLZl3Wzll7MuobYLu
         xfVuPok8IHVeFi8WR/jROJn8cVryKE82p+M+tgS+rOqD+zEE+VGWBmIU/kBAIuM8fkQG
         VQUWvVjsv9BfQ4YRqjScOFltgWRT2OIVD20d+eRWbxMkKwdBM/Ss6gZ1W3+xLCfPemAl
         P4zAqS8iNdJbm1zQezbCIgbEn+l0/91jqnNm/Hi03nZiXJHEU1GMKioR5USQWOhnd5H/
         6GdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702238; x=1798307038;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tk9g47olsWQ0KIRIeNMYGHlCkrXRXoi0gd37v4YX4Bk=;
        b=qVLKzUUaGWIriO3rVgHVW8vj6WzazEfh7mTQ8LYcY5rUbgJdOyV0V1Fio560ErP8II
         UhPbJc3Mvqa/sUV0mYU/KB70sM6V6sywdMRIPjpLLPuovV2EQOZ2/MpvvzJpqtLyr155
         HmALjk64GA6RWUF1hghjZSbzhZ81EiDSYRjeXP8/pjHcQDXKKMsMxT0ZJf1S5kDbd/BA
         KH9Mhra9IjbNH31PS7u+hTdkpdWtt8RUzTv+8beWUwMNTEGggVcNlFGaqrOp6Y8lNiWy
         nqYxbI3rWlU/YQjY9uNpGQ9G7WGOY+bi9dbvVyV81AuZnQ2J3qF5bp9tU06+L0sD5RgH
         ENkw==
X-Forwarded-Encrypted: i=1; AL+hErFirlhhkb+eiJwcfhZKTkL7RhkMBKc39w7ukY3yagLpp4X6b2Vwpq7GQzQacDysPmu/QOeGHDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUN1TcE0p2ec1EI6XHHkl9q6DNFuU57cxrfxSzEKbTKN0rMC0h
	taH2vQxuXK82ao3FWIaITKGCplnDKA0Gzdv3rhuGo0zZcEoaCXZjlDcm
X-Gm-Gg: AZFdTZdm8D4lMpjGPWmVXvcgTlZS+OrA+wyeVZay32b7ZgMzvQxyNsDgEc6Dgp5kEx0
	ac79CeVCHHkT7WoOswDIeRdNHiHP9fr5i3R+vIGwH8sH0zP22XyNRrtApmuZ9g74eDb3D9DsCO2
	mDhH9dkOdvFdwsbnmdkBreuZFvU7GeFIYi+hMOqPTce5R6dPNZ0G6sjAndy34uOkDeCpE7znUvU
	7YpjMhFFmKJO9kVSVsUTR2zE/jQYau4noMBHihaWGmLjeXVebsMliOhMvcWq4Cj6gXfYv9Pn+TK
	vajXd3ym6KtuZ552bOYKYoGGxug/5JHUYPSMu3Vvwr7Nc7zwNSynTjBFG1QrLk0JylxaUVGUVtT
	TQmM5MPcvWI822Z1Bt+jyTQbxkGPiBVfHH8dpGMguUQvHSb9YMn0cx4/2NmSzSsELQQwxEIOJRZ
	ZSAu1mI5VIoMDGdiEqW7eNRcsr1b66Cv9EfiWkSWyUExRHhT2i6bXltkzs8cGLKRwzOYFW6wMjs
	WkAN+wxTq9VO4opPyNe59ypLRc52wBxyV0bDOXog0+ouxtRN4Z1JDm+r/5UM48JmFSRNc+4Y7bU
	zkU3FFm0ZQ1XPjaUarxY3D0RP5XMpgx0fm8WEEkBTomT39A=
X-Received: by 2002:a2e:be23:0:b0:3b0:2572:6516 with SMTP id 38308e7fff4ca-3be7c9be4f7mr4668521fa.6.1797702237859;
        Sat, 19 Dec 2026 09:43:57 -0800 (PST)
Received: from linux.. ([37.152.182.117])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b753c28sm6340071fa.28.2026.12.19.09.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:43:56 -0800 (PST)
From: Ali Doosti <01alidoosti@gmail.com>
To: idryomov@gmail.com,
	dongsheng.yang@linux.dev
Cc: ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	Ali Doosti <01alidoosti@gmail.com>
Subject: [PATCH 0/2] rbd: two fixes for truncated watch/notify messages
Date: Sat, 19 Dec 2026 17:40:30 +0000
Message-Id: <20261219174032.61962-1-01alidoosti@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Both rbd_watch_cb() and rbd_request_lock() decode a payload with
ceph_start_decoding() and then read through the struct without
consulting struct_len, relying on the peer (an OSD or another rbd
client) to send well-formed messages.  Every other
ceph_start_decoding() user in tree checks the length before using
the unsafe ceph_decode_* variants; these two sites are the outliers.

Found by code review.  Compile-tested on top of v7.4-rc7-350-g015013480955
(x86_64_defconfig + CONFIG_BLK_DEV_RBD=m).


Ali Doosti (2):
  rbd: validate NotifyMessage before decoding notify_op and client id
  rbd: validate ResponseMessage before decoding its result

 drivers/block/rbd.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

-- 
2.34.1

