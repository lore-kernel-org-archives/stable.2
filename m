Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.105.129.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082466;
	b=KK9s/U1FKxcq+S355vmPu9catOsZDgvL8NGOxAo84TPhl1wQI72Kj2qSaOneYxvikB8w
	 V6sEVvVG7wPaFc2a3SVaDyPI0/h00nbTcjgK8hxdTwg+vAIbZUOFA7nutzq8DARdG3rF3
	 RkEFpNlSmgXEZ+jz/34dl3cAEW9GJpYI0NiYUBPEuaFrUKq8HU6N2IxNggcVaa9iS5GW2
	 R4M9bhNoaYVc+XStDoRPfhPK3WkXa6JTw4i/K/lKCORFOrHGvZrtOGQ1i5RfFtDH1uyoM
	 MZ+cglL4ZkqvNSlYgle9SBx+Mayh0ld67AqP1hwFdHwlB8wrhvPcxqE8pzBU0KCD4bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082466;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:
	 X-CM-CTRLMSGS:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=z22KNDD3CUv73Jk9i/58fup9Ppbva1kyDJfxpxXjVUk=;
	b=TYbJKJ5f6bExdn3WXUcUd0AyXDLVxH6xujeRDXIgbwnI7H5TZImb1kyNFrC8oybpkn6c
	 06fKGOAON9TLRXC8E56aM9Zw3mWTJ8sDPNjDoti3gwffn5N2QsEde4YvqP8XKJjEGy89u
	 6qMJc/ZkhnAi/WPfKBhQGQ0Er1Xv4WtEBslkuhFdekFgtztG+MPXvifGsbbsFof+D10ZS
	 zEKt1Otkaji2/u0Z/8y+z3Bl0j3babZiJsQb5OHj0iB4VLERTO+4IocHcl4wybZuPPZXJ
	 t7fuDfiBwgoonK4awq1xCw4fiLA6FpGWsYZIA5FrIwB878VCGa6kkEDb1v+yoERIrxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pku.edu.cn;
	spf=pass smtp.mailfrom=pku.edu.cn;
	dkim=pass header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hnRlKBfL;
	arc=none smtp.remote-ip=162.105.129.180
