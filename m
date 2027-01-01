Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762618;
	b=hPPUGFlAWSfRHwtaKuJe2qZ4+ygFUqkbq8o36Eth+3GfkLHzRqsl9I0iX5uFF3pMf8T2
	 /m2fGkGk2Sc6UQQ6jgArh4O9lukoeLTgglyfYoqc4LxCTpdhh5MjouYfYBHmMhoNQdy+W
	 CwiIFg5mJZIwsgr9yOY1bkkD+ngqKYTgYeI9igTLxQv3p8I951vZVzQTKMRB6DP74TxZv
	 gA+hYlpWJtlvzHG89TWwH1CnKeNWOdL6OOU8ym53NLRKI30ijQpINYBXcZH4a4pZv2Lhj
	 Yiz5MwNFXwmavjdp8KwVoW9eWevK8sZKrPlmptWb4Pwx3UHHr2armF/yNbIwyNFZZiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=BSQuhu71t+qHTZzv14jujSDYHCiA9TiSdWVlUs8elKQ=;
	b=f/fTYByuEVjIKDoziAZE99w9qGkR5h0KHQ5erUAwhO5pfomu3oW7U7y3rawG74ouNaPZ
	 HhCCjTokrZY/Zw9wBfz4VtS4h+VmiDkWNESwcm/fS519p7w3ubAg5z5+yNpC128a537Hy
	 IsS/qDv5ckgeRHXQzxviKpXR+udTXzND1QUk+6KuT7tVJzWCibskH1T5KIPJlqORYvHTg
	 0Yvybt9tWGdVLvIn2jt+GZkQFUgx4DAM/9nebaUlre+8UICFXhP6ext4nuFfOdyOFS6lX
	 p/GuKKMZKDGXCw6/g/3rsZHcmqMl6z2bPlYzPzaRncnmB+eQqXDz9pgVEhNi5Gtwr2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zBOTerq5;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777DB606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 777DB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zBOTerq5
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so12541245e9.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762617; x=1799367417; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BSQuhu71t+qHTZzv14jujSDYHCiA9TiSdWVlUs8elKQ=;
        b=zBOTerq5jhFxHFjFc7KUsCbenvjiaA/P9V0Pr3MjWrXAiNPCqp/7QUEY4L80CE1cam
         vgNWU6LEyMD4F+wIJjWdAOP977cdJ30GnBeEru0Dupq6dsY/lfowYuPJt9J04k2YAju1
         vG/EdGcL1Tff8HnasX109V9UuPrteac73HXwNUzPuilnuot6cRf146sDwGQPpdzGNtBW
         NUHLJnnz9EIvXCE4dz/6+QmC74scpd0V767VmBVSRZWfhaB3DlKiQNi85/q92j9fOghN
         Q/Gf3ZOQWopSp9LOIH9x5dXKGogOTP7yvDmR1iajajExh3mKFe/BoaHZhGAHhlEjQEM9
         2A7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762617; x=1799367417;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BSQuhu71t+qHTZzv14jujSDYHCiA9TiSdWVlUs8elKQ=;
        b=vrfaBOlPXwgdv3oHIXj6Ce6tX0b8Ix9KiDVurVzDkn5Q1UHjQFKV5PC5DmdxYdr+Yp
         BpKVl4YZp9PFeKrOqBWI9dryOwE5s3wfRA67q0UbMBaGkbyrJYEdAGCQcJqRR+7ARTp7
         RZNKLa7JRHlO5tZgd40dGMV8FiZZ6hzkSTLEcyh275kys5EfKFJStqmRdt5QnvXVDiKX
         x4ZlTCjOmktbm4QlPHfTY8mLd5UJnn1c1SxhNT6Kqd6lTWnGbRme+hzuHlaSu0bCGBPN
         v3GoCmVBX/LuKR+/1a2A+4XZkRZsxlnDSMkfta837QrYYNW8geLEDUKGg88pZKYH2Jqk
         2EDQ==
X-Forwarded-Encrypted: i=1; AL+hErG6lznExCui5BJyF2cikTTXSwhAW/zkoi7kWZyrnKzyu23Pvpd1iijJRgQ28aqVZKgA2Ctn5bk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVIR3PpDEc4kuAGGMgac78kBLRpcmhJpNoUXjVZQ8WAfnfgDiu
	hFngdEq4Y29gqpRuyuzAY2vy6hEfi1wntNolDC6++2l8q9UyhXkVAha6
