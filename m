Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618316;
	b=lYFjhnKdAQG5G4S3d21NHXDua8/NxsGK4Nc2Oo1TIw3IM4RNqspA970xNjH4kOwFiPuv
	 Yzi7YgFx5FEYQwG2IfnXxtvU04KRE0Es4T3RAMfwjwphBZbY3+pbxmu/zV42qUH8eIGst
	 7PdMFRnNwwgAHyr7AjIOBzSBJYl14umNWPm8yDwcZKtrzSZev69ZTFWMWbwiHrVJVAnd3
	 wfACe2h7Uh6/mT9VUW/1O7fanmT9/XbkJRTx78mYpeoOfzI08eztSBjWscE/9K3fbnEhf
	 H3y4aOK1Rq8DvEB2jSRC5CeVuMUGkTkaBowp8i7nFAtLhbt/BenRgnrqLH61j2t6E/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618316;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=4YwmoxdVn4ki++BHbaTbQbHxafJe6GofTrAk6Twrksk=;
	b=VzIjF9vS5AQV1P0JllB1MtpDXKVxCq6oNvjsDuBNQYK47X0t5wTAcGIFPH9VWvDK2VUe
	 tdY6jHxLnE22okapEQk6I1Bgmbc0uxpSQIGu+VE93fKH+Ownes04UWE6oT9pwuWxt31XS
	 R9l4tnIFuXqqxcYWjQc4Czhu0V2tCHDQOYAWyW2ao6o5DIB3oswV6bMQIuQ1dohwkLAK0
	 eOWFYiJBubQEHEwI2s2oihAqtb+2Qu29zX3bMY3y3bAV2Ro6arbyMTsoq/ecwH3XAXKjZ
	 WIrp6rK7ERLT0BJ7jMMG1hwNRdhAAzf5EZIj7PH2tR7uAW3WCgn5JufFnoT0COdxnqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AsCOwmig;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B24FE606A682;
	Wed, 30 Dec 2026 08:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B24FE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AsCOwmig
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=4YwmoxdVn4ki++BHbaTbQbHxafJe6GofTrAk6Twrksk=;
	b=AsCOwmigKGy9lK9E4WVTtI0q945ydKwV7GbWhA4eDGUU7r8sNx2XMAcbN7LUv6
	hQFLqZzbGsbgCt7dJkdUKjPBBddZNhleJMhxlLqaAbxWVqMQLqqy0xS6+a4931YQ
	adXOIJdjilF0I68o59DfYfDdEBmLsIsu2IOXG8M86aHeY=
Received: from NUCI9.lan (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P6OxvDRr7J5aOw--.47759S3;
	Wed, 30 Dec 2026 16:11:30 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vikash.garodia@oss.qualcomm.com
Cc: dikshita.agarwal@oss.qualcomm.com, abhinav.kumar@linux.dev, bod@kernel.org,
 mchehab@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 [PATCH v4 1/2] media: iris: fix SM8250 HFI Gen1 decode EOS and drain handling
Date: Wed, 30 Dec 2026 16:11:29 +0800
Message-ID: <179861828972.16808.2520638837629133446@163.com>
In-Reply-To: <179861828923.16808.2897437674128774030@163.com>
References: <179861828923.16808.2897437674128774030@163.com>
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
X-CM-TRANSID:PygvCgD3P6OxvDRr7J5aOw--.47759S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxur4ktrW3Kr17Gr4xXryDGFg_yoW5uFW7pF
	90krZxCr1kGF109rn2v3WUXF90ywsY9FWUKF9rZ34ayr18Gw429rnYk3WrZw1xAFZFq3W3
	Cr1UXwsxur45Zw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jweOLUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xJDR2s0vLLeIwAA3R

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
index 47e9147..06c8fea 100644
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
index ffa9813..8026f9b 100644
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
2.56.0.windows.1

