Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832168;
	b=uKUwwhSzSyPnZYxZlJUW8oqPIkTBe28k0eemNG0SlMwmjbJPdoSGNRIXJrL1c1+JyIAj
	 yaLaAlDJIq25V2LSqFTRImfIEy0IuZL7+r/vVYqllW3kMd8kt17xEokMTsaR7kSCY3dkv
	 1iBz2cLsk/Bke5BHOS8vEToUNykd7st5LmgQRMpGwGVEs5QfoGwyUL9guoIFaD1gDDiTR
	 9AYdHMhWGglymGS2u3zbh4G1ZNpyRsfcdoanOfaz0/J5zre4vQnh6OtXAHzEt86L+kyR0
	 mevb4/fPsHdNzsF2iYGvCi+xpmd0tZmG15FlDk6duXx9fs8XnVlXqlFq50fZECtEtTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 To:Cc:Message-ID;
	bh=op9EY7rGZubQ2dum9KCIBIpYLCzYh5CfuMjjl8ngHao=;
	b=OLxzEvsaDZ7GZNLeDMNg3mh5nPbH6u3HdBt7+C6y4irxaGx9JgZ70J+gtXj23RhbSUPa
	 1WqqaAFOPte6xgrwJxzunrc4gRP8zg1vWFABOyFs535Oc3kd8wWDPl3ySkdcrlYGZi8RI
	 OQf5e7sRx6aGLUlaQhfmXUs2rQF/3KNrG8LILYNRY62beMG3gB/La9m+gLsM9lExLdOda
	 QO8zji/CYY2zjR2TidEoXzVnHELIU7sKS+YhbzO1sY+Ll42i37squbqhtdHkBdo0EKjo+
	 6CAh5jjTQfymkZIWFV/gKUJmfqOfQ+kqb1aRQ6q0ylz24ic2/1qrn7ATRWjLzHQZJ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgozzAqo;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5589606A685
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 19:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5589606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgozzAqo
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f16f23042fso2525947f8f.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 11:36:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798832166; x=1799436966; darn=vger.kernel.org;
        h=message-id:cc:to:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=op9EY7rGZubQ2dum9KCIBIpYLCzYh5CfuMjjl8ngHao=;
        b=UgozzAqoKCOnuh7J1PPtvzbeqfesvHi8G5HQaTk04SmcNu3pAjJ0wop1N8y9Mv1HLa
         WT/b6LXH1VAwgjQmkoo0IdeW33yNG0PPK2g2D31+GLVt1LeNi0gvNVg0YTn2ZeuF1skN
         Ng6cHHB03igdpkGOUO0RIKHfpSy0CC4aKr6U/djQMnAk3mgLaljIKgFoPgZmva7tDNSS
         AnxeiyP53pObyY6tn8fCr1fFzxg9TZpGUrdUa9Z6Bd7f82OuX9CqiEep7PXZSpYAJCE/
         RY4nzqRjsbhO48Q+czgTm/C/7ErWBNpAtHhST1svRAfoU/3hFFdOB4YS4nW0meZJaPxV
         KCLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798832166; x=1799436966;
        h=message-id:cc:to:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=op9EY7rGZubQ2dum9KCIBIpYLCzYh5CfuMjjl8ngHao=;
        b=I8vtCG22Gs2SJYfBRCVe5VYqSjX2xjsmsQB9fv3I8jgQf6huGOqxB02s9X+V0JaxcA
         BvKMU9jfrXA0VJIlbwlaWt0ReFsa1meGRQsabB2/jDIEG07gDvjTPMzd30hCyoYP0bFI
         Rb99I1Lxe21VAbFKOPrRxJy8b0qp4100xTorQxP/PekKFTwwSMHuw823kvmvAIcftgcC
         wyjuBSNRGS05fiJLKpP+bgPCnu3ieVmlx9/YR6xbK0BsveiKoXM44Tb99yrT7WrIFZHn
         TqV55dAj/phwaKXtpT72klhIK2RvEYT4z/Z9m8s1xbeCFjqW+9izpMFLKIpyYufyUbRZ
         F81w==
