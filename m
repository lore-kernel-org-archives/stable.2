Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.105.129.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081722;
	b=PVeu4yAALzXd9dr/biWut6tCZc36fT3iRizroG1j+WbQeqaWoSkXPmZRv7hQnDvIvb0/
	 H0JM5EgblxNOjiqWbcDss4VwKMN5sOXW8ROCG1t83QvWfCDrvO+4SRFDeRWJZ3LcQPPUo
	 44/A5DtPXqsaz5pQD5V0CzadYxM4IwKudOz/TARr/ztXbgDqH11zomoqs7PTtUif0GqGU
	 akUDwpEHlX5mmPLIs2cFI8ooXuE3fN/zTg+bNXun1yq+49cvwBA5Z/PxtYTGHAy1cEcpA
	 Mvwv+UhUK2Rk+o2t9cj+oQTES3wuAIVPfALFzjlwE0TSglKi2JxHLFFNnEG8UCIJC7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081722;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:
	 X-CM-CTRLMSGS:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=uSfRhbwvX0CU9XIjDrJsmVcjcpP1xOZYkbuTTKmzZsU=;
	b=bLwl3Hr+pnJOCGQorzclh6pVYJT4wvTGXnGo5kFfLejvK2ROc67ksw2QJhFyXC6mSY4Y
	 rNiYRSJL58ippsuQxoCnfa5wZDADP2nnXT5VxGiVtzfgaWTKiyZYHub1lf8LHdX4COQeY
	 bAeu9+QSAYzfG1QkYn90dv2iYMotnp++s0sj9C3b2uN4Z+3GxPNUxu6Xc8VmhWmHOlvKx
	 NgmY94n6iEe4ztPrTOzZrku/Y9TTEiwHF1rh7O/K2E49rWCgauPYBsUGFe+k22o6bVOOJ
	 za01Wh+rOhFZZ94yidoEhODX7udK4518F1xVzD4o/b5jxqRvFN5BRkgYdjpHORi0qWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pku.edu.cn;
	spf=pass smtp.mailfrom=pku.edu.cn;
	dkim=pass header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=aPpgZ0CX;
	arc=none smtp.remote-ip=162.105.129.180
