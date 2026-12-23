Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991142;
	b=foG/TWcvkLNefSrcVjREiHSwrfKSwgT1r/rfZXrO5y8vzaJTMxcupu5/jWvI+5J+k/Dc
	 6EE98ja16/NEmpF4wu2/bGrB1iSnNYxyDJmI1cxzKibEXr41cH2fwfi4lwCRY7EWmNRd/
	 Yo1YXK7sO0me9y1Ib0f2BHzOTHsEUu191DgA5H1r6x8Z4j1sRg8DUJmyhymDPhm6/10uQ
	 9psJ3L3nkNBZey5OGhn6bnaEZxaER7kQwumAfRBunYpyJYyY3WA905Mgu1HiCV3ZOA1/w
	 a7uT1ZLZ0LcB4BkXKPqBoWXZBsq/auYIIHfwSLPbtx1zS8EOWWbx6ZokG6H87wrKtXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jsxtO5G0ssSfGfC/q+XRzXZpuV1JQlfW+dArV26yxKo=;
	b=F98CdfoD8Yk3tQ1tPXX4CWQS0pxBuumMTIfJStisQqfVDB8fk/6KuR1wSWA7qOzYz/LQ
	 sKmkoUH/RKsZCx7rRKN0YbC3LFuIA78RGLL0L//UgFOipF27a1BUEpxa7KP5UmpvPpQQn
	 XUL/MPcOCVXCvVNPUw9Vin0JhuuTcuQdaHfiIOnZWKlqxyHbZBuDbxcri9D7NS92+VMaN
	 tfy0V+9Yxj/SGis740vrrJuOfPQ6QHQ0cOlZ+2OTOdViD8WNVRY2lq2krWWAcrOeZ8l/l
	 WR6/lNw4QFND0NHB3lm3Rkb6INgustDe/nZrmqJxSvfP86W04r4pBNbeAgoSlkYkiDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DBCmtBmu;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A495606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 01:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A495606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DBCmtBmu
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38af265f23cso2572379eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 17:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797991141; x=1798595941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jsxtO5G0ssSfGfC/q+XRzXZpuV1JQlfW+dArV26yxKo=;
        b=DBCmtBmuRfrCSIlNsNJuCJgIxPekITrfDbp4hSbihTLsxdjjYVCbRsdsl85hy9a/xM
         I+ktmL15J/To3OLqn0nxMGphlOPHHt1ZhWcfdCVFSAGtdEe6t4QHcgRmMjQF7fzPu8gV
         1rNzHszG3SJ1Cr/qSd1u2Tsk+dAF+8xwSlD7v2joJd3rmycc1vS96W/nBoM5kHM7jj6b
         0fFbJiehe4V0b1FAsgeh43edakyQzq8Kg5bbQaMjnL1WgBd1UCecI4NYRXB3eym+QHaf
         /DLyuugVK18+5aSpQ5E/bg5BoA7StVKesTKR3Wi0OYuxL0M6MwL5V9DYQaZv5IlMdTYh
         eP2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991141; x=1798595941;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsxtO5G0ssSfGfC/q+XRzXZpuV1JQlfW+dArV26yxKo=;
        b=r3BTQau5V/guHc2WPjLWUEDQJDko/JyG5sIIo0WxsKvJ23y3K1CHKe4GS0Ewes6Zfw
         jOWelWvxqXfiCEgCuoPY4izp3vQe1Uq8qNNDUKWKgCcgATpY/E60owcosgAmW0PgFoZJ
         m+hjo/wQQ8SBhhlIJVkWo4JSjOA4nYq78lfET2y/38+YT9DzwCr0+GrXlF4sY5xzjJ0b
         /6h53V0wP5jHrmK0/3DJPkqskC70g3Kw4+7QO+4o4bslxFkzuC/+FXOlNnfbb2aovbj0
         TFrlW5PIu4/IIoM3j3n0CLQKH10xMMqU8sF0m94csRVqll1kdtiiq8mPHM8YBbYuawOn
         ghyQ==
X-Forwarded-Encrypted: i=1; AL+hErHDxCFvEo9NRLimDeIfhM2jjEeELJQ1H5C0N9y9BDD5UCsTZ/N2nNo1/GpAFm7u8ZtXhJBlXx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd6VdppbfJQBEXwpxyIu4Xyr2sN2KQqAZT4fYiEg6imb4Q5gW9
	ayIX0TSkERtbnzkLMYyXvIUafpVOG3ZjB0xsLBvFYEeHtDAWINn+xAZ66lKi+1j+bNk=
