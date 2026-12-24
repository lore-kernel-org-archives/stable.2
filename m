Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075166;
	b=dx8h6INeztOQLBcxZTq+RxPl3CFLP4FJ8gspbFxZj+pKJ1jEbF2pc2CTYOdMzVeOiMA2
	 EVrAME19CJdqSz28CM6ohap1KNuHHBWZoHMerX7mJeUouHBI2+BEujUzgJD7BPkqu57U6
	 6AVuVGrZMJL5hlLPUrT5v2iTZQcYvxp3mpP5NycFALZMzEqlbSFSYnui7pLm+N2gstcWL
	 X975vLS6wAHCE6GpGqrQ2skC5m0meZ1O1MNmjKxuiFmUG/PNKs9+WzipeCxynwOaRahIW
	 9ReXT1esSB0DIBvLbDteWCLY4mAyldK6SyIAmEf+eWAiqtFzPqALVKhvIORxVVg5Znw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1H1gO4dstg+c7qQrlPwW3wrhUJwkk+bUP3UxYwq+5BA=;
	b=nfa8yO5u755YXAvd4lS/+mc2pIl5UeCQBkw23M6QdM/ONeyNHydXJaEFqEsPGq5tk12D
	 Ma6/ML3T1XfqYaRMSwbBdotHvCWoSQCu2E4pfOIWL9+QQ/p+0PpwO44Ei2o3z4uWmIEbH
	 VAEkazsYWXHpEbkUyOKObfExkY3H28jtigrNzu86H2yLtFU2Sg7e9WxCrOMs+u3QdKHbq
	 98drc1Xy+Tw6XdOu2LT+ZVOuY9dFM1f16iAQbboXH/s5Bs7XShKV0DZniCNNCiyH71Yk5
	 DVmQdv8NqsrZvQphj5iNEhb3WpLE7n0Q6ASX5jdFnumQDnizomHL2V/HIXgXYhN3bSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pnLy+1ZF;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA7B606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 01:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA7B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pnLy+1ZF
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3227504c88.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 17:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798075165; x=1798679965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1H1gO4dstg+c7qQrlPwW3wrhUJwkk+bUP3UxYwq+5BA=;
        b=pnLy+1ZFyxrf5ENCfL7HBtI7kObIBtF0MN79HwTzVQ1UkKIoLfju3wHR7AAzQ5sgwj
         +CvEVB27oglCBsqWgIrOBSNr7QSUjTYqcrQVePep3Yb/DSDXOb/tPL0spNwyVbE1UXz9
         TOw14niJ97LrT616tdGLrMtJYgjP8NqZxDxraLmOcS6AsrC53jqsGJvJkkXHSuR/rn5i
         DcQaDIhbqjoTtYomnJ7pKsMMUcBWYgvHcZNGQytRegRKAoS7qmJ7dgNfXW7jRQLX5io9
         3tnuB2RIfUFojUjs4JpD0grGM04XyOO5BCGzwbCycCP3TUtezTOxeLGjYNuSMfR9Tvx5
         6mKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075165; x=1798679965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1H1gO4dstg+c7qQrlPwW3wrhUJwkk+bUP3UxYwq+5BA=;
        b=RxbVmf2A+G4eDn/iRqab4RZ06cYiUvXjkKoqwkshj3zlVBabJeU40t6K2V8SmGbCil
         OpaB2Xz5HBv+A6JbKiV9hWBshA41rZiHfjJ+P5NR5SemnGop7vecaRWE5FuCDDsJ3Ft1
         SAqY+DL2rRsDczZ8gfGol83yghKoIIWkVM7idlYbgL3fN81LV1jZ3dUjmI3rJaCThtl5
         UqqAzTjrhGx0A1dccqyvH00ONu7DWyPtmg0zgwvRhxQUUCOmjaG0diVjPDj/PEgJeqdE
         wiDHYK/a5whr79RRy7jokxsx3dzxcz51WayrFUAUlShJ/U3uUa+hruPxjMQ00qrPGZTy
         Gklg==
X-Forwarded-Encrypted: i=1; AL+hErGhojsLHS/ywOSRfH8+PWwyP5wlThxjB8fa6YyX0tJ0ENrj0cE1VgB+v6aF7SB2XjOB5PgSG/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaahcY/sFkzS/Nd0VfzeTBxn+0AEPOZBQrS6IpsP789FdvJlBN
	v47gflVeHVq3KsA8a/XWcF4E50r7vZhcMSZbU7Dlmlhc5JbcKvZ33AJ46w3cp+Ftx+4=
