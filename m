Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312326;
	b=tbmgQwfQE48AWMKdLAP+b8vBJ6C/PmBS/bd4hRc9ahKoszP27Z8dnKodyqng1qHB8hjq
	 m7IMr86v15bXrh3Ei+/k7HHSMRry1PMJwD8hxe520j5Lv7tNkPbqYmMr4gL5lL/xW9bSe
	 sHMgFLqPdEM4ANqpDYRnn5l7BvJFFQBxrjIl/9fmr4ViABtoH3SaR8CVJgyYodQMa6cGM
	 pHe1WvmVYvj0FVYuWzWCLFdEi6eGi32mdw0ySvlv/bEVAOUWA6DLUGdav3F/zpOYYUvlW
	 DieJ8/JPJxMC2snWDdpBLbOthx7bxJzaIm8/wwCrkpDYt3PST5I+LzoMm9lYTx58UBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gYdKiFqD/GrDupflTijUvvS9n4l4jV9Eq/EjlfL/al4=;
	b=bK3ywK7HHATU3IydLt65m7NK3Q52TDcJrPM8Es9jdin8XnVs1QAukPaQnK6zmspPJ9+N
	 MJtrdJI5Cm3xVRXiqYlrZB40Ou5/zKWA31GpN9cNMbySzcOk/e42HeWQD3q2NW2SchrYn
	 CMEWK36D/MLWGX0QtJlq+vDN6aubP8qvBue9GYuPk7hIZbMA6K+6PgIUWbqh4Izl4qe1S
	 OA1JZbsJpFPdLGAACKq+5Ah4w6Xfmw2aqzCVdxInLGifAZ5J593Trf52bIDm5DgRBX4l3
	 HW9tJbVAT8USVh6VFPJvKFMSv436Uvqt0P0CuUjspDunh9ssu8VVOjZvTMmGKmGDpjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rizvi.nu;
	spf=pass smtp.mailfrom=rizvi.nu;
	dkim=pass header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CcPa0myy;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219B6606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 15:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219B6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rizvi.nu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rizvi-nu.20260707.gappssmtp.com header.i=@rizvi-nu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CcPa0myy
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92106d5371dso13105786d6.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 07:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rizvi-nu.20260707.gappssmtp.com; s=20260707; t=1796312324; x=1796917124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gYdKiFqD/GrDupflTijUvvS9n4l4jV9Eq/EjlfL/al4=;
        b=CcPa0myyP3E07LYijEXHni0BBWwIWLvZivJ8pcwTTV1nrxc/u6tBYAm3DhrMQWzkLA
         xjSocNxZ5cVEKLFnkdDFL8cr3virqVzjDXVMUQH0WNVi2ahv65t1EweJSKs5Km3vQ8kH
         X1wq/OG76Q4brbc4ujW8w7RLqAal/lvQUNQfDRnuUJIFjIhAdNvHrMsnHi9p/LHqrbND
         1eZ2Y8PAixKsFsxEGK8xsABCpSqvez/IsG6+v2EnNeOFyqEMH4T2W64gJqxONhtdjuKS
         2xL7I0hTip3E+kRbZSX4IK/7T2IFU8CUOF6npzlRi9BYzD0B5dS/bbGmq1az7DcRdBZ1
         8QCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312324; x=1796917124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYdKiFqD/GrDupflTijUvvS9n4l4jV9Eq/EjlfL/al4=;
        b=x8C57c/xySH39b7s3+bovsN3LY6d5ifXjCm4hJEwiKZIFdzH0LZ+xwzbUrWcf7xCb2
         2WS9T5Wedqo2J4QeNsOWXYuoc32Dp2hI9WAPCsUZTvQpxeLWJBNc2rUoylQFvkiUBvJb
         g/sTaDDQDVfM3GVdUKp/2OfUBncmNcBlkqNvuKPpZyAUsLdic6jTSdHVIEWAwqXHYJO7
         nQRITvJlNArHgJhCgSGPjTWBPYYqI4JCI9tclwQfGISatHF7R1WgPZ1iZ7/hfrcfGlp1
         FDGmicWq9RQhK03sSRmTC5tchvFyp7DB+4CVh7QcBkjSVWGfbwldnHmdSK0Zqf3aGPcz
         cMaA==
