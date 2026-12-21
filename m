Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862413;
	b=anZM/78ZA6K5ZPPmjzDftL/kBr0prVAomQWb+Z5WeE+5C5o2sYR0iVwYOqrn8ML9+djk
	 Q7F67fHGsu6iFT5+5QmgEfWeLOkf+d9+5Mwz1BUUIrLxzufDIn5hSufxpJtV5GZj54KiJ
	 g2aluVHdp3OD0DCmQaJihCysb7MD30VTT6tzKjafwMLaPlBIE5T9ow7mz8ZBKk6NprJqD
	 FJ+jLAJwTPcalnqSVHe6a+QZqEitMYJdOZYi/5EwAGtTnq16cSkGi821Rk4NdI0nLIzW+
	 aNODP8Tk5kJQUn51Jx+2sBp9EKHu2yDx/9w7ChBCHlMgD3viJBRnjSoNquFlLGnupEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C/3LdRmT1rZnBEV2PgrQJqgWn6eimP5ko6FdWJzNRlY=;
	b=j6gQezIKZzPguGakW7yQUdGNugYK1+arVpFWpvHJ+z9qrmuiWQkYQJMLZ+CnmHbGXHyv
	 wnVdqeVOZke3nqx3J8+ISn/gMUNl9Rj7AvUUMG/CjR5O4nFYEzCjGN8EKp/vkJ4ETWQqu
	 jeJS2/1l3QDSJQo0YqAthiRtdjPxKS78A6n4g5dOfAQBv6zRwoDKQTZV8+TwLfqaseC8c
	 rwWLgFwmgm20oxj5z04Jf8zftKQTdMrhDiyR2tt66UGRQnAcR9zXETU5uS8VuJSCchVJX
	 HTOBJM2A2BNEbgFkRUo91qer8Grn3xddXncG6Nef8V9s9YauonAiABS3IvcipsYO43A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8Q7ohmF;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5F9606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 14:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8Q7ohmF
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so24530925e9.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797862412; x=1798467212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/3LdRmT1rZnBEV2PgrQJqgWn6eimP5ko6FdWJzNRlY=;
        b=A8Q7ohmFgd2QbhnQFdh3x3jknl30B7z/IOS7nH5ERtvu7sAKYSNndlGDAjYo506PYP
         tMT2BPfo3r795W7YFv5rtKYtzX5ED47ynIbaKhjPJwT0AZsUi/v6HEBUG0S4HkVnBd4i
         ZnlkSf8puSRvGDeR/EZiaaok0H3HAVe22I0cTChPSRDb/V7vjHh4ZKYi273TNh/ddth4
         FocQOanjJh5GTJXt279MKrZUfPObht4RAh1O4LebeMoqKFxFDzimT2b4DC+20fJvMyGF
         F7FF+l1hB1lRTVckIP+2fS9JoE5glNyg4MqVgpREDFMmI1g+Izl0RUjyh878CjjtETcb
         8woQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862412; x=1798467212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/3LdRmT1rZnBEV2PgrQJqgWn6eimP5ko6FdWJzNRlY=;
        b=A8VEBsGyziJpimgzESIt6H802Mvr9YYinJEgic4CouZ4sjRHZLBuLRJSxFMm4QDVaw
         QMjYsZjujqPBeoQcBOd1rbuBQqORakhlQkGXmytgdXcIrsY2EPJUaPVd9XGNz18z6UCd
         QdkriQPjEONxd06IIhYIJeOdq8pu9BoKVOu8kUtLLVsFd/P4aE2sH6dnrytjA8CNW8bC
         CLiFGfOOtif5mMRt8Y1HnGndHm5hUFZyhNif0qHvnKp80knzk6gaPEaNTsLv+44s2eyk
         hKLh+Ay+wjaQJm2hAPiNoINr43SwxLbQzVTAKiQ8NphmSknm7pc5w1RoxtTgMCIH+o5y
         54tg==
X-Forwarded-Encrypted: i=1; AL+hErEyWGBNBV8TG+W/9aDnZKlC/CQn70rcoq1NIXf4LKAvvRyjJ09P6ozPd8etfyP/A9VA2KwPgc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpqP6C1JZKJYcfRWmI/N5/3g+vWEhgZYD8ZmSdblMyvA15WT2H
	rbOWaFBmeoPAxgw1bRZwVXvegeknb04s9QtV1Io8RszSF1lzHVpdkYjT
