Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.105.129.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080192;
	b=iT2bgj1bIKWnjwagpVQ4BfnPbEvmi8+GNW1igJo4lMV6q7/kyvxVSh44zu8eEMEfSYVt
	 tMtc8GRqY7XuOD1NRbr1I6MX5y69v6lRNxecGB3mLWRbQTocY9b+gXzMiyCOjZ1/DOU+5
	 AlQXK/Vo/zi+rA75etFjuCVobYoyB4vzeb+f58a+8R4L/4R34032bh+PHKNvp3FARovYB
	 X/BpIPpIeGu7eI6HIf3l1IaEd66a6xU3ExQyBCVG7Xlcg8iI7N3W+WMh5aTnrE6qkntxU
	 0vnQds1rcCg5LHjPOXSQuOu0YKZkVOVwJ5L3artgMrieyEsjmm/tAkDTKApZgA+InrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080192;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:
	 X-CM-CTRLMSGS:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=V8/MxFyVEn+I2JLZHd4jurPJ8b35iJDq/pgzFW9D7X8=;
	b=3jE7SObTcDE4TScGxhIfeWOdG7IAr1dDsXuCIGqM71ImNq2psyl7+2vnwicaaBR0GFxA
	 IJE5eNR5IDZQaeR7tJ/c+RrxkylMuokwrtiNO6aceRJz/MTTkoSki08yjgI+iksS37NS5
	 LyXcJ3Ae7T8I8746PLZ5FzQKreNlYlUpIX4kfzRMGOkTPrgRY3w0D3CxxfJIA5v7pSfWZ
	 Fh3pyJUMnM4EAN8jWDLpaSSW+OObXmepvVWGA1WNAXRnSh7LJHXzNkmL05B9yU10tEgaV
	 GRB1QFqwUpFaWHYXeTrfFp28XvrNhoHL8H81ksj7GFOoPOrzHKLDRcj/bpMO8g7d/tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pku.edu.cn;
	spf=pass smtp.mailfrom=pku.edu.cn;
	dkim=pass header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b="tk/KfBzP";
	arc=none smtp.remote-ip=162.105.129.180
