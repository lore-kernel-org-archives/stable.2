Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985747;
	b=Iezu17jZn+mjGCK8B5AHfjqcR3dXdShpI/zyLgmIUq6EdloKyJVbg+Q0Rej+YJXTyLW8
	 8Err81VatjYXPWqdR4A0DEG2lzDWmeBym/3Boh5+Ft4tlPw6C6ob1txkw4lbDpaYp6uvF
	 IUDZeyFessjqxb1fluhmpbkRW869zqILWKiBTh4GvlJgEcq2Nzqvg7RE0fQC6g5Hjs2BE
	 ZawKCl+7acZGi4d4zsUt04oHHxZsX05WJPfNes6Y9KUjYn7/MWWYFVQDkEWyEV9MU22Ox
	 jQa9UMdF5GHAK6/NlIrirpSWerCwMtl+iJw36FpkkgUSwUlTE0CLcO3UcSJau1QDbpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985747;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PuCmrXtY0FR9q8BkR05HpASwaSKOkgwtrZydBOj3894=;
	b=ltPY8g3dckJa0qi0kfNpv7sP5c5gwy+EopDfbOdDJCCqN5V3Es6mZ0kwVUcUKx6RGIOJ
	 OIelLdryvUJ0xVrhGY0PUDunuMh/jCgJKfLmN6P7vkJHvTEcSaMSLzK9LPKK77vUGZNI6
	 xM72xj+aSLiRfuoOZTqzDINsUpCwf21txT9W5p+lPDoGx3ysbt5QWhGmjjvTUmWKDT9bu
	 AFzfbPe9kaJbOUTi/LzREFXy3EHnc08OCe1JiteIxf+/WA3fm4yL0guV6ZBgCqF7TIbCq
	 Q0qDLUANxzmgz3AhkPpHP3wrRFyuPfzCJLrjYY+K3YNFvRQWbxAxdcGTHUJSl63RDRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGpJio0N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259C5606A31A;
	Fri, 11 Dec 2026 10:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGpJio0N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 968881F0092B;
	Fri, 11 Dec 2026 10:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985747;
	bh=PuCmrXtY0FR9q8BkR05HpASwaSKOkgwtrZydBOj3894=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FGpJio0NuOh0H9mIDKacvQdfWPoCwyQHW1J9gPuG0kHkeabFL4mD6WKjjo78/8Fau
	 Y33149WG+pOol2tkItYX8AWbXiz/ayUDQug4SwY4q0eSUldYhwTFofSyQzEaQParwI
	 7NBgEOmm7x/wCITn2aCbr0HTztEo8DRIAZzp3t8caaVWJaMbCSf0AJH34R+8ZL9KJc
	 xdwkkV5xv1+ku4NbAFbDY0gpjosG+gRvOjG+0IWzsGUHQcEQZhsk2uJPv4v2U2rSO6
	 H/yVpRSew6LM2SsB1gEbJvflYVgI/cG5hBhenytKqEzCl3ZCnAvLpsbl07EUtLh1pd
	 NoGIEnJuAWXEQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/10] tee: qcomtee: Validate QTEE message buffer offsets and sizes
Date: Fri, 11 Dec 2026 10:40:32 +0000
Message-ID: <20261211104200.3403178-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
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
arguments from oic->out_msg without validating the total argument count
or checking that each buffer's offset + size fits within
oic->out_msg.size.

Validate buffer sizes, offsets (using check_add_overflow()), and
callback argument counts against the backing message and caller buffer
bounds.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-d85a2dc7-1b6f-419e-9487-a52f763aeb3f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/qcomtee/core.c | 54 ++++++++++++++++++++++++++++++++------
 1 file changed, 46 insertions(+), 8 deletions(-)

diff --git a/drivers/tee/qcomtee/core.c b/drivers/tee/qcomtee/core.c
index 2f85fbaad4f6..8567d2954a31 100644
--- a/drivers/tee/qcomtee/core.c
+++ b/drivers/tee/qcomtee/core.c
@@ -495,11 +495,23 @@ static int qcomtee_update_args(struct qcomtee_arg *u,
 
 	ob = ib;
 	qcomtee_arg_for_each_output_buffer(i, u) {
+		size_t offset = msg->args[ob].b.offset;
+		size_t size = msg->args[ob].b.size;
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
@@ -545,17 +557,43 @@ static int qcomtee_prepare_args(struct qcomtee_object_invoke_ctx *oic)
 	/* Use the output message buffer in 'oic'. */
 	msg = oic->out_msg.addr;
 
+	if (qcomtee_msg_args(msg) > QCOMTEE_ARGS_MAX ||
+	    struct_size(msg, args, qcomtee_msg_args(msg)) > oic->out_msg.size) {
+		oic->u[0].type = QCOMTEE_ARG_TYPE_INV;
+		return -EINVAL;
+	}
+
 	qcomtee_msg_for_each_input_buffer(i, msg) {
-		oic->u[i].b.addr =
-			qcomtee_msg_offset_to_ptr(msg, msg->args[i].b.offset);
-		oic->u[i].b.size = msg->args[i].b.size;
+		size_t offset = msg->args[i].b.offset;
+		size_t size = msg->args[i].b.size;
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
 
 	qcomtee_msg_for_each_output_buffer(i, msg) {
-		oic->u[i].b.addr =
-			qcomtee_msg_offset_to_ptr(msg, msg->args[i].b.offset);
-		oic->u[i].b.size = msg->args[i].b.size;
+		size_t offset = msg->args[i].b.offset;
+		size_t size = msg->args[i].b.size;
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
 
-- 
2.56.1.987.g2ec0ab4260-goog

