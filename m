Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512394;
	b=tb+Xg2CoiKCRMsDI1JtkSbjMr/wMeujfc1gzEsz2kbE06T9ib49lgLBBtg7MZNcY2NfI
	 NEtFS1NOrMT7CEzQopXJFgQOkDsnk9VxZtblpuqwCwOhhMVwQZtpZGQIO3kqJqrmRdwir
	 u0TB8ynI4CPnx5PbsxEjlX+i2PZ2slbWpMoruFhObkEBtIDPhv7f+bDIwt2raIFZx/rn8
	 PYOeUvYwO+KUor68i0/ImuahyvdKn+N2prDEgI2y5xu951Kfin7A41xRw68leflpULULc
	 YUrEu2eq3CcasQbSfdSGsGHw0RJ36pmzUi7iF52SGiXLgGUulzAcKed6KEbb+PnQRBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7Dn03GyHQfxWUSjP4/7z/ts7TJidZCxXPRElt4So+ek=;
	b=yMiQbsIl0P8FZNNoH9+LvncNHCi9by2oh0D//vmN2Ay/DY/28scgsHWI0y8Tdcoj3ZAS
	 fYygx49STP48nlxcVO8ubCUtE+NUSWVJQ9bBeM105pRfgrrfslkErCQmjxdI1IqwR2/3u
	 6Erfo8SXAaL1TufapM1o5j4SdzUfpjTcP/53mIa13a1XITEOAMHMqZz0FMnG+BXqE7kQ1
	 0PV0x3NKJ48XGNjPGNIOH/YmFEIVcYPs2W/uO9GAse0roYwpOwKSSsuyct9ze2nHq5l7V
	 1qOUYkApICUiOYKDqoiJVlb38D4SQ98v6iberPN3y9lPN2oaPAYg+6WivXpVSKppmJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="CBhY4c6/";
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39553606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39553606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CBhY4c6/
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8629ef48703so1234019a34.3
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512392; x=1797117192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Dn03GyHQfxWUSjP4/7z/ts7TJidZCxXPRElt4So+ek=;
        b=CBhY4c6/O8seL5kdDCaeglcte2kFZafKu7yRhCO+/aI5jtunY4SaFj38xcZ9fPXv5q
         NzCrOsu7B/Ias65UKlsvi8AcCFD+xrQbNUj1MMh/SVjgdrcTFi8xPjmABD9Pq/R+Q7zM
         Vm2KcN6zMtDF/IC/tHvgk208l9k3mtMPVmtwwtvzcJor7T02xaGi3CUHyV37kRdIsaDJ
         BDwJ2RoUKKEryNYaS9FDOvXon+3gWV+D+KyC2S6971DcLvJLg4uTb9XLRt0DGVVbPGQH
         Sfps/6yp0HQUZeLuNQqoNuvjtG0+9+4+zlkvIxTsfOM8K44yIrroDDTw8s6hdIQhAfvo
         jHPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512392; x=1797117192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Dn03GyHQfxWUSjP4/7z/ts7TJidZCxXPRElt4So+ek=;
        b=EzJtt7gbyAWtc2ralPov36imVdqXXg4igWg4ZaqYMT3Pv8Ix00sUSK4HEWS3hB3QzK
         y9TWh2jBjywPFnowiiG6rxMMGJpfIuOqanDiPohsHZOh6v9Sa49qFFfgU65O8L1URiJY
         M3wsZLDsYQagRQipEQZOH9Az1IynCqXOcRI9zWlSSbfrFMIAx262640MnEqbgPXLccQE
         7hXxxb9bVTcD1BYIin8q7QgNQHzAu1M1bL98aZFSbonG1UrrNfy6gUHqV5ineoLPoohR
         o7Sn3PTgS2lR4dPPmFgPiu1sHfgyzc6S/rbsWBQSDvmpGhlnJNaNksgsKaHDuKW2v7Ja
         FstQ==
X-Gm-Message-State: APuU4Z+JaPrBnse4ZqBOepRD/YOXu//7JATLJY/cS2ip75aRJIeA4+ga
	Lyh6z73j5d6g9CVHr4Mf5cwHupkA4LOcG0qMH41LKJHb5HttMO383w4RHywdfNM+mhNitSKBfnx
	hIU5HHjo=
