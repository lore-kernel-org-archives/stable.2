Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549709;
	b=4CIK3W9eKBfnt32RwKn5j+XKjhVvgGShpBuBnf+kDBZEQPmOO2IYF3mc2GyWCeVo9oS5
	 n+kTDpPABn+J6qrLUivg/vLpRhIFtCkbAoVlzjkYhms51Jz46e+6XwSE40+mWjcOiPuQ7
	 woiwxnM1aFCHmbRKfZJzKt619NDE/hIgO78nUUX7UwN0j3D/4cqN0xAEkq8fq2rVg6JAF
	 JxN7M21vwZpOO0ah9xKze7p/TbOZl4co0T/wVGsNRh8p2AISpXGJOoDXA58vkSAdCoLTr
	 fyeYERFOXHenvCsglAq3jylOfi3OZxk+zwDohNPb8SGrj6rsOklLd/bfEdkpse8A9xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RQm5MveHNqIljRGEXOEp8PzYhIGzn4PSgniwS+Ybc6o=;
	b=qI3MWjLVwxF0igGExmNsVfEdmJnkGHWUsJXRwThWk27KYkNq0hbv0sECERIo4BSdl4CJ
	 oUp0LI5sfeocNi8V1X4c7RuS4qcaAznBVxir856ViIAHMBjmP2Qxug+3nSHxiz0xmUi5D
	 y18v+mFUoKVNnmiTyv0KvIFw+DApAgJXU1UBkNiIdiAVuJty1a1zUtFVD5Fn92ipCoI1w
	 BpT86jxZbvv9yJaBANBmyihxH6T+W6f6Zvrwj+Kcxx90Uudipg7gVFBhVogR5kOZyZ8Pe
	 Q3OaASOs7cIJZKUSeUcG3ORjXV4ey+3VCONDXZJG6KaKhlZJMx1dZRtjiX4EbAUjV0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8kgFLjy;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CADB606A680
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 09:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CADB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8kgFLjy
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387504e1934so2492495eec.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 01:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549707; x=1797154507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RQm5MveHNqIljRGEXOEp8PzYhIGzn4PSgniwS+Ybc6o=;
        b=W8kgFLjyNmlwwRW3Kt6TyJlc5yg+TK2RReAn4hSrh+dFIjRvZs922M9WW3azvucEWL
         FAzcBLZcLqXziUugFWnFeCLc3PEZ368F0t2aoH1UqpeWWumlZI+E3TUj+7VfuD9Ag1Hd
         yDW6V1GNamEzFEaO5yMknBEhGSbrygeYuGz7azNyX7tWk7M4/uKU725yU9HcnVX7027i
         5mweUEFfLJ7bMMcHNCNygl57ty8uQFmLToPpbZzt5pRdan1fjToI3PpeIelWQddGFs03
         cDExrhQoI4hy0+SRKkJcezm3K3MsQjnVhb58LUfXbeMPaTdK3m02/+pXa2PuogxctnXm
         zcpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549707; x=1797154507;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RQm5MveHNqIljRGEXOEp8PzYhIGzn4PSgniwS+Ybc6o=;
        b=a+Wg7ljgSNw322L+x0weTpPxIeimPPYy0zd7lIP2XyPvUMoLUOo8zMm2GfBET2q11r
         BApS501wzF8NFZ/T84H5lJorzmCdx/Nr9ihY+YBTySkhY0CHSKbuYySsYlJFnAILcieB
         eHjv5AWX6gvWOHTokgVQbzTPPO2vqRBiLUvL7mHER210JIPAiT+1++87XRVeh2XE9n5u
         eHuSrqrTi8nJ9juAZXJoUnApXXOnk6Bs5A2SIzodoHw+LfO4la5Ohkc9egYc/lczvCy6
         lObzePYnf/BR/l+Zl+Ja+swl+BlZl+b4daQRVMlyzvy2HJWDyIlliQu1B6YDHAyMPkPI
         5+Xg==
X-Forwarded-Encrypted: i=1; AL+hErHelONKrk33Eo8g/z/5XBFKu6QCr/e7A/1BSHrXs7dNKcha4f3NiaG5fLmprig4/k9hsfs4HG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq2zN7n+sI5hMWyFlrdq7JuMkW1m6asRyeSYc9lWglLJi8iUoH
	cDWKCm3gQCF+Ui/o3DHTSqsW+Qk8YiHH41iGqtAALIjV0ATeUqIUvErX
