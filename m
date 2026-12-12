Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.105.129.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081996;
	b=jvj2W5nS8nxU0ZS7/dgkrT2hJ1SeCcz794DS0OKGAAJnvdlvMFb+cqL9lx2v56V8smSD
	 yFL/iInVnCK/gxV0y/TFOSmsSa1CnU6FAmPzKFtk/fO+uHQCFPDyDz7IVArEyTsE2H3BJ
	 VRbdcnQ3VXS2FTu3yZz0/jnrJSm/XlLyO7Fu+ePazX5uNF+kjziCeZNKszwS4gelvwgHJ
	 n6TNKYVa34lXzBSiuAdk3siJ4Ss+e2h4xi4bdV8JUMqMzsRsp6b4o5N45HBLQt44yaDym
	 HNHMEWVS7r3noKlcIO8iSZInEos0bmLfTMKGS2ax6M2mVn1+VF5fNp6/LaCM66nyE/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081996;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:
	 X-CM-CTRLMSGS:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=ocnBSuuZmnovcTGglprpkWkygies77ZPbkax6dTcBjk=;
	b=IzbUJ/9EijQYNIh5IGQRrdCcq7agpiqA2i77NADOAUMA890lMQmZyXwDXIO/bxSiP5Bm
	 8Ds/aje5QsMGqm4XYdLes/tSSWUED5P/aFBAzK3mpd1WE17V21FDt8etbksYPXCmi+S7D
	 1lk8FG9R29SxrZ3f2pgCOdb9TM2YIQ2qI6jsjduWjmfpqLO6I6NXJXA33gY38JfxXi1y9
	 WpVkIBRY1+VoqlCudl+FjaujzOBEvIyBIoF/ewF/tpK2p/qdFAC4tUtatYBP+NCnoB7uX
	 PK3TY2LDWKms+jweHNQAqSw8WzmRiIH5DRAJA27flomW9B6fB5HEWjeYI/ge93wSimQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pku.edu.cn;
	spf=pass smtp.mailfrom=pku.edu.cn;
	dkim=pass header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=HVfCk6Dx;
	arc=none smtp.remote-ip=162.105.129.180
