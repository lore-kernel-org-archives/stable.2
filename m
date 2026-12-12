Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.105.129.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082050;
	b=Zjapl9POsD16dO1LsgR/XzFj/XNOD0c0dA4rchi2/0+Rp0NYQ1DdxZ2M77XRvDHYdzBJ
	 SsiINR3XppYryFIDovwDcbX+XNyXO2WFEWzMVymJCPKxjb8K23B47I3BRuuaMEzXPTkh4
	 R/yElF9fvAMz7ExiMKKuoXLUx0VnJkiirnUY+KfhVgXNO9TmWHpDr6diEjG2uC0wlMvEN
	 TbtjZbu5lcD9k0gM0ShpJnX3tks0tropdCKfrZnIU64UskmWp06pPWgpZ5Z/x/Dw6ohnl
	 c93I+OJL8wO3PAJbtGV/9TG/ho+p0EZyQFqpO+NMrOT8AmUklhX59c+EQpE8G6iwCgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:
	 X-CM-CTRLMSGS:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=Aaa1ZaNAB6TMn53QWdbGDpyXSxbUMQ8+uslHw4G3MWw=;
	b=q4EzmrYUTmpkXubBk+hla1NdwPIHxPfYan60W68vli0wWHMyIY8qV+0PtSkdpH8P++up
	 DokVRWeEzNTmIwFAu86fDFi5peCxxrvUR0+0PaKXpDgwnp+PDNoU+uy7iOS5hxOLozujI
	 6Unvws6Pzh6hIqfj2h6lCb+tkKjm4cl82Y4jdn/kavF1tpkWz71qVwny+7xuxdJm+vDTk
	 cbyNC95h0jpx2usw4SKxFCHJTXOs60BNF1BZpVW3W9MVDlrkdPjDZPfFSEalNAQpxCigO
	 pXyICU2Xx3h1uU1F/m3lHKCgIzVfe2WqvfcN/g3ljK6y1yPbbJs6JwpaJnySkqliSlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pku.edu.cn;
	spf=pass smtp.mailfrom=pku.edu.cn;
	dkim=pass header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hB77DGDt;
	arc=none smtp.remote-ip=162.105.129.180
