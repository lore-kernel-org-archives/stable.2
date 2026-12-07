Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609380;
	b=fGdGsMWaptVIalt8qUJR8mbJzYnGpsCW/23bEOInA9nropzCodPLp+FeMpASU8GmiF/g
	 x/v96FB4t9v7Z+P7lUwoqHaveqqLqiq7DnV+td6DzFjvLixuLQuj+9bGyU5E75RO8d5bN
	 f+XClNbqHOE8ge1XtnPEMAoA27dSqYpt4LtE1y+mhFev4Ptcx+BXHzAW1j6dHQzOxTjLF
	 H2LYgbnz1lVtffDkGJsFbEEMkTCBCPavjvLLbsXvHwSbYCXPuJ2pme2DX4n3cuKkhhPhu
	 aRQ8d4dR6JN6zbPu870DQbR/7W0gLdYmAEIdRxufEz8a+9Gu362IKiovWMAoP1EkLPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wZesMm5kslCqfAinubjR1KEKgzaU2Fib70Mnz3HUA0c=;
	b=BcLumr1ataHmp/uHLERcEAEhrVyrhJOEqkrC+9ki+NxCjYWuh5qG9tnqgf1R9XX3C6K/
	 m6yjKYSitQDM+tF50EO0ba429X5Eeiq+NS1GM882014g0fx/gMAwQToMQoKNOL8Q7ot4z
	 BQXYYVnBXnf08EY0qYtJLKkl722tovaDK7k5XNDaIBMveorBMRcMrl1WE21OGODTE6bPM
	 VU7Gcfk1TGSPpqYrWg+g7WaN1ptO1l3LNnfb7kmLM33Au8yBhLqB1oIhisetvaw1a/gBE
	 VCeUXqy/TyTFap4z2WVCVMPs4l/uWhI/ocz+wtHhnUHKzAGJ0sGVNN1C8D08j1ZMDLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pUwa/azD";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DAF606A322
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 02:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95DAF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUwa/azD
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so6480295c88.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 18:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609379; x=1797214179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wZesMm5kslCqfAinubjR1KEKgzaU2Fib70Mnz3HUA0c=;
        b=pUwa/azDsLpZmzsYSoILzMEbGbkL4H9J66WZlhzHWPQHiSh9FFaWU6q6oVXja9xcJo
         f8kXdP/Ri64tI2DTYDZwznjJXLFs6ZVmez2XTr2JO3QFowS9nbBgOao4cFkc4r1pqB2a
         pOxGkmbIPF/gh2PbdxC0hXgGfHjECUHmmuTgcmPt+RrEtJfHZxad/AW0nGA+gUbD8a/B
         XrM3cJvFnfykZSUz7/Aj+c8fLSiiakY2WLNL4q9fAMtZB1TABL9+VvI1KuU6a7VKesA8
         T/0qjoU9p/p7pN0nh5h4ZtdRMj6SmRLdypOoXGbzj+8cZfPiuGWmp+wXGeGqTwW+HhQq
         AwMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609379; x=1797214179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wZesMm5kslCqfAinubjR1KEKgzaU2Fib70Mnz3HUA0c=;
        b=E1IpfPcMWH4dj6E4w0nJ2+pwLETBBly+q/XuoCYTxnv2w5SzT+99o+LTNUV+0bGbsb
         me4OW4a/5uLuPBSy7xpS1fEp0yBp7rkIUDzvVA/Qtxke0hYLd4v0Yhn0bEh1nAZWASfq
         /Q1B2XwqpzthThfUp87nrYGTbvm9CgJkMddcIyWIscWLnenn1yq3ZO25+cKh1ioADc3K
         BDNNwMwyVuOayisVmsCZiPMBD/qG3zAFqhu7uLc03EP/YE93VIGsgPbGx6rI9RzkZc2v
         bo8Yvr1538+qjr8TDW9YJd7RxogTH3rG7hzb/HnIaF591AEBrsaIysH9CHVnnnS66l5V
         m10g==
X-Forwarded-Encrypted: i=1; AL+hErGO52DOd3xKSBf1oP81TWD1IhERxkB0/iUfxF4bCPCIi2DSJ3DUBjdPQ6sm+jjv7faO1btlvAc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FL0KeQkOxLfFFDTLtLxGNFpmHlxbGGL4cSfoCRjvPqHraoEkg
	qTY5erKGmOcrM3hKBJiCRXVGtTlTm+9CYZ219ksQUJOSWOawQtfQaGMiT3OhaSSl53mToA==