Received: from pku.edu.cn (mx17.pku.edu.cn [162.105.129.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09CA606A31A;
	Sat, 12 Dec 2026 13:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C09CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=HVfCk6Dx
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7Dwmt54Sx1rI9sCAA--.4231S3;
	Sat, 12 Dec 2026 21:26:16 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=ocnBSuuZmnovcTGglprpkWkygies77ZPbkax6dTcBjk=; b=HVfCk6Dx8h496
	vM5o66K0GFIiaDTjCa03Fx7PdkOiXGpcWbBanQxqFr1KxJaeMmXjFKklaTJcEeFM
	zez6iir/KzkZghZI5ZtSF3T0Tm++2FiEJ4zYvX0jrKqAaO12JxOI/iydQsJXIJ1x
	At7exILX+rihaM9xZGewGw9qKB/AGs=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 21:24:58 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 21:24:58 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>,
	"Richard Weinberger" <richard@nod.at>,
	"Vignesh Raghavendra" <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: [PATCH] mtd: nand: mtk-ecc: disable the IRQ before gating the clock
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?uvzXRDiH6nJ5xwDR7hwMki1N8jM=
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
Message-ID: <7a9fd12a.412d4.1a26a6d9c34.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:5oFpogD3Ny0qSx1rSH9wAQ--.19994W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBigACsR
X-CM-DELIVERINFO: =?B?DqKbgKaAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074swivfVkH02ku4KMu4u/eVAoyl+zKZqZXdSD6FxYXzKh3h/C
	vD62ebcOWT/cFDsy99Y7LdAfQt8h4KSLzqJCFiF6iEcmj1tQelkK41QttrUybg==
X-Coremail-Antispam: 1Uk129KBj93XoWxAF15Zry5JryDGF1xKFWfWFX_yoW5XrW3pr
	y7GayvyFWDGFW093Zrua18uFy8Aa18JFZ2ywn8Jw17uas8GrySkFy8Za45ZF42qw43Z3WS
	y390q34Uua4DZabCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_Xr7v73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOT7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0x2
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
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UMVCEFc
	xC0VAYjxAxZFUvcSsGvfC2KfnxnUUI43ZEXa7IU8tUU5UUUUU==

bXRrX2VjY19yZWxlYXNlKCkgZGlzYWJsZXMgdGhlIEVDQyBjbG9jayB3aXRob3V0IGRpc2FibGlu
ZyBvciBzeW5jaHJvbml6aW5nCnRoZSBpbnRlcnJ1cHQgdGhhdCB0aGUgRUNDIHBsYXRmb3JtIGRl
dmljZSByZXF1ZXN0ZWQgaW4gbXRrX2VjY19wcm9iZSgpLgpBIHBlbmRpbmcgRUNDIGludGVycnVw
dCBmcm9tIHRoZSBsYXN0IG9wZXJhdGlvbiBjYW4gdGhlcmVmb3JlIHJ1bgptdGtfZWNjX2lycSgp
IGFmdGVyIHRoZSBjbG9jayBoYXMgYmVlbiBnYXRlZCBhbmQgcmVhZCB0aGUgRUNDIHJlZ2lzdGVy
cy4KCkluIHRoZSB0ZXN0IGVudmlyb25tZW50IHRoZSBjbG9jayBnYXRlIGlzIG1vZGVsbGVkIGJ5
IG1ha2luZyB0aGUgZHJpdmVyJ3MKaW9yZW1hcCgpZWQgcmVnaXN0ZXIgd2luZG93IG5vbi1wcmVz
ZW50IHdoaWxlIHRoZSBjbG9jayBpcyBkaXNhYmxlZDsgYSBwZW5kaW5nCmludGVycnVwdCBpcyBp
bmplY3RlZCBpbiB0aGUgd2luZG93IGFuZCB0aGUgYWNjZXNzIGZhdWx0cyBpbiB0aGUgZHJpdmVy
OgoKICBCVUc6IHVuYWJsZSB0byBoYW5kbGUgcGFnZSBmYXVsdCBmb3IgYWRkcmVzczogZmZmZmM5
MDAwMDE5NTIwNAogICNQRjogc3VwZXJ2aXNvciByZWFkIGFjY2VzcyBpbiBrZXJuZWwgbW9kZQog
ICNQRjogZXJyb3JfY29kZSgweDAwMDApIC0gbm90LXByZXNlbnQgcGFnZQogIE9vcHM6IE9vcHM6
IDAwMDAgWyMxXSBTTVAgS0FTQU4gTk9QVEkKICBSSVA6IDAwMTA6bXRrX2VjY19pcnErMHhiMS8w
eDQ0MCBbZWNjX210a10KICBDYWxsIFRyYWNlOgogICA8SVJRPgogICA/IGhhbmRsZV9pcnFfZXZl
bnQrMHg5Yy8weDFiMAogICA/IF9fcGZ4X210a19lY2NfaXJxKzB4MTAvMHgxMCBbZWNjX210a10K
ICAgX19oYW5kbGVfaXJxX2V2ZW50X3BlcmNwdSsweDEzMy8weDU3MAogICBoYW5kbGVfaXJxX2V2
ZW50KzB4YTQvMHgxYjAKICAgaGFuZGxlX3NpbXBsZV9pcnErMHgxYzYvMHgyNDAKICAgPyBfX3Bm
eF92aXJxX2ZuKzB4MTAvMHgxMCBbZ2F0ZV9zdHViXQoKRGlzYWJsZSBhbmQgc3luY2hyb25pemUg
dGhlIGludGVycnVwdCBiZWZvcmUgZGlzYWJsaW5nIHRoZSBjbG9jaywgYW5kCnJlLWVuYWJsZSBp
dCB3aGVuIGEgbmV3IGNsaWVudCBnZXRzIHRoZSBFQ0MgZW5naW5lIGluIG10a19lY2NfZ2V0KCku
ICBUaGlzCmtlZXBzIHRoZSBzaGFyZWQgRUNDIGRldmljZSB1c2FibGU7IGZyZWVpbmcgdGhlIElS
USBoZXJlIHdvdWxkIGJyZWFrIHRoZSBuZXh0CmNsaWVudC4KCkZpeGVzOiAxZDZiMWU0NjQ5NTAg
KCJtdGQ6IG1lZGlhdGVrOiBkcml2ZXIgZm9yIE1USyBTbWFydCBEZXZpY2UiKQpDYzogc3RhYmxl
QHZnZXIua2VybmVsLm9yZwpSZXBvcnRlZC1ieTogWXVhbmZ1IFhpZSA8eXVhbmZ1eGllQHN0dS5w
a3UuZWR1LmNuPgpTaWduZWQtb2ZmLWJ5OiBYaW55dSBXYW5nIDx4eXdhbmcyMDE4QHBrdS5lZHUu
Y24+Ci0tLQpUZXN0ZWQgb24gdjcuNC1yYzYgd2l0aCBDT05GSUdfS0FTQU49eSBhbmQgQ09ORklH
X0RFQlVHX09CSkVDVFM9eSBpbiBRRU1VLgpUaGUgdGVzdCBwcmUtZW5hYmxlcyB0aGUgRUNDIGNs
b2NrIChhcyBtdGtfZWNjX2dldCgpIGRvZXMgZm9yIGEgY2xpZW50KSBhbmQKbW9kZWxzIHRoZSBj
bG9jayBnYXRlIGJ5IG1hcmtpbmcgdGhlIGRyaXZlcidzIGlvcmVtYXAoKWVkIHJlZ2lzdGVyIHdp
bmRvdwpub24tcHJlc2VudCB3aGVuIHRoZSBjbG9jayBpcyBkaXNhYmxlZC4gIEEgaHJ0aW1lciBp
bmplY3RzIHRoZSBwZW5kaW5nIEVDQwppbnRlcnJ1cHQuICBXaXRob3V0IHRoaXMgcGF0Y2ggdGhl
IHBhZ2UgZmF1bHQgYXBwZWFycyBpbiAzIG9mIDMgcnVuczsgd2l0aCBpdAphcHBsaWVkIHRoZSBz
YW1lIHRyaWdnZXIgcHJvZHVjZXMgbm8gZmF1bHQgKDEgcnVuKS4gIFRoZSBkcml2ZXIgaXMgdW5t
b2RpZmllZC4KVGhlIHRlc3QgbW9kdWxlIGFuZCByZXByb2R1Y2VyIGNhbiBiZSBwcm92aWRlZCBw
cml2YXRlbHkuCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvbmFuZC9lY2MtbXRrLmMgYi9kcml2
ZXJzL210ZC9uYW5kL2VjYy1tdGsuYwotLS0gYS9kcml2ZXJzL210ZC9uYW5kL2VjYy1tdGsuYwor
KysgYi9kcml2ZXJzL210ZC9uYW5kL2VjYy1tdGsuYwpAQCAtMjQ5LDYgKzI0OSwxMyBAQAogCiB2
b2lkIG10a19lY2NfcmVsZWFzZShzdHJ1Y3QgbXRrX2VjYyAqZWNjKQogeworCWludCBpcnEgPSBw
bGF0Zm9ybV9nZXRfaXJxKHRvX3BsYXRmb3JtX2RldmljZShlY2MtPmRldiksIDApOworCisJaWYg
KGlycSA+IDApIHsKKwkJZGlzYWJsZV9pcnEoaXJxKTsKKwkJc3luY2hyb25pemVfaXJxKGlycSk7
CisJfQorCiAJY2xrX2Rpc2FibGVfdW5wcmVwYXJlKGVjYy0+Y2xrKTsKIAlwdXRfZGV2aWNlKGVj
Yy0+ZGV2KTsKIH0KQEAgLTI2Nyw2ICsyNzQsNyBAQAogewogCXN0cnVjdCBwbGF0Zm9ybV9kZXZp
Y2UgKnBkZXY7CiAJc3RydWN0IG10a19lY2MgKmVjYzsKKwlpbnQgaXJxOwogCWludCByZXQ7CiAK
IAlwZGV2ID0gb2ZfZmluZF9kZXZpY2VfYnlfbm9kZShucCk7CkBAIC0yODUsNiArMjkzLDEwIEBA
CiAJCXJldHVybiBFUlJfUFRSKHJldCk7CiAJfQogCisJaXJxID0gcGxhdGZvcm1fZ2V0X2lycShw
ZGV2LCAwKTsKKwlpZiAoaXJxID4gMCkKKwkJZW5hYmxlX2lycShpcnEpOworCiAJbXRrX2VjY19o
d19pbml0KGVjYyk7CiAKIAlyZXR1cm4gZWNjOwoKCg==