Received: from pku.edu.cn (mx17.pku.edu.cn [162.105.129.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A1F606A325;
	Sat, 12 Dec 2026 12:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A1F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=tk/KfBzP
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7Dwp4hwRB1r1G4DAA--.8142S3;
	Sat, 12 Dec 2026 20:56:16 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=V8/MxFyVEn+I2JLZHd4jurPJ8b35iJDq/pgzFW9D7X8=; b=tk/KfBzP3+h90
	PfBSi66aMF503UhmgOEuOntfh1YBhNtbuvs74Dpqh6mqcmlkWRR+fLkrewnutVaw
	PkR0v6kJ7IxhD40mUWIPA6IIc2JFREPXS1Mfokx66iyeJUE7Y1Q0QrydRmIEovTX
	bFREcNufkmKZUPrL7xafXsyPbWPFG4=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 20:54:53 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 20:54:53 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Jassi Brar" <jassisinghbrar@gmail.com>,
	"Chen-Yu Tsai" <wens@kernel.org>,
	"Jernej Skrabec" <jernej.skrabec@gmail.com>,
	"Samuel Holland" <samuel@sholland.org>, linux-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: [PATCH] mailbox: sun6i-msgbox: free the IRQ before disabling the
 clock
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?ZYox7TiH6nJ5xwDR7hwMki1N8jM=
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
Message-ID: <5365a9e4.41298.1a26a52137f.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:5oFpogBHii8dRB1r1nBwAQ--.18866W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBZwAEs6
X-CM-DELIVERINFO: =?B?pr2hD6aAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074syv/dkx8rYw6pm/wKNV+UwHIog71P5Aglk4VbX3PHAFpGRQ
	Mp/1Q786aZkNdM+RQxpY9Zrei7M34V5wb7gL2+IFXWisprg6cyJbCKe3wC/gnQ==
X-Coremail-Antispam: 1Uk129KBj93XoW7Kw18Aw1ruF4DKFyUuF4rZwc_yoW5Jryfpr
	y3Ca4jkrZ5JFWSvrsIyr1xuFy5Ca13JayUurn0qas8u3s8Jr97tFyvyFy0gFWkJ348A3WD
	ZFyDt34UuFykXabCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_XrUv73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOa7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC6xCI17AI4xWl
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2
	z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
	IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv
	7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r
	1j6r4UM4x0Y48IcxkI7VAKI48JM4xvF2IEb7IF0Fy264kE64k0F24lFcxC0VAYjxAxZF0E
	x2IqxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vE14v_Xr1l42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIx
	AIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI
	42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJwCE64xvF2
	IEb7IF0Fy7YxBIdaVFxhVjvjDU0xZFpf9x07j1tC7UUUUU=

c3VuNmlfbXNnYm94X3JlbW92ZSgpIGRpc2FibGVzIG1ib3gtPmNsayB3aGlsZSB0aGUgaW50ZXJy
dXB0IHJlcXVlc3RlZCBieQpkZXZtX3JlcXVlc3RfaXJxKCkgaW4gc3VuNmlfbXNnYm94X3Byb2Jl
KCkgaXMgc3RpbGwgaW5zdGFsbGVkLiAgVGhlIGRldnJlcwphY3Rpb24gdGhhdCBmcmVlcyB0aGUg
aW50ZXJydXB0IHJ1bnMgb25seSBhZnRlciByZW1vdmUoKSByZXR1cm5zLCBzbyBhbgppbnRlcnJ1
cHQgYXJyaXZpbmcgaW4gdGhhdCB3aW5kb3cgZW50ZXJzIHN1bjZpX21zZ2JveF9pcnEoKSBhbmQg
cmVhZHMgdGhlCm1lc3NhZ2UtYm94IHJlZ2lzdGVycyB3aXRoIHRoZSBjbG9jayBnYXRlZC4KCk9u
IGEgcmVhbCBTb0MgdGhlIGdhdGVkIGJsb2NrIGFib3J0cyB0aGUgYWNjZXNzLiAgSW4gdGhlIHRl
c3QgZW52aXJvbm1lbnQgdGhlCmNsb2NrIGdhdGUgaXMgbW9kZWxsZWQgYnkgbWFraW5nIHRoZSBk
cml2ZXIncyBpb3JlbWFwKCllZCByZWdpc3RlciB3aW5kb3cKbm9uLXByZXNlbnQgd2hpbGUgdGhl
IGNsb2NrIGlzIGRpc2FibGVkOyB0aGUgYWNjZXNzIHRoZW4gZmF1bHRzIGluIHRoZSBkcml2ZXI6
CgogIEJVRzogdW5hYmxlIHRvIGhhbmRsZSBwYWdlIGZhdWx0IGZvciBhZGRyZXNzOiBmZmZmYzkw
MDAwMDdjMDYwCiAgI1BGOiBzdXBlcnZpc29yIHJlYWQgYWNjZXNzIGluIGtlcm5lbCBtb2RlCiAg
I1BGOiBlcnJvcl9jb2RlKDB4MDAwMCkgLSBub3QtcHJlc2VudCBwYWdlCiAgT29wczogT29wczog
MDAwMCBbIzFdIFNNUCBLQVNBTiBOT1BUSQogIFJJUDogMDAxMDpzdW42aV9tc2dib3hfaXJxKzB4
OGMvMHg1MDAgW3N1bjZpX21zZ2JveF0KICBDYWxsIFRyYWNlOgogICA8SVJRPgogICA/IG10cmVl
X2xvYWQrMHgyMDgvMHg2NzAKICAgPyBsb2NrX3JlbGVhc2UrMHhjNi8weDI2MAogICA/IF9fcGZ4
X3N1bjZpX21zZ2JveF9pcnErMHgxMC8weDEwIFtzdW42aV9tc2dib3hdCiAgID8gbXRyZWVfbG9h
ZCsweDIxMi8weDY3MAogICA/IGZpbmRfaGVsZF9sb2NrKzB4MmIvMHg4MAogICA/IGZpbmRfaGVs
ZF9sb2NrKzB4MmIvMHg4MAoKRnJlZSB0aGUgaW50ZXJydXB0IGJlZm9yZSB0aGUgY2xvY2sgaXMg
ZGlzYWJsZWQsIHNvIHRoZSBoYW5kbGVyIGNhbm5vdCBydW4gb25jZQp0aGUgcmVnaXN0ZXIgd2lu
ZG93IGlzIGdhdGVkLgoKRml4ZXM6IDI1ODMxYzQ0YjBiNyAoIm1haWxib3g6IHN1bjZpLW1zZ2Jv
eDogQWRkIGEgbmV3IG1haWxib3ggZHJpdmVyIikKQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcK
UmVwb3J0ZWQtYnk6IFl1YW5mdSBYaWUgPHl1YW5mdXhpZUBzdHUucGt1LmVkdS5jbj4KU2lnbmVk
LW9mZi1ieTogWGlueXUgV2FuZyA8eHl3YW5nMjAxOEBzdHUucGt1LmVkdS5jbj4KLS0tCiAKVGVz
dGVkIG9uIHY3LjQtcmM2IHdpdGggQ09ORklHX0tBU0FOPXkgYW5kIENPTkZJR19ERUJVR19PQkpF
Q1RTPXkgaW4gUUVNVS4KVGhlIHRlc3QgbW9kdWxlIG1vZGVscyB0aGUgY2xvY2sgZ2F0ZSBieSBt
YXJraW5nIHRoZSBkcml2ZXIncyBpb3JlbWFwKCllZApyZWdpc3RlciB3aW5kb3cgbm9uLXByZXNl
bnQgd2hlbiB0aGUgY2xvY2sgaXMgZGlzYWJsZWQgYW5kIHJlc3RvcmluZyBpdCBhZnRlcgphIHdp
ZGVuZWQgd2luZG93LiAgV2l0aG91dCB0aGlzIHBhdGNoIHRoZSBwYWdlIGZhdWx0IGFib3ZlIGFw
cGVhcnMgaW4gMyBvZiAzCnJ1bnM7IHdpdGggaXQgYXBwbGllZCB0aGUgc2FtZSB0cmlnZ2VyIHBy
b2R1Y2VzIG5vIGZhdWx0ICgxIHJ1bikuICBUaGUgZHJpdmVyCmlzIHVubW9kaWZpZWQuICBUaGUg
dGVzdCBtb2R1bGUgYW5kIHJlcHJvZHVjZXIgY2FuIGJlIHByb3ZpZGVkIHByaXZhdGVseS4KCmRp
ZmYgLS1naXQgYS9kcml2ZXJzL21haWxib3gvc3VuNmktbXNnYm94LmMgYi9kcml2ZXJzL21haWxi
b3gvc3VuNmktbXNnYm94LmMKLS0tIGEvZHJpdmVycy9tYWlsYm94L3N1bjZpLW1zZ2JveC5jCisr
KyBiL2RyaXZlcnMvbWFpbGJveC9zdW42aS1tc2dib3guYwpAQCAtMjg4LDggKzI4OCwxMSBAQAog
c3RhdGljIHZvaWQgc3VuNmlfbXNnYm94X3JlbW92ZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpw
ZGV2KQogewogCXN0cnVjdCBzdW42aV9tc2dib3ggKm1ib3ggPSBwbGF0Zm9ybV9nZXRfZHJ2ZGF0
YShwZGV2KTsKKwlpbnQgaXJxID0gcGxhdGZvcm1fZ2V0X2lycShwZGV2LCAwKTsKIAogCW1ib3hf
Y29udHJvbGxlcl91bnJlZ2lzdGVyKCZtYm94LT5jb250cm9sbGVyKTsKKwlpZiAoaXJxID4gMCkK
KwkJZGV2bV9mcmVlX2lycSgmcGRldi0+ZGV2LCBpcnEsIG1ib3gpOwogCS8qIFNlZSB0aGUgY29t
bWVudCBpbiBzdW42aV9tc2dib3hfcHJvYmUgYWJvdXQgdGhlIHJlc2V0IGxpbmUuICovCiAJY2xr
X2Rpc2FibGVfdW5wcmVwYXJlKG1ib3gtPmNsayk7CiB9CgoK

