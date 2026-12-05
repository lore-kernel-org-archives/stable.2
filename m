Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468962;
	b=RUEAx1An9pbhdzdHp51w9GNsgpEHe1t+PRWSVZXHxuG5mAKAs+Nync8wOr9e3TbcPAwL
	 h9SxkQ6rfxzSGpsQq4PkIzUF1u9ARGI00wMwd1l81jfHHSzWhX6VKXvmBcQu+WgAxS63j
	 sewexospX1JGSnFDBfbc39ZRXs07SNGkn86m9u9eqtyr4f9a/1ZpmyneqcZhTePjVm/YF
	 hnBRtekbTgME1mjDRxwRGnWdWPy8YjCG8mSrSdGAt48BLts0L5AqxlNezshmd+TwarEPj
	 wZ7H/8QrrHl/QUeDV6SANK2FewcEANaoXlmyQVSjwTW7mQjj/Y2o5tMPfkQ0cMKnhZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dj6e7ySapAladSPUn/QzhnaPJU+xej/zg5bwzsb9qSU=;
	b=JnnWkHJX2QZR/w/G4SNj6ZINEBKNB+9zJM+kD/2eXpxVErxtuvVKzTrXPNgvy+TFX0Zq
	 5XK8pHxqpX2wBkZw6ucUnodT2qxm+QA/vAVueetNudfLySMmndeKHq+J9cagGb0DHWZSM
	 lMeRWqG9mvWN3lAeRJm4W5vTsCyrtp7gc7/eosQNQ+nhATq9vHeKick2Da75/v6F/HR9c
	 jYJdP0GGKhZS1Ldbp9SE25uAoHFq+7/pXjz5YkWJJs4wxsyVTpBKyJM5TzpDH0WA6ab+l
	 8xqx0L22YFw+VzATUnOeRjIS3sEmqBIBwwqySth2TfULx0Hx3XDj+S+pcD6VD31ni7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T0A/jCOj";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF5D606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 11:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF5D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T0A/jCOj
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf36e63so2541570eec.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 03:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796468962; x=1797073762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dj6e7ySapAladSPUn/QzhnaPJU+xej/zg5bwzsb9qSU=;
        b=T0A/jCOjIpUGrUPjLF+SQ+qTRGq/4XzalaemgEHz7jERhZMpoKdVxbcK4w1nljeQt/
         yfBHh2oyF8ceCWgfladV7irrjSVfObujTGAS4BFgVmmnyuhltytuLd4RY0afQ4++Vaoo
         EtR+/95SfdSAhhwdE+u7T/EFboJgmOAxqrqEpKiVYafbDke+7xn3gkneFkFQRFwQIKSv
         DpG8R5J8RjTQk0lcBx/4TJHVITXSdQy2lYxmcgoLf+ALGM7Qts37dnAuuQnEr0/RzBPX
         /ElNSsDCEPwj5TjHx7eVi6ZImf0dNXoOLWM8ghMtnKgd+9PDfSzSAASNGJ5sVwQD+zuC
         jKgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468962; x=1797073762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dj6e7ySapAladSPUn/QzhnaPJU+xej/zg5bwzsb9qSU=;
        b=cFPzoEiEN3JXE4qnpR3W2PfPTNjSjL7sWhgzSpflgk59qTjghT3z1sYyi7fv1mVSxI
         l/VrXFuJT4aX3ymYO4pFxd8iKwERiG421kmGcb8v4/RI4uJRfNklquoqUzGclLRrdkrt
         TNWfevPPZBZZFK/bqnm1HIsNz9I+eUwo9Uyb/BKdJ6V2ttC+E9Ao964bTy1iHPLjAA7J
         uCv5mZ8ZaIWLuj/QHxt5pTADvCFoiw1AFzQBjLcGUWYavcfmDZxHoPgTREH/Kw4GdJf3
         B02jWhEsY1dFWbpGUtvgRhHPtTbhISmfXj/+FXj5CO6g5EjNSjHf5BIB/Eu/MXlEYhPZ
         YbWw==
X-Forwarded-Encrypted: i=1; AL+hErHL/H58jmGlFAZqDJmhTgc9xouuSkfTPfUuuRhhEKehVq29C63Q/l66kHDWitMIDkRvXRXua20=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb04Q7mlUJUl6rpj09aFmqHK+FS4zIGdj5YOLlHcv0gioslbmg
	kcxe/weHEKf/nDri2hc8h6DtvX0v6B9mD25zOrtKNaeBXutDhBd5Tsuf
X-Gm-Gg: AZFdTZcmrVOiFvpyWYavidlTH23x4ZVIJbd4i4tOEcFKkELcACTzGSPoE/SmVLHBpAX
	Q3YTyfhUCw0cudQ11bV3OTGUNlHg2P7Kl9sBGjuxT3INqG+arxeuA4uvcsoOabCiGE4oVqsbICQ
	/3vgg8yiXmEsLyKkHqrymwFWZG/KLiBcrOtyOfJa7G90XjTHlOUv4CvkAgp5uuD11x5nAA+xFqR
	Ed2ueW8/LBhTOF1bHzj66EmtiImajmx0xZT2+Lovikak7L2Kq3rIBaUF7CXU97/TUw/uivVvWG3
	wsdNKvnp6Rmp3ogBM3ZMqCAxvJ+mss4XUp4Tytz8WDqBUJJgdVtG4vAPiHQ5Z9F9McEccKwKeOy
	kONfUcs4nIhuHdbXyyWY8KPoF3+WobG0xxDE32KxmtjZq69CmQaRcovy3dH1Cd0HWCGSa1pIe4p
	h1LnfPSdY5+IhEHHZCygDkVI0cqNMHzK/RaWz88OMF4n0RTdXc5K1yjQkgaPx3X3VR4PXseVuQK
	BVkACAp/dmkKZ0glPA61ke/urTjo4D9/ydCCm7ie1V/7c4qpfZ/2R1e53EoHM3UHJWglg1Pkc9C
	GFVojpmiaB4kQNQsObqExCN3leEWk67QYmYFjs/3QZM=
X-Received: by 2002:a05:693c:4150:20b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-38752199c53mr5287218eec.34.1796468961607;
        Sat, 05 Dec 2026 03:09:21 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm16929678eec.29.2026.12.05.03.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 03:09:21 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Ruslan Bilovol <ruslan.bilovol@gmail.com>,
	Pavel Hofman <pavel.hofman@ivitera.com>,
	linux-usb@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 4/6] usb: gadget: f_uac1: use per-instance feature unit IDs in control requests
Date: Sat,  5 Dec 2026 11:08:29 +0000
Message-ID: <20261205110831.204588-5-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205110831.204588-1-vineet789thakran@gmail.com>
References: <20261205110831.204588-1-vineet789thakran@gmail.com>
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

