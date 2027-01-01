Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762643;
	b=pwoUN1KudFe4zed5dZKv5IYBFr4X0Qx/4U2Ylf33LCEY/eEmrRlR8K92U8oOddW/4VK7
	 wdfG0tSpNW0s23i2WMcRKbiz9HBxMqZGPIWgt00MPbCCrQaHJdkiI3O9ffuucqMkhzcll
	 4YOzyPN3PHGrjRK1PFriJmPjlQzhm4OC9tUqg/1tqvpdCM0hi4eozHkHpRJ1uj/fAsj9L
	 T6sAWkECbCQ/3m9rvHnyKZuQjlzwrJ+WDE+jziSUJ5RmI+acDNZ8w5/C4jY8WCNkZ0bb9
	 GDM2tsoKaoxlpQnvEO8MoE3M40UYKZv4yGs6ImD7wQd9boQI7vRXMdpB4swGrbCw0ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
	b=qZ3kLUXowAX6aBCGCy7B51cpxj308X/KeOKqr9j5ad7ZfSxquMdknGs3zZJ5SpWmX9PO
	 C8bYabdmvcZ70gglaa7wiGmmr4mTG5kjZ29dz+MSYlGEemw9us2JkQkftjl1NbUcWBAWe
	 e2Y2An2ESSG1nM6V7jEiCQWSnsyrSdZGUlPMYhycubSTweXAPQzao4N/dwdVjT3mC0Nyd
	 KgopaA2uYibvnRHPyA/jjwmdj5aQK+aUFz2jVj43ktGCV3Ij2QLsFGZoAMHSswcMMqISy
	 uJiDbkil9yDwr1KwfIJ2n59+7s+YkqTXAmKirIzQWJTPue6Bw0+4HV4tpQPR8CMF1QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEPPcVbd;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52EDB606A686
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52EDB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fEPPcVbd
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff4679153so7262270f8f.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762642; x=1799367442; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=fEPPcVbd35tTl5gN2jmv0DC/mpcRUmh/Uhe967oD8GaL3PCkOSKDg+5ha1/foHHYwT
         4We031hn/qD9OlzD56Q7vMFvQsfSBSBOxUFDD3A7ge/e4Ah/8HRUhuawBYHS5DDy3six
         qBAVldA1po6SAd87skbGpkwUpZyiEjR0KJ+hkVIgnX5SeaTvgX8jExo6s5zkYk069C3U
         XniQ/ip7UGwyfBQZ52EjANUrQ4F6gitHdvV3M3XMrL0VqdD4dagMwVxtoTx2T8pdoyRs
         FjIEyxNrOO4i9U4oQHa6oobiHZ4kMPu5nKzw6I5KYGsSEyZ+Kqp6Pk4HEmu561wcZDSh
         rsPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762642; x=1799367442;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WUvFxva+Bf3w5tM7YmSpiM7cSOCPfbIIBIdMO7ld6SM=;
        b=iQuBmtX8J7rsKCsakIaHKPeg+lNsUQp2EuKbvcW8u/uLVz92ppZGS9d2/c4FO7ceLH
         AIbYIzywx7PWy2taPg5X8fUhOvXTc7j9bKMKQcy18LIlqrWaKl5SJFoeU0m678PaNg23
         8ej5ZAGiDYzvsUWGrLMRppG++cCRAO7/4+OMZmb9SctHqlSl4kENosdDUgDO2ffiWqmi
         WAIr3qAYrTIljWJPLemhe/DUSWSqrkpAzNdsvqo8n/nYA6dCDuGJzwM4QtucUCx5Fqv7
         oRJpQcjjFAQh3epY0fPzucsAedMAfCnK9l7s6qlgZgNEKBc1Nd7JbnRh3qv3fY1Ol7Wg
         IT6Q==
X-Forwarded-Encrypted: i=1; AL+hErF0bRWq+KfFzB2w5yLVIeXsG1LocEbEJxOL9ybGQortLamDk5nejYxPVG29RXDwAx6iGbHwRUM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1JQfDC0pEpPqQUDend6/oSniBhqR7rNRFty6kD/LNW6kRgpIi
	jQ+cFA4PGrKcd8Zf/gBnJmbRfycHXi9v6SduZNB+EEvGB8hpkEYvdngz