Received: from pku.edu.cn (mx17.pku.edu.cn [162.105.129.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D235606A31D;
	Sat, 12 Dec 2026 13:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D235606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hB77DGDt
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7DwxT20Sx1renoDAA--.4331S3;
	Sat, 12 Dec 2026 21:27:16 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=Aaa1ZaNAB6TMn53QWdbGDpyXSxbUMQ8+uslHw4G3MWw=; b=hB77DGDtxwDiX
	Gs/IhfjdlnsL55vhtSJQ6Vcs81T0gyG4iK/7fvoUSsP2jtNz7ni5CYPYnfKksdY9
	yjvUYXsK18EOxOLq1iilsL3MLUQtWA/gX3hDMYjLNrQGPqJSfrPYMlfFKRi34+NC
	D9Ele8QS6x9mTKO2CJ1Eh1PQBo85Vc=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 21:26:09 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 21:26:09 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>,
	"Richard Weinberger" <richard@nod.at>,
	"Vignesh Raghavendra" <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: [PATCH] mtd: rawnand: marvell: free the IRQ before disabling the
 clocks
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?HKxW3TiH6nJ5xwDR7hwMki1N8jM=
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <1338efe9.412d9.1a26a6eb1d8.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:5oFpogDnJy1xSx1r2X9wAQ--.18370W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBigADsQ
X-CM-DELIVERINFO: =?B?zR0Z1aaAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074syNwv7NypJ/3hwu/vtwM/8noN/drggIc0Qps/Ohe7nNU0Fm
	C7QhYSPPO2TQWhLHjogDLWtRcIO1iSvHv+KZWLZ88ErQGxfZKoTiNuz6A7762w==
X-Coremail-Antispam: 1Uk129KBj93XoW7trWDAw4kCrWUXw43Kw4kAFc_yoW8tw43pr
	WUCa4Ykr4jqF40vanrCa1IvFy5Ca1rGay2yrykta4Uuwn8Cr92yry8Za40vFWDA3y8Zw1Y
	vrn8t348uFyDZabCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_Xr7v73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOf7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC6xCI17AI4xWl
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2Wl
	Yx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvY0x0EwIxGrwACY4xI67k04243AVAYr7xKoxWlFcxC0VAYjxAxZF0E
	w4CEw7xC0wACY4xI67k04243AVC20s07MxkIecxEwVAFwVW5GwCF04k20xvY0x0EwIxGrw
	CFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE
	14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxAIcVC0I7IYx2IY67AKxVW8JVW5Jw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJwCE64
	xvF2IEb7IF0Fy7YxBIdaVFxhVjvjDU0xZFpf9x07jwUUbUUUUU=

bWFydmVsbF9uZmNfcmVtb3ZlKCkgZGlzYWJsZXMgdGhlIHJlZ2lzdGVyIGFuZCBjb3JlIGNsb2Nr
cyB3aGlsZSB0aGUgaW50ZXJydXB0CnJlcXVlc3RlZCBieSBkZXZtX3JlcXVlc3RfaXJxKCkgaW4g
bWFydmVsbF9uZmNfcHJvYmUoKSBpcyBzdGlsbCBpbnN0YWxsZWQuClRoZSBkZXZyZXMgYWN0aW9u
IHJ1bnMgb25seSBhZnRlciByZW1vdmUoKSByZXR1cm5zOyBhbiBpbnRlcnJ1cHQgaW4gdGhhdAp3
aW5kb3cgZW50ZXJzIG1hcnZlbGxfbmZjX2lzcigpIGFuZCByZWFkcyB0aGUgTkFORCBjb250cm9s
bGVyIHJlZ2lzdGVycyB3aXRoCnRoZSBjbG9ja3MgZ2F0ZWQuCgpPbiBhIHJlYWwgU29DIHRoZSBn
YXRlZCBibG9jayBhYm9ydHMgdGhlIGFjY2Vzcy4gIEluIHRoZSB0ZXN0IGVudmlyb25tZW50IHRo
ZQpjbG9jayBnYXRlIGlzIG1vZGVsbGVkIGJ5IG1ha2luZyB0aGUgZHJpdmVyJ3MgaW9yZW1hcCgp
ZWQgcmVnaXN0ZXIgd2luZG93Cm5vbi1wcmVzZW50IHdoaWxlIHRoZSBjbG9jayBpcyBkaXNhYmxl
ZDsgdGhlIGFjY2VzcyB0aGVuIGZhdWx0cyBpbiB0aGUgZHJpdmVyOgoKICBCVUc6IHVuYWJsZSB0
byBoYW5kbGUgcGFnZSBmYXVsdCBmb3IgYWRkcmVzczogZmZmZmM5MDAwMDFiMzAxNAogICNQRjog
c3VwZXJ2aXNvciByZWFkIGFjY2VzcyBpbiBrZXJuZWwgbW9kZQogICNQRjogZXJyb3JfY29kZSgw
eDAwMDApIC0gbm90LXByZXNlbnQgcGFnZQogIE9vcHM6IE9vcHM6IDAwMDAgWyMxXSBTTVAgS0FT
QU4gTk9QVEkKICBSSVA6IDAwMTA6bWFydmVsbF9uZmNfaXNyKzB4MmQvMHg5MCBbbWFydmVsbF9u
YW5kXQogIENhbGwgVHJhY2U6CiAgIDxJUlE+CiAgIF9faGFuZGxlX2lycV9ldmVudF9wZXJjcHUr
MHgxMzMvMHg1NzAKICAgaGFuZGxlX2lycV9ldmVudCsweGE0LzB4MWIwCiAgIGhhbmRsZV9zaW1w
bGVfaXJxKzB4MWM2LzB4MjQwCiAgID8gX19wZnhfdmlycV9mbisweDEwLzB4MTAgW2dhdGVfc3R1
Yl0KICAgaGFuZGxlX2lycV9kZXNjKzB4OWQvMHhkMAogICB2aXJxX2ZuKzB4MWUvMHg1MCBbZ2F0
ZV9zdHViXQoKRnJlZSB0aGUgaW50ZXJydXB0IGJlZm9yZSB0aGUgY2xvY2sgaXMgZGlzYWJsZWQs
IHNvIHRoZSBoYW5kbGVyIGNhbm5vdCBydW4gb25jZQp0aGUgcmVnaXN0ZXIgd2luZG93IGlzIGdh
dGVkLgoKRml4ZXM6IGVjMTg1YjE4YzIyMyAoIm10ZDogbmFuZDogQ29udmVydCB0byBwbGF0Zm9y
bSByZW1vdmUgY2FsbGJhY2sgcmV0dXJuaW5nIHZvaWQiKQpDYzogc3RhYmxlQHZnZXIua2VybmVs
Lm9yZwpSZXBvcnRlZC1ieTogWXVhbmZ1IFhpZSA8eXVhbmZ1eGllQHN0dS5wa3UuZWR1LmNuPgpT
aWduZWQtb2ZmLWJ5OiBYaW55dSBXYW5nIDx4eXdhbmcyMDE4QHBrdS5lZHUuY24+Ci0tLQogClRl
c3RlZCBvbiB2Ny40LXJjNiB3aXRoIENPTkZJR19LQVNBTj15IGFuZCBDT05GSUdfREVCVUdfT0JK
RUNUUz15IGluIFFFTVUuClRoZSB0ZXN0IG1vZHVsZSBtb2RlbHMgdGhlIGNsb2NrIGdhdGUgYnkg
bWFya2luZyB0aGUgZHJpdmVyJ3MgaW9yZW1hcCgpZWQKcmVnaXN0ZXIgd2luZG93IG5vbi1wcmVz
ZW50IHdoZW4gdGhlIGNsb2NrIGlzIGRpc2FibGVkIGFuZCByZXN0b3JpbmcgaXQgYWZ0ZXIKYSB3
aWRlbmVkIHdpbmRvdy4gIFdpdGhvdXQgdGhpcyBwYXRjaCB0aGUgcGFnZSBmYXVsdCBhYm92ZSBh
cHBlYXJzIGluIDMgb2YgMwpydW5zOyB3aXRoIGl0IGFwcGxpZWQgdGhlIHNhbWUgdHJpZ2dlciBw
cm9kdWNlcyBubyBmYXVsdCAoMSBydW4pLiAgVGhlIGRyaXZlcgppcyB1bm1vZGlmaWVkLiAgVGhl
IHRlc3QgbW9kdWxlIGFuZCByZXByb2R1Y2VyIGNhbiBiZSBwcm92aWRlZCBwcml2YXRlbHkuCgpk
aWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvbmFuZC9yYXcvbWFydmVsbF9uYW5kLmMgYi9kcml2ZXJz
L210ZC9uYW5kL3Jhdy9tYXJ2ZWxsX25hbmQuYwotLS0gYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9t
YXJ2ZWxsX25hbmQuYworKysgYi9kcml2ZXJzL210ZC9uYW5kL3Jhdy9tYXJ2ZWxsX25hbmQuYwpA
QCAtMzAzNiw2ICszMDM2LDcgQEAKIAkJZG1hX3JlbGVhc2VfY2hhbm5lbChuZmMtPmRtYV9jaGFu
KTsKIAl9CiAKKwlkZXZtX2ZyZWVfaXJxKCZwZGV2LT5kZXYsIHBsYXRmb3JtX2dldF9pcnEocGRl
diwgMCksIG5mYyk7CiAJY2xrX2Rpc2FibGVfdW5wcmVwYXJlKG5mYy0+cmVnX2Nsayk7CiAJY2xr
X2Rpc2FibGVfdW5wcmVwYXJlKG5mYy0+Y29yZV9jbGspOwogfQoKCg==