Received: from pku.edu.cn (mx17.pku.edu.cn [162.105.129.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978AE606A31A;
	Sat, 12 Dec 2026 13:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 978AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=hnRlKBfL
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7DwNN5YTR1rYd4CAA--.4296S3;
	Sat, 12 Dec 2026 21:34:17 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=z22KNDD3CUv73Jk9i/58fup9Ppbva1kyDJfxpxXjVUk=; b=hnRlKBfLJ5YHf
	xmSh63ZP+a6+pcZarbOOWzptexLH+S0c35h8eTxbelllbUsB67ao9N1j3tKSnIHx
	+Rw9RmFr/6jxbiNQkqYs0ZUvxV9XkohTtRiI3DDSMwBNql/Z2injfE7sEnH+psZd
	lNBwyq6cVYKD/8VE0uANpMPx2tQcV8=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 21:32:50 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 21:32:50 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Hans de Goede" <hansg@kernel.org>,
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: [PATCH] platform/olpc: cancel the EC worker before freeing EC data
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?4JLprDiH6nJ5xwDR7hwMki1N8jM=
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
Message-ID: <33bed47.412ea.1a26a74d292.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:5oFpogDnJy0CTR1rxIJwAQ--.18379W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBigAIsb
X-CM-DELIVERINFO: =?B?dpkuxaaAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074szd1c1DPQjkKEJ8R5oaKX+Po8mdUa8xZu3DfRfNAx9l+mS2
	1Z+aOYeDCpTXyN3bgq5BQMqVsL/Fl1JCaq9AspIwYMhRCL5DI3I3i/wuhDzKdA==
X-Coremail-Antispam: 1Uk129KBj93XoWxuF4DCr47AFyfCr4DJrW5Arc_yoW5Xr48pF
	Z3Kr98Aw4rKFy0qr47ZF18ZFyIkrZrtry7Kr1fJwn8u398Xr1UAasYyF95WFWvvwn5tw1a
	yFsrW34ayFZ8ZFcCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_Xr7v73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOO7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC6xCI17AI4xWl
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij2
	8IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2Wl
	Yx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvY0x0EwIxGrwACY4xI67k04243AVAKzVAKj4xxM4xvF2IEb7IF0Fy2
	6I8I3I1lc2xSY4AK67AK6ry8MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r
	4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF
	67AKxVWUAVWUtwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267
	AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j
	6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwCE64xvF2IEb7IF0Fy7YxBIdaVFxh
	VjvjDU0xZFpf9x07jodgZUUUUU=

b2xwY19lY19wcm9iZSgpIGZyZWVzIHRoZSBwcml2YXRlIGRhdGEgd2hlbiB0aGUgZmlybXdhcmUt
cmV2aXNpb24gY29tbWFuZApmYWlscy4gIFRoYXQgY29tbWFuZCBpcyBleGVjdXRlZCBieSBvbHBj
X2VjX3dvcmtlcigpLCB3aGljaCBjYWxscwpjb21wbGV0ZSgpIGFuZCB0aGVuIHVuY29uZGl0aW9u
YWxseSByZS1xdWV1ZXMgaXRzZWxmIHdpdGgKc2NoZWR1bGVfd29yaygmZWMtPndvcmtlcikgdG8g
cGljayB1cCBmdXJ0aGVyIGNvbW1hbmRzLiAgVGhlIHByb2JlIHRocmVhZApjYW4gdGhlcmVmb3Jl
IHdha2UgdXAgZnJvbSB3YWl0X2Zvcl9jb21wbGV0aW9uKCkgYW5kIGtmcmVlKGVjKSBiZWZvcmUg
dGhlCndvcmtlciByZWFjaGVzIHRoZSByZS1xdWV1ZSwgb3Igd2hpbGUgdGhlIHJlLXF1ZXVlZCB3
b3JrIGl0ZW0gaXMgc3RpbGwKcGVuZGluZy4gIFRoZSB3b3JrIGl0ZW0gdGhlbiBwb2ludHMgaW50
byBmcmVlZCBtZW1vcnksIGFuZCB0aGUgbmV4dApwcm9jZXNzX29uZV93b3JrKCkgcnVuIHdyaXRl
cyB0byBpdC4KCktBU0FOIHJlcG9ydHMgYSBzbGFiLXVzZS1hZnRlci1mcmVlIGluIHF1ZXVlX3dv
cmtfb24oKSBmcm9tIHRoZSB3b3JrZXIncwpzZWxmLXJlc2NoZWR1bGUsIHdpdGggdGhlIG9iamVj
dCBhbGxvY2F0ZWQgYW5kIGZyZWVkIGJ5IG9scGNfZWNfcHJvYmUoKToKCiAgQlVHOiBLQVNBTjog
c2xhYi11c2UtYWZ0ZXItZnJlZSBpbiBxdWV1ZV93b3JrX29uKzB4MjQvMHg3MAogIFdyaXRlIG9m
IHNpemUgOCBhdCBhZGRyIGZmZmY4ODgwMDllMTAwMTAgYnkgdGFzayBrd29ya2VyLzA6Mi82MQog
IFdvcmtxdWV1ZTogZXZlbnRzIG9scGNfZWNfd29ya2VyIFtvbHBjX2VjX21vZF0KICBDYWxsIFRy
YWNlOgogICA8VEFTSz4KICAgcXVldWVfd29ya19vbisweDI0LzB4NzAKICAgcHJvY2Vzc19vbmVf
d29yaysweDhkZi8weDE5MjAKICAgPyBfX3BmeF9vbHBjX2VjX3dvcmtlcisweDEwLzB4MTAgW29s
cGNfZWNfbW9kXQogICB3b3JrZXJfdGhyZWFkKzB4NGVlLzB4ZTcwCiAgIGt0aHJlYWQrMHgyY2Uv
MHgzYjAKICBBbGxvY2F0ZWQgYnkgdGFzayA3NzoKICAgb2xwY19lY19wcm9iZSsweGI4LzB4NDkw
IFtvbHBjX2VjX21vZF0KICBGcmVlZCBieSB0YXNrIDc3OgogICBrZnJlZSsweDJkOS8weDUwMAog
ICBvbHBjX2VjX3Byb2JlKzB4MjliLzB4NDkwIFtvbHBjX2VjX21vZF0KCkNhbmNlbCB0aGUgd29y
a2VyIGJlZm9yZSBkcm9wcGluZyB0aGUgcG9pbnRlciBhbmQgZnJlZWluZyB0aGUgb2JqZWN0Lgpj
YW5jZWxfd29ya19zeW5jKCkgYWxzbyB3YWl0cyBmb3IgYSBjdXJyZW50bHkgcnVubmluZyBzZWxm
LXJlcXVldWUgdG8Kc2V0dGxlLCBzbyBubyB3b3JrIGl0ZW0gcmVtYWlucyBxdWV1ZWQgYWdhaW5z
dCB0aGUgZnJlZWQgZGF0YS4KCkZpeGVzOiBjZWM1NTFlYTBkNDEgKCJQbGF0Zm9ybTogT0xQQzog
Rml4IHByb2JlIGVycm9yIGhhbmRsaW5nIikKQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKUmVw
b3J0ZWQtYnk6IFl1YW5mdSBYaWUgPHl1YW5mdXhpZUBzdHUucGt1LmVkdS5jbj4KU2lnbmVkLW9m
Zi1ieTogWGlueXUgV2FuZyA8eHl3YW5nMjAxOEBwa3UuZWR1LmNuPgotLS0KIGRyaXZlcnMvcGxh
dGZvcm0vb2xwYy9vbHBjLWVjLmMgfCAgICAxICsKIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlv
bigrKQoKVGVzdGVkIG9uIHY3LjQtcmM2IHdpdGggQ09ORklHX0tBU0FOPXksIENPTkZJR19ERUJV
R19PQkpFQ1RTPXkgYW5kCkNPTkZJR19ERUJVR19TSElSUT15IGluIFFFTVUuICBBIHRlc3QgbW9k
dWxlIHJlZ2lzdGVycyBhbiBvbHBjX2VjX2RyaXZlcgp3aG9zZSBlY19jbWQgcmV0dXJucyAtRUlP
IGFuZCBhIHBsYXRmb3JtIGRldmljZSBuYW1lZCAib2xwYy1lYyI7IGEga3Byb2JlCm9uIHF1ZXVl
X3dvcmtfb24oKSBkZWxheXMgdGhlIHdvcmtlcidzIHNlbGYtcmVzY2hlZHVsZSBzbyB0aGF0IHRo
ZSBwcm9iZQplcnJvciBwYXRoIGZyZWVzIHRoZSBkYXRhIGZpcnN0LiAgV2l0aG91dCB0aGlzIHBh
dGNoIHRoZSBLQVNBTiByZXBvcnQKYWJvdmUgYXBwZWFycyBpbiAzIG9mIDMgcnVuczsgd2l0aCBp
dCBhcHBsaWVkIHRoZSBzYW1lIHRyaWdnZXIgcHJvZHVjZXMgbm8KcmVwb3J0ICgxIHJ1bikuICBU
aGUgZHJpdmVyIGl0c2VsZiBpcyB1bm1vZGlmaWVkLiAgVGhlIHRlc3QgbW9kdWxlIGFuZCB0aGUK
cmVwcm9kdWNlciBjYW4gYmUgcHJvdmlkZWQgcHJpdmF0ZWx5LiAgQnVpbGQgYW5kIGNoZWNrcGF0
Y2gucGwgLS1zdHJpY3QKYXJlIGNsZWFuLgoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGxhdGZvcm0v
b2xwYy9vbHBjLWVjLmMgYi9kcml2ZXJzL3BsYXRmb3JtL29scGMvb2xwYy1lYy5jCi0tLSBhL2Ry
aXZlcnMvcGxhdGZvcm0vb2xwYy9vbHBjLWVjLmMKKysrIGIvZHJpdmVycy9wbGF0Zm9ybS9vbHBj
L29scGMtZWMuYwpAQCAtNDQyLDYgKzQ0Miw3IEBAIHN0YXRpYyBpbnQgb2xwY19lY19wcm9iZShz
dHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQogCXJldHVybiAwOwogCiBlcnJvcjoKKwljYW5j
ZWxfd29ya19zeW5jKCZlYy0+d29ya2VyKTsKIAllY19wcml2ID0gTlVMTDsKIAlrZnJlZShlYyk7
CiAJcmV0dXJuIGVycjsKCg==

