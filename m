Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326826;
	b=4R9+jI1fABAihAOAVRjhq6wOhgNSAcWIWW3FUi4kLe1dKT1k1IkiL18EezaMzRNDY2RI
	 RB0QAN6biNv55uclQNgD8+ymEYOTKHYNkal+s1bixD5mC/+cO13whjp2Lf/nhg0fFtoOo
	 g0fMbtbyyVcZl5sDMNyhxEsQmxp9Z9E+614feJ0IG1eoaSoZQ5/E6EkphnTvsUUERlSjc
	 0vafgHnzIXip4WQ8UeFdazPKRQzErURVr7hZHDX+rH/1HVxyat8mKOyEZqk4uCr99ri+G
	 hdmto3E1/HXmKmVYGhJes6vb/Ewq5jGIxpsdXnc9hwjkYaKXyDYWNdbBOFfgVFB7LHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5EB0pU1LE41/qnU2hMHgQH23H6GnD5bklH81fckwbL8=;
	b=OvniMtIY7l6x2kBN+Vlj6r8WBwtqshvhiz0eeBllc298RRyO+XiyiojGIXKVxlA5IddE
	 8OewcwgqLyhNhVzG7kEGgSMU1w4FkNJNp18pNX8ifFbXnsmubxfWO8ywV4dXAMK/u2TeZ
	 t2aARWEJW0BH9H/2sT2mExWUp6ei6V6+rjVm1aKiPlwejtG18phvIhzNUW0S15LOWqVXu
	 NXkNgT9ce4c6B+shwJlxBXjDoJHWl6fFU1Y925aUoc1Azd9wqgqCx5czazPke2kE1upjb
	 FQ0UBvyKxEL3PidDNy/se02E0R9Zh+GEXwD6zjpJE/OlyWOSKADSV1LuN+sAcjw22pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t4fXPTHG;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BBB60A3808
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 19:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16BBB60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t4fXPTHG
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55e18e70eb3so1404421cf.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 11:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326825; x=1796931625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5EB0pU1LE41/qnU2hMHgQH23H6GnD5bklH81fckwbL8=;
        b=t4fXPTHGxrJATKYyQ4DijQ5qURZO76j6Z4Iyk8z3edxXtFVqrkiTnGVFbX6o1wUuRQ
         /7KeSthKXvQOh5d7s/klrDtrzafvl2e6N51gMGprh1eeJcozL9f5bz5uFWMPShSQGZwC
         kKx9v3N8QVOsbDxFgMDTxe8MM3uL1zHu4X++F1RoVBuxuK8GKV9gTdNf0wMJFT8w6tP3
         aRUeatf046bwGeyFFlwNZiR0WCJ3jMMcYC/8ZjNi8e1gPZ8WLSHop7CDDYB4DXmIRS0T
         pHDKB4TiSO3PjDpk9wZplGS5bz5FeufPcXFtx6JiZ1IpxqxXI1ZwMdpcjgBpSb2WKk3q
         zTVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326825; x=1796931625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5EB0pU1LE41/qnU2hMHgQH23H6GnD5bklH81fckwbL8=;
        b=Zp3pAf2hi9HLIgIZSQ1wpQfDNLxPY5SUNI0zatunMoBl3eA68+GRAMZYM4HKrobog/
         h2YBhQ3t92GIomPNm2tXAo3W2Dyc01W5HauP6m1lGEKq2YZ5vYVW+5+Sy/2MIvh911AG
         JHf7iV3xQnXRLSqqPDx9KwzoshaElHw+5jn+iQPLxCTXlCsA5YFAsmdiV6d5ZnOCluO7
         dRlcIA9CtJ0zIX3sfFZd5yx0DS/MgHO1ASDp+nKzfewTcc/jgnrkaErz9dZSjrM+lnt8
         PRgPYdyeX666kJUA1I8ZA9XqhrSNFgwdh/qyKozqDTEdKwa25611HX1sGfm5CtH6v6h5
         n7ww==
