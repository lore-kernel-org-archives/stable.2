Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548618;
	b=yqoZr/2irBwNpiAtP3CQ4Xvp2tM4Xrh+vXe/66Y2zoCUYOALsDAQAtCYNXCgFs4bnPtf
	 K1IRU+oaKfkpzi2+v4xxRJh9cgC6nldRJ2TWdNK5SuIyp47Ej0ocfjJ+3tz7eEiTIKTR6
	 +sveRYXsQRFKs+JUpCj1Bcv4Xgo68pRRsNushovRg4sHKzOi5lBZ7Tl3yUP+kCDnvCuXg
	 TrUSTjRaVf4FPydl/NBUh+95rEQXh4r5yZK3k6VPjEdxyNlKQIrrddOshhZeTcw8q5qKX
	 IlJfEW2pkEwfzLL3VGV0eZrAKc7PfCgcdE8nWmX+Mre57nB0k6ZJrTGZwjhkuQK5O+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548618;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9Nh4oANZyadjJNYwkZmJvrKDlp9aNjBswzmIvIqLllQ=;
	b=GAfd9y5wbP/mMeSwI4VZp5SptttqQBbC7voQfUZbBdz8OlryhFwyTst8mx+gvEGkgLo4
	 aw/aJZzXcdWbyNf0/QiE39pGoR4fEJwecE05pbO/qfUkzvuPJzlwJXJ3UlxSttuTc/4W0
	 aNzcUEC6nI+s8R8SSkRv6QYZjwI+xB+a9FrGOE+xAqpiyra0eVE0hHj3qg/DCirMm2tfP
	 /E7dfdRKU/BJF0Zf9KscIU+Mi2s+mX8Oax3AcDw3sVWaf0vFQh95K8SL92xyEv2ZPoatu
	 wj3kqsIjjcVNtI+JqvlcvGLPQedAKPBygmXY1/1dsFrDYeAf/DPHZ7G7SPBdIGyQXEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cG2fDg49;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA86606A685;
	Tue, 29 Dec 2026 12:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cG2fDg49
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798548617;
	b=sX3j0zNOBhvfbGzP/T8apRWlHNIt20scKFHr8Tu3J+lt0COK7D8q9pAYd3KIU0WT7hzb
	 UOvN2Az8ND7hPASkY7zH32HyRcJkpUIoV6+7vxxD1d9FqbMwOELa6wrEru7+NeMGeNUEG
	 QQepm1NcGt+8jz1uRhQQgTMfVqtrWUB0TKNiRbJ+x+Ldi62k3tySuK+93yatrOiVmjoDi
	 UxUMhFDVk3cxd5noNm4KQh+nLVEdtLj0lnu7UdN+V1tkmlDBUvBDdfox07OJbIxx4wsWV
	 a3PPcXCjppFJOGMIbO9UoaWjhIBWGVdZP+Xx+IhWK1FmL4zIeKCnl/9g5LKIiv8Njgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548617;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9Nh4oANZyadjJNYwkZmJvrKDlp9aNjBswzmIvIqLllQ=;
	b=NVOvHWYnYAc1gQtzlt+4EWb9Z+SZqj2xwUdNKc+kWNqJ9ufAiyaUW/KY0VlSeQPFa0Bz
	 /GFyEdfJyN4qi91qMWe6KRDrUuUM7N1hIZJO00WH1UIqpYRR8u6YPfNbf2KgbbA8pXEzY
	 ELwQ5XZ4HS0zCTc0FnHHp8kbVy8KbUvaPtTxz/1wNVJhFOaSaLitm/xymXLsE2pNI3e6W
	 d7sE8ZxKLXy+Ljx+PK+p7IRGBPCZcYxMJQJJ1kyOgiFIfBnISW0d+JilF+djBxWhr3+52
	 HZe+PP0jELmu0+VhDB623SlvT35vdRJukrOS8sP0NRWJiIvtAk96NTZimW1DBsWmonQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED51A1F000DA;
	Tue, 29 Dec 2026 12:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548617;
	bh=9Nh4oANZyadjJNYwkZmJvrKDlp9aNjBswzmIvIqLllQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cG2fDg49tYsijL9kxZ9+6xS9S2rNkGuyStFZ0iIFNrbAf0MFFDj2lJ3OSzhM2YeFJ
	 DfMcxzqNPpoSM1W1s59tN1mca+y00JhMI765guM7DO70OF++OdDc+Vg5DwQJE8uXa4
	 VgRk+B0sBOgeMM2+s7e8l4sRKzGi56aAA9mwzaVouUdp730MOUSuYTpT38r9JQeCvO
	 FkFEgdUgL+ALkLu/hMwKsRAhW+lYhn/hYGkfvB6z2QBRqQQJUZ1qWhdal7ZdwAq+6f
	 nFDqBVVPjU0dfX5JS34072ZPJZER95hcGRZRHwtBFlKaMAP7uw1b/PTPknAax+Z/AJ
	 OLY+5xrdL594g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D88F58663;
	Tue, 29 Dec 2026 12:50:16 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:50:05 +0200
