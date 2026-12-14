Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797228598;
	b=XWV46KCObbdjpKf23EhER950MoswdvEvxT5StVpx6xdPNQAhF9ZizEOdCi3xicFd8vEQ
	 /oCddtZZUr7OSOjVaNb1DxNiU1djXJgcFWiQrxF6UO8QFVYtorC/HQRuLYxxLljd49LZp
	 he7aZamKVWNzDhfYX9/kCPGy+m6JBy0vJ8+w+r0eqczRz3cypjZPHvziVtmaHPNynUhBm
	 rRT4CiVRDQasDpp1enkwY8rNvLOsbxE7Z8mGq5XwDtAAZw4/9+Nna8uOakhyIWzy1lrQZ
	 CsibBnnmXRTEcjZyz7mm7ope03E+Fk3LpV0RVTQXgFwZpMRq/oPDuQt8JfU6o2KmBkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797228598;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tj4j/2afopAp3Gr3qkSBeUvu1walVeWlE5v2dKFRTtw=;
	b=w5cmmASXwD9Vp52lpWivGaTYdAxFyBLdp8B7Fa2fGDnISMB+I4Isucw6I6Vk7FPeizuV
	 +XcGmMT9IWCAqe5mR1S0QqBzyjekH6h1AF80wCqG8XsNFAYFfARtRKPdhp5TQ1GacrkFN
	 KMYQYzjuyyZXcHYulAMvPrCw8vgNDLPRelMG5MOaHMD4zLJxHawzZWViT5CuaGhD6H13H
	 eOP/b2ULBjEdcpkUjythqVdqDbkgDEnXRDGA+ZDrQuXqdz2wKKmOG1TNdJi3rhb2CBYyr
	 HcWqa0GWcdH12NrF4hVANDLxhSTjF5DKLyl2xitNy2bwUhihBwxfPxSwIkcHo+13YPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=d9sCechn;
	arc=none smtp.remote-ip=203.205.221.242
Received: from out203-205-221-242.mail.qq.com (out203-205-221-242.mail.qq.com [203.205.221.242])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B024A606A31D;
	Mon, 14 Dec 2026 06:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B024A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=d9sCechn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797228594;
	bh=tj4j/2afopAp3Gr3qkSBeUvu1walVeWlE5v2dKFRTtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d9sCechnBKX58Rnp7exrOlCzGKB5BsTFfaj0Dxc3JxS5E9wCzG7CTh6IktoDWLaPC
	 sB7JE3aJFzViirAWLXzbl/EG40g0gfxdnQuu5ZANKxRccJt36n+4cR8ckPHrX845G7
	 0Dlesnv+uIAE5vRGjxfhxLYnQWT4HARVvj4VLXkU=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 2738907A; Mon, 14 Dec 2026 14:09:51 +0800
X-QQ-mid: xmsmtpt1797228591tvglkjemo
Message-ID: <tencent_DBD88F0D640F9895CE89A80EF6320F73DC06@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoeDXU+O4yvvU8kj2PuSjYxxyOz5GEJICad/U811HtfeSoSuhVXwL
	 5pQtrpDmZBqV9bR4yVDAqIzt4EY4ZnBGlUVdrci9tx+g/MlOPinmX0Pb6v5Voh7RgIiWL1mTAx1i
	 SCt0xOpWcSEnW7dmk8ogOe5/AaPo4g/bVpaJA0tHenueCmpTnlEQ/zHTVA73ENq6tA9PFEnAJV9n
	 uWzmJeC79iG/332Ap9B7W8i5wFgQfH73nyY9EaqG+s+cVcWtcCbUKMBpsVyX1GtfSLhF383aVVZ+
	 4CsgTq/fLBfcWG+xqgEw25b7Y7KVFpuOhKW+SfLFZZTNaeziqGkgwU0yKfAF+B9YZmonhloRbFh4
	 DkmfaYPBAetAQXPGCXvM1EDyRL4hmHYet5e6/FjI/sdBbQRX+NHiUundHhwpV7qEfRRAGkohEWMt
	 m4VAcktDBz2OKoaQTOJ8aC9JG8nfDhr1akE2tsPv4AkKYGmYVnqbvMU6mjD77mxokutVVRJiciL2
	 1PxXXzJYOesYLXX2FqEuEicF7ZX2yFbrP6p1GI6tcgHUn5ku8c49BdFDKENf8xnJs4pIsW2UH1cF
	 fBdNDO39WDG+0Y6I99Ulbvxbh4WZiHv2l6CArM5KUu9SQKvuLAqfv8o2Q/806jX7EV+riGgBh4o3
	 wvA/cgCUmT3RQUzhiSabQpjprskaLzw55xfiul/uMTEW9jnAP0P8LJbXza3K80jxFLXO7Zt70uhZ
	 +fLoz6utyf/0ozOmRulpVxI8LlolwBpDeyAroKKztoGviz0bsGmg9zQq4ch59NavWpP/1k00fR1q
	 noHagMywRv8tpC8ptLOoubH8JPuwXhZDEbD2L1DwKJ7bNlpYxRzDQEXZYnraX7Xvntu5btZqQiS3
	 kFQ3v0A18Mb74tdB1AImOULaMnc0W+lyd42m6yoOklu4RI4kxrczKChsuMuvw5DXmodxfFtmaeW/
	 uVABBVXLQHbzUudNaPDRsHmICXoIZTNqAmd4NJGUNIgNvZLPiQZbxlntTnda+tFQabO5Jx92T91n
	 iaNRjju0rLmJGThJ4E+ObMe3W/qbNuotc50mUNPML+C9TXQhAvICDO3pnFxzlE519JET0MbVV/Gp
	 izGzNCsA9QSzD8rXfy+2PLfTcUwInWKipu/Vm5m/sIg/qkYKA=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>,
	linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: gadget: net2280: remove sysfs file before unmapping registers
