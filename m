Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.105.129.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081627;
	b=SHpYdlAWy85xDdiaeboYY/cPiETLLJpmVRZbCPFMakwDk2z7bf/Zt771RDkV0P07qTks
	 MI+aJ4qoyJksAEFESuAxfbXy8WOHDKwZHuUZWU4hzteZ3VFrt21Fw7nPVfizYPpVWnxOd
	 5cnfVwUwWGF31/ptZoS++Xl5FNXkgtdPaSQtK+DJBzpbOyvKnN6OUH6gZtKpB2ROkCv25
	 u+zp8OUl/j57s9uNQP26h6+H/hndW3Qv659uz4q1AKJhDdiQ02t/BfrhrWUKIHUkMI6O9
	 7dxdW6Sd2ls84zvYvoFTyVWVScGd295cePP19UyyO98XSC/V1JOjs0cYFUhc0FaFWJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081627;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:
	 X-CM-CTRLMSGS:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=xA5gEEFt8HBAZR9sewqrPsJehkB23NXA5dG67eP9zwg=;
	b=ZHR7u3/fxdeH9Z44+KpEEsofMLBW7OJHWF9GMXIxeDgVtIFA0BneJhvAyg6TtUq6L7YC
	 fV/qxVyYijvu7ksSjLXFaMPZr7ij4S3NwgrqPCFkRzee6GSe4l5r6BZ84cdl6tiOTlG6f
	 l/O1wmC9iNekTNdXIs3n6qJtopzAGxQmKmqZ6beH9+ryYEDbns0V6h9S0IHoTnyFWEuZG
	 4vb6RZumL7wosnTRAZZu95QUPglaZUQfsOmN5mEF7aDNqJ4gRRSAxemIvPAjrC7IXToSH
	 FUY2EymY236rE2Dhqh9PRCnwTl2lop6fww8gQEp9TMAEU3MQRmpVK/XprROD9L3WIxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pku.edu.cn;
	spf=pass smtp.mailfrom=pku.edu.cn;
	dkim=pass header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JmWsAOT5;
	arc=none smtp.remote-ip=162.105.129.180
