Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176863;
	b=4f7BFh+a4g+wgB9NtRPzRMD6XXw4eI9V5n17RZugqjDKDj1cXxYF+WRYMSFuKQmvS9/c
	 4uCgWB3fPlUOwMLTP4hcvostsGr9D4l7QIDQPkFeB6KNJpMKyae/EAmc19tPEL0ILBdN5
	 oKY/ChhtXqsGEO6KbbtwmHh45CazaAp6sGRS9onvF2bjKikydZ2N0XSFyNXnFoWvx5LEu
	 L5XAB2tRSboDIkIwLWwlAKMaJGfEAQDwQHwy991PFnqYFLRXCiaCKyv+pd/ZFHsdAndzj
	 MI7+wKJVZLBlpFSQ6RD6dClnF8TxncEVMlVHpXCHtDxOv+449SszfPt+7eWHoWUOkOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=QMqD1mvOXCrXKOlKvLCMByYmQhUtF39wsbmRc6QxQnY=;
	b=QCI4LnOtHpgvXtZklPAY/NYGcMlxFKyFnZb3w5D1BM96d+L9ZX37LPBoZ7rY+PvTyCvx
	 mk/zfMVZJoWITZX9uWQQFCgKeBGv5CBFoEopm1U82LPa0ePZmMFKbroAY1r/2JaJWonto
	 RMDtivZx4I58DUikB7dqNCoGLr8N7T+L67VrjBIKWYtYCc6PgNwMOtkpkVw7ok9Rqwxo2
	 cGO4SHv70o/+B7+KC98jcf0Ic4apTu64Xq/lnibDRmUR47+m1NXEWJm/UpcIabR+Rn0Pv
	 uuQLtHIuRBhQNEqI7Z4n9qd047yaqjGHDzqS74e19po/nb5wSCXBXJ4cmQnZB+B1EwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBLJSjLB;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4464606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 05:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4464606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBLJSjLB
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3058373c88.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798176862; x=1798781662; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QMqD1mvOXCrXKOlKvLCMByYmQhUtF39wsbmRc6QxQnY=;
        b=xBLJSjLBzVY3ujzF+QRTccFaNU0854/Rs+SQmHCgcpYDWHmBRMiFfIxblJrGthK6Cc
         jIaTlG7dwM64FVzi6R+5n0CeuTIOl93aY8YKjWWReE1wK5/5qQ+t76gSDoyQUcEtVRjQ
         8oKuItGi8zfvFwI+KrKGjpNmqpiwgJh1wtF49dhHuNk6Jz0ea1PxQSQ4QXCK5/Ys5OJa
         n9f5L1pabz6FJuec1m3+pIXEMgZ1Jd6PxyduwNR5hWYOPxLwgXYq7W9wl4qegi4Te9wb
         WXebZhaV2FF6GkSkIaXU67Jxyt4Dvb9KBoaGkC3HO/o1YorOyaiqP8jrZT0/QCPD8NhP
         h6BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798176862; x=1798781662;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QMqD1mvOXCrXKOlKvLCMByYmQhUtF39wsbmRc6QxQnY=;
        b=CxQkj2p9Y6m7iBtq4tl9N4wu/MntD/NyAlwjIS9wsgto3fQeSzZVQkTpjpHR3Ri1sZ
         p97JBfHoQXd0ZvgrIMlzRIltZVrb7izIhttw9ngSEpX4lT30fUhee7DZNC3HzlYnSNiJ
         wslp27wxIt1gKBZdZ2u1iikUlMqb9RXuGMaMtqk0UhZzeXRvphLzn9ApZpH4rVNP7tCn
         esXCrorUacFBQDSRFmAjBhx/rDtewfygfV5JBaHFCHdhhQJxieYvLJGv4k+/e3prMcaT
         H2PcAxMXZq9g/8co5sUIERGzQmnBtZJSeBTZlGLSFqwdPFZcc52pcrSEIuvQNrxk0qa/
         trfg==
X-Forwarded-Encrypted: i=1; AL+hErFo8636aDxtau3uAAjNGmU4Tc9T4UpTbZuqg225z2hib+I7sPvdAsTrk4vhqmo4bhSQC4VYGe0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1EdSIZcEJa19CLBHPoqpEITuK4vjOXqXhOnNNDkRGec1sF0RE
	C1hZp8VwMMbpviYpm9x8a9+rcXNvBOJ/cf8CYEbFrPO/CEDJYng85fel
X-Gm-Gg: AZFdTZfz5KwXVWChT9s4phWmwDWGcTCu5Fq4+VuYvyp/7hih4V37/IDwI5Drq43YdtR
	jSLs7ZPq2T7CohFk5DbgoBSb3tMAQeI2AelrtItXYtw2XjaWr7juQlxOP80cqhh1s2ZCNA5eKG3
	/QB8xqrQ9Fwk11KOIxmXhzUjKboEjG9ruJLabEtImgwfZjz156t5LRc7lzXd2+ZmBJETqunIkbg
	V/S2RLstBs3vqH07c7C1oy8yWYH5ezjVDG2Mh2G9qBVJYBZnvkTmcL14492ukeVlXF923c4Lf10
	3s6YSFfU4GpeTibXmLlS4awL+vD7eOiHtP9boOYntgTFkaoriIBu7RUEOoSxiGVftZgoC9eIso/
	SwfOqwCmzz7MVh7tzP8Lxdm/MwjE860dxCpx+B8DQyvn8zv+Grx/X/36MgJZCPeE+dCfp6xQUzy
	q8UuxCsihb6j3jGqauwIGLQh/8yefpDBKaHq4XKhMszwuUF7ecpd5oQzTn6rXTJOOJQcu4Xruw5
	pVTKfkcKcKzqvmrw2daOZ5W/d6mYX7avR6djF4fn89enKCzFwN6koSeC/xbUZ2GUvSFSQXuu/we
	YMF788H1lQ71zE+T8VB+YmrauXK768ASOeOYapS06k3jy1vrQppg+rJRVCGC572q8UpYztujoZe
	IvTfSWExZQcyHXg==