X-Forwarded-Encrypted: i=1; AL+hErFnNOBpvjHkfT681+hcGe2mr/MkU6Kmka2S2mPcRf2EIFmxzQ8g/MEbPqkpxli1JyQ2+TWgC90=@vger.kernel.org
X-Gm-Message-State: AB4q+uEadd5XCf6K8jojpPQyFCgtqY8MF8MZp6Rm7W7cWPEBw9Am7Q4Q
	pEOJ+5ygcjb1FEVBurPufZw6mVBvTbnZ6QfepNtJ/BptvLoOLBV1eD3ODEsVHJSy
X-Gm-Gg: AZFdTZeEEeEv4+F08+Z84ypRze4EXunmMBT4Edq4o1Lsqur9440bk37oxYJGArFZEqF
	sH7UOZC4ipDGIKqERHWkA9cLD+0RQuCaiLNSHzZBownLh2odzwQYr8zPZfQmLP7xsQvmGYxuHJg
	INp90zJ0GLpeKHOGn2BDUTjGEzdrI8G/EttwqrS25+ruHSdbNi9+IEav8+ctvTqe9i0Zc5ONPJQ
	SHqNbAepsG+o6CL9Z2Ttyf+YE8Vj8hqUIBRNgqY7b9QZlFwyHQkvT8em+R3YIvi8U8ZcBWgEm7/
	KisRX4Qv/biUoIdcLUSXK5viRASHPqldGrSRKiGZ7ak71bQgQIuwFjRd/B5Yk2+G9wvJ8Rze+RU
	HzokPvzlVv5gDAVgWELlEmeNdTFAa7zrXMwIc0HFApv2UXdw2Ym6xmI5m1tBFyZrbwXQ/bj5Rf8
	OK87ZbVxTrlBb0jxGNRfjAhbsI+H1rsX5CFAW0/jDy1x7T7eE/ESFGx5kGpvc0Ds665AqNn+MYh
	3GNylCcJ/4aRulPXuhQXz4yoTAvGIRELAtMxACDMR6qC+0ggF5vPh1+IsGiOOobS3kBvtbt6vDv
	NlvCKgV58TwAfuHIcbvXkCKqPZKI1pljjjJCozhhuf4eKLKTuRm+hwe9A6P99772g6MkVlwFfM1
	oeRVgz5llZecDG7O+awwIDhb0DTQYa/A=
X-Received: by 2002:a05:600c:4e41:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdcf892644mr477201695e9.10.1798832166177;
        Fri, 01 Jan 2027 11:36:06 -0800 (PST)
Received: from [127.0.0.1] ([2a0d:e487:45f:3006:762:d762:6d84:7da9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f18da294b6sm2628633f8f.49.2027.01.01.11.36.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:36:04 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <i.bahloul01@gmail.com>
Date: Fri, 01 Jan 2027 20:36:01 +0100
Subject: [PATCH] usb: typec: ucsi: acpi: Add UCSI 1.0 quirk for HP OMEN
 15-en1xxx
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
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Message-ID: <179883140792.68783.15858321292083105111@gmail.com>

From: Ismaïl Bahloul <ismail@ismailbahloul.com>

The USB-C port on my HP OMEN 15 (board 88D2) never shows up in Linux. The
EC reports UCSI 1.0, but the ACPI code never copies the version to the OS
mailbox, so the driver reads 0 and bails out.

Same problem as the HP ZBook 8 G2i 14 (8ED9), so reuse its quirk.

Tested on BIOS F.30 with a 7.4 kernel and a phone: the port shows up, PD
works, and it survives replug and S3 suspend.

Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
---
Two odd things I noticed, probably firmware bugs: data_role says "device"
even though the laptop is the host, and the phone gets a bogus alt mode
(SVID 1c46). I haven't tried DisplayPort output yet.

 drivers/usb/typec/ucsi/ucsi_acpi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index e685b65..5b579d3 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -271,6 +271,13 @@ static const struct dmi_system_id ucsi_acpi_quirks[] = {
 		},
 		.driver_data = (void *)&ucsi_hp_ops,
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "88D2"),
+		},
+		.driver_data = (void *)&ucsi_hp_ops,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LG Electronics"),
-- 
2.98.0
