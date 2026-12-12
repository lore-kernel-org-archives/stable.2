Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.105.129.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082168;
	b=F94SaKJv7VrFmBi19/6dPZq1UePkI6R2yR4oB1XCQrky1CtUSHLl2eqtyk+iLqRGsDQ3
	 A0AFrnk/ml/tNg3yRNkpMMeR+ghUpMottcv/bX+n9+pI5omLwuqmbZK5KEQFy6Q0FH/GM
	 mVPvFTYGMLhcip04fhh96sfKg2yqIBTuBUryQ9o7MJn8gkHs/98aoQgPw2xv+J5IaminW
	 gebKhA/W8ZY0vWu0r2GVFK+L0t2RvcesnXk/2ofGV5uYlLH/FXwBTNfu/oLHqp/1hoH96
	 8uPFlePSWIF0rc5kNHba9+oobeobRdgrD8sve1vehhduwbpdpxYLwVVx+1+CGe4jiIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:
	 X-CM-CTRLMSGS:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=IH9Mbxg/ow4Ej+xfTQjl/y7674F0MHfH39Aj8Qr0XcY=;
	b=PZZPLNjwkMPhU2PY3s5HycW16abNyV9piEjyeucFgvpj34gCyxWRP7RWO1hHbxBVcoMq
	 4hmDnVY5luVEtWgArUfu4/LL6eJO2bJeUoVrzcURBSk+otKG9ITHi2N+L3r4foxqPgf44
	 YOPnm0f26FUdtm9iHiN9k6tVPlnc5pw7gQw6L6oIrbFMH4u1b0e3jnGzPJWj+BeS+m0Sx
	 xYG53Q9hu5Z/gvKH+/IuUW/cKIzBowkgctbEfXuWYJMB0mkt9HwAQTSRrRN4oexvBLBgf
	 B38ciSY2mdFwGBAq+zlruxaRxnVYHGYar/cWGFS5CaSK7ZoPk46VKE/XkEtLkF87YRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pku.edu.cn;
	spf=pass smtp.mailfrom=pku.edu.cn;
	dkim=pass header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=s8U04aM1;
	arc=none smtp.remote-ip=162.105.129.180
