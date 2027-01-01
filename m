Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762641;
	b=SXJz8rQHcBnpY7CwJxrtNdDG2aLFFVTVVTzDw8sd7l8SxS/IHUwEyjq/Ip6/4PwGYpF6
	 0Sv1xhn8O2/zLmUO+yBPuTsDY8CJlSf/g1qLfH64VRLJquhGFiZkQbSBFdJrqgSI95Hod
	 9jkdzQEIvXhayTJaKr8mooVidlKmGuXlqZ8+hH3cz8VGgUzdhPUKHDES769hQDR49tnan
	 eZbaX7//snDANmmPKyNj0KAKNu9qOMGTLiw6zQOdLLmCDhW/29zv95FyUoYpvAK5sHezg
	 FV3NKa8Uaw8P/3DGyGQ8XJpbnEKn+I8xzOq753t7tsEeyeBTgZkveY3ZbYy5r1yMc+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
	b=ITJ2oHKr85/6rqOZlaBGXTz7CJlWyBl3PPIaq5cUA9c6dyDJFjg/ShlWkkjIdAdjTVeW
	 3YUzs6hvHPn8L0tSDkO6uFlNvWRLS80whu3X9bbAQdqacYWw9W2ZxP80Jzxr/AUSNXzx1
	 H5tEZ9OGYfZ1A2KgZFQjsWgUpHMQZspnB7ESqsMEtzJDdm0y4t8qj/zcXF3lW4OC6R0uJ
	 zXuyD5srM+nokJvuTbd9UaOI80U2Vrvq5uHUPoA97YKvgcWNBkKVmNKH4zh5iEd2w6h4s
	 3dOjKlB+Uz+jT3OoKCpJrB1HI2me2YwdInuyDu38URJvKoBROx8vPU2cS+r/0ujDSUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdsqRRsH;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3815F606A687
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3815F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WdsqRRsH
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso32891245e9.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762640; x=1799367440; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
        b=WdsqRRsHvUK6bQ44OLtix9Ove36P40uZgHbXWPua8ouSoFpU7LmuICLe+AaF4Qzqwd
         wzKo2UubL0PCw5WYFNXGaKrpndKSGYcFejNDgY1OWWlGzs84f6PZLMdZAenESsaooj+L
         srresqZgopChLmWxLlpOqWScBaDAx0+Ls7djAqk8rwdcAYEX0ONszshQ2HFlmXZc3I2W
         rs88OVZh+4eP4P5Kb+CfsehvYzAdaNbsYmwZ/DOHRy70NbpdySEdHQGgY1iYdbOgbx46
         mV+dUhow/rkrjYE+p1SLCls3sLyAd7DcSvNnHLd29YYdRCsZ0nzSoK1MpyxkQcxhnCPQ
         Mkmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762640; x=1799367440;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WCxVUb6iUv/Wt3PXjKIdJdEXIRq3y1VxQ+rU42hKLtg=;
        b=cCWTQee2FPRQK0X9Sw5V+dfJUhkzj06MXo7zXOsA3FsjcviGMzx7UDYDNBnxkxZXNu
         wk0PQGSMARXuLZdtdsj6gxNR6/uRkdT05EsGdQeI/f/tkicPEGXnyqF0hpPGqc1LmBwj
         LjmfhokhsIhHFUFCrb2gRZNeJwhVkgeCZ6DbA/ZT4nmwMuJvqZ7Ae9LlGid00+TJKkzJ
         XH9p4Juy8P3oYajx6ounNpDYyatds62WtZ8PvcKq8PVpUNwoalWv+Cde49WiHyK+6dZQ
         QFF0icXF7bVRKMxWDPPnd//8SZU+oQ6srSrZQM1LU7E2pjDui/5nPz9PzVeypy1j2XTu
         oRrQ==
X-Forwarded-Encrypted: i=1; AL+hErGT+gzU5NHEq2Rd0D9fifcWOznG9dr4LY6dVn3OMaqeRptkpJacHGLGhgSgbr7Dljwtf/GgNHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPd3MN0xECZsGoXagb1ckHbxP2/o1q1VB/MsvkABV6xJe6aXTM
	8ORWX9IfxHgh01ccSxXCnPGy6VfdCH+P54qwajhOaGSAKOZfAJnucF/D
