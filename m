Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950755;
	b=IiBUIYZlVtMf4A2SFVgv3JQF+6a6xDmg3Z/8g2/iRTCgxcte6cjYnnzHzwnZSJgSv0JJ
	 0OSbgw8/hKLnMfGliX8CpLqWIQDj2CcxJHhUL5LMX/4tV87WnXZz4YLBO/rPv+hSAxgnH
	 d1VBs/bZqjI7yUP/mm1OY+I/x/yjUE8kh8edQ/ZCEcel4aR7eYsq76aVoOzy86a3TFF0n
	 sHiwEXuNtWgsrjLQYEukFpKSk0M221GPEkyaSCLMYydLaXLmkPtBzadcw7FWON0p2t2d6
	 BPsKH/w/KgXXv6wHXskn2EviKkupY3WkozmtwHWG3BgAFrEgC6Zl+ER3Uv8+wx9MAHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xq+ttbLW1PX1OCIamn7Y1neuZQCe/hdY4PBKIvQnA2I=;
	b=fL4hlzp7XJ7G85B9RkSj+2Z+A1pkuPmhSIYwhfmMCRIJ7RqJY2iPaz/YnwQpXyRtJVvH
	 Ph9YVFFwTQc0KUqJ2muvuMcXbeXtKVMrD8MqmpTmPF4VdnLR7VqKn49itMeA/7jiuVSbO
	 nBOTvPHdBd/x+0AK+KQlLPL6L+VXhPfsgT0PzpEnxm7VPNO0MxWyyfgsyG13QOZcGkB60
	 jA7gd5NqXdd/okvYSJaLmxX2hqrmemEz07Ufy2i7yy1WVLbsHf4KdqP4Mj3RkxHm+07oi
	 CDYC7GkZ6edWwIkyftfw5siz+m9wBAU3mXC/8Ic5aUEkpWxPWMsWHYf2E6pnqfi6Mgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GwI6/7iS";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A775A606A689
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A775A606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwI6/7iS
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so160485c88.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950754; x=1797555554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xq+ttbLW1PX1OCIamn7Y1neuZQCe/hdY4PBKIvQnA2I=;
        b=GwI6/7iSiEOTjayPR5Km/dyY8Z+9cIVqs2FP+oq9D0smuwdcDu84R2Xp1vscjSx0rS
         kBD5tJ+MUP3mmvhQ4nmkRgqqYlep2hhc89rROMgpDFcWlDtmOeRR5bBMwUHqNWICEYVP
         P4UmVEnCbt6mIaE/dm2T6TKQfEyDQf63QboIMZ056wtVYGFSPZxzJ8OLOLuo4Js6AnEm
         +KtvGN5NG4Xnauq2EscBxO+NB2ZWfE9F+bPlSph3dAO/MXbTEBMTsNZV7vqijG8q2MU6
         QUCVxSrhshIHURKFEt3wdK56aioP7L9mhxuy8CB4+lA3CdjZjjURTNPD043pWrUkrv2E
         /C4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950754; x=1797555554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xq+ttbLW1PX1OCIamn7Y1neuZQCe/hdY4PBKIvQnA2I=;
        b=xUSUg6zEUKVwLMfq5AYVmRtE9VL1+ZJfptbSAnnt/zjT63cdo6JLaMpFbsnHFrHAEu
         CyUtgWitPtkG4anQkCn3Gn7btOgAOH1mD4U2/TorhpbGo/LOREC5XgziDmA+TZefByaz
         NYt3PDKY4aJDLLVPcZqbeXNgs+KEaZGYEu/GCWvUKQTLGIbTKNErRwzYzG+ybH8Ga04s
         5R3jzgaDbJdzXnYwkdqP5aI65B/d+vyxrchg3qK05cSzySgI4UDWeWun4on1oAs71IRu
         CsgWybpBSZ+/cuDv8Et73NUZsbUn2vF0XeM3jIRmkqnn/qOsBe83DMVL5848ShTbdDeu
         KiiA==
X-Forwarded-Encrypted: i=1; AL+hErGqYmFCgjOhjXLmVtYJpTfmGmJTMaJtbmvTjlvMtu98Y6T/VU/JHz99oPj8wUpCm/WfnNBtigs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9JSrd3gixaqGo8BsQbeshs7Pv4DMx2E1ULF17kC0695yBOH2ug
	5MY+NWod4tVQ3uWYonjXGAA17twL8mnhRR6wQinuxtXqJU1k4aoQ6NBi
X-Gm-Gg: AZFdTZcUWfcayhb9M4dptkp6S6JTj386O27ErAzipFYMquHhOcb0xaeMyZwVlhZlphI
	5W08B+DEceNTld6GBdClecgIdYSfSiqcGgmpDL+LSmptsAlGJ/2N9hWZ9KglsXM+pDw5RaIWNTf
	fjfU6N7NAYElZoCb8SazwM554BbdVh62kKjSAqWHx987FyZG3YlwJEWo/8HyR4UF0QXrnihuHAc
	3aQfTvAmkjcim+0B7lF0Kuyd+sk5wPFInYoS+OrGlHwVtyynWlg7K34dYGD40PAe9MaitJY8JMO
	d/onV8C3oS7WDAEBGQV0RBSIewv4sE+a0rb65wAXRgCvN/cNUhjLN0AeyepX91OXcqrDYsulrA/
	MMvTFHqNVNtXHlfzXk3+3CvkUhp+eByUzkWzLvBw6OHFyWw3NRXUxybGNl2L6BxDzRO9jgbra0l
	FdMP238NhcR1o23ANUIeeAEoKZ6U3FzVbtT9P5tUvou6WkYMHL//xdVrxnHS5Kh+k6WP9Ny8hXJ
	ycnB7ZhLuERZb8zSgDw//cCJlm8cbnob1GaJiHUtvxw6YseNf+FE6HiqLD7k1Tu3su6Y4HK9Cb5
	VWapaZuS26K0ktMqToswoPv1f8TIEl+rgB0rZgHQfEYzjeH6bd0Uu0flAGYmqA5iZkLi/EXSnKC
	h4INl01EHSX5I4BgGSiE1Ft7/+D6e2lTPgQPaW3kfhSvpR3gr3bc=
X-Received: by 2002:a05:701b:250d:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b614e3302dmr921893c88.19.1796950753858;
        Thu, 10 Dec 2026 16:59:13 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:13 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 3/6] HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
Date: Thu, 10 Dec 2026 16:59:05 -0800
Message-ID: <20261211005908.1162868-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

hid_gos_cfg_suspend() calls disable_delayed_work_sync() on
gos_cfg_setup. That raises the work item's disable count and the driver
never calls enable_delayed_work(), so the count stays non-zero for as
long as the device is bound. The workqueue API documents that any
attempt to queue a work item with a non-zero disable count fails and
returns false, so every later schedule_delayed_work() returns false.

That breaks hid_gos_cfg_reset_resume(). When setup had not finished
before a suspend, the resume path tries to re-queue gos_cfg_setup, gets
false back, logs "Failed to schedule startup delayed work" and fails the
resume with -ENODEV. The configuration interface never registers its
attributes or the RGB LED again.

Cancel the work item instead of disabling it. Teardown in
hid_gos_cfg_remove() keeps disable_delayed_work_sync() because that work
item is never queued again.

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 8363ad726633..890b37b783b2 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1798,7 +1798,7 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
+	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
 	return 0;
 }
-- 
2.56.1