X-Gm-Gg: AZFdTZcRKbtaxcxR3oKTR3gdYnBHKKZIFejfNrWDbi/g8cGrsDLyUEsdDaJzWrtvqhf
	TJVc+yBjwWuSjDePC9N/FWiPSxx6KqIEJLeXOrtaAzoK9nrdanxxGK/XfYJcpY+/dQoBgPlV2n9
	zWj4yqAWPkwzvm9XOkAF3pfkpqbn1lw0en8FasOXWs1PUCP3L4emJhWtlajlwDig4xOdJU6zAQc
	2MGEZwkI1FQLvLRYhes2pxqGYLAqqYbZSawc9rToL+Jr/KXBVhjNV3Ohad1GloJxpPQhHirgy0m
	cOMe22V9LXWHVDQci3Pw4YUhS/CvbvZ5/NzRf7radkSPt2s1TJIgvdaOyBlECTCYXU8KU2ZU3KJ
	NmOeOSYMmabNPG1pzAJfwfdyZJ7j/BBTWfbVkAKYagdyOhgSM9lgaibtNnD1swhd2NLPE+1jypF
	Niei7gB6qIitw3f0m3P6LH4PW9YGL7LVIIV/RBuZtsNkncNjgA+QbHKHeL602UYzdmE0zWlLLLQ
	wXjsPJq7wKCH3EFjNqU2Pb9FsVKLglRcShkz0vydipQvyX/FjQBej9jsd1Izoo4CTxC7rn6VLpA
	KNm6/vjvu5sRZUqSyAOBoe0+bGW/VpeydpT1E3oy+f5iH4ffjfzqOUcu4JBonvTGjIkdzUGJj8K
	zKxbFkheLYsIgA8Y2/uyv7A==
X-Received: by 2002:a05:7022:281:20b0:1b5:5915:bb34 with SMTP id a92af1059eb24-1c9b40ec12fmr6390462c88.4.1798075164623;
        Wed, 23 Dec 2026 17:19:24 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm34766761c88.4.2026.12.23.17.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:19:24 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH v2] ksmbd: charge RDMA writes for the data they transfer
Date: Thu, 24 Dec 2026 10:19:16 +0900
Message-ID: <20261224011916.730-1-choam2426@78researchlab.com>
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
smb2_write_req_len(), which only returns Length, so the required count
is 0 and any CreditCharge is accepted. smb2_write_rdma() then
allocates a buffer of RemainingBytes bytes before it waits for the
RDMA read, so the memory pinned by a connection is not bounded by the
credits it was granted.

Make smb2_write_req_len() return RemainingBytes for the RDMA channels
when Length is 0, so that an RDMA write is charged like a write of the
same size over TCP. smb2_write() already refuses an RDMA write with a
nonzero Length, so every RDMA write it accepts is charged for
RemainingBytes. A write that carries data inline is still charged for
Length whatever its Channel says, since smb2_write_pipe() does not
look at Channel.

MS-SMB2 3.3.5.13 tells the server to validate CreditCharge based on
Length, which is 0 for an RDMA write, so this check is stricter than
the spec. The Linux SMB client sets CreditCharge from the size of the
write and is not affected. A client that sends CreditCharge 1 for an
RDMA write larger than 64 KiB now gets STATUS_INVALID_PARAMETER. I
could not check what Windows clients send.

Tested with KASAN on ksmbd-for-next at commit 14be9d75aaad
("ksmbd: do not overwrite a delivered ipc response"), in QEMU guests
connected with soft-RoCE (rdma_rxe). Without this patch, 250 RDMA
writes of 8 MiB with CreditCharge 1 on a single connection drove a
2 GiB server out of memory in 3 of 3 runs. With it, those writes fail
with STATUS_INVALID_PARAMETER before the server starts any RDMA read
(3 of 3), 64 writes of 8 MiB with CreditCharge 128 succeed (3 of 3),
and CIFS mounts with vers=3.1.1 over TCP and RDMA work as before.

The issue was found with an AI-assisted code review, and the analysis,
fix and testing were done with an AI coding assistant.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
Changes in v2:
- Charge RemainingBytes only when Length is 0. v1 charged
  RemainingBytes alone, so a WRITE with an RDMA Channel value, 1 MiB
  of inline data and RemainingBytes 0 passed the credit check with
  CreditCharge 1, and on IPC$ such a write then reached
  smb2_write_pipe(). Found by Sashiko:
  https://lore.kernel.org/linux-cifs/sashiko-outbox-285255@kernel.org/
  Charging the larger of Length and RemainingBytes, as suggested there,
  is not enough: DIV_ROUND_UP() in smb2_validate_credit_charge() wraps
  for RemainingBytes 0xFFFF0001 or more, and the same write with 1 MiB
  inline then passes again (seen over TCP).