X-Gm-Gg: AZFdTZf3MtBON8AwipUXJ5a7so8tZi5iJ5IaHwR1H23Y/TdsWJMOT+oMaN/TR/mnIFq
	Nd+qgj9URTmwfT71JSbX+7BP3L9R/c3VYLuU7aRqdtdbYbqF0AEV4fbuhEtXk+Dj1i61NgUehCK
	MHy53Z/TstE8vufoAfDgSq+DNc7ukegaNJA3AcKqwERWKV+SqAuKYducRQj69Admfk1TuC0wHne
	jkOBKqJzdtKx3SaWOPmCV5PYwKz18CTf+fBFcNWElOjhG3P+MTL7TdEYQT/QwAIVnO0fV0wKN7H
	AzarRahQt66CcPCvx0Dm9JQ/V488my2cqjBrsWdvYStk8sqEZu+4VptdeZX6yMFCdF9IZzYTfKe
	UeCE0d7gX/QhU/PG+Ltx3t0y3VCIZvWq3A7OxX6wwRTQebYETaKrKvO1xnTOZk1A9w4pEur89Hn
	aRRjw6DVJzzokA7n/LArP9Ss4T/Ui1Ow1A465HHLuIslMg/SFvF6Dq6yaxPE0Ayk33kjBKXZTsA
	Wj+yWYdRc4SRGQbEGcY6GM265y6KKEYhdnYdmrODIdWEb3N3Okseczf65bC6cdLuSt1zyChN3PF
	2pKvd/iwo204B4EYbnS4AHJ0jOl4ytR7Vz2qAdtJT+JzE9hhuHNfiSr/4vKMpDOPsS7kyRUV/o6
	zioem8GUqNpju/vepdT0D6IQbUHhn+XMEBhcN
X-Received: by 2002:a05:6830:2e10:b0:862:9f06:8655 with SMTP id 46e09a7af769-863f89e1b7fmr6857581a34.8.1796512392248;
        Sat, 05 Dec 2026 15:13:12 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 02/15] io_uring/net: don't copy msg_name on a recvmsg retry
Date: Sat,  5 Dec 2026 23:12:52 +0000
Message-ID: <20261205231305.4158103-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231305.4158103-1-axboe@kernel.dk>
References: <20261205231305.4158103-1-axboe@kernel.dk>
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

From: Chris Mason <mason@kernel.org>

Commit bbdf19889585f036692a0c77a1402a37cf07c417 upstream.

IORING_OP_RECVMSG with MSG_WAITALL can write past the end of the user's
msg_name buffer, if a partial receive is retried and the source address
is longer than the buffer.

msg_namelen is an in/out field: move_addr_to_user() reads the size of
the buffer from it, and then stores the untruncated length of the
address there. So the size is valid for one call to ____sys_recvmsg()
only. But io_recvmsg() passes the same umsg and uaddr again when it
retries a partial receive, and nothing restores msg_namelen in between:

    msg_namelen = 16, AF_UNIX source address of 110 bytes

                 size read    bytes copied    msg_namelen stored
    receive 1    16           16              110
    receive 2    110          110             110

If the copy in the retry faults, the result of the request lacks the
data that the retry took off the socket. A retry that hits EOF has no
address, so it stores a msg_namelen of 0 while the buffer holds the
address. And an address that is longer than the one before it is
truncated to the length of the one before.

The fix used here is to copy the address out with the first part of the
data only, and to leave msg_name and msg_namelen alone in the retries.

The address is now that of the first part of the data and no longer that
of the last part. The two differ only if the source address changes
within one request: on an unconnected SOCK_SEQPACKET socket that
receives from several peers, or if an AF_UNIX peer binds between two
parts. A program that passes a msg_namelen smaller than its buffer got
the whole address from the second receive on, and now gets the truncated
address, as from recvmsg(2).

The retries also no longer reach audit_sockaddr(), so with an audit rule
for IORING_OP_RECVMSG the event of the retry that completes the request
can lack its SOCKADDR record. The event that keeps the record is that of
the first partial receive, which audit logs as failed with -EAGAIN.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index d9eecff5a935..f218dac1c2e0 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1116,6 +1116,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 		if (ret > 0 && io_net_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->done_io += ret;
+			/* msg_name and msg_namelen are filled in, leave them */
+			kmsg->uaddr = NULL;
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
-- 
2.55.0

