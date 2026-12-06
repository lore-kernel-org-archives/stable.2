Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556830;
	b=um2gawsDtNxHF+A9PP7JUX3xJyTmaSwxoumX+A1rCfg6Q9ZN+yltGJxAHq4VkR3a0MFV
	 xNC88uEQnVSumO3HZyvOCj7BBEHfY5PyKcXFIrEAKFiz+xJdPJcmaJHUqlXH3KOzOy/Cj
	 xFw0YKKw7D8IYVCU0JrzNu/t1QyjJr/mmhGXVfXGOqdbqUewbyBYU0yrAXiXDqudDw5bK
	 PtraLZN/RJkTx5JzDIHXS9l4MY/ljiCAR0CJdmjt4S5TBPHCyr/ad6PChbXsuM+4xFEv3
	 bN3MvDwAsdg6CTOCSCoPeyWeoGrJsBoCByZqo+hx5f5YRvD+obQO5xm1rWqRytntBCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dj6e7ySapAladSPUn/QzhnaPJU+xej/zg5bwzsb9qSU=;
	b=28HRZyCaKSQ7/Y9/mK/obhJKPTvek3wVVIewjMPd9w4MpLc1U/ajy/IHxQD8iYRP41aq
	 gMJPQ6m12h0f1KdSqTwqLdw3EU7cXcUtsTTfi7fsUpUvDRPijVKKljOaGEF65Syk5T9pc
	 nuh+jJMeR0c7gVXCLYuzGKWP8hP114EqE74UbEFkGE+G6KHg48FG+9dLYreFjD90p19Nc
	 6RcIq1UfuvbugBaa8GWor5mzsaCiDOu+ZoozgopQafGsrbfCV6xNTrpYIAWkSZnvKX3p0
	 BRUj5p1pUg8L6Pd894k9LqlQSVuAIP1ufwjAZqa2CunONSe0EpMqftTTpgsCTro4agg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqjefTir;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0B5606A322
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 11:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0B5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mqjefTir
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1572394c88.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 03:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556829; x=1797161629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dj6e7ySapAladSPUn/QzhnaPJU+xej/zg5bwzsb9qSU=;
        b=mqjefTirN6DgzfuCSScMfq7vwBkl62O+Od69vsGIekrpFRXKFj195ZssYgyUC1PBNe
         HBIeC2IdIraPvH4y+YMmc+sxxxJh1stKwGdDpzYwE8LdzJPVqpA1E4KRIISTv7BLYU+s
         da8qsEeKA6Am5zqzDB3k/gOIhu9WPg2HeaXovGsRrWvTv0aZ2CeG4LQePpBr85T95xIx
         nY3QySWCt2nkYDy58IgP/DosNG1jLLt1Eau4bRZZ2ylfEADaSFDHpAHcEGG0WlG/FKng
         HM+Q/Jmn0nSRrVzD93hG1DrkDPjKYRJA9YGP0Fx3DaixcN4OjzUqTXxOfDNLCY0HhD+h
         7YwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556829; x=1797161629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dj6e7ySapAladSPUn/QzhnaPJU+xej/zg5bwzsb9qSU=;
        b=vfxifjSak/wis+mLG/22eCqNduOO8Y7xviUnuRBzvbCc0BiP7CgHXpfzqr7992GkTu
         1IkfacpMmztMa2F/BKLWO5vjrryGij873Ap0WcIkRviqaCYalb444ucJ4RUloIgpKgJw
         n7wmoXUOJW7/EdrPO933QRGDo4uwGNNBF27ACjej+UqVbIsZJQFbl+7BF2mWMAS8BDYu
         mq2C4heL2qOchVGMIKgn9mt/wyFqk1go20eyturxtSJz+5FMnH++sWeyqCv9YlXSGTsz
         8jTI3t5c0IdhNjvEIZSBIiZdcXUUOYpcuPSgYF3OnjDEr3/ICx4WRA6WzOImJa4uV+cO
         TU1w==
X-Forwarded-Encrypted: i=1; AL+hErECfx6cHdoa/c2mpZ1TFZSUs/YghwKrab6sQrqqI2zk8c7BMoEks0E7Qyd1B+X7U8dlec/wG5U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HXX163PDbUoriNVQ6Q+Ogv3xP09D9lAiLPgDEOoh/xAg/xF0o
	JeTnbqhwFxM+/9XMVl5e5EOY1ukXrgpIkgxoYtbwljhN6D3sF0ioeWEF
X-Gm-Gg: AZFdTZf2Moa6QWCeKLKDXPHMoEKfFCb+lOEyVnUDFMPt2YKSW8uCohhYCWYyyHFwMFD
	iKirFLppL09BpA7Ou5WNicuRNw+0abAnWQx8KMCtYYZsIBULKSiYNZC5Cs27E9xaUr3tIQ0dvyN
	SgdJcpTxQZXErqLnbJQSDboTjSxupOjdhGbJa4dn46AAhA4dWlWiMrAPBStKsmUnnCV4AxArqTM
	uy4Kk4uYhOi/MBmrJCwyBu/CFlbmdxCTuFiqFidN3ErT8wss4m2MBDxzRrv0qMyZs67mp4go/DD
	4b8+OBLbxQC9GBywiqvvpv7ucxsDL1LfiMGNfG8TDLzEyE4EKHNYQjSwcUX0P9e54352AATzhgH
	D5pMo610xvulvdQwGZ6G8P7D9ldtV6487J1Sk74SQCTFyXgqQVcgKCxUMSM1nVrRnepITuFhDZn
	szGhu44tQSsV/WpfxWVlGmkBlaJP9asxR0Jql/YaV9Yqn6vSqYhYOAjvJjseI/y32cmQybLv72F
	S7lvQ/NSgDkB1iXiGAjVHm9E68lNqbnxYDOJxjBKIYF5G5hkwmvaEqM2/Uc/fzfTJe7JlC/Tu8D
	RiYyNlgFbKvG7LjsMRMPRGl8vBBste0tcF+sL503qFb/npMEHv1wJhSQ6FtdOw==
X-Received: by 2002:a05:7022:f903:b0:190:716:4822 with SMTP id a92af1059eb24-1b5d70d733fmr6871544c88.8.1796556828848;
        Sun, 06 Dec 2026 03:33:48 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm26512724c88.14.2026.12.06.03.33.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:33:48 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 4/6] usb: gadget: f_uac1: use per-instance feature unit IDs in control requests
Date: Sun,  6 Dec 2026 11:32:53 +0000
Message-ID: <20261206113255.91550-5-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206113255.91550-1-vineet789thakran@gmail.com>
References: <20261206113255.91550-1-vineet789thakran@gmail.com>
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

  Unable to handle kernel NULL pointer dereference
  pc : f_audio_setup+0x364/0x64c

f_audio_bind() already stores each unit ID in audio->params.p_fu.id and
audio->params.c_fu.id, which live as long as the instance. Make the
USB_IN_FU_ID()/USB_OUT_FU_ID() macros read those per-instance values
instead, and fill them directly from the descriptors in f_audio_bind().

This also means nothing uses the feature unit descriptors after bind,
which a later patch in this series relies on.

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