Received: from pku.edu.cn (mx17.pku.edu.cn [162.105.129.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDFD606A31A;
	Sat, 12 Dec 2026 13:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EDFD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=s8U04aM1
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7DwgDUsTB1rPtwCAA--.4241S3;
	Sat, 12 Dec 2026 21:29:16 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=IH9Mbxg/ow4Ej+xfTQjl/y7674F0MHfH39Aj8Qr0XcY=; b=s8U04aM1YQEZd
	BabktS2bBvbIil8BEI41ceZ468EpbXEqIRra5NhxDGogxGBMrNKJh0nHHrQfydUl
	mgnCrTd4dQQ/YX0vXEnLsRd3C3qBdYbEeNzLkU0T8B42heyYJt2So9kk3IbrLoSa
	mooERE3PNWX1bHb8ovXm6u9mfjssqc=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 21:27:51 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 21:27:51 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Liang Yang" <liang.yang@amlogic.com>,
	"Miquel Raynal" <miquel.raynal@bootlin.com>,
	"Richard Weinberger" <richard@nod.at>,
	"Vignesh Raghavendra" <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	"Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH] mtd: rawnand: meson: free the IRQ before disabling the
 clocks
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?Tcd5zTiH6nJ5xwDR7hwMki1N8jM=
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
Message-ID: <2a853fc9.412dd.1a26a7041f6.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:5oFpogBHii_XSx1ry4BwAQ--.18895W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBigAEsX
X-CM-DELIVERINFO: =?B?hSNNAKaAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074syzUhehYe9tew+OGrizDU7pomCj3DuO7kirP4OahLX8mdD/
	Qx1cp448RE7I/SqNO6jDqJmrT2HEePY7L27CRBHN3bfzEYRxQkW9kYzYfqhVUA==
X-Coremail-Antispam: 1Uk129KBj93XoW7WF4kCry5uF4DtF13ZF4kZrc_yoW8trykpr
	WUGas0yr4kJF4Iva12ka1SvF45Aa1rJw42yrykJFykuwn8urZFyryxuFW0vFW7X348Can2
	yr90q34DuFWUZabCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_Xr7v73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOY7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC6xCI17AI4xWl
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2Wl
	Yx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvY0x0EwIxGrwACY4xI67k04243AVAKzVAKj4xxM4xvF2IEb7IF0Fy2
	6I8I3I1lc2xSY4AK67AK6ry8MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r
	4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF
	67AKxVWUtVW8ZwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j
	6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UMVCEFcxC0VAYjxAxZFUvcSsGvfC2Kf
	nxnUUI43ZEXa7IU8LXo3UUUUU==

bWVzb25fbmZjX3JlbW92ZSgpIGNhbGxzIG1lc29uX25mY19kaXNhYmxlX2NsaygpIHdoaWxlIHRo
ZSBpbnRlcnJ1cHQgcmVxdWVzdGVkCmJ5IGRldm1fcmVxdWVzdF9pcnEoKSBpbiBtZXNvbl9uZmNf
cHJvYmUoKSBpcyBzdGlsbCBpbnN0YWxsZWQuICBUaGUgZGV2cmVzCmFjdGlvbiBydW5zIG9ubHkg
YWZ0ZXIgcmVtb3ZlKCkgcmV0dXJuczsgYW4gaW50ZXJydXB0IGluIHRoYXQgd2luZG93IGVudGVy
cwptZXNvbl9uZmNfaXJxKCkgYW5kIHJlYWRzIE5GQ19SRUdfQ0ZHIHdpdGggdGhlIGNsb2NrcyBn
YXRlZC4KCk9uIGEgcmVhbCBTb0MgdGhlIGdhdGVkIGJsb2NrIGFib3J0cyB0aGUgYWNjZXNzLiAg
SW4gdGhlIHRlc3QgZW52aXJvbm1lbnQgdGhlCmNsb2NrIGdhdGUgaXMgbW9kZWxsZWQgYnkgbWFr
aW5nIHRoZSBkcml2ZXIncyBpb3JlbWFwKCllZCByZWdpc3RlciB3aW5kb3cKbm9uLXByZXNlbnQg
d2hpbGUgdGhlIGNsb2NrIGlzIGRpc2FibGVkOyB0aGUgYWNjZXNzIHRoZW4gZmF1bHRzIGluIHRo
ZSBkcml2ZXI6CgogIEJVRzogdW5hYmxlIHRvIGhhbmRsZSBwYWdlIGZhdWx0IGZvciBhZGRyZXNz
OiBmZmZmYzkwMDAwMWE2MDA0CiAgI1BGOiBzdXBlcnZpc29yIHJlYWQgYWNjZXNzIGluIGtlcm5l
bCBtb2RlCiAgI1BGOiBlcnJvcl9jb2RlKDB4MDAwMCkgLSBub3QtcHJlc2VudCBwYWdlCiAgT29w
czogT29wczogMDAwMCBbIzFdIFNNUCBLQVNBTiBOT1BUSQogIFdvcmtxdWV1ZTogZXZlbnRzIGRv
X25wIFtnYXRlX3N0dWJdCiAgUklQOiAwMDEwOm1lc29uX25mY19pcnErMHgzMi8weGMwIFttZXNv
bl9uYW5kXQogIENhbGwgVHJhY2U6CiAgIDxJUlE+CiAgIF9faGFuZGxlX2lycV9ldmVudF9wZXJj
cHUrMHgxMzMvMHg1NzAKICAgaGFuZGxlX2lycV9ldmVudCsweGE0LzB4MWIwCiAgIGhhbmRsZV9z
aW1wbGVfaXJxKzB4MWM2LzB4MjQwCiAgID8gX19wZnhfdmlycV9mbisweDEwLzB4MTAgW2dhdGVf
c3R1Yl0KICAgaGFuZGxlX2lycV9kZXNjKzB4OWQvMHhkMAogICB2aXJxX2ZuKzB4MWUvMHg1MCBb
Z2F0ZV9zdHViXQoKRnJlZSB0aGUgaW50ZXJydXB0IGJlZm9yZSB0aGUgY2xvY2sgaXMgZGlzYWJs
ZWQsIHNvIHRoZSBoYW5kbGVyIGNhbm5vdCBydW4gb25jZQp0aGUgcmVnaXN0ZXIgd2luZG93IGlz
IGdhdGVkLgoKRml4ZXM6IDlhYjUyZDk4MDBiMCAoIm10ZDogcmF3bmFuZDogbWVzb246IEZpeCB0
eXBvIGluIGZ1bmN0aW9uIG5hbWUiKQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwpSZXBvcnRl
ZC1ieTogWXVhbmZ1IFhpZSA8eXVhbmZ1eGllQHN0dS5wa3UuZWR1LmNuPgpTaWduZWQtb2ZmLWJ5
OiBYaW55dSBXYW5nIDx4eXdhbmcyMDE4QHBrdS5lZHUuY24+Ci0tLQogClRlc3RlZCBvbiB2Ny40
LXJjNiB3aXRoIENPTkZJR19LQVNBTj15IGFuZCBDT05GSUdfREVCVUdfT0JKRUNUUz15IGluIFFF
TVUuClRoZSB0ZXN0IG1vZHVsZSBtb2RlbHMgdGhlIGNsb2NrIGdhdGUgYnkgbWFya2luZyB0aGUg
ZHJpdmVyJ3MgaW9yZW1hcCgpZWQKcmVnaXN0ZXIgd2luZG93IG5vbi1wcmVzZW50IHdoZW4gdGhl
IGNsb2NrIGlzIGRpc2FibGVkIGFuZCByZXN0b3JpbmcgaXQgYWZ0ZXIKYSB3aWRlbmVkIHdpbmRv
dy4gIFdpdGhvdXQgdGhpcyBwYXRjaCB0aGUgcGFnZSBmYXVsdCBhYm92ZSBhcHBlYXJzIGluIDMg
b2YgMwpydW5zOyB3aXRoIGl0IGFwcGxpZWQgdGhlIHNhbWUgdHJpZ2dlciBwcm9kdWNlcyBubyBm
YXVsdCAoMSBydW4pLiAgVGhlIGRyaXZlcgppcyB1bm1vZGlmaWVkLiAgVGhlIHRlc3QgbW9kdWxl
IGFuZCByZXByb2R1Y2VyIGNhbiBiZSBwcm92aWRlZCBwcml2YXRlbHkuCgpkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9tdGQvbmFuZC9yYXcvbWVzb25fbmFuZC5jIGIvZHJpdmVycy9tdGQvbmFuZC9yYXcv
bWVzb25fbmFuZC5jCi0tLSBhL2RyaXZlcnMvbXRkL25hbmQvcmF3L21lc29uX25hbmQuYworKysg
Yi9kcml2ZXJzL210ZC9uYW5kL3Jhdy9tZXNvbl9uYW5kLmMKQEAgLTE2MTUsNiArMTYxNSw3IEBA
CiAKIAltZXNvbl9uZmNfbmFuZF9jaGlwc19jbGVhbnVwKG5mYyk7CiAKKwlkZXZtX2ZyZWVfaXJx
KCZwZGV2LT5kZXYsIHBsYXRmb3JtX2dldF9pcnEocGRldiwgMCksIG5mYyk7CiAJbWVzb25fbmZj
X2Rpc2FibGVfY2xrKG5mYyk7CiB9CiAKCgo=