X-Gm-Gg: AZFdTZfM9FCNRSyyD0wiBEz8QGTUihiwz/fkgcsTRYjjfrfmgV10MDBMhWk13weTUwf
	tWF52gl59S9s0vSpIWNLE1GQAQDrmTO5UHsEcPZd6cyWpuTPyBaIi3CBofjhU9n2hn1ZBsbvc65
	0jeb0g77h0+tUxAdPatJpHnL2al3282utOHbxm3y3blcuBH959u+2fEtpP3taf2sTFzloFzTzY5
	lxIe0ebSkhz77iHGQWIWcPHmR3hqQtdkMZ4ONu2FRh/l9D7QRLZXE18t/7oYKQpXUPk/XnFO7ap
	BmkK4cXmADKaZl0f6+6l7cHgmjv13iVsKO2iNDKzm5GLyotGE3rmsoy4O3rZckQGPglSbTc3CI+
	fJNApsGVIkaaTpOfjkYXebasLMBuOyBhCIEJ8XVatkq0qEmt81V5WH7/qrtWvP94Gc4lLMLR4lo
	ViFlr7/TEdQhjexDidVZJLStN3+1YzaKfdW3F3QZtcqUveE97HikzxAOOTDkMs5CQC+m2/akuhG
	pKOaUPHbarklD1jayRd8J+IxB/zywM3BfIZrSmO8yAXC2miNA4I0TlLUUorzNK65TjVfUKYBjq1
	dHppgraqbgz6FwDdMCbQK8eyUrkpWhpRGhBZwlrM4QTxe2Q0sFtyOt5FYOVWMSK9FyKUtWztg7H
	vV1o=
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4effe8c3a0amr51625477f8f.15.1798762641792;
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:21 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:17:11 +0300
Subject: [PATCH 2/2] media: rkvdec: hevc: don't index the DPB with a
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
Message-Id: <20270101-hevc-ref-idx-dpb-v1-2-4e0a5c5e8604@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=3027;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=7gRLesle9ovbJyX+iIds9CcYaxyUmIkplf2qQ/BuAuU=;
 b=wEtMSwonanbB+hfuHnnMQb3o3mBdsg9dc1JOyd0c5NV4JkpmlZUTQJlQBpXaNRpXAF+zIcAxV
 hBmTqNA3UegDj6cb5au/OTXJrMHixIFR/fi2mej5XrNaC6WtWqKA5LK
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

assemble_hw_rps() uses each active ref_idx_l0[] and ref_idx_l1[] entry
of the slice parameters to index the 16-entry dpb[] array of the decode
parameters. The entries are u8 and the core deliberately accepts
out-of-range values such as 0xff for missing references, so such an
entry makes the driver read up to about 4 KiB past the array, beyond
the control's allocation.

Only look up the DPB for indexes inside it, and treat other entries as
short-term references that do not affect the low-delay decision. The
index itself is still written to the RPS as before.

Fixes: 3595375c2301 ("media: rkvdec: Add HEVC backend")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 .../media/platform/rockchip/rkvdec/rkvdec-hevc.c   | 38 +++++++++++++---------
 1 file changed, 23 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
index 88e90c438e..32eb6719f0 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
@@ -338,26 +338,34 @@ static void assemble_sw_rps(struct rkvdec_ctx *ctx,
 		memset(hw_ps, 0, sizeof(*hw_ps));
 
 		for (i = 0; i < num_l0_refs; i++) {
-			const struct v4l2_hevc_dpb_entry dpb_l0 = dpb[sl_params->ref_idx_l0[i]];
-
-			WRITE_RPS(!!(dpb_l0.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE),
-				  REF_PIC_LONG_TERM_L0(i));
-			WRITE_RPS(sl_params->ref_idx_l0[i], REF_PIC_IDX_L0(i));
-
-			if (dpb_l0.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
-				lowdelay = 0;
+			u8 idx = sl_params->ref_idx_l0[i];
+			int is_long_term = 0;
+
+			/* Indexes past the DPB mark missing references. */
+			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
+				is_long_term = !!(dpb[idx].flags &
+						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
+					lowdelay = 0;
+			}
+
+			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L0(i));
+			WRITE_RPS(idx, REF_PIC_IDX_L0(i));
 		}
 
 		for (i = 0; i < num_l1_refs; i++) {
-			const struct v4l2_hevc_dpb_entry dpb_l1 = dpb[sl_params->ref_idx_l1[i]];
-			int is_long_term =
-				!!(dpb_l1.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+			u8 idx = sl_params->ref_idx_l1[i];
+			int is_long_term = 0;
 
-			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
-			WRITE_RPS(sl_params->ref_idx_l1[i], REF_PIC_IDX_L1(i));
+			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
+				is_long_term = !!(dpb[idx].flags &
+						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
+				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
+					lowdelay = 0;
+			}
 
-			if (dpb_l1.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
-				lowdelay = 0;
+			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
+			WRITE_RPS(idx, REF_PIC_IDX_L1(i));
 		}
 
 		WRITE_RPS(lowdelay, LOWDELAY);

-- 
2.98.0

