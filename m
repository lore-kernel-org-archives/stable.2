Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960155;
	b=mWjNtYJQhabgjhNS1zbmvQPg+FzyH9H8LZPG9kjAo4q4nnnDJY0GHmp1hgmej0WMf+H2
	 YJFv0/yAiu7Dmvru0zk/9/1RCWFjPta+BlgRYpZq52vhfrf06ierJia7VpqaKzVEYikIk
	 sonZAcZCGMlr/VQvcWB9yYjtaPeWjeWmDKpqHcZkEzeeP37AiYuw3YmIiVtHjgvEevCER
	 aA8gLzQZgQDz65DM8gQci1KE+3ZmiPwb+9XhKSo9tEH74VO1PSTA9yCA9S23cqH+cO3Po
	 yXyklu3HmlZdQUAQwzXkwb4WeIvNAxDurT5qLhMJzqmRS2fUZbtahYBK029/N9dYAWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FJWU9+tcsh3eHxkYd/x0jfr6SxI66tSB/hjA4hzuFj0=;
	b=uvk7mQDQuvuRugfQ+5L0t5X9UOLYM0Hp4Ngqhy6661ZdzhY25VvOWdEPMYJ4MEnrHFvx
	 qdvjfwOtzH7DH5VU3PmdJyUvZapzXIpOGzHtOq2V4CaVuVUFgN7EKzRJl3h0UccrBLhCm
	 UxD0jxTBUBy5eJgSXNTXMoELLa60XVNNKRBZVOJlAgOwPWVdcWkLmIYf/UvjBWp5U/q2t
	 wVcPQ2M+yuF6TWMakdYcPVQYg4MZmZqr8yxpTcDo4xNXJ7BBYFuYp73VQC/f3onbwBvct
	 SdSXfBJVqaDPMAqfWJxyYC8LWxHU8b3tbCOQY2Ehartfv4c+2yC32fWkHGp3ZMK/xLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/ZzvJG9";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D202606A33B
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 13:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D202606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/ZzvJG9
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so15708875c88.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 05:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960155; x=1796564955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJWU9+tcsh3eHxkYd/x0jfr6SxI66tSB/hjA4hzuFj0=;
        b=g/ZzvJG9dLLZiaGlU4b1Hem7aFHo71EK57jBOBSTQlmmQMm7zbv6lkgSEjTajqL0mf
         dOIL9B6tebrvMM1vAeQhteSeFSX1icPLdhigTpnHr5MY+8MVjanWiju/mJ2P1XA2aJ/l
         P/PmwChQoPJ4PDgAY40R9X51oFO2krUmBOycHWvny1DsM8C8ybNu9C1BwXTvh/OqV99c
         AIgugZzo40vc5fobjVH8bp5kfCyBg7FHmrCL2M9bH5phnAL9HHvNZD2RqBI9V+4Y970p
         iygmM2WVqRsxlKZNtQx02tKRIZupVRFjlixJYM2yBK6c9WZ2uUIixVuYin9xCYoeiV1k
         m3Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960155; x=1796564955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FJWU9+tcsh3eHxkYd/x0jfr6SxI66tSB/hjA4hzuFj0=;
        b=J4KllSx91Hcf3V65jPZEZTLLODarS6pUA4kW6dV3H2K+/CLcn85E6aCVOOTs7OiUmS
         Q5aBooo8oO5FqRtp8ZVzYqGRxM2JVTztA86mTiGSZ6Ise4ldoRG3RvWPDAgXYd481oyi
         ne6MojdpOp6/mUq9BhMYcP5NtL+hFEfQ3ETwuGhhzw3284EPJJP/BHjsqw01jL3yn8qg
         JzeKguCfF6H5mEP+6CnZC8INeF+puVHZunzKb+Ar/ORbxKDsT1TbYvAza9ZFXo773xu7
         4drgLcCAONU4TX9uKQ7avY/aRV63jabJJTeOeulN5/YsnZWhwGRnzoukt9UNyFEcAsmJ
         2c9g==
X-Forwarded-Encrypted: i=1; AL+hErGNswyyGzcbFuQYj+2E1sYQGVVFB5dNQgA0bsqPIPcHHRmZ6U7J4VJHlN30Usm9Tr4HR3WHGAg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8a6PODtmVcNp5fJWGwLLydX9LJuOJ/+wPlhig8lSKN/cf2tsjr
	Y6ukL2kAb8mXs4KezuBcs6uNTsaqSOwN8Z2v+lxGBUVpWz16+kty9ZbU