X-Gm-Gg: AZFdTZd+SYMr4ez8ALZFnCTW1FFJXe5PhfFopjooS88rIMPvKdhzxGc8a6J7yNOYjWg
	W6TCj4ORPjD1Eu5/YCViH9H94ETTFxmHC/EsuFUB0F/0vmx5clOTZQnrgzQaOqclU6EMf3YJm+3
	79RJr5G/1qZ1RGIMTrpBVxkbpQyHmY4iRMKoHWx2YmJ00SzylYY/JyMerGLrcadnkSKn6cSsJoA
	xjtoQ7dYa+YasXoA0+0kP22/YoxVsE/c26hf1F+hBaMf6w5PEe9J8rPaw1iM2VB5Ef+kdpdfOD9
	qFfJXPVPUlSgXVzSJyKLTuWOkUXSVfnIP18R0bsdYWQ9v/PRqveiuWd5LAXiXZ9KwY7bRczk5eV
	RBrwxX06T6Fah1ns9bHyS+i4uRzMXr3AiFoRORyxHKCverqD+KI49xht9a2B6Ri0bOBOu2dxCwk
	/R8MY7B7Q5Ea6lvP1f0WX3GwGrYkVsXgwOA4rE/hyehCDcNR+4ebA+gTFZr/pzGqL0pEiMdScqe
	5/aN/+Ywsy4FBogPq3wYwygCYB8LfpPrgvlbSMPkbP7vSX9rI2p8mPavjwNakBkKXjXPpD1Efuq
	EgiiJ1iTBzl02cvnjRPCAA/S4pCRgwSjPZ3EUopu1z3p5ew/iHFkqG/RKWncd5lqMZMfFclc0jC
	yK/sU/Zg4K9pYw2ZGe5+M/ByPxay1ssmnhmGwIDA5nhWd0LDditW8oAYIezjGi78YDj6a8zO+Uk
	phAneS6Q==
X-Received: by 2002:a05:600c:83c8:b0:4bd:8bad:b53a with SMTP id 5b1f17b1804b1-4bdb2734044mr129956965e9.2.1797862411414;
        Mon, 21 Dec 2026 06:13:31 -0800 (PST)
Received: from fre3dom.speedport.ip (p200300e37f29b01865ced5aaf3d55b65.dip0.t-ipconnect.de. [2003:e3:7f29:b018:65ce:d5aa:f3d5:5b65])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09ecdsm17444984f8f.4.2026.12.21.06.13.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:13:31 -0800 (PST)
From: Javid Rzayev <javid.rzyv@gmail.com>
To: karol.wachowski@linux.intel.com,
	andrzej.kacprowski@linux.intel.com,
	dawid.osuchowski@linux.intel.com
Cc: ogabbay@kernel.org,
	jacek.lawrynowicz@linux.intel.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Javid Rzayev <javid.rzyv@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3] accel/ivpu: Add PCI shutdown callback
Date: Mon, 21 Dec 2026 15:13:25 +0100
Message-ID: <20261221141326.47255-1-javid.rzyv@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The driver has no shutdown callback so when system shuts down or reboots
NPU stays running and PCI core even wakes it first. So when NPU attached
in to VM, after virsh shutdown or a clean poweroff inside the VM, the
host's FLR on the NPU freezes the whole host.

Use the already existing ivpu_remove() as PCI shutdown callback, like
habanalabs does. It is safer and already tested path.

Fixes: 35b137630f08 ("accel/ivpu: Introduce a new DRM driver for Intel VPU")
Cc: stable@vger.kernel.org
Signed-off-by: Javid Rzayev <javid.rzyv@gmail.com>
---
Sorry for the noise with v1 and v2.

Changes in v3:
- Now I use already existing ivpu_remove() as shutdown callback,
  same like habanalabs does, also in my previous tests modprobe -r
  before poweroff always kept host alive
- In v2 reset_lock stayed held after shutdown and it can make
  deadlock in device_shutdown(), Sashiko AI review found it
- v2: https://lore.kernel.org/all/20261220162644.6857-1-javid.rzyv@gmail.com/

Changes in v2:
- I made own shutdown function in ivpu_pm.c after Sashiko AI review
- v1: https://lore.kernel.org/all/20261219011055.6522-1-javid.rzyv@gmail.com/

I tested on my Arrow Lake NPU 8086:ad1d, NPU passed to KVM guest.
With the same guest kernel without this patch (base bc1673beace7)
host hangs. With v3 host is alive 4 out of 4: on host 7.4-rc7 one
poweroff and one virsh shutdown right after host boot, and on host
6.12.122 also one poweroff and one virsh shutdown.

How to reproduce: in the guest run npuload (a small program which
opens /dev/accel/accel0 and creates buffers in a loop) and right
after it poweroff.

 drivers/accel/ivpu/ivpu_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
index 2c761a6aa6ca..e52617ab3f62 100644
--- a/drivers/accel/ivpu/ivpu_drv.c
+++ b/drivers/accel/ivpu/ivpu_drv.c
@@ -959,6 +959,7 @@ static struct pci_driver ivpu_pci_driver = {
 	.id_table = ivpu_pci_ids,
 	.probe = ivpu_probe,
 	.remove = ivpu_remove,
+	.shutdown = ivpu_remove,
 	.driver = {
 		.pm = &ivpu_drv_pci_pm,
 	},

base-commit: bc1673beace7c40712458c6811c2a44363e57333
-- 
2.47.3

