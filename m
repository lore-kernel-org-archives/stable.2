Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530892;
	b=4CvepgeA5y3237z5grN6FUnH7MehpjoSq1i19/p2wmZTKZE69u1na+axXbTU2VFHM+XU
	 mw7DEc5T0W95iiWXpKgihS4S+j69FJzN2UF9tOifAmVGFZqfTBmy5/KD+aJWYBJkTYXgk
	 /2EiQAHZZga5N8yAV1ZssjzT4sl01Tyk7oK83m51SpPPY8U/xUCOHu+Ogjl0cfwMBmpR2
	 1dnsyF4wwCEPCnSv3ZqMDWngVt5GHXEzXqxoxL6eKZbJioMDJncE5in8xABtrofoWXzZM
	 gbHMe1ybb+oK4iBTCpU/vJIfDZE7PdxGJFOgN8FYIrQLPuRf3QI2P6gm1CKGB4bYfig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TQvtyDaQjcjg6AR3kp5WI4i1jOKjkuIZH6Eod3lxvME=;
	b=0gSCIRPOqipjHisrkqFKYCjTyBt+q8AdrKFO3dJ+jv/QImoegiyQDqDKTkU8wz8rxk9r
	 T6BPmhb4AUJPElvbJeWBXGKmtDZjupO1yd7iGDArKmTP9MYKIm9n2c7QZpY6CsGLpnHbI
	 EggxGchLYz5mC/PoMMyxgzQgWRwzWykDNkNduvdpph9DNJYFlUwRdttqzTdMl02f77F6K
	 y3yY6bqAqLeA8pbW3Bm4NrvHWp+qUxnX/BT09y0ZOvClXNtr8jqCpfIQM4zCnb/TkV+bT
	 /2/HRUxsQEA9imxHAlf1yZgKUXCUXqF8ndvIbY5j46KmJcrw8f8m4cRZra/xmYtsBrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyunb9y5;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21663606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 04:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21663606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyunb9y5
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso3697985eec.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 20:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796530891; x=1797135691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TQvtyDaQjcjg6AR3kp5WI4i1jOKjkuIZH6Eod3lxvME=;
        b=hyunb9y5JsmQ5mKh4KUd58uJfJ48X1qT70y7HOfgxHpMq4iWw+ac+B1C2Gppgo2Z4p
         hlnvvGyLPnTMIRV8zEzOqg+2Tf506lQcrsB01ANGvpof6XdcYZd6jM5oLmRVmhJIFl7y
         D3oC89hER0fhPBQ3E8ImW50CP1skDn/g9hRjfQj45YMBQSM22w+FMeTuXEKKaRltKbFq
         d9uqrNUoodV7fcrlNMckQFJDeI+e/sJrm4kJgHym8s1+iBWsFU8JdV9CW2PA5JxbfTaJ
         NTUnmpRAkB7y4bVxfM9uUhWpSy1T2dCIHcOQJfaAAECIsOfhx87LQPvhIOLepWPmwZ4H
         K2yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530891; x=1797135691;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TQvtyDaQjcjg6AR3kp5WI4i1jOKjkuIZH6Eod3lxvME=;
        b=Vl03pJy193VQhA22GEwpUnKDsF7YhKkoLZo/iAtbawrgd4PTIL6OHwcr6Yed3DPGUi
         Ez//rG5J+1/+9iMSVtQgfv6zggL1C8JgtaQOSjkUXF+PpgxSQnVeRNs/Qxxc+bDpj5Ql
         FRRPY25gFZgaIkXziavNxn+H7aw354cREm7Yt8+y1B38WF52xQGbevvX8iqOubfFiijZ
         iRiZmKLjHIRWxx1EI394podUlz3SqbII4Rl7prvxKPuUQTvs+NKfAKxHtj3MIoXLJrth
         Rd8ARfIvKhq2fKYDqPJN0x6FM/5Osk6GMaOl4U/j7TmUoNwPmT6IdJe3AAXeQjC0Lyz/
         kF2A==
X-Forwarded-Encrypted: i=1; AL+hErEMaEJ3d5j9/XWYRGMdXXOWvd0d1PUbogKna/q/815QhX5cucWbEscsZep/AoegLLzFEZqee7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJySKGdi0mIqLSvEExRL7VpmOCxLnVKSLW0j3roJaLjb7YYCtS
	C6b0Q6LHanwnwT7sEwgEK7TFsTfvniv3ImI5QfX4kEIETiUubz5gCCh1a046FsOwCFuHXw==