X-Gm-Gg: AZFdTZdAwt67dLXyX5wm2cdq6gXoKbJ1Nw18v8OZPPCkRJH5Ak+kwEWfW6C/AVhQZmz
	9ZRto0yk6eFmEks3iIKu0mu5fjkaVua44dVU+r38dQkziTybIPVEtlNGHOw5wrdJsXpc0okV97S
	LkyBOnZzPLsJyKanyuJogba8ozbTK4JCpHKwJpFaGEAvbqrAkBLPzaQVaVnFZDxvFRrhZwu3eMu
	j4rr5iKrVBAW1kP4U2ccbcWv8p+xFxhz+9TvKfuCJoOXa2i7bCA+cDHpVPYYIkAQSZ3jOyYRvZP
	g4rpNltJ3yKV3IwrBCwIBzEk++zK3/7GbjUJ32IJFeiSaqCqBsh/fkifKKhrzD3gsvXUNttayFZ
	SckRXDBhNvgzclMtHN9wiuddqkCpcceXUsdCg0ofugtHYKPBhM85Hc+cyFU8QCrQZgca7AfKsgd
	yPJR7gXjJOPx6AtWRRKx+drb/3Mr6olziziLYeCVcL+pvyfY6HxoD/G2cYRTftiu+SSCi3gKtaJ
	Z18AxYfpXWtU2wRIEnybaJOMkC6rap07Z0Zx/xqFOpK9Y8ILZpVc5KFm88lr0jDXljkIP/JCsk6
	OJ9ekqHUJGeCvtLSVUXQQVAJiK7ezSG+L3U8aJqMmSojqLD4ZkNmNFewWNfZsL1MQw==
X-Received: by 2002:a05:693c:885c:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-387521659femr7234631eec.20.1796549707067;
        Sun, 06 Dec 2026 01:35:07 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm29428516eec.13.2026.12.06.01.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:35:06 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Andres Berbescu <aberbescu@gmail.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
Date: Sun,  6 Dec 2026 09:35:02 +0000
Message-ID: <20261206093502.2059824-1-hang.zhengyang1010@gmail.com>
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

io_ring_buffer_select() can select a length of 2G or more: ring entries
have a 32-bit length, and a request length of 0 takes the whole entry.
When the buffer is committed right away, for a file that can't be polled
or from io-wq, io_kbuf_commit() takes that length as a negative int. It
then clears REQ_F_BUFFERS_COMMIT without moving the ring head, and the
next selection hands out the same buffer again. With one 0x80000000-byte
buffer in the ring, two reads of a tmpfs file with a length of 0 both
get the same buffer ID.

The recv and recvmsg paths clamp the length only after the selection,
which doesn't help a recv from io-wq. Clamp it to MAX_RW_COUNT in
io_ring_buffer_select() instead, as io_ring_buffers_peek() already does.
An incremental entry longer than MAX_RW_COUNT is then consumed
MAX_RW_COUNT at a time by an early commit, as io_buffers_select() does
for sends.

Found by Andres Berbescu with AI assistance; fixed and tested by Claude
Code, I handled the review process.

Suggested-by: Andres Berbescu <aberbescu@gmail.com>
Reported-by: Andres Berbescu <aberbescu@gmail.com>
Closes: https://lore.kernel.org/io-uring/CAAOipkZW2sfxsnbXemEdxENHr4a0rKOBGPkUn44xsNbmarZpBw@mail.gmail.com/
Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested on for-7.5/io_uring in a KVM guest, as an unprivileged user, with
one buffer of 0x1000, 0x7fffffff, 0x80000000 or 0xffffffff bytes in the
ring and two requests with a length of 0: reads of a tmpfs file on a
plain and on an incremental ring, and recvs on a plain ring, each with
and without IOSQE_ASYNC. Without the patch, 10 of the 24 runs hand the
same buffer out twice or leave the incremental entry unconsumed: all
reads and the recvs with IOSQE_ASYNC at 0x80000000 and 0xffffffff bytes.
With it all 24 pass. The full liburing suite shows no new failures. A
liburing test follows separately.

The clamps in net.c are now redundant but harmless; I left them alone.

The patch applies to 7.4-rc and 7.3.y. 6.12.y and 6.18.y don't have the
access_ok() check that follows the new line; there the line goes right
after "*len = buf_len;".

 io_uring/kbuf.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 6e4c119709de..c149d6d9c9dd 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -212,6 +212,8 @@ static struct io_br_sel io_ring_buffer_select(struct io_kiocb *req, size_t *len,
 	buf_len = READ_ONCE(buf->len);
 	if (*len == 0 || *len > buf_len)
 		*len = buf_len;
+	/* ring provided buffers can be up to 4G, the commit takes an int */
+	*len = min_t(size_t, *len, MAX_RW_COUNT);
 	sel.addr = u64_to_user_ptr(READ_ONCE(buf->addr));
 	if (unlikely(!access_ok(sel.addr, *len))) {
 		sel.addr = NULL;

base-commit: 416f1d31a8acea8b45b5da50e78147b83ccf63a8
-- 
2.53.0

