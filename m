Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024959;
	b=fujPMBpHcnSkay/WB410XhFMaz6tYenweXxriXhN57gh/ektWinv3MStbgXVpKwgZn5n
	 jz5e4FjgL1miBMuV2MJHjMWe9iOS/c08DQ3DP4s0FCNWZzLSsLsKji9jkX7mNmobm+j6c
	 RrzA5ZJaUmuv7ddhsAxsgQqYBafrqm/aecy6Zq4UX/kGwt4w1NOlYPS4mNQnuAH8pDnoA
	 26WZLn2vJd4o99JuAXK5CGRvN/VDI/hoIoD+8SJEEhaB60Ja0lAqALZAWGx89efin2ZL6
	 4xKfP+i9bsYTJEL2syqaCHounUVbgd0O3ebSTXy9gPNGZxK6noI0PIu+c2bfj5Rn9Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024959;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UJB+ZROV9eqUAUj6oSEh1XR6zaX/oXZD3vOcMGG5t4w=;
	b=rHItL/u6gUlJgNVDZopQldSQnod1qdpmBeNq6UY61P37eo/1nIfx4Ngr5J4ivHlbhqCs
	 UTBkaFq/UYwupkG8W1ani7KAaAsVOKiM5tZsCgQLtPtX8RYzyHbjYfZFExDFBd2ERQa9f
	 Y0qSCZIAacmOzFl6v/gkrqlFuqhmAiJQjh+UETa01x6ZeFJTBloDlV0vdPMI3i+zzFjxB
	 Zh7nhA6itqrUvLMZ43ba+cBmWYUbVD18BCVU3JRYcjxSRY0hNNBD9r53JkhdXdVQK5Kow
	 iCaaHKgVs7/ecb2nah7tR3aQlq0IAKm9hU1Gfe79ylCSqKvWXKDq8T2YCIU0v3jTTzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cg4baPs4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8D2606A31A;
	Wed, 23 Dec 2026 11:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cg4baPs4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A22B1F000DD;
	Wed, 23 Dec 2026 11:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024958;
	bh=UJB+ZROV9eqUAUj6oSEh1XR6zaX/oXZD3vOcMGG5t4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cg4baPs4LMht3X8J1OvnzImDE9N/0mQLZX4P54I89/lltsCUqT/rXsSB2UicdEAEM
	 KQK1psfHC3rxczmt2TDXnQxQXkP/jXInGdguY/yNGk/inP1BLHCoRQlVdRTpGJmULb
	 sLwKTeUrx+Tjeq/IGb8VnHuaXmfYBDIU3uZNyRG/LE247C4tbjMWx6hhyTdWMRUeGq
	 YrJ/cTju483PP/o15i6UCIXCvCkIHbtC1Xv1eMhwM2vvWdRZfRL/J6Q4k987c/r+UN
	 0gM2Co7k8Sm1mHTW4QeHf5uPqpDmd9pfo7NfACCRouDmgliXipJIyenD3d277ZxERW
	 DxLcdT/fhUIXA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 03/10] tee: qcomtee: Validate QTEE message buffer offsets and sizes
Date: Wed, 23 Dec 2026 11:20:30 +0000
Message-ID: <20261223112206.439748-4-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223112206.439748-1-lee@kernel.org>
References: <20261223112206.439748-1-lee@kernel.org>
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

qcomtee_update_args() copies output buffers using the offset and size
returned in the QTEE message without checking that the size fits in the
caller's destination buffer or that offset + size stays within
oic->in_msg.size.  Similarly, qcomtee_prepare_args() parses callback
arguments from oic->out_msg without checking that the message header and
argument array or each buffer's offset + size fit within
oic->out_msg.size, and reads shared-memory message fields without
snapshotting msg->counts.

In the async message path, qcomtee_get_async_buffer() accumulates
QTEE-provided buffer sizes without bounds checks or snapshotting
msg->counts, allowing offset to wrap or exceed oic->out_msg.size, and
async_release() trusts msg->counts without checking it against the
remaining async buffer size.