Subject: [PATCH] media: vicodec: check capture buffer size before decoding
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-p-26-v1-1-1478f28569db@akamai.com>
X-B4-Tracking: v=1; b=H4sIAHysM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdIzNdw6Rkk7SUVHMDQ9NEJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAMrnF9BoAAAA
X-Change-ID: 20261228-p-26-1bc4fde7015a
To: Hans Verkuil <hverkuil@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Dafna Hirschfeld <dafna3@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>, 
 linux-media@vger.kernel.org, Arad Cohen <arcohen@akamai.com>, 
 stable@vger.kernel.org, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548604; l=3488;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=1ItiP2if/CfJ5ps6koZ7ciyrmKHk66pflO6C304OZIg=;
 b=ec0nXX7yfdoaATNkfcFME12032ds8DvF1CXZPGcT/yXL36niVcySisC7ZSZuqAyvwAWoN5O4E
 nrony+eMwDoCKiUv2/X+sKoO/tAQijPi8VvunNfiWRW8iiRfsTlWITN
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

The stateful decoder updates the CAPTURE format from the first stream
header in vicodec_buf_queue(), even when CAPTURE buffers were already
allocated for a smaller format. start_streaming() then uses the larger
coded size, and v4l2_fwht_decode() writes a full frame past the end of
the small capture buffer. The stateless decoder reads the reference
buffer with the current coded size without checking its size either.

Before decoding, check that the destination buffer and, for stateless
P-frames, the reference buffer are large enough for the frame, and
fail the job otherwise.

Found with an AI-assisted code review.

Fixes: 3b15f68e19c2 ("media: vicodec: Add support for resolution change event.")
Fixes: 997deb811bf5 ("media: vicodec: Add support for stateless decoder.")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Retested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM): the bug
reproduces without this patch and does not with it.
A reproducer is available to the maintainers on request.
Tested on a KASAN kernel in QEMU with the stateful decoder reproducer; the stateless P-frame check was not exercised.
---
 drivers/media/test-drivers/vicodec/vicodec-core.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/media/test-drivers/vicodec/vicodec-core.c b/drivers/media/test-drivers/vicodec/vicodec-core.c
index a6d12ab66a0f..00bc08e20655 100644
--- a/drivers/media/test-drivers/vicodec/vicodec-core.c
+++ b/drivers/media/test-drivers/vicodec/vicodec-core.c
@@ -252,6 +252,16 @@ static void update_state_from_header(struct vicodec_ctx *ctx)
 	ctx->state.quantization = ntohl(p_hdr->quantization);
 }
 
+/* Bytes written by v4l2_fwht_decode() for the current decoder state */
+static unsigned int vicodec_decoded_size(struct vicodec_ctx *ctx)
+{
+	const struct v4l2_fwht_pixfmt_info *info =
+		get_q_data(ctx, V4L2_BUF_TYPE_VIDEO_CAPTURE)->info;
+
+	return ctx->state.coded_width * ctx->state.coded_height *
+	       info->sizeimage_mult / info->sizeimage_div;
+}
+
 static int device_process(struct vicodec_ctx *ctx,
 			  struct vb2_v4l2_buffer *src_vb,
 			  struct vb2_v4l2_buffer *dst_vb)
@@ -291,6 +301,9 @@ static int device_process(struct vicodec_ctx *ctx,
 				return -EINVAL;
 			if (ref_vb2_buf->state == VB2_BUF_STATE_ERROR)
 				ret = -EINVAL;
+			if (vb2_plane_size(ref_vb2_buf, 0) <
+			    vicodec_decoded_size(ctx))
+				return -EINVAL;
 			ctx->state.ref_frame.buf =
 				vb2_plane_vaddr(ref_vb2_buf, 0);
 		} else {
@@ -322,6 +335,16 @@ static int device_process(struct vicodec_ctx *ctx,
 		if (comp_frame_size > ctx->comp_max_size)
 			return -EINVAL;
 		state->info = q_dst->info;
+		/*
+		 * The decoder writes a full coded_width x coded_height frame
+		 * from the state, but the CAPTURE buffers may have been
+		 * allocated for a smaller format before the coded size was
+		 * updated from a stream header. Do not decode into a buffer
+		 * that cannot hold the frame.
+		 */
+		if (vb2_plane_size(&dst_vb->vb2_buf, 0) <
+		    vicodec_decoded_size(ctx))
+			return -EINVAL;
 		ret = v4l2_fwht_decode(state, p_src, p_dst);
 		if (ret < 0)
 			return ret;

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-26-1bc4fde7015a

Best regards,
--  
Shahak Morag <smorag@akamai.com>