X-Gm-Gg: AZFdTZfjZdWEO4FpifmKsUVVVlfvK72BC+gJYHCL/Usg/MBnPG08YP21RuSc7W6v8IE
	IljIt8G7m4iakwG+STKZrbB6HldC9u+s7zIalVOXQeCA4bJHAS+LEBYC8Ee1U6csLzCACtvEFL9
	4qPyW09boqCuvBfec756fkWpDyNAMFq/eh02XM7u5RuMXCR96v4HwBWUAue+2L91tR+1ajGFGeR
	KeIjfETrVr835Rj0n9yS8XmjAd8cTaPAw3n9jmQNebj3kxsYds/RIqWOWRW3C3Q9vXB1YmpvYXN
	t9c9st73zXKZr6ZTTfkanbS0TfTCl3S4aJgq6/PDN1PUp0nb92wI6rk3MdqUez6jLjrdTxWCMuY
	IBgA/N0hLaNxC3igG/GWFKeWpTcQdfEww3IPyQiOfvKu50GfL3j2EH58nrPpbv0C0eeyiXLXc87
	5V9TV5DlCFgcE1W0hcuYR2xb9LOEoao9a6a0eZVwrs0wJeBhiAqOGpNhItD6fv4QMQc4liCpdUo
	seuXCaH64xqCt8yMPL0Z2TLulRF5JrDoxdVVYWkWh9v2tsLZx0Oz118wI22Re+LEZWzx3VpnCrV
	l+YTNkJFfs6E4M+ZVNHPcGz1AFSewF6zLNwTAYcsG54IGNaENpmzJBYisQ==
X-Received: by 2002:a05:600c:4e8f:b0:4bf:4883:848e with SMTP id 5b1f17b1804b1-4bf4883874cmr49116265e9.31.1798762639648;
        Thu, 31 Dec 2026 16:17:19 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:19 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:10 +0300
Subject: [PATCH 1/2] media: cedrus: h265: don't index the DPB with a
 missing reference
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hevc-ref-idx-dpb-v1-1-4e0a5c5e8604@gmail.com>
References: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
In-Reply-To: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=2752;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=LeW1y7pQd+JQBy55aMK/TulsWG6DcunpZaUCnDzyRDU=;
 b=nxtg9czP8fL/CM9D8m6xJtxZM+CGp4aqnKUo8qQfdcwXPTbO26qoHPUkphLszXRO3Kw4aw41Q
 VUqf78Pey6mB44QJZLYzXgPkS1gtUCaofBTafATCispKkpZVoninyYU
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

The HEVC slice parameters carry ref_idx_l0[] and ref_idx_l1[] as u8
values, and the core only checks the number of active references, on
purpose: userspace may put an out-of-range value such as 0xff in an
entry to mark a missing reference. cedrus_h265_ref_pic_list_write() and
cedrus_h265_is_low_delay() use these values to index the 16-entry dpb[]
array of the decode parameters without a check, so such an entry makes
them read up to about 4 KiB past the array, beyond the control's
allocation.

Skip the DPB lookup for indexes past the DPB. The index itself is still
written to the reference list as before.

Fixes: 86caab29da78 ("media: cedrus: Add HEVC/H.265 decoding support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
index f10178106b..0cf459277e 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h265.c
@@ -185,7 +185,9 @@ static void cedrus_h265_ref_pic_list_write(struct cedrus_dev *dev,
 		unsigned int index = list[i];
 		u8 value = list[i];
 
-		if (dpb[index].flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE)
+		/* Indexes past the DPB mark missing references. */
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE)
 			value |= VE_DEC_H265_SRAM_REF_PIC_LIST_LT_REF;
 
 		/* Each SRAM word gathers up to 4 references. */
@@ -341,16 +343,24 @@ static int cedrus_h265_is_low_delay(struct cedrus_run *run)
 	poc = run->h265.decode_params->pic_order_cnt_val;
 	dpb = run->h265.decode_params->dpb;
 
-	for (i = 0; i < slice_params->num_ref_idx_l0_active_minus1 + 1; i++)
-		if (dpb[slice_params->ref_idx_l0[i]].pic_order_cnt_val > poc)
+	for (i = 0; i < slice_params->num_ref_idx_l0_active_minus1 + 1; i++) {
+		u8 index = slice_params->ref_idx_l0[i];
+
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].pic_order_cnt_val > poc)
 			return 1;
+	}
 
 	if (slice_params->slice_type != V4L2_HEVC_SLICE_TYPE_B)
 		return 0;
 
-	for (i = 0; i < slice_params->num_ref_idx_l1_active_minus1 + 1; i++)
-		if (dpb[slice_params->ref_idx_l1[i]].pic_order_cnt_val > poc)
+	for (i = 0; i < slice_params->num_ref_idx_l1_active_minus1 + 1; i++) {
+		u8 index = slice_params->ref_idx_l1[i];
+
+		if (index < V4L2_HEVC_DPB_ENTRIES_NUM_MAX &&
+		    dpb[index].pic_order_cnt_val > poc)
 			return 1;
+	}
 
 	return 0;
 }

-- 
2.98.0