Snapshot msg->counts and shared-memory offset, size, and object ID
fields with READ_ONCE(), validate buffer sizes and offsets against the
backing message and caller buffer bounds in qcomtee_update_args() and
qcomtee_prepare_args(), bounds-check the async buffer calculation in
qcomtee_get_async_buffer() and qcomtee_fetch_async_reqs(), and validate
msg->counts against the available size in async_release().

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-d85a2dc7-1b6f-419e-9487-a52f763aeb3f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Drop the redundant qcomtee_msg_args() check per Sumit Garg
 - Snapshot msg->counts and shared-memory offset/size/object-ID fields
   with READ_ONCE(), validate header/args size in qcomtee_prepare_args(),
   and add bounds and overflow validation in qcomtee_get_async_buffer(),
   async_release(), and qcomtee_fetch_async_reqs()
 - Rebase onto latest linux-next

 drivers/tee/qcomtee/async.c | 71 ++++++++++++++++++++++++++------
 drivers/tee/qcomtee/core.c  | 81 ++++++++++++++++++++++++++++++-------
 2 files changed, 125 insertions(+), 27 deletions(-)

diff --git a/drivers/tee/qcomtee/async.c b/drivers/tee/qcomtee/async.c
index 5849e5161203..80ede1cbdcfd 100644
--- a/drivers/tee/qcomtee/async.c
+++ b/drivers/tee/qcomtee/async.c
@@ -68,30 +68,63 @@ static void qcomtee_get_async_buffer(struct qcomtee_object_invoke_ctx *oic,
 				     struct qcomtee_buffer *async_buffer)
 {
 	struct qcomtee_msg_callback *msg;
-	unsigned int offset;
+	size_t offset;
 	int i;
 
 	if (!(oic->flags & QCOMTEE_OIC_FLAG_BUSY)) {
 		/* The outbound buffer is empty. Using the whole buffer. */
 		offset = 0;
 	} else {
-		msg = (struct qcomtee_msg_callback *)oic->out_msg.addr;
+		unsigned int n_args;
+		u32 counts;
+
+		if (oic->out_msg.size < sizeof(*msg))
+			goto err;
+
+		msg = oic->out_msg.addr;
+		counts = READ_ONCE(msg->counts);
+		n_args = qcomtee_msg_idx_oo(counts) + qcomtee_msg_num_oo(counts);
 
 		/* Start offset in a message for buffer arguments. */
 		offset = qcomtee_msg_buffer_args(struct qcomtee_msg_callback,
-						 qcomtee_msg_args(msg));
+						 n_args);
+		if (offset > oic->out_msg.size)
+			goto err;
 
 		/* Add size of IB arguments. */
-		qcomtee_msg_for_each_input_buffer(i, msg)
-			offset += qcomtee_msg_offset_align(msg->args[i].b.size);
+		qcomtee_msg_for_each(i, qcomtee_msg_idx_ib(counts),
+				     qcomtee_msg_num_ib(counts)) {
+			size_t size = READ_ONCE(msg->args[i].b.size);
+
+			if (size > oic->out_msg.size)
+				goto err;
+
+			offset = size_add(offset, qcomtee_msg_offset_align(size));
+			if (offset > oic->out_msg.size)
+				goto err;
+		}
 
 		/* Add size of OB arguments. */
-		qcomtee_msg_for_each_output_buffer(i, msg)
-			offset += qcomtee_msg_offset_align(msg->args[i].b.size);
+		qcomtee_msg_for_each(i, qcomtee_msg_idx_ob(counts),
+				     qcomtee_msg_num_ob(counts)) {
+			size_t size = READ_ONCE(msg->args[i].b.size);
+
+			if (size > oic->out_msg.size)
+				goto err;
+
+			offset = size_add(offset, qcomtee_msg_offset_align(size));
+			if (offset > oic->out_msg.size)
+				goto err;
+		}
 	}
 
 	async_buffer->addr = oic->out_msg.addr + offset;
 	async_buffer->size = oic->out_msg.size - offset;
