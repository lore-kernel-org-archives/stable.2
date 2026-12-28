Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455565;
	b=b4+rANB91f3E8esz7HTPJFATXxoRw3nk9gbd5dboTixWeTkrKjat2fY7R9N+mkQfNXw6
	 QBRYB2/cwFc1jiiaLOuNaKi3CEVqcUkHqNR58iCH2vYIqjyxEMzrOVSjd1OY5x+7NlZCa
	 qesUGUJH8HKYxtPeLCUbKsTLuee22kqIuReFccG06tLIIfmJFR1ddcy/cxdL0ZvWSvKm/
	 jxQltwp5qo5+XDb5RMGuZCUAGlAu5qC9P2lJZX/1ImypqhJeW/PJ4HrYh+FMXt/wB5T++
	 hP4lDZiHHE7mPmYkFFEo6gu8Wwb8FaCO0hEsKxnw36/LALukHtylQMhtZE1t8TVQOww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y/rcDnTnwEc6xNYn0bBmbcLW1aJuaR58mKHwkjTYhs4=;
	b=fhO3+wAbfhEOI3wmQMWCpL1oTKQgdxgnEapFnYF9L/x9iD/whLz+sd6bQkH/e1vHfUAX
	 FpvGgLhM/y4hP2zL0ZiqW+DJuQnUZqlkERf6FXIJ6ITRLpRCPe9/c3F5jfFAb95iFp9K0
	 XQmoVBHSbBUGZx/3+uubzJV0rOgxsL8ssvUf+Sy6vkS1UzLOpjdFWVXvcwr1TDWgL+zM8
	 Avq7a2wRGjWHhXReZzVqjdBcCVNfvuOpfCtQM5Ogwqz/bWeSilf688TsZ8Ma/EznzvGLA
	 Dnwd+llFTGwwyyGxz0ecHiNKTEHD5FghuyWYPeqL6YjazlUR5PzfYPQbF1IFF3TVdNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z0ZbyVEu;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65066606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 10:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65066606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z0ZbyVEu
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so651085a91.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 02:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798455564; x=1799060364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y/rcDnTnwEc6xNYn0bBmbcLW1aJuaR58mKHwkjTYhs4=;
        b=Z0ZbyVEu4IbC0CngpOsjf+sU6oZX+CgvT7iIEtqgAu1j5ES2d6ezSrU77tDJ8WUAmw
         7jo6hM3aSjBolDeH6jo9+mfK2sR1D7YW50GgG4kQnBN4VJLPw9ZmwYEOzcdVEqIj2BPx
         +OTsWMnC8GdGUyVuy2ggssEwEDm3Zhsj2vqPZfNNX0CHaMR7l08RxlFZJoLDt+wGAnLR
         zvQ4N/Gj5UC4G8xAa1Lxuxekvb3m4twPkFm1q7NuXel9/KCKd1zzVPZd4/0lP1OXqIJ3
         o6OBjBbuni7JW19wDHJnKeDSRY3IwksnRcYGdf/CWy1LdLsmszUq39NsNi6tFep1nZNm
         X+jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455564; x=1799060364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y/rcDnTnwEc6xNYn0bBmbcLW1aJuaR58mKHwkjTYhs4=;
        b=nI4U93AlPQwzQIhIRpqiIBldFd7IErUUnFUQmy2P12S2MWxfbEC2SkT5LqTLqDNta6
         r8dsh2duyF8SlWGbIOVOszxpORlCjvyNJ5k3Y9Z8VMt0z/eVBio27z7B+//WAweW6mk2
         o/ZDsy08z4CAM/uK+TiHBMm9RB8oE76rcOXR8uYF3qcxGY9tbL3N7PexAAPr9zrewv2m
         P3a6XYBRZFbsFVZqECagpdQKDHRNGEXZ/6JCTuuL6wWg/9VqCh2jUY6aMejlFFnZlpup
         avyYWGhKXXPNLvxgKfQufguiwHBoikfUjtsivSRxKevI4SRi9gMAq8vVC4AG4uwSQdjJ
         gp7Q==
X-Forwarded-Encrypted: i=1; AL+hErEVh7jW6XpFtxWk/kkuQQiPUOXTOOW8YUyCuaD2TLqgi79uLBEo15JlQT5JaZScKe+OzQuOx0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYWlbl7h1RE9pEkVzVFmEpCiov/J5GZxYzteXwsKWHB84x2QuM
	3hZh9DY2H7hNcMRGbXsanHCzS1+7iUZcO10qf22idRtTrAbEOA3QhpMP/G0aU7OjM54=
