Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478135;
	b=NsuR0T70tLTIViIWDVNjol/zyS5ZGXcJEEVzDjpm++9YgNYQ3YHJCxVNAkg4TL/yQDbd
	 G12dHPFHEYLU6QYcN3SxtdB377ZKqnAzspP9sCBiUNn82RFqjLQcdWQ41ue7QM4PSHln+
	 bematBgv2vVwI3rtIgkGQwmSc7qmekpjmGZGpkTMPG9JR84OL/XvWpuDf1Erh+L7X88wK
	 AAb85JiHCYflon0K2+Y/DBjbLPLq5N0vxsnR0oWKmsfbjpN5FqoJtIxaZ5fEDjMEF6/jW
	 6/0cl8LiPh2cd0CCsamdkw6El/9k2lsHnFocHcdSXLugD6QYwujs5aorUi2CRdqcMBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k262nSF8x8bY0mvoyGp0MADTJFLZPiuVOlGOU3os+64=;
	b=SBMK9FgH3PpPg98ngrYWgOtP8oHOSLDVOixFo+bHTmWpGsQCOoZqLVRnQYlyqDWGWpCb
	 +T0dRNHJnYyrwhkHHEXZH3Sgb7V3DFRkqOpQ4vgecd/jaUEqE479RP5RYDH+klFocpcXf
	 /V+VtycZ+VuNxopYMfb+ChDFk7g020uQNqV5xI6wsOOURkYZYG6aYlYduWKag+12OosHG
	 Z9LsC8ooXCpJ1f3eOw7FzaYDbNGqk3JlXOsMFDfsgRxiDDiL/nwgceXintSaBDAsVvvbN
	 gKQ1eaKd+L3k8WQQTwTTYCkZpuD260QLA22Bq+P/MsGTZOvXtX3DQwr/JCg2b7aSfLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GS9G/OBb";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500F5606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 500F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GS9G/OBb
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso5069006f8f.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478133; x=1799082933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k262nSF8x8bY0mvoyGp0MADTJFLZPiuVOlGOU3os+64=;
        b=GS9G/OBbLn5UKLNDjt5lReMVn/j5Pm8+T8yN2Ufe0p5ebVc0QH65SIpc+LDr3IUFVA
         KNm87BrPSNYLKCDFA222CovrcBUame9s1JueBKoM6emsBPvJ94Fz3sRChl3eK5rViWH3
         upDko5SmTntsJPozLjLjTELJpob4yt0FAIXaBLhA/Z4RsZeNpYy4FBbClAn59H0Yl1yz
         CU1kAvnjEi8ANQP8CP+WCJyfFwCUJS5Kl2ckbUpxq7cmd41SaUtmkZGK3r4w3TAlmGd+
         6Wi0DAvcuLPwSOehgktBAuZxaEaiKqoYWwTEWEVTTYI+gcDEG02L7QlKoCjYJ2pXf6b1
         SblA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478133; x=1799082933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k262nSF8x8bY0mvoyGp0MADTJFLZPiuVOlGOU3os+64=;
        b=hHvb6760Z0+wskc8da5ubcbF+6YxCr8uGenR/2KK0/Im40kERNeDM7EZUaY4iX/eNM
         rbL6EVFi98ipQhmRNTSnAG9UP09LffYuXmwz2aUimjsqrCt1y2RUKI+kEpX/WsLVzdrQ
         Cmj1iQ6UKOg5qoyq2nDfMHuFzeiNGldg/TZw1drYSozIaqDjqGd44lB+FflLmL2hOHMw
         4Vs2TJG9ruaTcBkdA15l/AqsSbvVt9/o2gNLCxVVF7BrZsuIQ3iGp80e/DetQdcytE8h
         OIYP8EOcMLQVj55kTc7baXnqvOuPDDRkA4+NRhlcN4cXfpEKpcPmi3oA9F51OtvXqZ/b
         dGHA==
X-Gm-Message-State: AB4q+uHbNkEruXZHrJfjRRjNA8ELJYTLS6brU9yHAfDkeXSIP2WYUVZr
	xdzqK15EvH2zW+ZA5jUSFYlkPilc/p4XklwA5/VcBsgVFAADs6sX0A8ygix6ylpjYAk=
X-Gm-Gg: AZFdTZdNqqP3/44u5t0d8uqazw6iLM4WHfh98cl+D54CKmUeO+9tbIqNIDldWutJVh2
	mkuGFibNsrLMjsToxbL6MHOyUsbHuYZRF0+U1Zvf2MuE6MYwVeuzsWsTT7AEqUgzVSdx5oavApk
	Vbc+42lDZ1RexGhP2i+34QxkTLqbOuLJ72DmpiRZwqDDu8NHZgElTHSoNV4Uu+Ih0uCaXPOY7ej
	5JZzIGEd/oZ/J3YcMYfNI0sGfdipBM5UG45kP8rQBOYtBBBy6oDLPnJPK+tI1on57OeiqWRJlXa
	pDMuj9layVQy0MuyFY4hqEbnIB6tXIkICcMiS62+Wh5S/aZAhMpOZOZk/q8tSE7KcfNs+c5j9/7
	kjymvoIhmeEhf2FxZUbnqBxFvlX2VBgCAzaOppMaCyRFybjgljrKQU/AEhVHMtfLEfcbbJSVcFY
	4j4558I5BWznQQCan49f1S+Sp4qPw0Q/9237g3Qqhd9lvxB1YeR/ySEGc5i006iswlNaMRS9gk3
	7cHmxBAvipV5ueeRIlx6Bc0vnfPGPbl4awVrbVyhNGPZgFIY/4/Gl4litLrejFEEJYxfHmoz/ub
	D44z0MIEqSgNMizh3QbMs3uPJjS3FrxAevWxoG6ZyL+JfGW/sIIfSKrAhMY7RBZCGd1d