+	return;
+
+err:
+	async_buffer->addr = NULL;
+	async_buffer->size = 0;
 }
 
 /**
@@ -108,16 +141,24 @@ static size_t async_release(struct qcomtee_object_invoke_ctx *oic,
 {
 	struct qcomtee_async_release_msg *msg;
 	struct qcomtee_object *object;
-	int i;
+	size_t msg_size;
+	u32 counts;
+
+	if (size < sizeof(*msg))
+		return 0;
 
 	msg = (struct qcomtee_async_release_msg *)async_msg;
+	counts = READ_ONCE(msg->counts);
+	msg_size = struct_size(msg, object_ids, counts);
+	if (msg_size > size)
+		return 0;
 
-	for (i = 0; i < msg->counts; i++) {
-		object = qcomtee_idx_erase(oic, msg->object_ids[i]);
+	for (u32 i = 0; i < counts; i++) {
+		object = qcomtee_idx_erase(oic, READ_ONCE(msg->object_ids[i]));
 		qcomtee_object_put(object);
 	}
 
-	return struct_size(msg, object_ids, msg->counts);
+	return msg_size;
 }
 
 /**
@@ -135,6 +176,8 @@ void qcomtee_fetch_async_reqs(struct qcomtee_object_invoke_ctx *oic)
 	u16 major_ver;
 
 	qcomtee_get_async_buffer(oic, &async_buffer);
+	if (!async_buffer.size)
+		return;
 
 	while (async_buffer.size - used > QCOMTEE_ASYNC_MSG_ZERO) {
 		async_msg = (struct qcomtee_async_msg_hdr *)(async_buffer.addr +
@@ -172,8 +215,12 @@ void qcomtee_fetch_async_reqs(struct qcomtee_object_invoke_ctx *oic)
 			goto out;
 		}
 
+		consumed = qcomtee_msg_offset_align(consumed);
+		if (consumed > async_buffer.size - used)
+			goto out;
+
 		/* Next async message. */
-		used += qcomtee_msg_offset_align(consumed);
+		used += consumed;
 	}
 
 out:
