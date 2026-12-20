Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758949;
	b=iXWlbj/CkeiVedQ0wriLS6cfH5OBY96vj8VgK1e0ipwvE76MZpxGiW/4tqPUh0acDLz6
	 VXlbtMFnoHTUbPwCVxl3MbSP1MXFZ1bYu81DZ8V/2mdgm4URf779go5uoexgPABIhSgUI
	 M7t51BOWB5xHOdxMjmyL2SfqDcQODInuQRlF9/2FVGBXY3I+YcVwfSnKKtTDAw4vixrQ9
	 gGu7gH9FktRrO9zyM4muI8pPbLdmIH4Ze7trJpJGxUILmeUg9cW6Nneu0ReSX9jxqBqmT
	 8BM3FiSnrmheHJmcrg0ZEMgnt6Zxc7+su4T5/BBghJ9EbtFoIPNteMrllV1j3OApcQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P6T724IcZE3v+wCiH6MXdIvCkjcE5P6v1Y3OUk2PG8g=;
	b=IQKdZO6VCxVrQeKPlqkR+A+JmH9stw+pUHhVEGyWhVHbxZ/UW9sLDD4hwTTf46/mo1US
	 9NmIlRVWpDPgU3Ki2DjC81nz2QcN5K/XT7g+Quuuq9nuUyGry3o3hQ3R8naE72IEXWKTz
	 O1zQHziiLPD7fdXA9KHwpjN0HcHPWK/gHDf+rM3AG4BA20MIfbUCnDJqRizUaOiJoqzZT
	 ukerevZ+1z7zEA5vxlnbJ6tx3zhSxI8wTlxpYER4hDdbYOTaaAuqkssBV+wIhvkBh5w5u
	 ZhhDO4Zma9ddZ2wr17an/LD5u5cky358kABsymocZBSB3+P7ee96JZ7mea156/3H9cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5lpoIUB;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC5C606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 09:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BC5C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5lpoIUB
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso1135559f8f.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 01:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797758947; x=1798363747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P6T724IcZE3v+wCiH6MXdIvCkjcE5P6v1Y3OUk2PG8g=;
        b=f5lpoIUBh4xkxjQ64Z6Yvvnq64AEtjT4T7D5YL+soualzjGogwG2LrQpyobpWQcg9+
         S3/Mzklu4qztHaas+db84K1HTCBQJuOGEjvxYxNRd+/VGoiYSINbqizZU+4D/2Vxn7S9
         51tyAU6B8MF+7VapbqMRqU5jYu5jdkFTzuVtRir0oRI6AgOx7Lk4EybvkmKwqjS/mMxa
         E35UL/JpNTsGIM4iYajWRBg3zh1k8r+YG5OK/AbOGnzEViFQIwDxWvBskdNHwp51xllP
         Ef4QeSQkCTTR+sMKzHzUD3aWNTSmLoH/1OzIms8xLWYxlsGfNNgajiO6a7vn5z/scBvz
         RHJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797758947; x=1798363747;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6T724IcZE3v+wCiH6MXdIvCkjcE5P6v1Y3OUk2PG8g=;
        b=Qaa9PpEmK1Y4IWImoM/f6WbPRpfsvlt+thcUD5UL7dSPxRrIswjEfVo0RaelLxbYYR
         vZ4DlbFcsp0UtQvC3P42JAhsIRR9L+Zjx769ayKaM2yL+A1xPlvq1p8emeYzlYKpnwmq
         BNj4lI2tWe1FOTkgBcaU3zpE3luZYGHAS4oLS3A2irmam4oI3qMR6DlnA1XRtEs+UvD8
         5LyqhMijkSnGBZ2ZG8ad9W8myVQVAnC5okd56JAVB7iFwm2YycgCyMecH9K9zIZEhbgu
         c2OGJjfLZbhSa7mCdNg32zMGbSm5cQKd7MVl0efjDNR1PSzhXOIZHjzURHdCwzglOGHL
         9Ckw==
X-Forwarded-Encrypted: i=1; AL+hErFlYKJG31CI34isoSZHn8ETrZWSEjCvOqi/RGmoI/tJOgiLMxgq6wofX7plpKTIzSl6mjXczMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXxZvQITV29lIM7n1l+ZOib7MAJ/rnwljTJAe8XD3uWuSIsdj2
	FmQtoq4S/C/zGegXuyQklP3zwH40zEokKtAttDvU+siqXXWIL5Y2MNrx