Received: from pku.edu.cn (mx17.pku.edu.cn [162.105.129.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4704E606A31A;
	Sat, 12 Dec 2026 13:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4704E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JmWsAOT5
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7Dw8EwQSh1rHtkCAA--.4191S3;
	Sat, 12 Dec 2026 21:20:16 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=xA5gEEFt8HBAZR9sewqrPsJehkB23NXA5dG67eP9zwg=; b=JmWsAOT5sMJG0
	VLwsQxmI6gkizukk4KrM8fFThkH14dNxdXKLd40B2hGM/+Zpqh5vFTtsQaPrKqog
	qAgf3YuXUWfsvkyqXYc5ENF2g4ojxmfFo7Q5CbpBKL6Q8vZoORXPC16ZhYR9r42Q
	k46n345PxxSlbiMjg97+l1HpPAl5Hc=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 21:18:55 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 21:18:55 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Sylwester Nawrocki" <s.nawrocki@samsung.com>,
	"Mauro Carvalho Chehab" <mchehab@kernel.org>,
	"Krzysztof Kozlowski" <krzk@kernel.org>, linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: [PATCH] media: exynos4-is: free the IRQ before disabling the
 FIMC-LITE clock
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?TmznlziH6nJ5xwDR7hwMki1N8jM=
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
Message-ID: <6682cfec.412c0.1a26a681488.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:5oFpogD3Ny2_SR1rbXxwAQ--.19987W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBeAACsj
X-CM-DELIVERINFO: =?B?1QY0JaaAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074szs+L598AAeYBhsb8vHcSqLlQHibDRVTQRAk9aJUJnIh/mh
	PgyzmduZebzBOEzvbHeu4xMoMjsCShj0cOc1NZsSAETqoTXOz4Q8rIUwdOlogQ==
X-Coremail-Antispam: 1Uk129KBj93XoWxCr4kZryUtryfAr1xWFWfJFc_yoW5Gr1rpr
	WagayfAFWDJFy0qanFy3W2vFW5Ca1rCFW8ur97Gw1UZwn0yrn7tryxua48ZFZYyr1v9an0
	y34qq3y3CFWjvabCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_Xr7v73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUO-7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC6xCI17AI4xWl
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2
	z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
	IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv
	7VC0I7IYx2IY67AKxVWUAVWUtwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r
	1j6r4UM4x0Y48IcxkI7VAKI48JM4xvF2IEb7IF0Fy267kGj4kl4wACY4xI67k04243AVAK
	zVAKj4xxM4xvF2IEb7IF0Fy26I8I3I1lc2xSY4AK67AK6ry8MxAIw28IcxkI7VAKI48JMx
	C20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAF
	wI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCI42IY6xIIjxv20xvE14v26r1j6r1xMI
	IF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4l
	IxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8Jr1l6VACY4
	xI67k04243AbIYCTnIWIevJa73UjIFyTuYvjxU2JPEDUUUU

ZmltY19saXRlX3JlbW92ZSgpIGRpc2FibGVzIHRoZSBGSU1DLUxJVEUgY2xvY2sgd2hpbGUgdGhl
IGludGVycnVwdCByZXF1ZXN0ZWQKYnkgZGV2bV9yZXF1ZXN0X2lycSgpIGluIGZpbWNfbGl0ZV9w
cm9iZSgpIGlzIHN0aWxsIGluc3RhbGxlZC4gIFRoZSBkZXZyZXMKYWN0aW9uIHRoYXQgZnJlZXMg
dGhlIGludGVycnVwdCBydW5zIG9ubHkgYWZ0ZXIgcmVtb3ZlKCkgcmV0dXJuczsgYW4gaW50ZXJy
dXB0CmluIHRoYXQgd2luZG93IGVudGVycyBmbGl0ZV9pcnFfaGFuZGxlcigpIGFuZCByZWFkcyB0
aGUgRklNQy1MSVRFIHJlZ2lzdGVycwp3aXRoIHRoZSBjbG9jayBnYXRlZC4KCk9uIGEgcmVhbCBT
b0MgdGhlIGdhdGVkIGJsb2NrIGFib3J0cyB0aGUgYWNjZXNzLiAgSW4gdGhlIHRlc3QgZW52aXJv
bm1lbnQgdGhlCmNsb2NrIGdhdGUgaXMgbW9kZWxsZWQgYnkgbWFraW5nIHRoZSBkcml2ZXIncyBp
b3JlbWFwKCllZCByZWdpc3RlciB3aW5kb3cKbm9uLXByZXNlbnQgd2hpbGUgdGhlIGNsb2NrIGlz
IGRpc2FibGVkOyB0aGUgYWNjZXNzIHRoZW4gZmF1bHRzIGluIHRoZSBkcml2ZXI6CgogIEJVRzog
dW5hYmxlIHRvIGhhbmRsZSBwYWdlIGZhdWx0IGZvciBhZGRyZXNzOiBmZmZmYzkwMDAwMTk5MDQw
CiAgI1BGOiBzdXBlcnZpc29yIHJlYWQgYWNjZXNzIGluIGtlcm5lbCBtb2RlCiAgI1BGOiBlcnJv
cl9jb2RlKDB4MDAwMCkgLSBub3QtcHJlc2VudCBwYWdlCiAgT29wczogT29wczogMDAwMCBbIzFd
IFNNUCBLQVNBTiBOT1BUSQogIFJJUDogMDAxMDpmbGl0ZV9od19nZXRfaW50ZXJydXB0X3NvdXJj
ZSsweDJkLzB4NTAgW2V4eW5vc19maW1jX2xpdGVdCiAgQ2FsbCBUcmFjZToKICAgPElSUT4KICAg
ZmxpdGVfaXJxX2hhbmRsZXIrMHgzNi8weDhkMCBbZXh5bm9zX2ZpbWNfbGl0ZV0KICAgPyBkb19y
YXdfc3Bpbl91bmxvY2srMHg1My8weDIyMAogICA/IGZpbmRfaGVsZF9sb2NrKzB4MmIvMHg4MAog
ICA/IF9fcGZ4X2ZsaXRlX2lycV9oYW5kbGVyKzB4MTAvMHgxMCBbZXh5bm9zX2ZpbWNfbGl0ZV0K
ICAgX19oYW5kbGVfaXJxX2V2ZW50X3BlcmNwdSsweDEzMy8weDU3MAogICBoYW5kbGVfaXJxX2V2
ZW50KzB4YTQvMHgxYjAKCkZyZWUgdGhlIGludGVycnVwdCBiZWZvcmUgdGhlIGNsb2NrIGlzIGRp
c2FibGVkLCBzbyB0aGUgaGFuZGxlciBjYW5ub3QgcnVuIG9uY2UKdGhlIHJlZ2lzdGVyIHdpbmRv
dyBpcyBnYXRlZC4KCkZpeGVzOiA2YjIxMmMwY2Q1YzkgKCJtZWRpYTogZXh5bm9zNC1pczogYWRk
IG1pc3NlZCBjbGtfZGlzYWJsZV91bnByZXBhcmUgaW4gcmVtb3ZlIikKQ2M6IHN0YWJsZUB2Z2Vy
Lmtlcm5lbC5vcmcKUmVwb3J0ZWQtYnk6IFl1YW5mdSBYaWUgPHl1YW5mdXhpZUBzdHUucGt1LmVk
dS5jbj4KU2lnbmVkLW9mZi1ieTogWGlueXUgV2FuZyA8eHl3YW5nMjAxOEBwa3UuZWR1LmNuPgot
LS0KVGVzdGVkIG9uIHY3LjQtcmM2IHdpdGggQ09ORklHX0tBU0FOPXkgYW5kIENPTkZJR19ERUJV
R19PQkpFQ1RTPXkgaW4gUUVNVS4KVGhlIHRlc3QgZm9yY2VzIHRoZSAhcG1fcnVudGltZV9lbmFi
bGVkKCkgcGF0aCBieSBkaXNhYmxpbmcgcnVudGltZSBQTSBhZnRlcgpwcm9iZSwgYW5kIG1vZGVs
cyB0aGUgY2xvY2sgZ2F0ZSBieSBtYXJraW5nIHRoZSBkcml2ZXIncyBpb3JlbWFwKCllZCByZWdp
c3Rlcgp3aW5kb3cgbm9uLXByZXNlbnQgd2hlbiB0aGUgY2xvY2sgaXMgZGlzYWJsZWQuICBXaXRo
b3V0IHRoaXMgcGF0Y2ggdGhlIHBhZ2UKZmF1bHQgYXBwZWFycyBpbiAzIG9mIDMgcnVuczsgd2l0
aCBpdCBhcHBsaWVkIHRoZSBzYW1lIHRyaWdnZXIgcHJvZHVjZXMgbm8KZmF1bHQgKDEgcnVuKS4g
IFRoZSBkcml2ZXIgaXMgdW5tb2RpZmllZC4gIFRoZSB0ZXN0IG1vZHVsZSBhbmQgcmVwcm9kdWNl
ciBjYW4KYmUgcHJvdmlkZWQgcHJpdmF0ZWx5LgoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbWVkaWEv
cGxhdGZvcm0vc2Ftc3VuZy9leHlub3M0LWlzL2ZpbWMtbGl0ZS5jIGIvZHJpdmVycy9tZWRpYS9w
bGF0Zm9ybS9zYW1zdW5nL2V4eW5vczQtaXMvZmltYy1saXRlLmMKLS0tIGEvZHJpdmVycy9tZWRp
YS9wbGF0Zm9ybS9zYW1zdW5nL2V4eW5vczQtaXMvZmltYy1saXRlLmMKKysrIGIvZHJpdmVycy9t
ZWRpYS9wbGF0Zm9ybS9zYW1zdW5nL2V4eW5vczQtaXMvZmltYy1saXRlLmMKQEAgLTE1OTgsNyAr
MTU5OCwxMCBAQAogewogCXN0cnVjdCBmaW1jX2xpdGUgKmZpbWMgPSBwbGF0Zm9ybV9nZXRfZHJ2
ZGF0YShwZGV2KTsKIAlzdHJ1Y3QgZGV2aWNlICpkZXYgPSAmcGRldi0+ZGV2OwotCisJaW50IGly
cSA9IHBsYXRmb3JtX2dldF9pcnEocGRldiwgMCk7CisKKwlpZiAoaXJxID4gMCkKKwkJZGV2bV9m
cmVlX2lycShkZXYsIGlycSwgZmltYyk7CiAJaWYgKCFwbV9ydW50aW1lX2VuYWJsZWQoZGV2KSkK
IAkJY2xrX2Rpc2FibGVfdW5wcmVwYXJlKGZpbWMtPmNsb2NrKTsKIAoKCg==