X-Gm-Gg: AZFdTZdTk5/nVZy9yXMGWh2kV8aHl1UgtOasxMfOL+Ol7BgFapATNVKYWeFRfxP7Ibk
	Z33Pj9ULKKI+UaWlmhrIFXEJLYkb/YA4A5gx2vMZkkcVENIFA0hnMf+1tEF0DkWyZzLfLoAkIKF
	Qn3N2zTCLVcO3NNCVoyzach5Oy0BLr8tux1zh/hJH+t49SczyaEv+RYBgh68PhgxKuR7GTdbgVM
	ojbx0ksy53hw3plD1COV/QGeZYKr5QG2jnOalyWbxpFUBH7OS5xdty3Ze3WdibufrZ7yyGOHPyS
	s/1DsHUc9NfcM/stw7tRsuWhBCpd8gxQNpdkgqCunpisPIU02hDeryrXBNlJm+SkR0OYabExOFu
	h32P5bNgs7PCIePGUX5RZDKbf1NPO1WCbxjz2j0GLyTfSON6hFKqgLQSgXecxluDGylwo8Oje2W
	bUZSsGGvq+A4ZW2fFhjvzas9pkfbwmJ7kVBQcBDVCtu9cpUq2IfJNLTkUHMkZ/GoAmJbBT5Ay2J
	TpJptRUuaUhFHS0ops6LC514+P4noWQUkWKQIu1iSnMfqm9fxEhP4qgWA+MfB7gvYvHO1jpmIPZ
	sb9k/lNRGZe2bYsn3mF9wVBHhawJ/ej3i8XGL/kYSVhLgMAwXaERjQGTaTFi
X-Received: by 2002:a05:7023:e62:10b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b5d70e0832mr9631958c88.14.1796609378600;
        Sun, 06 Dec 2026 18:09:38 -0800 (PST)
Received: from dell (133-32-177-1.west.xps.vectant.ne.jp. [133.32.177.1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm30699357c88.1.2026.12.06.18.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:09:38 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jacopo Mondi <jacopo@jmondi.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: renesas: ceu: fix IRQ use-after-free in ceu_probe() and ceu_remove()
Date: Mon,  7 Dec 2026 10:09:31 +0800
Message-ID: <20261207020931.3094639-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ceu_probe() allocates struct ceu_device with kzalloc_obj() and registers
ceu_irq() via devm_request_irq() with dev_id pointing to ceudev.

Because device-managed IRQ resources are released by devres_release_all()
only after the driver probe() or remove() callback returns, freeing ceudev
before returning leaves ceu_irq() registered with a dangling pointer:

1. On probe failure after devm_request_irq() (for example missing OF/pdata
   endpoints or v4l2 registration failure), error_free_ceudev calls
   kfree(ceudev) before ceu_probe() returns.
2. In ceu_remove(), video_unregister_device(&ceudev->vdev) may drop the
   last reference (when the video device was registered after async
   notifier completion and no file handle is open) and synchronously
   free ceudev in ceu_vdev_release() before ceu_remove() returns.

Any interrupt arriving in that window triggers a use-after-free in
ceu_irq():

  BUG: KASAN: slab-use-after-free in ceu_irq
  Read of size 8
  Call Trace:
   ceu_irq
   __handle_irq_event_percpu
   handle_irq_event
   handle_simple_irq

Store the IRQ number in ceudev->irq, switch to request_irq(), and call
free_irq(ceudev->irq, ceudev) before kfree(ceudev) in ceu_probe()'s error
path and before video_unregister_device() in ceu_remove().

Fixes: 32e5a70dc8f4 ("media: platform: Add Renesas CEU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Found by code review; not tested on CEU hardware.
Compiled with W=1 on x86_64 (0 warnings) and verified on v7.4-rc5 with
CONFIG_KASAN=y firing a simulated IRQ on ceu_probe() error return:
pre-fix triggered slab-use-after-free in ceu_irq(); post-fix passed 10
iterations with 0 errors or warnings.
 drivers/media/platform/renesas/renesas-ceu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/renesas/renesas-ceu.c b/drivers/media/platform/renesas/renesas-ceu.c
index 28c2e6a01..8a7aba792 100644
--- a/drivers/media/platform/renesas/renesas-ceu.c
+++ b/drivers/media/platform/renesas/renesas-ceu.c
@@ -178,6 +178,7 @@ struct ceu_device {
 	struct ceu_subdev	*sd;
 	unsigned int		sd_index;
 	unsigned int		num_sd;
+	unsigned int		irq;
 
 	/* platform specific mask with all IRQ sources flagged */
 	u32			irq_mask;
@@ -1637,9 +1638,9 @@ static int ceu_probe(struct platform_device *pdev)
 	if (ret < 0)
 		goto error_free_ceudev;
 	irq = ret;
+	ceudev->irq = irq;
 
-	ret = devm_request_irq(dev, irq, ceu_irq,
-			       0, dev_name(dev), ceudev);
+	ret = request_irq(irq, ceu_irq, 0, dev_name(dev), ceudev);
 	if (ret) {
 		dev_err(&pdev->dev, "Unable to request CEU interrupt.\n");
 		goto error_free_ceudev;
@@ -1687,6 +1688,7 @@ static int ceu_probe(struct platform_device *pdev)
 	v4l2_device_unregister(&ceudev->v4l2_dev);
 error_pm_disable:
 	pm_runtime_disable(dev);
+	free_irq(ceudev->irq, ceudev);
 error_free_ceudev:
 	kfree(ceudev);
 
@@ -1705,6 +1707,8 @@ static void ceu_remove(struct platform_device *pdev)
 
 	v4l2_device_unregister(&ceudev->v4l2_dev);
 
+	free_irq(ceudev->irq, ceudev);
+
 	video_unregister_device(&ceudev->vdev);
 }
 
-- 
2.53.0