X-Received: by 2002:a05:7023:c9e2:20b0:1c5:f60c:f87d with SMTP id a92af1059eb24-1c8b6996d15mr11785882c88.11.1798176861782;
        Thu, 24 Dec 2026 21:34:21 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm44982875c88.4.2026.12.24.21.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:34:21 -0800 (PST)
Date: Thu, 24 Dec 2026 21:34:20 -0800
Message-ID: <1b6e48b683e74efaa0781a460bfd0a87@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: me@maltehorst.com
Cc: Malte Horst <maltehorst@gmail.com>,
	Yuan Yao <yaoyuan0329os@gmail.com>,
	yaoyuan@linux.alibaba.com,
	Vishnu Sankar <vishnuocv@gmail.com>,
	Vishnu Sankar <vsankar@lenovo.com>,
	linux-input@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume on ThinkPad T14 Gen 5 AMD
In-Reply-To: <d0686162-ea2e-4bab-ab4e-84dbe389212a@gmail.com>
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com> <324b70e749adbbe5ef17c000013d4c89@gmail.com> <d0686162-ea2e-4bab-ab4e-84dbe389212a@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline

Hi Malte,

On Tue, Dec 22, 2026 at 11:49:27PM +0100, Malte Horst wrote:
> Hi,
>
> I reproduced the issue on unpatched openSUSE kernel 7.3.9-1-default with 
> i8042 debugging enabled.
>
> The attached log includes four s2idle cycles. After the third resume, it 
> reports:
>
>    [1514.625058] psmouse serio1: Failed to enable mouse on isa0060/serio1
>
> The preceding f4 command has no acknowledgement in that sequence. After 
> another suspend/resume, the TrackPoint worked again without 
> unbinding/rebinding.
>
> I haven’t tested the proposed patch yet. This capture is from 7.3.9 
> rather than the requested 7.3.8; would it be useful for investigating 
> the same regression? I had difficulties downgrading my systems kernel 
> version, so I would prefer keeping to my current version, if possible.

Yes, 7.3.9 is fine, no need to downgrade to 7.3.8.

The i8042 trace was very helpful. On all four resumes, reading
press-to-select via 0xe2 0x2c in trackpoint_sync() gets ACKed and then
never returns a data byte, hitting the 500 ms timeout every time. Right
after that, cycle 1 loses the ACK for 0xf3 and cycle 3 loses the ACK for
0xf4.

On top of that, __psmouse_reconnect() currently ignores
psmouse_activate() failing and leaves the device in PSMOUSE_CMD_MODE
with timeout resync disabled, so the truncated 2-byte packet on the
first touch after cycle 3 shifts all subsequent packets off by one byte.

Vishnu, do you happen to know if JYT_NDT TrackPoints support
press-to-select at all?

Malte, could you please give the test patch at the bottom a spin on
7.3.9? It drops press-to-select on JYT_NDT and makes
__psmouse_reconnect() fail if psmouse_activate() fails. Let's try it
without psmouse_reset() first to see if stopping the 0xe2 0x2c command
is enough to eliminate the dropped ACKs. If it still fails, please
capture i8042.debug=1 again.

Thanks.

-- 
Dmitry

diff --git a/drivers/input/mouse/psmouse-base.c b/drivers/input/mouse/psmouse-base.c
--- a/drivers/input/mouse/psmouse-base.c
+++ b/drivers/input/mouse/psmouse-base.c
@@ -1703,8 +1703,10 @@ static int __psmouse_reconnect(struct serio *serio, bool fast_reconnect)
 	 * PS/2 devices having SMBus companions should stay disabled
 	 * on PS/2 side, in order to have SMBus part operable.
 	 */
-	if (!psmouse->protocol->smbus_companion)
-		psmouse_activate(psmouse);
+	if (!psmouse->protocol->smbus_companion && psmouse_activate(psmouse)) {
+		psmouse_set_state(psmouse, PSMOUSE_IGNORE);
+		goto out;
+	}
 
 	rc = 0;
 
diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/trackpoint.c
--- a/drivers/input/mouse/trackpoint.c
+++ b/drivers/input/mouse/trackpoint.c
@@ -211,7 +211,8 @@ static bool trackpoint_is_attr_available(struct psmouse *psmouse,
 
 	return tp->variant_id == TP_VARIANT_IBM ||
 		attr == &psmouse_attr_sensitivity.dattr.attr ||
-		attr == &psmouse_attr_press_to_select.dattr.attr;
+		(tp->variant_id != TP_VARIANT_JYT_NDT &&
+		 attr == &psmouse_attr_press_to_select.dattr.attr);
 }
 
 static umode_t trackpoint_is_attr_visible(struct kobject *kobj,