X-Forwarded-Encrypted: i=1; AL+hErE5x8YHL23NTTiQgBB51ck/u0XfItPcPfBgMNW3ln1NnaboB6+24SwuxzDN0bkUIjLXlCiuFi4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8UH/2K/2cs5SDPzhLuEuxah5UbeMxiqmO+T7+c3Di2GY2W2Mhu
	8irJekLaE8Z1GVVC5gCt9MjftJWXyz9erSl4VFB/ZeMxU7wx3c1A56eC7CctY374nXQ1p8bjI6P
	WVbjIOFo=
X-Gm-Gg: AZFdTZdbs8UuAwElVNY+gqY4aR4aXEhRQJgYqOnEGgcfhFP4m2WrXUa0lRFgMzJ2AcB
	m7s6hS9Xy4kKplxk1KaZM5Kn7x5fLX/Mt2TL1KnosZvB5mvVXMUBTOsmJ8ERXzaLhZ7nqwxMERg
	zIfqARLDp7jQJ5Lr+8ZKme5XnFAgqEGl588rH9aTZcwlQ6k+WBe+lU+mbwlwfFpV9Fx74S1rgQc
	4VzK9Wl8iBP4E2oMgc4OedlQc+Mr5REppGU4HWb7tV+pyFUjuyYNaARDzMbpW2y8Yq4LHQrHu+F
	w/fT6oJ5tIQULGbgK2j5Z2HvvRl4so8kkXmZJAQvS/ciz92yadYFd059OukZjppnXUisn77FVgy
	Ykb1Zhvd4EOLAYxJz8jW9SZSRAWJnd8X9QQimcWSCuQLIs0OsD6YZWM2B9es5whnAOkrtHSzBxp
	KCdW+jWFLX+Y+PtLR7TCuVGhnufgmkmAEXVJMA588Og4KFZOfMSVJ79HGY2FNBKEWLpQobTYbwf
	kbc7+02iXajqCwYgxdk4Nzmp1WuaN1fALM6danu6Ra29EPw+CwdSs+IbrIcwvKrHnEXFUqKf27e
	AOObn21BqPOyCZt+8p1PWFjE5+sWu4ildRpH645zr5aWVG2AknTIi5VOc4Xuzw==
X-Received: by 2002:ad4:594b:0:b0:921:2465:f232 with SMTP id 6a1803df08f44-921d4e167f4mr36307106d6.17.1796312323650;
        Thu, 03 Dec 2026 07:38:43 -0800 (PST)
Received: from localhost (pool-100-38-3-176.nycmny.fios.verizon.net. [100.38.3.176])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349eae11sm381343946d6.25.2026.12.03.07.38.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:38:43 -0800 (PST)
From: Shan Rizvi <shan@rizvi.nu>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	Shan Rizvi <shan@rizvi.nu>,
	stable@vger.kernel.org
Subject: [PATCH] HID: sensor-hub: Fix report 17 interval size on Chicony 04f2:b872
Date: Thu,  3 Dec 2026 10:38:42 -0500
Message-ID: <20261203153842.565409-1-shan@rizvi.nu>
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
Content-Transfer-Encoding: 8bit

On the Chicony HP 5MP Camera sensor hub (04f2:b872, bcdDevice 0x1020,
HP OmniBook X Flip 16 8EA2, BIOS F.07), probing the secondary proximity
sensor (feature report 17) via iio_info or iio-sensor-proxy stalls
runtime PM resume for hours.

All byte offsets below include the leading report ID at byte 0. Report
17 declares Report Interval (usage 0x030e) and Minimum Report Interval
(usage 0x0304) as 32-bit fields for a 122-byte report. On the wire,
GET_REPORT returns 120 bytes: a 16-bit Report Interval at bytes 6..7
followed immediately by the 32-bit Minimum Report Interval (100 ms) at
bytes 8..11 and the remaining fields, shifting every subsequent field
left by two bytes (including Friendly Name and Persistent Unique ID):

  parsed at declared offsets (bytes 26..57): "P AI SENSOR"
  actual wire layout         (bytes 24..55): "HP AI SENSOR"

Because hid-sensor-hub parses Report Interval as 32 bits, the default
wire bytes (d0 07 64 00) decode as 6,555,600 ms instead of 2000 ms,
causing in_proximity0_sampling_frequency to read 0.000100 and stalling
hid-sensor-trigger's runtime PM resume in
msleep_interruptible(poll_value * 2) for ~3.64 hours. On the write path,
hid-sensor-hub likewise constructs a 122-byte SET_REPORT with every
field after Report Interval shifted right by two bytes. Because this
device exposes working ALS (report 10) and primary proximity (report 1)
sensors, adding 04f2:b872 to hid_ignore_list would regress working
sensors.