X-Forwarded-Encrypted: i=1; AL+hErGt311LSHcl5HZygOIw22QTlmDRkZhwxisBpegzapm+MOudugV7/7synacW2KpyhFKXw7O+4RA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lr3nG11xq2qjVAEN9cbhSQuD6u2BMuDnqI43ZnEFbW/ykB+A3
	L6ZU5dyqFcXzROmTmwR+OZSk0Riy2fs2gPJT2FBPgdt7930eUFKnxgdruqU9aLTJ
X-Gm-Gg: AZFdTZfc5JcCDusatr6klZ8aVcHkp5JLdDW0uVwz7ST3xaAF7Bwok/hcLRhTz+TlA1a
	QtyZU+dma64eRCgf97a1SbNnDAKk84Sz1KhJwpY6bkyxxTCSpfGRgMYEV0y443J3ryUtfu3Z4Sz
	h/O0mrR1mb2Zw8VF8/6TX2xY1kYCTSsKSrRHx9FU8R/CJJ1i09TPEl4N+9IjUniqA3Sdu4iTRCW
	ZzXIySEjfaTJnF19h4D4g+moMFmqrWy0gOQJv5lzG66FTjxCt/70Wh88zsYFmH4mN9nAWA6O1uT
	TX+vqgvrkj8Ps1rb6Hi11a3dTBHcV7waEqZkpjGkQI8m22CSTzTUSXJjvDRHMIXTm56u+pwtTgr
	I7Lt/El0T/4DIYwecJ0V0vRQD8OYLHPVqS5SiZjYdikTOT+6ad7RPKFTZ4vzegnU9bE3+9phk/G
	04/imrkUjIFrsta8eA8L2k9PNNlQChBv6Eq6x+z66f/Worr4gzXXFmyKIP9UgGzob2O6Za9/dQW
	or1MHEzC1TiwZ0B/d3iZc85TxFayyeJNNOlYLjN12R4iaIOaQKkutbw0Xj0/7PhBHoPuCuquHd8
	8u9euEmxWHAFDfbgHTI+1lbXa9NZggBYMbXDn4gyyGbxD/3zNExAx9LmcM19fA==
X-Received: by 2002:a05:693c:83cb:20b0:387:44b1:3b3b with SMTP id 5a478bee46e88-38744b13c86mr2500989eec.42.1796326386533;
        Thu, 03 Dec 2026 11:33:06 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm124002972eec.16.2026.12.03.11.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:33:06 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/4] usb: gadget: f_uac1: use per-instance feature unit IDs in control requests
Date: Thu,  3 Dec 2026 19:32:16 +0000
Message-ID: <20261203193217.465889-4-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203193217.465889-1-vineet789thakran@gmail.com>
References: <20261203193217.465889-1-vineet789thakran@gmail.com>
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

The class-specific control request handlers look up the feature unit
IDs through the file-scope in_feature_unit_desc/out_feature_unit_desc
pointers. These pointers are shared by every f_uac1 instance, but each
instance allocates its own descriptors in f_audio_bind() and
f_audio_unbind() frees them and sets the pointers to NULL.

So once one instance unbinds, every other instance that is still bound
dereferences a NULL pointer on the next feature unit control request
from the host. With two gadgets, each with a uac1 function on its own
UDC, unbinding the first gadget and connecting the second to a host
gives:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000003
  pc : f_audio_setup+0x364/0x64c

f_audio_bind() already stores each unit ID in audio->params.p_fu.id and
audio->params.c_fu.id, which live as long as the instance. Make the
USB_IN_FU_ID()/USB_OUT_FU_ID() macros read those per-instance values
instead, and fill them directly from the descriptors in f_audio_bind().

This also means nothing uses the feature unit descriptors after bind,
which the following patch relies on.