X-Gm-Gg: AZFdTZcvxfjEJMTjLLrGTmJqOFz3nvywUQ4jIMLyb3ZzTlEH8nXA5pKnOB2naXGhV0a
	I0ENannJLq8i2bngIUqex72MFyFBWRNI34CcGmcXAjWM4uFg7hkwVUdFIdis6fvzwEG1xPZ7jj9
	vVtLifFfoJ63FLJN2EFhXdxvxCjppDc1SLIHWAViQMmSYruKVdCDAIuYXwO4QpgUhNaXVHaYBo/
	wpeNIM0gbuXAJaG9rPqQdS0qoC/BocyRgFjYQrHWEtkTJUeV5fNyaonfGwYWbtBGcEDl96fyZ+e
	HMQ5W6pLGWNFFqFTHieT/NLyejwL3JzVD8Bhftaa6od8/bgkJdl8MaZLgHAV/ygE9y+zP4aCPuc
	sS5JB1ZWx6vOSw4kw/DcGXFWK7uKj/sHm204QFAcKhGL54tXTBl7AvRMO8Naj9rxQymbuvV2AS4
	bkaqkOCUrZVUYdbzQiZUJUcpZRyeDSYVDbRKknEqGY3QvTHu7h9DB5Pv+nFPjaf36ckGWdGfEwO
	YOcQKyx2EFew8eeuMbYjl/yHLA8SdB1JlMVx7kTLMqWphB1Uw8Yjrc5LF1ZPMKPBpkFHsjdinoC
	QUWJ5F5qu5jdhfZGN4s+IDexGjOqSfkcwKx+SJvlmYoziTtAP0hrnQtstK7lt2QruyqPACRX9bf
	EfkanQ1Bji1dDzD8x1uaBJcVNVp6BLUlJKxKjN0UYjif0/imAMrBoeKwsUg==
X-Received: by 2002:a05:693c:8084:b0:36f:4981:da16 with SMTP id 5a478bee46e88-3857073f5ebmr28231742eec.25.1795960154685;
        Sun, 29 Nov 2026 05:49:14 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm89237453eec.15.2026.11.29.05.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:49:14 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] usb: gadget: f_tcm: complete the Bulk-Only Reset status stage
Date: Sun, 29 Nov 2026 22:47:52 +0900
Message-Id: <20261129134752.422736-2-dreams200260@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129134752.422736-1-dreams200260@gmail.com>
References: <20261129134752.422736-1-dreams200260@gmail.com>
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

The US_BULK_RESET_REQUEST case of usbg_bot_setup() ends with

		bot_enqueue_cmd_cbw(fu);
		return 0;

and never queues anything on ep0. composite_setup() leaves the status
stage of a class request to the function's ->setup(), as the
US_BULK_GET_MAX_LUN case right above does. The host never sees the
reset complete and the control transfer times out. The request type,
wValue and wLength of the reset request are not checked either.

Reproduced: a Bulk-Only Mass Storage Reset
(bmRequestType 0x21, bRequest 0xff, wLength 0) to a tcm BOT function
fails with ETIMEDOUT:

[   46.051694][ T9631] usb 1-1: usbfs: USBDEVFS_CONTROL failed cmd tcm_bot_reset rqt 33 rq 255 len 0 ret -110

Check the request format and queue the zero-length status stage.

Fixes: c52661d60f63 ("usb-gadget: Initial merge of target module for UASP + BOT")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/usb/gadget/function/f_tcm.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_tcm.c b/drivers/usb/gadget/function/f_tcm.c
index f7dc09f4021de..c46d48cc348ce 100644
--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -466,6 +466,10 @@ static int usbg_bot_setup(struct usb_function *f,
 		return usb_ep_queue(cdev->gadget->ep0, cdev->req, GFP_ATOMIC);
 
 	case US_BULK_RESET_REQUEST:
+		if (ctrl->bRequestType != (USB_DIR_OUT | USB_TYPE_CLASS |
+					    USB_RECIP_INTERFACE) || w_value || w_length)
+			return -EINVAL;
+
 		bot_dequeue_req(fu->ep_in, fu->bot_req_in);
 		bot_dequeue_req(fu->ep_out, fu->bot_req_out);
 		bot_dequeue_req(fu->ep_in, fu->bot_status.req);
@@ -475,7 +479,9 @@ static int usbg_bot_setup(struct usb_function *f,
 		}
 
 		bot_enqueue_cmd_cbw(fu);
-		return 0;
+
+		cdev->req->length = 0;
+		return usb_ep_queue(cdev->gadget->ep0, cdev->req, GFP_ATOMIC);
 	}
 	return -ENOTSUPP;
 }