X-Gm-Gg: AZFdTZdh4J8OD80/v4EohT3EK+N2WAJPr/rA5w2NAqcMfoYReekyOunypc66XmSAGE4
	I2JAcQx2w+COTq1L8YJnWQNmvgvTpEhN6mSP1fnpMJdWlzd8wAiFM38Dj3YqM/dZ6Jm6f/hg4iA
	Fxdbc2PW78qpEwFS5TV7rUz/QKAynXPPT/wsjEGiRcsHr6Up0aDwkUNwAKDO5NYKSJD1ppusfqR
	vE1AXv3Lj6Zu318VZobE/BM4iScc3s/1HduevrfyLtXFhOoYz8cxkqb3tcvfCID0+any9DmL3g5
	63woJYf2Cx22rGRgjlVFlCEzl0tPbQJr8Q0TZ3VqF/oTYAKQfRc5x7i6QXlWXQDe4+1y2KoPlyX
	etdythEsU0BqZDzl5z9gN4xpJDpN14YbwE7m2iPjCJXXMo40OsP8p/W7IJ1IDX0LNS6W0U8Lj46
	WB0QXTgmot/3WAT3dz4jpE7a5Y7soz34R6NiQvzzOTLSB5cKoW5yc1PBh/kIG+rOrwVP0g4chPf
	Dty6CSJ62feDEQQJLnc1zStSZOVaHd80n4G/bQlQ9OWIApvktdyc5dihKhxie/Gug8YiqWioWM4
	uV9fXlCTzXocsvZ7H2F88GlFwqwPFXNMaQhcHr2k3p6uR9ySVxRY97SKISV0jVg4CGJZGc+Q95l
	WBxyNV71ZbTQZQH9qhg1Edu9N7KuuMJ5wh2YnzM7iohI=
X-Received: by 2002:a17:90b:3c83:b0:3b9:7033:7df1 with SMTP id 98e67ed59e1d1-3bbbb7d8e60mr14430701a91.57.1798455563637;
        Mon, 28 Dec 2026 02:59:23 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm21269916a91.4.2026.12.28.02.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:59:23 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH v3] ksmbd: charge RDMA writes for the data they transfer
Date: Mon, 28 Dec 2026 19:59:07 +0900
Message-ID: <20261228105907.465-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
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

An SMB2 WRITE sent over an SMB Direct RDMA channel can make the server
allocate up to the SMB Direct read/write size (8 MiB by default) while
being charged a single credit. A client can keep many such writes in
flight and run the server out of memory.

For an RDMA write the client sets Length to 0 and puts the size of the
data that the server reads from its buffer in RemainingBytes.
smb2_validate_credit_charge() computes the required credits from
Length, so any CreditCharge is accepted. smb2_write_rdma() then
allocates a buffer of RemainingBytes bytes before it waits for the
RDMA read, so the memory pinned by a connection is not bounded by the
credits it was granted.

Refuse an RDMA write in smb2_write() when RemainingBytes is larger
than its CreditCharge covers, next to the max_write_size check and
before smb2_write_rdma() allocates the buffer. work->credit_charge
holds the charge accepted by smb2_validate_credit_charge(), which is
at least 1, until the handler returns. The refused write fails with
STATUS_INVALID_PARAMETER like any other failed write: its MessageId is
consumed, its response grants credits and is signed on a signed
session, and the rest of a compound is still processed. Writes that
carry their data inline are not affected.

MS-SMB2 3.3.5.13 tells the server to validate CreditCharge based on
Length, which is 0 for an RDMA write, so this check is stricter than
the spec. The Linux SMB client sets CreditCharge from the size of the
write and is not affected. A client that sends CreditCharge 1 for an
RDMA write larger than 64 KiB now gets STATUS_INVALID_PARAMETER. I
could not check what Windows clients send.

