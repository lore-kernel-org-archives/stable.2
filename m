Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355058;
	b=AoQlKJ2RBspv0Y0slsiXRbKeIOy72XaTzdsBZpsaJggTtjX0EnHhJSAObUkUDlIqnWeK
	 5oJmjKoImLhr4q1/exMGukRmUTPHbxE9Pylqu94h2kATs2exDW1fMcDgmhX70jToklwO7
	 ZaujwQ6nD8uzd8UCJ1VZpuUOzk8H/nLlyb5D49kattv7JsRab48Xr2UmYJqjsL2Y6Brqh
	 J73Op5l7dEsv/FWV4iYkghfr7HDb5WZgB4mhfs8qyAVMUXF/+sFCV8CSfvqsY7+WQAHHg
	 bLyhkSqolHNmrcgEPprWRflLzsIFvP/bxa+SXPBhxYcERJhLKxQOZqr9vPLIRQ22hqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=900d9xerVmzLf3iUHHMHvaARp8hz8pTWnD5LFYrCD4M=;
	b=PH+bwUpz+jcaY3meK0Te13o5F5XU6+UzQ7LaU3dDaHLCROfZZFfZInupjovs9q5ct0bN
	 JzjK123mueTdovGxcyVRmsBFrXI5s6qQ91kjyHQRoSmqkW/MqCVrRyyOptu6BPHzVE/++
	 3Vmmy8vFHnnRnd2BsUmz1f151ZSLJAMdbVe9O4UuF+t73tROKpf1K0DiN8oXQ/alxvMLS
	 k/6+9vKpzFvoE9urh/hMtJDL4F+ow4+kVqVCWBBfXX9oDjkb18qu6wOPJwYtTcRuHfFzq
	 932Xv9nLERHxEtvLqVa5AT3UM014LtH2Os8+y4ZoJevrpghfRDMMM18W57FJ4jDAq1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CVB/X1dd";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699F2606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 699F2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CVB/X1dd
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so1010425e9.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 09:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355057; x=1797959857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=900d9xerVmzLf3iUHHMHvaARp8hz8pTWnD5LFYrCD4M=;
        b=CVB/X1dd2fjmRrIQKBAPVwNB4+ejs8gke9dFhP+vHyZQcPHBsnawFtNR/f7i/h9RIP
         rKamL5ycHLe9pKwAOWprdVB8ID7YqAAa4cxXiAk3OqgripnrEkn1vIJIUoiOsXTg04Lm
         8jrGYDwVk1Z0WW8sKm7D+BK+ta1CMelswThHSg57JcYD5hQJTaFoGRfGuNZ5X7Oewtk4
         g92kTcwB+2WcmQgQwNIE1nUpUppqrzs7ix0JjOeA/vcKcHnHtVwsVY0yShyYLeN/PZoj
         5evbZVfWpExJxXQxSR4bvILZid+1vmcup53UU54xEQnaTq3rSFu3EcG+crcih3vA+JPv
         C60w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355057; x=1797959857;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=900d9xerVmzLf3iUHHMHvaARp8hz8pTWnD5LFYrCD4M=;
        b=11ZZTqlwrxivoBfFkiXi9B5oSyHuWzlPIplm0lkkrvznXZC4MkeP8YCTA5hd7I/zD1
         n+yuzGovPT7ikPTQb55Gz6LU+Gchpsf88sVllO4e6pqRh6klzBEF4tI3va5QK39Br43p
         XnZCr3oHDqsACSmbtVfj4nkeM7XShe2QxoqiuX9u6Q2UPpR0x7b0EIKyKfOuybXZfBDN
         LR3UoZvoqSr9EeBeyreSjUF7w5XyPrpVQTdvdXwirRnisYKXrnmCLVt32GY50aXu1dgH
         M58QIgWJe6qfWqSdXP31mYLaR+rnZEJl1u2LrBGqZb4OieBF0swuwZl6TtE5SGyvdvVD
         O6Lg==
X-Forwarded-Encrypted: i=1; AL+hErHGpDoVjkWBpzcSVO72jj5UhwlhJ3G4bjobCMVTRMUWUiQbWSY+1mJwCJqi77U4iXIAZ0aiYbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuOvCBZKAcdmOd5uq7+z0S2OAt7GFMwJnCYa5cDCvVZPjrBgMz
	eUuhcE1VB5NV2TjZnCHGcZqzlKtusV7Jjorrbilq/F+bm8uxQ6onate9
