Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617877;
	b=kp53O1biPosS/9e7IVx/odwBxpdeYr5eTVseeUgPxgDCJigxW1gH7MvRvL25nnq1JkB8
	 CXcERkRMdtwi49oAnKo+1ld9ZwpQ29pJ4Oi5n3UeTSyUogQ0+KTEHarTc/xMjAqjadtCb
	 aqZKvD4XGydWdsR0LDHMRrcNwQjJQk5QzXySKnJ8jYPIARA2IHKfmLqpku/GoMzPb3r4m
	 Sp3PD0QlvhlWOAKE5mIWdJY49iny4Ob0kk5dRdPYRCFyt7wz5d8pe3GrKmHP9VqkI1LUq
	 tr6YwPd0vZkYz8O6dBQenGpaIgDfrPZ0jCXs2MJFo6zpMhhxe8IuKbK9M+9/g3GH/gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617877;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qlsc0m6CLP9yC+epDUHHe/2Uivt47PZfxTpSdaRyXOk=;
	b=Aw+sjOB9uPqrCUhPb7L0O+8I65MJd5gru5pbvovDw0JxvQShcVoG5RxHo5N/jjZuQVoR
	 ATN7UX0CqWLkPE0omlCNLrJLwjRW4dQ2eHHlB+qoCIdY04iHM+x1r1xO0mxKZZhUdtUZV
	 GXan+gh4GKOVKE2YC6f8J6wtTSsm51sATkdx11hj2rMUJQ8NdxT48tOpaemFGJLT47gsq
	 fGOiNpQ9bQMU9af5YqSDU7oNHomq3YKdLLSgzcFktLGZtxgSZOsZZzrUs/AEty3VhDDEu
	 vP7j156fdlA8A5ZGLwj3ei0wVR84OGTu/fIBqY2LQd1XYE5GGERjFNkmdnhTemM63LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bMIA4wyQ;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C699606A335;
	Wed, 30 Dec 2026 08:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C699606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bMIA4wyQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=qlsc0m6CLP9yC+epDUHHe/2Uivt47PZfxTpSdaRyXOk=;
	b=bMIA4wyQDSGks9dOmHreH6SRspxdqs9ABw+HwTccdvrfWtr+9bu0vzegcv4hys
	U2JaQDLQSw3ulhE1IkP8Df4KK76Pe6wd+BDyatihqk7EQ+LAqLW0ObrSGN0ay8Dn
	zOfg2D+WqsjStcNjASpY+Mi1z7Woeiqm3y3xQQOrcaeBA=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3Nzz7ujRr4FhMSA--.18640S3;
	Wed, 30 Dec 2026 16:04:12 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vikash.garodia@oss.qualcomm.com
Cc: dikshita.agarwal@oss.qualcomm.com, abhinav.kumar@linux.dev, bod@kernel.org,
 mchehab@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 [PATCH v3 1/2] media: iris: fix SM8250 HFI Gen1 decode EOS and drain handling
Date: Wed, 30 Dec 2026 16:04:12 +0800
Message-ID: <179861785237.15064.4299151677198156424@163.com>
In-Reply-To: <179861785187.15064.8809868865937636997@163.com>
References: <179861785187.15064.8809868865937636997@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3Nzz7ujRr4FhMSA--.18640S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxur4ktrW3Kr17Gr47tr4rAFb_yoW5uw17pF
	90krZxCr4kGF109rn2v3WUXF90ywsY9FWUKF9rZ34ayr1rGw429rnYk3Wruw1xAFZFq3W3
	Cr17Xwsxuw45Zw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jFuWdUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BzV2Ws0uvyD+wAA3d

The SM8250 Venus firmware used by the Lenovo Legion Y700 needs a NULL EOS
input address for H.264/HEVC decode. It can also report the drain EOS
separately from an actual capture buffer, and emit a duplicate zero-length
capture completion after the last buffer. Without these fixes the decoder
moves the session to ERROR on the first drain or on the extra completion.

Use a NULL packet_buffer for the SM8250 HFI Gen1 decoder EOS (except for
VP9, which uses the normal address), and accept the separate drain EOS and
the duplicate zero-length completion while the drain is pending. This keeps
the session alive until the queued capture buffers are returned.

Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
7.3.11 and the corresponding board support.

Signed-off-by: River Zhou <riverzhou2000@163.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_command.c  |  6 ++++++
 .../platform/qcom/iris/iris_hfi_gen1_response.c | 17 ++++++++++++++++-
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drive=
rs/media/platform/qcom/iris/iris_hfi_gen1_command.c
index f6e9cbfccd09..c9f34d6ea60b 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -3,6 +3,8 @@
  * Copyright (c) 2022-2024 Qualcomm Innovation Center, Inc. All rights reser=
ved.
  */
=20
+#include <linux/of.h>
+
 #include "iris_hfi_gen1.h"
 #include "iris_hfi_gen1_defines.h"
 #include "iris_instance.h"
@@ -460,6 +462,10 @@ static int iris_hfi_gen1_session_drain(struct iris_inst =
*inst, u32 plane)
 		ip_pkt.shdr.session_id =3D inst->session_id;
 		ip_pkt.flags =3D HFI_BUFFERFLAG_EOS;
 		ip_pkt.packet_buffer =3D 0xdeadb000;
+		if (inst->codec !=3D V4L2_PIX_FMT_VP9 &&
+		    of_device_is_compatible(inst->core->dev->of_node,
+					    "qcom,sm8250-venus"))
+			ip_pkt.packet_buffer =3D 0;
=20
 		return iris_hfi_queue_cmd_write(inst->core, &ip_pkt, ip_pkt.shdr.hdr.size);
 	}
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/driv=
ers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index e2b95c22f4d1..fe7dbb98133e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -6,6 +6,8 @@
 #include <linux/bitfield.h>
 #include <media/v4l2-mem2mem.h>
=20
+#include <linux/of.h>
+
 #include "iris_hfi_gen1.h"
 #include "iris_hfi_gen1_defines.h"
 #include "iris_instance.h"
@@ -469,8 +471,21 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_i=
nst *inst, void *packet)
 				break;
 		}
 	}
-	if (!found)
+	if (!found) {
+		/*
+		 * Some SM8250 firmware reports drain EOS separately from
+		 * an actual capture buffer. Await the queued buffer returns
+		 * from the output flush above instead of failing the session.
+		 */
+		if (inst->domain =3D=3D DECODER && uncom_pkt->stream_id =3D=3D 1 &&
+		    !filled_len && !output_tag && !offset &&
+		    ((hfi_flags & HFI_BUFFERFLAG_EOS) || inst->last_buffer_dequeued) &&
+		    iris_drain_pending(inst) &&
+		    of_device_is_compatible(core->dev->of_node, "qcom,sm8250-venus"))
+			return;
+
 		goto error;
+	}
=20
 	buf->data_offset =3D offset;
 	buf->data_size =3D filled_len;
--=20
2.43.0