X-Gm-Gg: AZFdTZdq8a6N7BG11s15GKdUIOVO+FMf1cGRqTJFEMMXDIA2/FofJcy9fawgcoHppjz
	JgcU1gT8SbGXNFATeuvSZ5KE7AfC5h6Rl1m6pq5WuGKgFzLD3BI9bEJTAZRY0cedRTfOvTULKSX
	nAyCRBdq6/L8Wrwr+ACPyvY0OYHeAWzgWETsYVvCS7FKnZPszxjUaZQu1xSVXRLTe7bzkWr5YD9
	1LNhWfX8MOmbuuwyEmrZVQfNFfTOjVEgDxBjh1/txG7K94XiqQoWegxsTNwwJsI4ext4JrQk4+O
	CUahBIXdsgc+JAnomb/8nEqqE9scLwTtzzwpCCaVqWPuqdbau2gSvg916cI9vTTBHayiEER9vnQ
	WS8lXD0sBhv0MPPmNe9eRWQhK+7QsZ2sHbxQI9bUwxy4TA4woCqRE+10vVnIb1uRA0Qwo1LftKj
	SX/Ix3XOJVH6IGFNnuqxAoiXWiYQUzyWup1T9/J+bHtt/DXqpFb9L4vw3+o+9c2E8vyFyaJW0ce
	h6yZMn5IaDVPMExKqqb4Fss88VuyJNLItCk2Of8oge6ZhficFrqJzIU4N7CCg0A83reGkgAP8ug
	l+JZll1IKzDvReDtLPYlJ4Y9zqI4Pzq6k0uUzmot6r5dMQ==
X-Received: by 2002:a5d:6f0a:0:b0:4ce:a6cc:18d2 with SMTP id ffacd0b85a97d-4eee32f1c3dmr6243091f8f.10.1797758946639;
        Sun, 20 Dec 2026 01:29:06 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm2265640f8f.0.2026.12.20.01.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:29:06 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Andrey Misiurov <andrey.misyrov@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Steve French <smfrench@gmail.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: do not overwrite a delivered ipc response
Date: Sun, 20 Dec 2026 10:28:53 +0100
Message-ID: <20261220092856.917494-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

handle_response() sets entry->response to NULL before it checks the
response type, and it allocates the new buffer without freeing the old
one.

The messages of one netlink sendmsg() are handled back to back. If the
waiter in ipc_msg_send_request() has not taken ipc_msg_table_lock yet,
a second message with the same handle still finds the entry:

- a reply of the expected type replaces the first reply, which leaks;
- a reply of another type sets the response to NULL and is ignored.
  The first reply leaks, and the request fails: the waiter gets NULL,
  and may sleep until IPC_WAIT_TIMEOUT first.

ksmbd.mountd sends one reply per request, so this needs a buggy or
misbehaving daemon with CAP_NET_ADMIN. kmemleak reports the lost reply
when a duplicate login reply arrives in this window:

  unreferenced object 0xffff888042ed1e00 (size 192):
    comm "python3", pid 20399, jiffies 4299988025
    backtrace (crc 5dc9dc02):
      kmemleak_alloc+0x61/0xd0
      __kmalloc_node_noprof+0x4e5/0x750
      __kvmalloc_node_noprof+0x15a/0x210
      handle_generic_event+0x32c/0x640 [ksmbd]
      genl_family_rcv_msg_doit+0x216/0x340
      genl_rcv_msg+0x4bc/0x850
      netlink_rcv_skb+0x150/0x420
      genl_rcv+0x38/0x60
      netlink_unicast+0x5b2/0xa80
      netlink_sendmsg+0x8b2/0xea0
      __sock_sendmsg+0x1ab/0x200
      __sys_sendto+0x1eb/0x300

Check the type first, and ignore a reply for an entry that already has
one.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
---
Found by code review.

Tested on a 6.12.88 debug kernel with KASAN and kmemleak, with one CPU
online. A small netlink test client stood in for ksmbd.mountd and
answered each login request with an "unknown user" reply, either sent
twice in one sendmsg() or followed by a tree connect reply with the
same handle. Without this patch kmemleak reported 77 leaks in 200
logins with a duplicate reply, and 5 of 40 logins with a wrong-type
reply waited for the 2 s timeout. With it there were no leaks and no
stalls, and dmesg shows the "Duplicate IPC response" and "Ignore."
messages for the extra replies.

 fs/smb/server/transport_ipc.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index e8dfc42..0a28445 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -279,7 +279,6 @@ static int handle_response(int type, void *payload, size_t sz)
 		if (handle != entry->handle)
 			continue;
 
-		entry->response = NULL;
 		/*
 		 * Response message type value should be equal to
 		 * request message type + 1.
@@ -290,6 +289,12 @@ static int handle_response(int type, void *payload, size_t sz)
 			continue;
 		}
 
+		if (entry->response) {
+			pr_err("Duplicate IPC response for handle %u. Ignore.\n",
+			       handle);
+			break;
+		}
+
 		entry->response = kvzalloc(sz, KSMBD_DEFAULT_GFP);
 		if (!entry->response) {
 			ret = -ENOMEM;
-- 
2.43.7