Date: Mon, 14 Dec 2026 06:09:42 +0000
X-OQ-MSGID: <20261214060942.1410213-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2f6395fa-e9dd-4c30-8066-68c10b3b2477@rowland.harvard.edu>
References: <tencent_C40A515AEC1E1EA1B8B81F3EC80D307E9D07@qq.com> <2f6395fa-e9dd-4c30-8066-68c10b3b2477@rowland.harvard.edu>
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

With CONFIG_USB_GADGET_DEBUG_FILES enabled, net2280_remove() unmaps
the controller registers before removing the registers sysfs file.
A concurrent registers_show() can therefore read from unmapped MMIO.
The callback takes dev->lock, but net2280_remove() does not hold
that lock across iounmap().

This can cause a page fault in registers_show(), as observed on x86:

BUG: unable to handle page fault for address: ffffc90001a0002c
Oops: Oops: 0000 [#1] SMP KASAN NOPTI
RIP: 0010:registers_show+0xa5/0x8c0 [net2280]
Call Trace:
 dev_attr_show+0x4d/0xc0
 sysfs_kf_seq_show+0x159/0x280
 kernfs_seq_show+0xc7/0x100
 seq_read_iter+0x34e/0xa00

The sysfs file is the last resource created by net2280_probe(), just
before usb_add_gadget(). Remove it immediately after usb_del_gadget()
so teardown reverses registration order and active reads finish while
the registers are still mapped. The same cleanup runs from done when
usb_add_gadget() fails.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

 drivers/usb/gadget/udc/net2280.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Changes in v2:
- Move device_remove_file() immediately after usb_del_gadget()
  to reverse the probe order, as suggested by Alan Stern.

v1: https://lore.kernel.org/r/tencent_C40A515AEC1E1EA1B8B81F3EC80D307E9D07@qq.com

Tested on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_USB_NET2280=m,
CONFIG_USB_GADGET_DEBUG_FILES=y and KASAN enabled.

The test ran as root in QEMU with a synthetic PCI device and a delay
during teardown. Concurrent sysfs reads during unbind triggered the
fault shown above in all four runs with the unmodified driver.
The fault did not recur with the v2 patch applied.

Testing did not cover real NET2280 hardware, unprivileged access or
teardown without the delay. A reproducer is available privately on
request.

diff --git a/drivers/usb/gadget/udc/net2280.c b/drivers/usb/gadget/udc/net2280.c
index 7c5f30cfd24d..a796c35aba6b 100644
--- a/drivers/usb/gadget/udc/net2280.c
+++ b/drivers/usb/gadget/udc/net2280.c
@@ -3580,6 +3580,7 @@ static void net2280_remove(struct pci_dev *pdev)
 
 	if (dev->added)
 		usb_del_gadget(&dev->gadget);
+	device_remove_file(&pdev->dev, &dev_attr_registers);
 
 	BUG_ON(dev->driver);
 
@@ -3607,7 +3608,6 @@ static void net2280_remove(struct pci_dev *pdev)
 				pci_resource_len(pdev, 0));
 	if (dev->enabled)
 		pci_disable_device(pdev);
-	device_remove_file(&pdev->dev, &dev_attr_registers);
 
 	ep_info(dev, "unbind\n");
 	usb_put_gadget(&dev->gadget);