X-Gm-Gg: AZFdTZeShkAEnVaaqhPsup3rn8FyF2JIB534Gtxu/b1AG4AiBIVbwwzlRpyEZBIKfU2
	/rUETw7xu9Xn4PcYYBERkKTQWuYZaLE6fsUEtaD4HXh++0PFRUT2baVjg8iHHn9S3rYdCPw7Bzh
	7pMUTXIAhogpQiGersBZG0CZHs/xBcv9xrPZVbji/EMm5hOj8ao01SkO+wI8EIEIukOapr+FUVp
	g8w2GS2y+ZFTtDc9VswTkjRlO57sb/AP50VKI7ZBT3p+qDOjBUeTYOLSalaTPL72MRkYXTddx6Y
	yjJzJl66eZsdUrhaaOte6dBR8TvyrEX2Q/RePsZAoeOhZNzw9/d9g1LWrrK74RE0M1T/JlQPYgI
	uBPDk23IQs4ZPmWRoHJbVi4a7grcbGhS5LfmVhx3mwH5eRGC0SRbq3iXDH998FFUsn/LRnwl71f
	eTvIGbMal6pxJLBx4j3re7jKCc7ZCkTcQLM0ZccZ1LPUPCh1H7nAdi6QYkam283Y/sXKH+/+PAq
	In0DACkcUYh+lluwWs0aWs+xjLpWT8OunbZZDcBpgTuPj+t53EVhsdMX7f1xrJsac6O0i/3Q4BD
	ryqcwJ5RmLPTl0V7RhjBNWnhLxtmx++xE1vcPZBw+W0q6CL1RiEFRdGW5p3fNyk7VQ==
X-Received: by 2002:a05:7301:618b:10b0:386:cef4:1ffc with SMTP id 5a478bee46e88-3875215e1abmr6101104eec.12.1796530891083;
        Sat, 05 Dec 2026 20:21:31 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm25382234eec.24.2026.12.05.20.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:21:30 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Norman Maurer <norman_maurer@apple.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/net: cap a non-bundle multishot recv at the remaining limit
Date: Sun,  6 Dec 2026 04:21:27 +0000
Message-ID: <20261206042127.2023162-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

For IORING_OP_RECV with IORING_RECV_MULTISHOT, sqe->optlen limits the
total number of bytes the request receives. The bundle path caps each
receive at what is left of the limit. The non-bundle path receives up
to sqe->len bytes into the selected buffer, or up to the buffer size if
sqe->len is 0 or larger, so the last receive can go over the limit by
almost a whole buffer. With sqe->len 0, a limit of 100, 4096-byte
provided buffers and 8192 bytes queued, the request posts one 4096-byte
CQE.

Cap the non-bundle length the same way. On a datagram socket, the
datagram that crosses the limit is then cut at the limit and the rest
of it is dropped, as on the bundle path.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 0ebc9a7ecf6a ("io_uring/net: Support multishot receive len cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested on for-7.5/io_uring and 6.18.66 in a KVM guest with 4096-byte
buffers and 8192 bytes queued: limits of 100 and 6000 give 4096 and
8192 bytes without the patch and exactly the limit with it. On
for-7.5/io_uring the liburing tests show no new failures. I'll send a
liburing test separately.

With 1500-byte datagrams and a limit of 4000, the third CQE is 1500
bytes without the patch and 1000 with it, as with a bundle. As with a
bundle, the CQE doesn't show that the datagram was cut unless the
request passed MSG_TRUNC.

 io_uring/net.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 994f6aadbda1..15f8d4558aff 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1201,6 +1201,9 @@ static int io_recv_buf_select(struct io_kiocb *req, struct io_async_msghdr *kmsg
 		len = arg.out_len;
 	} else {
 		len = sel->val;
+		/* if mshot limited, ensure we don't go over */
+		if (sr->flags & IORING_RECV_MSHOT_LIM)
+			len = min_not_zero(len, sr->mshot_total_len);
 
 		*sel = io_buffer_select(req, &len, sr->buf_group, issue_flags);
 		if (!sel->addr)

base-commit: 416f1d31a8acea8b45b5da50e78147b83ccf63a8
-- 
2.53.0