Tested with KASAN on ksmbd-for-next at commit 5e79ab209b4b ("smb:
smbdirect: size send queues for RDMA I/O without MRs"), in QEMU guests
connected with soft-RoCE (rdma_rxe). Without this patch, 250 RDMA
writes of 8 MiB with CreditCharge 1 on a single connection drove a
2 GiB server out of memory in 3 of 3 runs. With it, those writes fail
with STATUS_INVALID_PARAMETER before the server starts any RDMA read
(3 of 3), RDMA writes whose CreditCharge covers RemainingBytes succeed
(up to 8 MiB with CreditCharge 128), and CIFS mounts with vers=3.1.1
over TCP and RDMA work as before.

The issue was found with an AI-assisted code review, and the analysis,
fix and testing were done with an AI coding assistant.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Suggested-by: Ian Bridges <icb@fastmail.org>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
Changes in v3:
- Do the check in smb2_write() instead of in the credit check of
  ksmbd_smb2_check_message(), using the code Ian suggested:
  https://lore.kernel.org/linux-cifs/20261227214249.264877-1-icb@fastmail.org/
  As Ian pointed out, a request refused there does not consume its
  MessageId, gets no credits back, is not signed, and ends a compound.
  I saw these effects on ksmbd-for-next with v2: after 20 refused RDMA
  writes on one connection the client was 20 credits short and ran
  out of credits after 8172 (8192 - 20) more ECHO requests; in a
  related compound of CREATE, WRITE and CLOSE the CLOSE was not
  answered and the file stayed open; and on a signed session the
  response to the refused write was not signed. With v3 none of this
  happens (3 of 3 runs each).
- smb2misc.c is no longer changed, so the v2 notes on inline and pipe
  writes and on DIV_ROUND_UP() no longer apply.
- Retested on ksmbd-for-next at 5e79ab209b4b.

v2: https://lore.kernel.org/linux-cifs/20261224011916.730-1-choam2426@78researchlab.com/
v1: https://lore.kernel.org/linux-cifs/20261223015851.18336-1-choam2426@78researchlab.com/

Sashiko's review of v2 notes that the check is stricter than MS-SMB2:
https://lore.kernel.org/linux-cifs/sashiko-outbox-286714@kernel.org/
That is still the case: MS-SMB2 3.3.5.13 validates CreditCharge based
on Length and does not check RemainingBytes against it. I still do
not know what Windows SMB Direct clients send, so the question from
v2 stands. Tom, Namjae: if Windows clients send CreditCharge 1 for an
RDMA write, please do not apply this patch; the memory would then
need another bound, such as the limit on the bytes held between
kvzalloc() and kvfree() in smb2_write_rdma() that Sashiko suggests.

This patch only ties the buffers to the credits. A connection can
still hold 64 KiB per credit it was granted (512 MiB with the default
smb2 max credits of 8192), and nothing limits the total over several
connections.

Ian also noted that an inline write with too small a CreditCharge is
refused in ksmbd_smb2_check_message() with the same effects. I saw
that over TCP as well, with and without this patch (20 refused
128 KiB writes with CreditCharge 1 left the client 20 credits short).
This patch does not change it.

Tests with a raw SMB2 client (SMB 3.1.1), over SMB Direct through a
user space relay on soft-RoCE and over TCP, 3 runs each on
5e79ab209b4b alone, with v2 and with v3:
- 20 RDMA writes of 1 MiB with CreditCharge 1 and CreditRequest 1 on
  one connection, then up to 9000 ECHO requests asking for 1 credit
  each. v2: the writes were answered without credits and the client
  ran out of credits after 8172 ECHOs. v3: the writes failed with
  STATUS_INVALID_PARAMETER, each granted its credit back, and all
  9000 ECHOs succeeded. Without the patch the writes succeeded over
  SMB Direct and failed over TCP, and all ECHOs succeeded.
- Related CREATE (no sharing), RDMA WRITE of 1 MiB with CreditCharge
  1 and CLOSE in one compound, then the same CREATE again. v2: no
  response to the CLOSE, and the second CREATE failed with
  STATUS_SHARING_VIOLATION. v3: the WRITE failed, the CLOSE succeeded
  and so did the second CREATE.
- The same WRITE on a session with signing required. v2: the error
  response was not signed. v3: it was signed and the signature
  verified.
- Over SMB Direct with v3: RDMA writes of 64 KiB with CreditCharge 0
  and 1, 1 MiB with 16 and 8 MiB with 128 succeeded, and the data
  read back matched; 64 KiB + 1 with CreditCharge 0 and 1, and
  1 MiB + 1 with 16, failed with STATUS_INVALID_PARAMETER.

Stable: v3 applies to 7.3.y (v7.3.11) and builds there with W=1
without warnings. 6.18.y and 6.12.y have no work->credit_charge, so
v3 does not build there. A backport that uses
max_t(unsigned short, le16_to_cpu(req->hdr.CreditCharge), 1), the
value smb2_validate_credit_charge() checks in those trees, builds on
v6.18.71 and v6.12.123. I have not run the patch on any stable tree.

 fs/smb/server/smb2pdu.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 3d4045176d..4d36a4fde9 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -10921,6 +10921,19 @@ int smb2_write(struct ksmbd_work *work)
 		goto out;
 	}
 
+	/*
+	 * An RDMA write has Length 0, so smb2_validate_credit_charge() does
+	 * not see its size. Refuse it if CreditCharge does not cover it,
+	 * before smb2_write_rdma() allocates a buffer of that size.
+	 */
+	if (is_rdma_channel &&
+	    length > (size_t)work->credit_charge * SMB2_MAX_BUFFER_SIZE) {
+		ksmbd_debug(SMB, "Insufficient credit charge for RDMA write, given: %u, length: %zu\n",
+			    work->credit_charge, length);
+		err = -EINVAL;
+		goto out;
+	}
+
 	ksmbd_debug(SMB, "flags %u\n", le32_to_cpu(req->Flags));
 	if (le32_to_cpu(req->Flags) & SMB2_WRITEFLAG_WRITE_THROUGH)
 		writethrough = true;

base-commit: 5e79ab209b4bddb2b75a16b4591e24d759a0387d
-- 
2.47.3