X-Gm-Gg: AZFdTZeG96HYQerY1+yIuByQxXFcqnL03XQIxmVsCKqfpRanG0gK8vDGzXWyWD4jVoy
	XQggPKJlMROUVmbIBe/qo5xushNl0o73Fd2YbCuwpswCMuxvFp0F7lWP+RHj9xCqFhS0MUDH14r
	IJxQtxELL7PiemuMNVBe+EVQpjYequfijw1MSH79oql4x+d1+XNgvNqs4b61BBtTDMY53O+m+wg
	d2HvWf1QhsLL32NiDnQUY4h9m8fyxUFQa5xrBxXlVMMhT9BxOB35pU8+DaUrgUsEDQ2bAgg1K5y
	iCLSgbTWdHuPdQCLbb6nWhTwfvlJ03kVXbsrL8S+73p+cBT5EkBx/Rg/BHcykSGoBqlpT5XLh2J
	U4zvM8nbhG0TezjhRXIRB7QD6WKbdb63T0rv1P/kPW57bFNKGumam4B4kPIqsvxYzf1sSsHfcUi
	ywTVdN9MoNX6O0LtHAgjWQM8qV4RqkURYNNmLQ1yOSvHTdaT+XjSbAQt6X/Pydza+6ePa88+PmD
	KpzymrITaj3Ylar8Snk2K5ejcMmy3OOtFkTjyV9jhQnkknBCitOmz3G40WMWZncZXzS9w2AVxWH
	RPCg7ICf7bt2tSikhdFXTiJDa9pAdCbWt70Tb5yPoCc1i3Zc7UFhcHN9KBmnreug1BD/4Jtn2Z9
	KXDwg
X-Received: by 2002:a05:6000:22c1:b0:492:3672:eea5 with SMTP id ffacd0b85a97d-4e3e101f005mr24272894f8f.2.1797355055547;
        Tue, 15 Dec 2026 09:17:35 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:389a:990e:90c6:ae0e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f295577sm4528564f8f.51.2026.12.15.09.17.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 09:17:35 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: dvb-usb-v2: fix double free of URBs on allocation failure
Date: Tue, 15 Dec 2026 20:17:31 +0300
Message-ID: <20261215171731.87694-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If usb_alloc_urb() fails in usb_urb_alloc_bulk_urbs() or
usb_urb_alloc_isoc_urbs(), the previously allocated URBs are freed
without updating urb_list[] or urbs_initialized. The probe error
path then calls usb_urb_free_urbs() through usb_urb_exitv2(),
freeing the same URBs again.

Remove the cleanup loops and let usb_urb_free_urbs() handle the
cleanup, since urbs_initialized already tracks the number of
successfully allocated URBs.

I found this issue using failslab and KASAN, with help from
Claude Code in scripting the tests. I reproduced the issue and
tested the fix on an RTL2832U stick.

With the second usb_alloc_urb() call failing, KASAN reports a
slab-use-after-free in usb_free_urb() before the fix and no errors
afterwards. Streaming and rebinding work as before. The isoc path
was only compile-tested.

Fixes: c79b339f9292 ("[media] dvb_usb_v2: copy current dvb_usb as a starting point")
Cc: stable@vger.kernel.org
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/media/usb/dvb-usb-v2/usb_urb.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/media/usb/dvb-usb-v2/usb_urb.c b/drivers/media/usb/dvb-usb-v2/usb_urb.c
index 2ad2ddeaff51..469d3682da2c 100644
--- a/drivers/media/usb/dvb-usb-v2/usb_urb.c
+++ b/drivers/media/usb/dvb-usb-v2/usb_urb.c
@@ -135,7 +135,7 @@ static int usb_urb_free_urbs(struct usb_data_stream *stream)
 
 static int usb_urb_alloc_bulk_urbs(struct usb_data_stream *stream)
 {
-	int i, j;
+	int i;
 
 	/* allocate the URBs */
 	for (i = 0; i < stream->props.count; i++) {
@@ -143,8 +143,6 @@ static int usb_urb_alloc_bulk_urbs(struct usb_data_stream *stream)
 		stream->urb_list[i] = usb_alloc_urb(0, GFP_ATOMIC);
 		if (!stream->urb_list[i]) {
 			dev_dbg(&stream->udev->dev, "%s: failed\n", __func__);
-			for (j = 0; j < i; j++)
-				usb_free_urb(stream->urb_list[j]);
 			return -ENOMEM;
 		}
 		usb_fill_bulk_urb(stream->urb_list[i],
@@ -173,8 +171,6 @@ static int usb_urb_alloc_isoc_urbs(struct usb_data_stream *stream)
 				stream->props.u.isoc.framesperurb, GFP_ATOMIC);
 		if (!stream->urb_list[i]) {
 			dev_dbg(&stream->udev->dev, "%s: failed\n", __func__);
-			for (j = 0; j < i; j++)
-				usb_free_urb(stream->urb_list[j]);
 			return -ENOMEM;
 		}
 
-- 
2.56.0