X-Received: by 2002:a5d:5f46:0:b0:4ef:f30f:28d8 with SMTP id ffacd0b85a97d-4f00dc00c8cmr33015591f8f.31.1798478133260;
        Mon, 28 Dec 2026 09:15:33 -0800 (PST)
Received: from localhost.localdomain ([2a02:810d:80b:7000:4753:7daf:a65e:5355])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm6374906f8f.22.2026.12.28.09.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:15:32 -0800 (PST)
From: Arold Ngoumkoue <raskteg.dev@gmail.com>
To: stable@vger.kernel.org
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Guenter Roeck <linux@roeck-us.net>,
	Arold Ngoumkoue <raskteg.dev@gmail.com>
Subject: [PATCH 6.6.y] hwmon: (aspeed-pwm-tacho) init cooling device before publishing
Date: Mon, 28 Dec 2026 18:15:31 +0100
Message-ID: <20261228171531.195279-1-raskteg.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121958-knapsack-preachy-efb0@gregkh>
References: <2026121958-knapsack-preachy-efb0@gregkh>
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

From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

[ Upstream commit cdf37e29ae89ac756edc7ce3e4ac60224de6f3cc ]

aspeed_create_pwm_cooling() publishes the cooling device to the thermal
core with devm_thermal_of_child_cooling_device_register() before assigning
cdev->priv and cdev->pwm_port.  The registration reaches
thermal_cooling_device_add() and completes device_add(), so
/sys/class/thermal/cooling_deviceN/cur_state becomes writable while
cdev->priv is still NULL: cdev is a zeroed devm allocation
(devm_kzalloc_obj) and no other assignment writes cdev->priv.  A write
to cur_state in that window reaches aspeed_pwm_cz_set_cur_state(), which
dereferences cdev->priv to store the fan control value and crashes:

  BUG: KASAN: null-ptr-deref in aspeed_pwm_cz_set_cur_state+0x8b/0xd0
  Write of size 1 at addr 000000000000004e by task sh/81

  Call Trace:
   aspeed_pwm_cz_set_cur_state+0x8b/0xd0 [aspeed_pwm_tacho]
   cur_state_store+0xe1/0x140
   kernfs_fop_write_iter+0x1f3/0x2b0
   vfs_write+0x5fd/0x7d0
   ksys_write+0xc9/0x160

The 0x4e offset matches offsetof(struct aspeed_pwm_tacho_data,
pwm_port_fan_ctrl), i.e. NULL + offset of the array indexed through the
uninitialized priv pointer.

Move the two assignments ahead of the registration call.  They depend
only on the function arguments, not on the registration result, and no
failure path between them needs to undo them, so this only removes the
window without changing any other behavior.

Fixes: f198907d2ff6 ("hwmon: (aspeed-pwm-tacho) cooling device support.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Link: https://patch.msgid.link/20261212041915.2913945-1-yuanfuxie@stu.pku.edu.cn
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

Backport note: 6.6.y registers the cooling device with
devm_thermal_of_cooling_device_register() rather than the
devm_thermal_of_child_cooling_device_register() helper used upstream.
The assignment order fix is unchanged.

Signed-off-by: Arold Ngoumkoue <raskteg.dev@gmail.com>
---
 drivers/hwmon/aspeed-pwm-tacho.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/aspeed-pwm-tacho.c b/drivers/hwmon/aspeed-pwm-tacho.c
index 3b314ce8d..e32560ba9 100644
--- a/drivers/hwmon/aspeed-pwm-tacho.c
+++ b/drivers/hwmon/aspeed-pwm-tacho.c
@@ -832,14 +832,14 @@ static int aspeed_create_pwm_cooling(struct device *dev,
 	}
 	snprintf(cdev->name, MAX_CDEV_NAME_LEN, "%pOFn%d", child, pwm_port);
 
+	cdev->priv = priv;
+	cdev->pwm_port = pwm_port;
+
 	cdev->tcdev = devm_thermal_of_cooling_device_register(dev, child,
 					cdev->name, cdev, &aspeed_pwm_cool_ops);
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
 
-	cdev->priv = priv;
-	cdev->pwm_port = pwm_port;
-
 	priv->cdev[pwm_port] = cdev;
 
 	return 0;
-- 
2.43.0