- Moved the notes on the spec and on other clients from below the ---
  line into the commit message.
- Cite MS-SMB2 3.3.5.13 instead of 3.3.5.2.5 for the server rule.
- Retested on ksmbd-for-next instead of mainline.

v1: https://lore.kernel.org/linux-cifs/20261223015851.18336-1-choam2426@78researchlab.com/

Sashiko also suggested refusing RDMA Channel values in
smb2_write_pipe(). The credit check does not need that, and pipe
writes ignored Channel before v1 as well, so it is not in this patch.

Tests over TCP with a raw SMB2 client, SMB 3.0.2 and 3.1.1, Channel
values 1, 2 and 3, one connection per request, 3 runs each, on
14be9d75aaad alone, with v1 and with v2 (same results for both
dialects and all three values):
- 1 MiB inline with CreditCharge 1, to a file and to IPC$, with
  RemainingBytes 0, 0xFFFF0001 or 0xFFFFFFFF: refused by the credit
  check without the patch and with v2. With v1 all of them passed; on
  IPC$ they reached smb2_write_pipe() and failed there.
- Length 0, RemainingBytes 1 MiB, CreditCharge 1: passed the credit
  check without the patch, refused with v1 and v2.
- 4000 bytes inline with RemainingBytes 1 MiB and CreditCharge 1:
  passed the credit check without the patch and with v2, refused
  with v1. On IPC$ it then reached smb2_write_pipe() like any other
  4000 byte write; on a file smb2_write() refused it, as it refuses
  any RDMA Channel value on a TCP connection.
- 4000 bytes inline to IPC$ with RemainingBytes 0 and CreditCharge 1,
  1 MiB inline with CreditCharge 16, and Length 0 with RemainingBytes
  1 MiB and CreditCharge 16: the same with all three kernels.

DIV_ROUND_UP() in smb2_validate_credit_charge() wraps in unsigned int,
so with this patch an RDMA write with Length 0 and RemainingBytes
0xFFFF0001 or more still passes the check with CreditCharge 1 (seen
over TCP, to a file and to IPC$; 0xFFFF0000 is refused). Such a write
has Length 0, so on IPC$ smb2_write_pipe() has no data to hold, and
smb2_write() refuses it before allocating: over TCP because the
connection has no RDMA transport, and over SMB Direct because of the
max_write_size check (the latter from reading the code, not tested).
DIV_ROUND_UP_ULL() would avoid the wrap but also changes the checks
for QUERY_INFO and IOCTL, so I would rather do that in a separate
patch.

Tom, Namjae: do you know which CreditCharge Windows SMB Direct clients
send for an RDMA write? MS-SMB2 3.2.4.7 computes it from Length, which
is 0 for an RDMA write. If Windows clients send 1, please do not apply
this patch: it would refuse their RDMA writes larger than 64 KiB, and
the memory would have to be bounded in some other way than through
the credit check.

Sashiko also suggested allocating the buffer only after the RDMA
read/write credits are granted. Those credits are returned as soon as
the RDMA read completes, before the data is written to the file and
the buffer is freed, so that alone would not bound the memory.

The patch is against ksmbd-for-next (14be9d75aaad). It also applies
with git am to linux-7.3.y (v7.3.10), linux-6.18.y (v6.18.70) and
linux-6.12.y (v6.12.123), and fs/smb/server builds there; not run
on those trees.

 fs/smb/server/smb2misc.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/smb/server/smb2misc.c b/fs/smb/server/smb2misc.c
index 4103a33e6..5aa7d049f 100644
--- a/fs/smb/server/smb2misc.c
+++ b/fs/smb/server/smb2misc.c
@@ -281,6 +281,17 @@ static inline int smb2_read_req_len(struct smb2_read_req *h)
 
 static inline int smb2_write_req_len(struct smb2_write_req *h)
 {
+	/*
+	 * An RDMA write has Length == 0 and the size of the data that the
+	 * server reads from the client in RemainingBytes. A write with data
+	 * inline is charged for Length, whatever Channel says.
+	 */
+	if (!h->Length &&
+	    (h->Channel == SMB2_CHANNEL_RDMA_V1 ||
+	     h->Channel == SMB2_CHANNEL_RDMA_V1_INVALIDATE ||
+	     h->Channel == SMB2_CHANNEL_RDMA_TRANSFORM))
+		return le32_to_cpu(h->RemainingBytes);
+
 	return le32_to_cpu(h->Length);
 }
 

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