X-Gm-Gg: AZFdTZdEj57dYUYClzm7LDT5PZFlk/G0qrSk8XlNgDhMj1q1+9wyyapf1e6Qx6ZGbmI
	5KyVx3w9Dcj2LYppdA+miDIfdT4PZbIrJI4FS/8Uo31J05RpHsJ/C6ZOPrnn+OjtJbycWeeLuUs
	ejBk/rO6xPlC2aM8dHKRzr/J4yxSh8bYFqfIwXP01AYMcgl1oFEXHDMO1WmUx19lKdDQs35yF3G
	zKxb38JPm1usQnpspQN8LAVIK17h3wy00nQXpYbIBaNsAthBHvcolLDLflj5roYKCtE+dWz3KJi
	Z0f6GnW+HRnW7RkQ95CJG82LrhXqV47djrefRu1tv2eBz5dA6X1V/AaEOlj0p7lVUkc0FhVKCoO
	nQA0SHe4beNsm3JgQiQqW/L2AmE0XvgSm4rHQl1cq8oNPVV8MfSm82fUYTAapgV6bK5J069c0E6
	83wJ9QnljuAxrDkohXnAI4m16xSyPM3eYlpB1I/gbjE7yf5TTQWyau+wKWm68lr6QrT/hgPKaGE
	Ld488K5UyjyVTbcqfeFwEqaMfyyhUBFsG8UAUn0sB555vZ1pQ0v5bAt2VFgoMwAhWyvSyUTXDqf
	xYTdz+cUWfcqHeJwAiYSEAYdM5V+4GU6VYDT1kdpmC0vv5t1ucTg/NtLPfcXh6GQloFHjL4km1Y
	EKODlD/Is7aKtWmqHUTkvsg==
X-Received: by 2002:a05:7300:8c2c:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38b182d1f26mr5289913eec.10.1797991141407;
        Tue, 22 Dec 2026 17:59:01 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm12147601eec.15.2026.12.22.17.58.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:59:01 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH] ksmbd: charge RDMA writes for the data they transfer
Date: Wed, 23 Dec 2026 10:58:50 +0900
Message-ID: <20261223015851.18336-1-choam2426@78researchlab.com>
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

Make smb2_write_req_len() return RemainingBytes for the RDMA channels,
so that an RDMA write is charged like a write of the same size over
TCP. The Linux SMB client already sets CreditCharge from the size of
the RDMA write, so it is not affected.

Tested on mainline db76e4b3b62c (v7.4-rc7+) with KASAN, in QEMU guests
connected with soft-RoCE (rdma_rxe). Without this patch, 250 RDMA
writes of 8 MiB with CreditCharge 1 on a single connection drove a
2 GiB server out of memory in 3 of 3 runs. With it, those writes fail
with STATUS_INVALID_PARAMETER, writes with a matching CreditCharge
still succeed, and CIFS mounts over TCP and RDMA work as before.

The issue was found with an AI-assisted code review, and the analysis,
fix and testing were done with an AI coding assistant.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
The patch is against ksmbd-for-next (14be9d75aaad). It was tested on
mainline (db76e4b3b62c). smb2_write_req_len() is the same in 7.3.y,
6.18.y and 6.12.y.

MS-SMB2 3.3.5.2.5 computes the expected CreditCharge from the payload
size of the request (the data within the variable-length field), which
for an RDMA write is only the channel descriptor, so this check is
stricter than the server rule in the spec.

Not tested with Windows clients: one that computes CreditCharge from
Length as in MS-SMB2 3.2.4.7 would send 1 for an RDMA write and now get
STATUS_INVALID_PARAMETER. If that matters, the alternative is to keep
the check and allocate the buffer only after the RDMA read credits are
granted, a larger change in the smbdirect code.

The reproducer and the test details go to Namjae separately, not to
the list.

 fs/smb/server/smb2misc.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/smb/server/smb2misc.c b/fs/smb/server/smb2misc.c
index 4103a33e6..c96ae32e4 100644
--- a/fs/smb/server/smb2misc.c
+++ b/fs/smb/server/smb2misc.c
@@ -281,6 +281,15 @@ static inline int smb2_read_req_len(struct smb2_read_req *h)
 
 static inline int smb2_write_req_len(struct smb2_write_req *h)
 {
+	/*
+	 * An RDMA WRITE has Length == 0 and the size of the data that the
+	 * server will read from the client in RemainingBytes.
+	 */
+	if (h->Channel == SMB2_CHANNEL_RDMA_V1 ||
+	    h->Channel == SMB2_CHANNEL_RDMA_V1_INVALIDATE ||
+	    h->Channel == SMB2_CHANNEL_RDMA_TRANSFORM)
+		return le32_to_cpu(h->RemainingBytes);
+
 	return le32_to_cpu(h->Length);
 }
 

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