Fix report 17's Report Size (32 -> 16) and Logical Maximum
(0x7fffffff -> 0x0000ffff) in-place in sensor_hub_report_fixup(),
matching the 1846-byte descriptor and the 18-byte item sequence at
offset 1553.

Tested on kernel 7.2.15 with stock hid-sensor-trigger:
in_proximity0_sampling_frequency reads 0.500000 and round-trips across
10, 1, and 0.5 Hz; raw HIDIOCGFEATURE dumps confirm SET_REPORT updates
bytes 6..7 without altering trailing fields; warm reads of
in_proximity0_raw return a live value (~212 ms) without stalling
runtime PM resume. After runtime autosuspend, a raw read can still hit
the pre-existing 5 s completion timeout in
sensor_hub_input_attr_get_raw_value() (returning 0), which is a
separate issue not addressed by this patch. Primary proximity and ALS
continue working.

Link: https://lore.kernel.org/r/179591783777.39.15448655394533903125@rizvi.nu
Cc: stable@vger.kernel.org
Signed-off-by: Shan Rizvi <shan@rizvi.nu>
---
Notes:
- Based on hid.git for-next; runtime-tested on 7.2.15 against stock
  hid-sensor-trigger.
- In the linked thread, Srinivas noted he plans to send a generic
  hid-sensor-trigger poll-interval clamp. Even with trigger-side
  clamping, report 17 still needs this descriptor fixup so GET_REPORT
  and SET_REPORT field offsets align.
- Kept in-kernel in sensor_hub_report_fixup() rather than HID-BPF
  because probing this sensor can stall runtime PM resume for hours on
  systems without udev-hid-bpf installed.
 drivers/hid/hid-ids.h        |  1 +
 drivers/hid/hid-sensor-hub.c | 28 ++++++++++++++++++++++++++++
 2 files changed, 29 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index f841667..a6d84a7 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -349,6 +349,7 @@
 #define USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA	0xb824
 #define USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA2	0xb82c
 #define USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA3	0xb882
+#define USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA4	0xb872
 
 #define USB_VENDOR_ID_CHUNGHWAT		0x2247
 #define USB_DEVICE_ID_CHUNGHWAT_MULTITOUCH	0x0001
diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 2a7f247..8fdee5a 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -674,6 +674,34 @@ static const __u8 *sensor_hub_report_fixup(struct hid_device *hdev, __u8 *rdesc,
 		rdesc[917] = rdesc[938] = rdesc[959] = 0xff;
 	}
 
+	/*
+	 * Chicony HP 5MP Camera (04f2:b872) declares report 17's Report
+	 * Interval (usage 0x030e) as 32-bit, but firmware sends and expects
+	 * 16 bits (119-byte feature payload instead of 121). Fix Report Size
+	 * and Logical Maximum so report 17 matches the wire layout.
+	 */
+	if (hdev->vendor == USB_VENDOR_ID_CHICONY &&
+	    hdev->product == USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA4 &&
+	    *rsize == 1846) {
+		static const __u8 report17_interval[] = {
+			0x0a, 0x0e, 0x03,             /* Usage (Report Interval) */
+			0x15, 0x00,                   /* Logical Minimum (0) */
+			0x27, 0xff, 0xff, 0xff, 0x7f, /* Logical Maximum (0x7fffffff) */
+			0x75, 0x20,                   /* Report Size (32) */
+			0x95, 0x01,                   /* Report Count (1) */
+			0x55, 0x00,                   /* Unit Exponent (0) */
+			0xb1, 0x02,                   /* Feature (Data,Var,Abs) */
+		};
+
+		if (!memcmp(&rdesc[1553], report17_interval,
+			    sizeof(report17_interval))) {
+			hid_info(hdev, "fixing up Chicony HP 5MP Camera report 17 interval size\n");
+			rdesc[1561] = 0x00;
+			rdesc[1562] = 0x00;
+			rdesc[1564] = 0x10;
+		}
+	}
+
 	return rdesc;
 }
 
base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
-- 
2.56.0
