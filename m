Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512226;
	b=SIKoeHvIbC/3yRfLMC1It+lTw6oAOihbARSJ4oOEz3MMk6LMw5fToMgOvBJb5FZQkfsn
	 U+jtEPIw8qHkT48LqWWLdHkFPiS5LJSZWPZk9va8gKHGZKb45yc7lsl6uHA+j1CQiHNbs
	 TiHKmmhTeqprEQli5c/rH6T6A8XU99tXNjn+VigAc/Bbkpt3vYJrZZNjNgGuBS/rHB7Qt
	 pJ9CR3nxGS/63XEjEt3rLNAWHZ3vmQ1kVftVmQXc9FbY5XElkHO4N7RR3KDxmjU4H99Jj
	 zNvnH9Ky7qtyQIwImwRUivMRXwt7MGlP+FmzfujPXIwKv19FIPTMMyMXrNX+NrsuEMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cKA/Q+KVUlIaC9YemGa08M3UG4IV/92qAMqmlaIv3S8=;
	b=ovdFtvyl77F9ltZSBy4+wwqE73tWvqnnvHXHYMB4FmtK/7Z3o60IQWapl/RiL7QIqCnV
	 JTefCdJAE79dpBRwOdgvm59Rn4XZFMH1TheL5wHD+EAWTx22rtPovKOjX6B+aIcCoZlt9
	 uwXnzJ78iwRLajq96nFEIf49w1cYi8sh+aC+V/WDgio6WisJPUvZCU47F+kilhG8cwEGg
	 ip/+9o/gdDbvT4vE7uMTsSvfEUrBIh5FXDIezVmVvrX49FPXQrHaaQkGK8zqkts1h2ga/
	 m9tspJBB6M3ghlXFoJ/QBWBuQqXh7kGOJUZyqIWuqWidwdzyNhQlLinFb7zuAonD1nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UapLtFdU;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AEA606A336
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4AEA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UapLtFdU
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862b090e41eso1178386a34.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512224; x=1797117024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKA/Q+KVUlIaC9YemGa08M3UG4IV/92qAMqmlaIv3S8=;
        b=UapLtFdUJ2Zbk4wA4dGVPYWtnsCQUCm61U9rkwPJ+JdcKsSn48/WXO/f+4XQEjhsDY
         a152T2cMmRkgJPXDB1tE0iUHYlNXi1/+DVHEzRXhl9EXf033nR+9K5aFqqzqybE1/28p
         9SG5lVA49aUkskxzgJ7bch9GixSzaWEtVA6OOVkUxiT+9kvVGh7leo0efVCYQXu4MWof
         7FC4msuPbYoP83UO5m6tWhoT+FDti+HUN3ArDMlvtCAYct2UMt85qBj1iBBejmuvezTf
         AG4f0WtzK3LDVaghFPagSbDP35y8zeNvnnHd+iuSnMqZT6GRBr+CoQi6dhSWlCM8mnbe
         gHSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512224; x=1797117024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cKA/Q+KVUlIaC9YemGa08M3UG4IV/92qAMqmlaIv3S8=;
        b=jP6m5ajTd/35GOnTc6VnoTGGeKWlYq20pHcpphd7KgmNVrmYrP+6yqVHu4OAatdJn6
         iyn+/pooDOPNuiXqVnFHf9QoUYgd/yS9+3jztBIEGFpLUGR2osbBDDK6pysQpeqes5QL
         AKPPBJe5FWT0B71NVpclwBqVYuiLuy/Azwtq96fo5BeY1ZFv+Qxx2xFRy123xbuybQLY
         pQ170pc7QBBT0iG6DhlWJQEVIGm4wL4gQ8PPXA8rLAh5QqyPLU+uMXGjWqPlJeKjXHYL
         M9yZEFxebLFUlrTDRs9ndd0mZD5/+kKCQS+w+Gr8H7MRdDyIPzYa8GoRzBsM10HRrGlh
         t7aA==
X-Gm-Message-State: APuU4Z/oKJb2zShX/8DehIzdq7xguchthC3BFx+XfCUB/2NvjBojYnIV
	usoqAueAv7gtZc0FnCeWBpJiciL9/E1Q808NiZ1UAr9dwSQNmWxuumx0mYMlh6/MarNM8c7377o
	INKGi4Hw=