diff --git a/drivers/tee/qcomtee/core.c b/drivers/tee/qcomtee/core.c
index 2f85fbaad4f6..2d9bc70bd8db 100644
--- a/drivers/tee/qcomtee/core.c
+++ b/drivers/tee/qcomtee/core.c
@@ -495,11 +495,23 @@ static int qcomtee_update_args(struct qcomtee_arg *u,
 
 	ob = ib;
 	qcomtee_arg_for_each_output_buffer(i, u) {
+		size_t offset = READ_ONCE(msg->args[ob].b.offset);
+		size_t size = READ_ONCE(msg->args[ob].b.size);
+		size_t end;
 		void *msgptr; /* Address of buffer payload: */
+
+		if (size > u[i].b.size ||
+		    check_add_overflow(offset, size, &end) ||
+		    end > oic->in_msg.size) {
+			ret = -EINVAL;
+			ob++;
+			continue;
+		}
+
 		/* QTEE can override the size to a smaller value. */
-		u[i].b.size = msg->args[ob].b.size;
+		u[i].b.size = size;
 
-		msgptr = qcomtee_msg_offset_to_ptr(msg, msg->args[ob].b.offset);
+		msgptr = qcomtee_msg_offset_to_ptr(msg, offset);
 		/* Userspace client or kernel client!? */
 		if (!(u[i].flags & QCOMTEE_ARG_FLAGS_UADDR))
 			memcpy(u[i].b.addr, msgptr, u[i].b.size);
@@ -515,7 +527,8 @@ static int qcomtee_update_args(struct qcomtee_arg *u,
 
 	oo = io;
 	qcomtee_arg_for_each_output_object(i, u) {
-		if (qcomtee_object_qtee_init(oic, &u[i].o, msg->args[oo].o))
+		if (qcomtee_object_qtee_init(oic, &u[i].o,
+					     READ_ONCE(msg->args[oo].o)))
 			ret = -EINVAL;
 
 		oo++;
@@ -540,37 +553,75 @@ static int qcomtee_update_args(struct qcomtee_arg *u,
 static int qcomtee_prepare_args(struct qcomtee_object_invoke_ctx *oic)
 {
 	struct qcomtee_msg_callback *msg;
+	unsigned int n_args;
 	int i, ret = 0;
+	u32 counts;
 
 	/* Use the output message buffer in 'oic'. */
 	msg = oic->out_msg.addr;
+	if (oic->out_msg.size < sizeof(*msg)) {
+		oic->u[0].type = QCOMTEE_ARG_TYPE_INV;
+		return -EINVAL;
+	}
 
-	qcomtee_msg_for_each_input_buffer(i, msg) {
-		oic->u[i].b.addr =
-			qcomtee_msg_offset_to_ptr(msg, msg->args[i].b.offset);
-		oic->u[i].b.size = msg->args[i].b.size;
+	counts = READ_ONCE(msg->counts);
+	n_args = qcomtee_msg_idx_oo(counts) + qcomtee_msg_num_oo(counts);
+	if (struct_size(msg, args, n_args) > oic->out_msg.size) {
+		oic->u[0].type = QCOMTEE_ARG_TYPE_INV;
+		return -EINVAL;
+	}
+
+	qcomtee_msg_for_each(i, qcomtee_msg_idx_ib(counts),
+			     qcomtee_msg_num_ib(counts)) {
+		size_t offset = READ_ONCE(msg->args[i].b.offset);
+		size_t size = READ_ONCE(msg->args[i].b.size);
+		size_t end;
+
+		if (check_add_overflow(offset, size, &end) ||
+		    end > oic->out_msg.size) {
+			oic->u[i].b.addr = NULL;
+			oic->u[i].b.size = 0;
+			ret = -EINVAL;
+		} else {
+			oic->u[i].b.addr = qcomtee_msg_offset_to_ptr(msg, offset);
+			oic->u[i].b.size = size;
+		}
 		oic->u[i].type = QCOMTEE_ARG_TYPE_IB;
 	}
 
-	qcomtee_msg_for_each_output_buffer(i, msg) {
-		oic->u[i].b.addr =
-			qcomtee_msg_offset_to_ptr(msg, msg->args[i].b.offset);
-		oic->u[i].b.size = msg->args[i].b.size;
+	qcomtee_msg_for_each(i, qcomtee_msg_idx_ob(counts),
+			     qcomtee_msg_num_ob(counts)) {
+		size_t offset = READ_ONCE(msg->args[i].b.offset);
+		size_t size = READ_ONCE(msg->args[i].b.size);
+		size_t end;
+
+		if (check_add_overflow(offset, size, &end) ||
+		    end > oic->out_msg.size) {
+			oic->u[i].b.addr = NULL;
+			oic->u[i].b.size = 0;
+			ret = -EINVAL;
+		} else {
+			oic->u[i].b.addr = qcomtee_msg_offset_to_ptr(msg, offset);
+			oic->u[i].b.size = size;
+		}
 		oic->u[i].type = QCOMTEE_ARG_TYPE_OB;
 	}
 
-	qcomtee_msg_for_each_input_object(i, msg) {
-		if (qcomtee_object_qtee_init(oic, &oic->u[i].o, msg->args[i].o))
+	qcomtee_msg_for_each(i, qcomtee_msg_idx_io(counts),
+			     qcomtee_msg_num_io(counts)) {
+		if (qcomtee_object_qtee_init(oic, &oic->u[i].o,
+					     READ_ONCE(msg->args[i].o)))
 			ret = -EINVAL;
 
 		oic->u[i].type = QCOMTEE_ARG_TYPE_IO;
 	}
 
-	qcomtee_msg_for_each_output_object(i, msg)
+	qcomtee_msg_for_each(i, qcomtee_msg_idx_oo(counts),
+			     qcomtee_msg_num_oo(counts))
 		oic->u[i].type = QCOMTEE_ARG_TYPE_OO;
 
 	/* End of Arguments. */
-	oic->u[i].type = QCOMTEE_ARG_TYPE_INV;
+	oic->u[n_args].type = QCOMTEE_ARG_TYPE_INV;
 
 	return ret;
 }
-- 
2.98.0.rc2.307.g244b56dba8-goog