Fixes: 0356e6283c71 ("usb: gadget: f_uac1: add volume and mute support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/usb/gadget/function/f_uac1.c | 42 ++++++++++++++--------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uac1.c b/drivers/usb/gadget/function/f_uac1.c
index 7539817cd407..6a5c00d3a8e6 100644
--- a/drivers/usb/gadget/function/f_uac1.c
+++ b/drivers/usb/gadget/function/f_uac1.c
@@ -23,8 +23,8 @@
 /* UAC1 spec: 3.7.2.3 Audio Channel Cluster Format */
 #define UAC1_CHANNEL_MASK 0x0FFF
 
-#define USB_OUT_FU_ID	(out_feature_unit_desc->bUnitID)
-#define USB_IN_FU_ID	(in_feature_unit_desc->bUnitID)
+#define USB_OUT_FU_ID(_audio)	((_audio)->params.c_fu.id)
+#define USB_IN_FU_ID(_audio)	((_audio)->params.p_fu.id)
 
 #define EPIN_EN(_opts) ((_opts)->p_chmask != 0)
 #define EPOUT_EN(_opts) ((_opts)->c_chmask != 0)
@@ -496,11 +496,11 @@ in_rq_cur(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 	u8 control_selector = w_value >> 8;
 	int value = -EOPNOTSUPP;
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(audio)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_MUTE) {
@@ -547,11 +547,11 @@ in_rq_min(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 	u8 control_selector = w_value >> 8;
 	int value = -EOPNOTSUPP;
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(audio)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_VOLUME) {
@@ -594,11 +594,11 @@ in_rq_max(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 	u8 control_selector = w_value >> 8;
 	int value = -EOPNOTSUPP;
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(audio)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_VOLUME) {
@@ -641,11 +641,11 @@ in_rq_res(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 	u8 control_selector = w_value >> 8;
 	int value = -EOPNOTSUPP;
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(audio)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_VOLUME) {
@@ -693,11 +693,11 @@ out_rq_cur_complete(struct usb_ep *ep, struct usb_request *req)
 		return;
 	}
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(audio)))) {
 		unsigned int is_playback = 0;
 
-		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID))
+		if (FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio)))
 			is_playback = 1;
 
 		if (control_selector == UAC_FU_MUTE) {
@@ -742,8 +742,8 @@ out_rq_cur(struct usb_function *fn, const struct usb_ctrlrequest *cr)
 	u8 entity_id = (w_index >> 8) & 0xff;
 	u8 control_selector = w_value >> 8;
 
-	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID)) ||
-			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID))) {
+	if ((FUIN_EN(opts) && (entity_id == USB_IN_FU_ID(audio))) ||
+			(FUOUT_EN(opts) && (entity_id == USB_OUT_FU_ID(audio)))) {
 		memcpy(&uac1->setup_cr, cr, sizeof(*cr));
 		req->context = audio;
 		req->complete = out_rq_cur_complete;
@@ -1452,7 +1452,7 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 			sizeof(audio->params.c_srates));
 	audio->params.c_ssize = audio_opts->c_ssize;
 	if (FUIN_EN(audio_opts)) {
-		audio->params.p_fu.id = USB_IN_FU_ID;
+		audio->params.p_fu.id = in_feature_unit_desc->bUnitID;
 		audio->params.p_fu.mute_present = audio_opts->p_mute_present;
 		audio->params.p_fu.volume_present =
 				audio_opts->p_volume_present;
@@ -1465,7 +1465,7 @@ static int f_audio_bind(struct usb_configuration *c, struct usb_function *f)
 			sizeof(audio->params.p_srates));
 	audio->params.p_ssize = audio_opts->p_ssize;
 	if (FUOUT_EN(audio_opts)) {
-		audio->params.c_fu.id = USB_OUT_FU_ID;
+		audio->params.c_fu.id = out_feature_unit_desc->bUnitID;
 		audio->params.c_fu.mute_present = audio_opts->c_mute_present;
 		audio->params.c_fu.volume_present =
 				audio_opts->c_volume_present;
-- 
2.43.0