X-Gm-Gg: AZFdTZfZxYzmlsrS7RZk6Lzs5vTsJQFZG6kYdI2nkpYRWjxobJ/Gk9QopmYkexUelov
	Z++F+p8JUu0304klhgFRJuwKjwk9lx6cIdDfP9NlCqX6GGPmDb8zedDu2lMduzW9V4qsAoFZZLZ
	QuVAGESrIxWJ+RJskNHHFwrwP9Ct2fJ50Wu952GZIsh9sMqnHD3D1qthnknB4M+aH++58pAXmFB
	6edPlarvWnzrZqPdWqOopyn+Quj/ZnZsy1RIXpTeG+xjKR8bxEUv8Wbq4j/XurO/EKU1l+X+Pig
	hAA1FliQydb8ocUn14e1yZMsMUpv+kquhBxVdM30HaeDTQQysE+CF4PeuUcoFMcB4SwnrImpYpk
	+oYdY08/uwblSiQuD4WitRwGi5v7yf325FLJgOyGiM6S9wo8LOF0Uy6NGnp1Hbr+o6KlolBXCoh
	eq5X3NLd3XSxKwrttXmBjUkYqm49B00MShOveulMPxBhjdQ9Y2MXXuGogkuAkWiAd9Grw9jSf7C
	EC0AAjY+cvBm8VZAphfr5Qa+PokwLaaSwn0cr5upVRNNJc5FDe2fflcWtE7ZZZ5GtQeCRbT85FI
	3bzhQRyxm/mRYmhbGJ5fFSvXp7yUPlx9fAskvm/elQkXYlBH5m6SsAJFIHO1ERMheCS0dmBHrk8
	Fn/8BZgX3gg1NqHFi+VdInPWlGQl2euOVVjDx8wONQ7FWlouoOLPQ0ALxTA==
X-Received: by 2002:a05:6830:6412:b0:845:8d86:9f7a with SMTP id 46e09a7af769-863f898bf2amr6792385a34.10.1796512224590;
        Sat, 05 Dec 2026 15:10:24 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm6309624a34.16.2026.12.05.15.10.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:10:23 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 5/9] io_uring/filetable: don't install O_PATH files
Date: Sat,  5 Dec 2026 23:10:08 +0000
Message-ID: <20261205231012.3977993-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231012.3977993-1-axboe@kernel.dk>
References: <20261205231012.3977993-1-axboe@kernel.dk>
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

Commit e49d115878796b7b7f77f821d67b7b2f7ccaf400 upstream.

IORING_OP_FADVISE with POSIX_FADV_WILLNEED on a fixed file that was
opened with O_PATH can dereference a NULL pointer in the readahead code
of the filesystem.

The opcode handlers are written like the system calls that they mirror,
which get their file from fdget() and so never see an O_PATH file.
io_uring has to keep that true for req->file. io_file_get_normal() does,
with fget(). io_file_get_fixed() checks nothing, so a fixed file table
must never hold an O_PATH file. The register and update paths take their
files from fget(). But a direct open, IORING_OP_OPENAT or
IORING_OP_OPENAT2 with sqe->file_index set, installs the file that
do_file_open() returns, and io_install_fixed_file() refuses nothing but
io_uring files.

With O_PATH, do_dentry_open() returns before it calls ->open(), so
file->private_data stays NULL. generic_fadvise() has no check of its own
and starts readahead with that file, and fuse_send_readpages(), for one,
dereferences file->private_data.

The fix used here is to refuse O_PATH files in io_install_fixed_file()
as well, so that a direct open gives what an open followed by a register
gives.

A direct open with O_PATH now fails with -EBADF. Until now the slot
could be turned into a descriptor with IORING_OP_FIXED_FD_INSTALL,
passed to another ring with IORING_MSG_SEND_FD, and used with
IORING_OP_FGETXATTR and IORING_OP_FSETXATTR. No program that does so is
known, and a fixed file can't serve as the directory of a lookup.

Fixes: b9445598d8c6 ("io_uring: openat directly into fixed fd table")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/filetable.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/filetable.c b/io_uring/filetable.c
index 6a4d0bece0c7..ada4b27baca3 100644
--- a/io_uring/filetable.c
+++ b/io_uring/filetable.c
@@ -74,6 +74,9 @@ static int io_install_fixed_file(struct io_ring_ctx *ctx, struct file *file,
 
 	if (io_is_uring_fops(file))
 		return -EBADF;
+	/* Registered files come from fget(), which refuses these too */
+	if (file->f_mode & FMODE_PATH)
+		return -EBADF;
 	if (!ctx->file_data)
 		return -ENXIO;
 	if (slot_index >= ctx->nr_user_files)
-- 
2.55.0

