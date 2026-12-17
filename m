Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517169;
	b=gAdDKYe2hi2yEfFHEgXKUhVc5rxXmYQoagQKZFAFMEd4o24taIsMnsnldtT9kPS6MAAr
	 ogSfQdcDC6GVQHgjOKiYbdnobwUgEfI0kpOkusiezoT9+RWN89j+vtkI81JnWHOu6Mq15
	 c1DU8caizYUpXeGF1yLoe8bgFnkSPIe/dRv5k4IXt4sCOvc+CvOlISIeNxoRY9cUiLFN0
	 3VCHcWp0AISqV/AAXzsCNkcdRD3EGHllAgO3AuEcbgoJGku0eubJBz5KNpr0LiKBtqEb6
	 e0mrYtj54TOdiNvvTdJOdKUfddgIoJ3tUefEFgZU2FEDa08T3Ziy7a0au/nwO/vDZxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XC626ijmDwxW02jbNV7qend1DEFPEbRiwIiv6/6yY5w=;
	b=PxE/Fhs7q00xMrzKblemJaMv6pFFxi+V/dYS5qy3IkXUxHI3KNdy2iYFrWljjf4Ab5Qc
	 jq2Nvi1gltxf8VcIv0z1hP4NWyViupylZGelHtBuw++/qa32a5bS/yAp9qimloRXNe6pK
	 y0w56ybUfiRK/vCEff7kKQYf1KHtgcmm5+lhv99mKj2uUKMXxWoIy3hK2tOf4WTkQhsmj
	 6sSDTMxcSyoZ7lNn7ldEHBhAX0HPln98pPi8wPsyKEOYtP06mxj3O+Z4BmBR+dvxrwLbP
	 Dc5U8FyaYJQ1550aC2l9jeqebRzInRHuF9UeIofLs5Blrf81HddCu775jq5uLDu04WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKmHrmoe;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2917D606A331
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2917D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKmHrmoe
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so393958c88.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517168; x=1798121968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XC626ijmDwxW02jbNV7qend1DEFPEbRiwIiv6/6yY5w=;
        b=PKmHrmoePiuJZSdjn6qpY8AnP6Pc5Tl8eWysC1N3GOWMQKQ+J2FbEGoeyC0G5xIMuF
         hUEGjF52gpMGKSSR9BxAUzw9HLG5cC2MJQUbBwYSXkzRZ+xaBS3Mhl1engjcBWagJfKg
         Rr5oV4KyEB94RFaJNDPPUTaaGFiIq9wpTQqmEWgnQ9/8sP8hSyb78waFTKW3oyGw9Z2L
         KdSMYywv2Aj6nF2KCmqokkSMz3+rq2F/Zz7ahZbjyjlxXByUgxJio5n58JUwrsr9nu0F
         qpoIC6Ec0ZR7wK6LpmjOpug5I7h+rHNOZkedh239n7toPTSN4+MSPAPsrklwOIjav5qW
         iw+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517168; x=1798121968;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XC626ijmDwxW02jbNV7qend1DEFPEbRiwIiv6/6yY5w=;
        b=rdp0fOYCV/9OawIVqeyDEhotfbJrP5oVQHL6a/zLvEj7qc4dC4f2Ye2eUDUG5f18j+
         1Wial5a0642/oxZLovENRRnzhxnk8eJ7Ml//rMq5Qg2sWtFmF/yRW5jlgNUk7UHPGBKD
         kwgiT42jvPfogUxbg66yTBlcThLL4eu5bsftjdtl49pHkrZHhBpJORjrz+qMmbuCEn++
         iJWbGZDKG3DhTEc2sMHxUSXdUUrrm66QlBRwjijT8+DNWUr/ehi+F0uvA+VuHGCD4t7J
         JXk3xITy/bJIJx1e9HRXk/HkY3DyPuNSTzsHYuztALiTgxkd5s023jotqkBlFkn9EXjy
         XT1Q==
X-Forwarded-Encrypted: i=1; AL+hErGPopD9NxPAGFeBkdUKVgkS7+7+bbafE3JJZ9PhHQH8zoCpcph4hUKsau6uhgYVo1FplwU5gyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMU+ZB9TMzycaGy6T3vSW3ufvXLvvKo8AXBYoFa56sxQ1HDmWM
	09Etpp01YBIMTBBmxw/0aQxMIR4Qpi9GHZP2frMwqZ6A+WQ1pswEpQvt