X-Gm-Gg: AZFdTZdQyFP7ZRlMc2i6bYtM/JqtZdroREgNt08hcxiC2feRU6Dh9NUIZAtSqq8oU33
	gmBEXsF3ZU4AzyM8r3xfDexhwMExUrGgX9m1+KqF5tUtBZkXJPKQC+RFNk1KhV78hq+nuBWyuJ8
	xL5+oQbgrtfvaIkaDixE/6eCJPP/BIolLRmOs6hks0vbEer3bJ9/kc+5GV2Jo2bpEQKzI82PHCR
	qRkAPJkZRy0Gc4sJE2Dv6NNa/skpGbtg/PU2/0sK0la01lpwyMKASif/ZY+puSxfccB6mCV22Ow
	q2Dzrmb214o3D9wXsHpQUJhmwmlMsc9Un5DddN6PSjYm88OvkQMCTfET7drBHDHRs0uKl19y7+6
	EenEkPUkUjifhkdZO2/NMOk0bPGUAnsIcPtEaXfP+LdUxCGEn807qYULnNK5h0gg6pbDnS6nwpM
	lK27Ovu1yja35/dDSrQvZO6GJdq7SyXRXb0Uudo1OztS2ShuD/o1v+dYM9rJ5SWY/yEqaBw5Na1
	QMqtge9ONsN4lqMDwfIBjg2KkdopAGloo7oNxkJKbyXd/3MkqsY7vNE0jjqq/Wz5tVDWcHzd0ET
	W8ucxvpKKGb6nogMexfJmK0+2x5tJfJHbOY5Wb5JB6OQuukJ3P2qKKpSTw==
X-Received: by 2002:a05:600c:8594:b0:4bd:c2a8:797b with SMTP id 5b1f17b1804b1-4bdcf8d098cmr431042875e9.21.1798762616549;
        Thu, 31 Dec 2026 16:16:56 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm503210175e9.4.2026.12.31.16.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:16:56 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:16:50 +0300
Subject: [PATCH] usb: renesas_usbhs: check the endpoint number from wIndex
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
Message-Id: <20270101-usbhs-recip-windex-v1-1-e217977a1fbe@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7VEghQQV6kYEmOKGVIUlxYJ5
 e4EOr7h/wOUk7BCXx2Q+Csq71hgHhXQ7OOLUcZisLV1xjY1bhpmxcQkK/4kjrzj1LW+CUTkjIc
 Srokn2e/pc/hbt7Awfa4T5HwCHWwMd3YAAAA=
X-Change-ID: 20261230-usbhs-recip-windex-f87a3bccc61a
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, 
 linux-usb@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762615; l=1865;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=IPkckfIT8q2QpP+Mlt448BJIEuI5dM/9gctTOAZp1NQ=;
 b=axnwbOgMPqaSPgMc+tzJR4x/XQ7g2tZRcENpTBJX60IKP1V2m4TWC3W8r34o+iAHXJmCzeHzW
 vLp4MYQ5zvYBj4H7gNQc5jc248PxCjjDuDcKKd0nUvSUMhH5iLHGy0U
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

usbhsg_recip_run_handle() takes the endpoint number of a standard
GET_STATUS, SET_FEATURE or CLEAR_FEATURE request from wIndex, which can
be 0 to 15, and uses it to index gpriv->uep[]. That array has one entry
per pipe, and the default pipe configuration used by RZ/G2L and older
SH-Mobile parts has only 10 pipes. A USB host can therefore make the
gadget read past the array and use the pipe pointer it finds there.

Reject endpoint numbers beyond uep_size, as is already done for
requests without a pipe.

Fixes: 2f98382dcdfe ("usb: renesas_usbhs: Add Renesas USBHS Gadget")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Same class as the dwc2 ep_from_windex fix. Only configurations with
fewer than 16 pipes are affected (the default pipe table, used by
RZ/G2L). Based on current mainline (f69035c81d). No reproducer was run
and I have no such hardware. Build-tested with LLVM=1 W=1 and
USB_RENESAS_USBHS_UDC=m (COMPILE_TEST).
---
 drivers/usb/renesas_usbhs/mod_gadget.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/renesas_usbhs/mod_gadget.c b/drivers/usb/renesas_usbhs/mod_gadget.c
index 92f4f35f8b..efea0d1389 100644
--- a/drivers/usb/renesas_usbhs/mod_gadget.c
+++ b/drivers/usb/renesas_usbhs/mod_gadget.c
@@ -413,6 +413,11 @@ static int usbhsg_recip_run_handle(struct usbhs_priv *priv,
 		    struct usb_ctrlrequest *ctrl);
 	char *msg;
 
+	if (nth >= gpriv->uep_size) {
+		dev_err(dev, "wrong recip request\n");
+		return -EINVAL;
+	}
+
 	uep = usbhsg_gpriv_to_nth_uep(gpriv, nth);
 	pipe = usbhsg_uep_to_pipe(uep);
 	if (!pipe) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-usbhs-recip-windex-f87a3bccc61a

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