Received: from pku.edu.cn (mx17.pku.edu.cn [162.105.129.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332DE606A31D;
	Sat, 12 Dec 2026 13:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=aPpgZ0CX
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7Dw5TZrSh1ridkCAA--.4393S3;
	Sat, 12 Dec 2026 21:21:47 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=uSfRhbwvX0CU9XIjDrJsmVcjcpP1xOZYkbuTTKmzZsU=; b=aPpgZ0CXN/D75
	HRPvma7BBPDCWFQbIfrlzyJi/X+dgCNM0nQAF1UnDWRBY2MoFcGQnoP084UclM1k
	nytSIBjhyhL16wdabql7NwujUawvpeSgKFb6QMFky/n1mt8dHKINqy6N+t0va6kP
	Yb+S5K7Io+zdorQdvYoX0lsq/Fm9xQ=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 21:20:21 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 21:20:21 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Sylwester Nawrocki" <s.nawrocki@samsung.com>,
	"Mauro Carvalho Chehab" <mchehab@kernel.org>,
	"Krzysztof Kozlowski" <krzk@kernel.org>, linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: [PATCH] media: exynos4-is: free the IRQ before disabling the CSIS
 clocks
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?IkGDpziH6nJ5xwDR7hwMki1N8jM=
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
Message-ID: <73602205.412c3.1a26a6963bc.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:5oFpogBHii8VSh1rGn1wAQ--.18883W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBigAAsT
X-CM-DELIVERINFO: =?B?MLAYrqaAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074szE6FaWNA6wL4Mi6Eq30xxpy1Ecoo2WJBccpVtPyHdvcNB3
	lmdBAp8ZwmSKNwBosgnh4ZvqRE6pIjCpjavV43Qyj0mb6ApqDJz0cZhubYCjRg==
X-Coremail-Antispam: 1Uk129KBj93XoWxWrWktFWDXr13tw4xtr4kXwc_yoW5GryUpr
	WDGay0yr40qF1jganFy340vFy5Ca1rGanrZr9rGw1UZwn8KrWIyr18Cay5ZFWDArykAa47
	ArWDt3yfCFWjvabCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_Xr7v73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOd7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC6xCI17AI4xWl
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2
	z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
	IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv
	7VC0I7IYx2IY67AKxVWUAVWUtwAv7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r
	1j6r4UM4x0Y48IcxkI7VAKI48JM4xvF2IEb7IF0Fy267kGj4kl4wACY4xI67k04243AVAK
	zVAKj4xxM4xvF2IEb7IF0Fy26I8I3I1lc2xSY4AK67AK6ry8MxAIw28IcxkI7VAKI48JMx
	C20s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r1Y6r17MI8I3I0E5I8CrVAFwI0_
	Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCI42IY6x
	IIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAI
	w20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x
	0267AKxVW8JVW8Jr1l6VACY4xI67k04243AbIYCTnIWIevJa73UjIFyTuYvjxU4oUqUUUU
	U

czVwY3Npc19yZW1vdmUoKSBkaXNhYmxlcyB0aGUgQ1NJUyBNVVggY2xvY2sgd2hpbGUgdGhlIGlu
dGVycnVwdCByZXF1ZXN0ZWQgYnkKZGV2bV9yZXF1ZXN0X2lycSgpIGluIHM1cGNzaXNfcHJvYmUo
KSBpcyBzdGlsbCBpbnN0YWxsZWQuICBUaGUgZGV2cmVzIGFjdGlvbgp0aGF0IGZyZWVzIHRoZSBp
bnRlcnJ1cHQgcnVucyBvbmx5IGFmdGVyIHJlbW92ZSgpIHJldHVybnM7IGFuIGludGVycnVwdCBp
bgp0aGF0IHdpbmRvdyBlbnRlcnMgczVwY3Npc19pcnFfaGFuZGxlcigpIGFuZCByZWFkcyB0aGUg
Q1NJUyByZWdpc3RlcnMgd2l0aCB0aGUKY2xvY2sgZ2F0ZWQuCgpPbiBhIHJlYWwgU29DIHRoZSBn
YXRlZCBibG9jayBhYm9ydHMgdGhlIGFjY2Vzcy4gIEluIHRoZSB0ZXN0IGVudmlyb25tZW50IHRo
ZQpjbG9jayBnYXRlIGlzIG1vZGVsbGVkIGJ5IG1ha2luZyB0aGUgZHJpdmVyJ3MgaW9yZW1hcCgp
ZWQgcmVnaXN0ZXIgd2luZG93Cm5vbi1wcmVzZW50IHdoaWxlIHRoZSBjbG9jayBpcyBkaXNhYmxl
ZDsgdGhlIGFjY2VzcyB0aGVuIGZhdWx0cyBpbiB0aGUgZHJpdmVyOgoKICBCVUc6IHVuYWJsZSB0
byBoYW5kbGUgcGFnZSBmYXVsdCBmb3IgYWRkcmVzczogZmZmZmM5MDAwMDE4YzAxNAogICNQRjog
c3VwZXJ2aXNvciByZWFkIGFjY2VzcyBpbiBrZXJuZWwgbW9kZQogICNQRjogZXJyb3JfY29kZSgw
eDAwMDApIC0gbm90LXByZXNlbnQgcGFnZQogIE9vcHM6IE9vcHM6IDAwMDAgWyMxXSBTTVAgS0FT
QU4gTk9QVEkKICBXb3JrcXVldWU6IGV2ZW50cyBkb19ucCBbZ2F0ZV9zdHViXQogIFJJUDogMDAx
MDpzNXBjc2lzX2lycV9oYW5kbGVyKzB4M2UvMHgyZTAgW3M1cF9jc2lzXQogIENhbGwgVHJhY2U6
CiAgIDxJUlE+CiAgID8gZmluZF9oZWxkX2xvY2srMHgyYi8weDgwCiAgID8gX19wZnhfczVwY3Np
c19pcnFfaGFuZGxlcisweDEwLzB4MTAgW3M1cF9jc2lzXQogICBfX2hhbmRsZV9pcnFfZXZlbnRf
cGVyY3B1KzB4MTMzLzB4NTcwCiAgIGhhbmRsZV9pcnFfZXZlbnQrMHhhNC8weDFiMAogICBoYW5k
bGVfc2ltcGxlX2lycSsweDFjNi8weDI0MAogICA/IF9fcGZ4X3ZpcnFfZm4rMHgxMC8weDEwIFtn
YXRlX3N0dWJdCgpGcmVlIHRoZSBpbnRlcnJ1cHQgYmVmb3JlIHRoZSBjbG9jayBpcyBkaXNhYmxl
ZCwgc28gdGhlIGhhbmRsZXIgY2Fubm90IHJ1biBvbmNlCnRoZSByZWdpc3RlciB3aW5kb3cgaXMg
Z2F0ZWQuCgpGaXhlczogY2VkMTk3YmRkZTRlICgiW21lZGlhXSBleHlub3M0LWlzOiBBY3RpdmF0
ZSBtaXBpLWNzaXMgaW4gcHJvYmUoKSBpZiBydW50aW1lIFBNIGlzIGRpc2FibGVkIikKQ2M6IHN0
YWJsZUB2Z2VyLmtlcm5lbC5vcmcKUmVwb3J0ZWQtYnk6IFl1YW5mdSBYaWUgPHl1YW5mdXhpZUBz
dHUucGt1LmVkdS5jbj4KU2lnbmVkLW9mZi1ieTogWGlueXUgV2FuZyA8eHl3YW5nMjAxOEBwa3Uu
ZWR1LmNuPgotLS0KVGVzdGVkIG9uIHY3LjQtcmM2IHdpdGggQ09ORklHX0tBU0FOPXkgYW5kIENP
TkZJR19ERUJVR19PQkpFQ1RTPXkgaW4gUUVNVS4KVGhlIHRlc3QgbW9kdWxlIG1vZGVscyB0aGUg
Y2xvY2sgZ2F0ZSBieSBtYXJraW5nIHRoZSBkcml2ZXIncyBpb3JlbWFwKCllZApyZWdpc3RlciB3
aW5kb3cgbm9uLXByZXNlbnQgd2hlbiB0aGUgY2xvY2sgaXMgZGlzYWJsZWQgYW5kIHJlc3Rvcmlu
ZyBpdCBhZnRlcgphIHdpZGVuZWQgd2luZG93LiAgV2l0aG91dCB0aGlzIHBhdGNoIHRoZSBwYWdl
IGZhdWx0IGFwcGVhcnMgaW4gMyBvZiA0IHJ1bnMKKHRoZSBmb3VydGggbG9zdCB0aGUgcmFjZSk7
IHdpdGggaXQgYXBwbGllZCB0aGUgc2FtZSB0cmlnZ2VyIHByb2R1Y2VzIG5vIGZhdWx0CigxIHJ1
bikuICBUaGUgZHJpdmVyIGlzIHVubW9kaWZpZWQuICBUaGUgdGVzdCBtb2R1bGUgYW5kIHJlcHJv
ZHVjZXIgY2FuIGJlCnByb3ZpZGVkIHByaXZhdGVseS4KCmRpZmYgLS1naXQgYS9kcml2ZXJzL21l
ZGlhL3BsYXRmb3JtL3NhbXN1bmcvZXh5bm9zNC1pcy9taXBpLWNzaXMuYyBiL2RyaXZlcnMvbWVk
aWEvcGxhdGZvcm0vc2Ftc3VuZy9leHlub3M0LWlzL21pcGktY3Npcy5jCi0tLSBhL2RyaXZlcnMv
bWVkaWEvcGxhdGZvcm0vc2Ftc3VuZy9leHlub3M0LWlzL21pcGktY3Npcy5jCisrKyBiL2RyaXZl
cnMvbWVkaWEvcGxhdGZvcm0vc2Ftc3VuZy9leHlub3M0LWlzL21pcGktY3Npcy5jCkBAIC05ODcs
NiArOTg3LDcgQEAKIAlzdHJ1Y3QgdjRsMl9zdWJkZXYgKnNkID0gcGxhdGZvcm1fZ2V0X2RydmRh
dGEocGRldik7CiAJc3RydWN0IGNzaXNfc3RhdGUgKnN0YXRlID0gc2RfdG9fY3Npc19zdGF0ZShz
ZCk7CiAKKwlkZXZtX2ZyZWVfaXJxKCZwZGV2LT5kZXYsIHN0YXRlLT5pcnEsIHN0YXRlKTsKIAlw
bV9ydW50aW1lX2Rpc2FibGUoJnBkZXYtPmRldik7CiAJczVwY3Npc19wbV9zdXNwZW5kKCZwZGV2
LT5kZXYsIHRydWUpOwogCWNsa19kaXNhYmxlKHN0YXRlLT5jbG9ja1tDU0lTX0NMS19NVVhdKTsK
Cgo=