X-Gm-Gg: AZFdTZf73uw2OTQsaRCol0YUMHkk736amh6bj/Gr/p7C7ICDJxGxSQNMCZ+vwlD6v4m
	ak/khREhET/8Pv9xXkHTAk8QxpcIO+522MPsMDaaiYXQ8AOdrzijUlTOjlVZ99/yi2WR03HjNlF
	EVcV3A3K5j2wKM4xZInO5+lsfm3fprg3zqADWQZ3SsQuMkQFiip5qgrcG+FrqCeY5C7cUrwnGNT
	99eDGLupZmFv8fWR2mbsUZgP+0mZAifIXdt/gYyUtKjQ8Ul44g01WS5LYicqZL1g603nexxY5rA
	+wyOu962V8DXuyTPuzzUZukxZinNQcnimr5U70TVkX7i9WlpbLjbXp2RPQMXNkbAYVtO9JenkC2
	79Gjhc7DXZwa6rTQSlyPbdzcVwcq+edG/Uqx4uW+6WWEDv0aQeUEAeZ3D+LaozATZU5kMxOmW9O
	nwp542PQw+avEuHy2+q0ssTfxxKD+dmfwDZUizIzj5UYk680aUuNsW643H8zwLJhTxBF0WkdUSk
	29D/oyxdt4gIaHfvm7jtTx59xin5yZlnsEcMkEEh5kXP9WpjzQJ4NY0+Ltww0+85XvGiG+HWzro
	NQi1qGgn3iVd/de9xUp5UJudr0isV39lLHDvxsFWSdMhqSOdwHHlIJQqhtw=
X-Received: by 2002:a05:7023:c9d2:20b0:1b7:7b48:31b6 with SMTP id a92af1059eb24-1bc0c4e658emr1776055c88.31.1797517167674;
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm18051671c88.5.2026.12.17.06.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>,
	Oleg Makarenko <oleg@makarenk.ooo>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] HID: universal-pidff: reject non-USB HID devices
Date: Thu, 17 Dec 2026 22:19:19 +0800
Message-Id: <20261217141919.3926208-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

A /dev/uhid device advertising BUS_USB can match universal_pidff_devices[]
and bind hid-pidff without being backed by usbhid.

hid-pidff relies on usbhid's non-sleeping ll_driver->request callback when
pidff_playback() is called under spin_lock_irq(&dev->event_lock). With
uhid, ll_driver->request is NULL and hid_hw_request() falls back to
__hid_request() -> uhid_hid_raw_request(), which sleeps in atomic context:

  BUG: scheduling while atomic: repro_uhid_pidf/93/0x00000002
  Call Trace:
   __schedule_bug+0x58/0x70
   schedule_timeout+0x7a/0x110
   __uhid_report_queue_and_wait+0x152/0x1c0
   uhid_hid_raw_request+0xcd/0x280
   __hid_request+0xbd/0x140
   pidff_playback+0x71/0xb0 [usbhid]
   erase_effect+0x77/0xf0
   input_ff_erase+0x41/0x60

Reject non-USB devices with -EINVAL in universal_pidff_probe() and
hid_pidff_init_with_quirks().

Fixes: f06bf8d94fff ("HID: Add hid-universal-pidff driver and supported device ids")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/hid/hid-universal-pidff.c | 3 +++
 drivers/hid/usbhid/hid-pidff.c    | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index f1854cfe42d0d9..c471a693b0dc66 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -60,6 +60,9 @@ static int universal_pidff_probe(struct hid_device *hdev,
 {
 	int i, error;
 
+	if (!hid_is_usb(hdev))
+		return -EINVAL;
+
 	error = hid_parse(hdev);
 	if (error) {
 		hid_err(hdev, "HID parse failed\n");
diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 22951b7ecd174b..dab02a7c6a790d 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1545,6 +1545,9 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 	int max_effects;
 	int error;
 
+	if (!hid_is_usb(hid))
+		return -EINVAL;
+
 	if (list_empty(&hid->inputs)) {
 		hid_err(hid, "no inputs found\n");
 		return -ENODEV;
-- 
2.34.1


