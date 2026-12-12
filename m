Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.105.129.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081264;
	b=H3ZgCsCWJPqw+ZvKXtf+t180sXoFWaumpy7WJrpUtcm7PWWi3HjYKtXWUJfSlTA0cN+h
	 DA6rfivhiJykUSgCKJ1WUhXUuOlumaULN4tgpFdQq0QqLlhXG4iECXEKnSEq3d3XWbsDl
	 Hlr55/+pPERpid5FoR8gOjfqXaHlQi21PxlG4dhn7gjPWnLVW+43LXGQwBMMnqACTfY/l
	 gi9HvDFACoAkDTJEze+1JGiqc7eAegj2XatmoIZfoFg23YI0eQRLKdgJezv11FZqVGd7L
	 biV66n1GUFUFcBmxfrhqmBZeDokEBbC/334BjtUVXzQwmPZ/ZvS6IL810pQccLAOKcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:
	 X-CM-CTRLMSGS:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=mSB2ZMFDdwOrgFLxX0LGVTpSISP3dhcTgh4FU50gdmE=;
	b=b3NvKvnWriGPfBcNA2a3/mcvLJ/JQn5sfQhb4ODesgiSwxf+aSDQU+bRUXXIAjrJkW+d
	 CjetGhAefN+RVu4LD5SjANg+WESrC8C5V2riLOQFD30LhPhsdVcL1AJSRBt/TyyxIgwSC
	 ENha+iKrpBSiveEgndLPtb8RfS5iZOLzivYRJceCOWnTMCfNwfFUMSPvO3pYKfsCNezVW
	 idcmWRUHM717L721SR7bkigVXgAoO8QMkJGP429qd7zJv2wdwEQGEnOu/tVBKAjcz0ZAo
	 SB7g4zoo+jv3Rs/DtY4djtrF12eBY7XGWmsWCrNP3OdkazCS8/2QVEfTVLhwCybaSZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pku.edu.cn;
	spf=pass smtp.mailfrom=pku.edu.cn;
	dkim=pass header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dm8AJzV2;
	arc=none smtp.remote-ip=162.105.129.180
Received: from pku.edu.cn (mx17.pku.edu.cn [162.105.129.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A500606A31D;
	Sat, 12 Dec 2026 13:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A500606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dm8AJzV2
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7DwrTSoSB1r3tYCAA--.4154S3;
	Sat, 12 Dec 2026 21:14:16 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=mSB2ZMFDdwOrgFLxX0LGVTpSISP3dhcTgh4FU50gdmE=; b=dm8AJzV2aMJO6
	ulRUMBOyQAed6lbXAyWcH9pX4uHgqcpQatDKnHFrs0oYW6i84Ppj1Sn8kKby1jch
	xqxo7cfkN45F7cnlgceWFFjO2aNkXacUK1BXfwBd3t2UtbwFbqIG+4rR2gWZQjow
	m6/kwdjg1HCpTeMqZS8gCU0GDyWI0A=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 21:13:09 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 21:13:09 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Sylwester Nawrocki" <s.nawrocki@samsung.com>,
	"Mauro Carvalho Chehab" <mchehab@kernel.org>,
	"Krzysztof Kozlowski" <krzk@kernel.org>, linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: [PATCH] media: exynos4-is: free the IRQ before disabling the FIMC
 clocks
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?THgPjjiH6nJ5xwDR7hwMki1N8jM=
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
Message-ID: <384e1d5.412b9.1a26a62cc4d.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:5oFpogD3Ny1lSB1r1HlwAQ--.19984W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBeAAAsh
X-CM-DELIVERINFO: =?B?J8NIQ6aAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074swlqtCrVNoaRi/N1SK2q8kJ1UVR8Mrv1++srXN0Lc4qnnml
	AABb2Qv0CFcArz8LPUyuca7InqbyWAUhXPeMSNecEBsAiJIreSldpt7AjXOTNQ==
X-Coremail-Antispam: 1Uk129KBj93XoWxZw4DXFy5Zr17Cw4kXw13trc_yoW5Gry5pr
	yUGa9ayF4DG3W0va1DAa42vFy5Aa1rJa1xZr93Gw1xZwn8KF92yry8ua4UZFWkArykAa1a
	yrWUt3yfuFWqvabCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3gc02F40EFcxC0VAKzVAqx4xG6I80ewCY02Avz4vE14v_Xr7v73VFW2AG
	mfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUO-7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0x2
	IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC6xCI17AI4xWl
	84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7
	IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2
	z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
	IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv
	7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r
	1j6r4UM4x0Y48IcxkI7VAKI48JM4xvF2IEb7IF0Fy267kGj4kl4wACY4xI67k04243AVAK
	zVAKj4xxM4xvF2IEb7IF0Fy26I8I3I1lc2xSY4AK67AK6ry8MxAIw28IcxkI7VAKI48JMx
	C20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAF
	wI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCI42IY6xIIjxv20xvE14v26r1j6r1xMI
	IF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4l
	IxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8Jr1l6VACY4
	xI67k04243AbIYCTnIWIevJa73UjIFyTuYvjxU2BTYUUUUU

ZmltY19yZW1vdmUoKSBkaXNhYmxlcyB0aGUgR0FURSBhbmQgQlVTIGNsb2NrcyB3aGlsZSB0aGUg
aW50ZXJydXB0IHJlcXVlc3RlZApieSBkZXZtX3JlcXVlc3RfaXJxKCkgaW4gZmltY19wcm9iZSgp
IGlzIHN0aWxsIGluc3RhbGxlZC4gIFRoZSBJUlEgZGV2cmVzCmFjdGlvbiBydW5zIG9ubHkgYWZ0
ZXIgcmVtb3ZlKCkgcmV0dXJuczsgYW4gaW50ZXJydXB0IGluIHRoYXQgd2luZG93IGVudGVycwpm
aW1jX2lycV9oYW5kbGVyKCkgYW5kIGFjY2Vzc2VzIHRoZSBGSU1DIHJlZ2lzdGVyIHdpbmRvdyB3
aXRoIHRoZSBjbG9ja3Mgb2ZmLgoKT24gYSByZWFsIFNvQyB0aGUgZ2F0ZWQgYmxvY2sgYWJvcnRz
IHRoZSBhY2Nlc3MuICBJbiB0aGUgdGVzdCBlbnZpcm9ubWVudCB0aGUKY2xvY2sgZ2F0ZSBpcyBt
b2RlbGxlZCBieSBtYWtpbmcgdGhlIGRyaXZlcidzIGlvcmVtYXAoKWVkIHJlZ2lzdGVyIHdpbmRv
dwpub24tcHJlc2VudCB3aGlsZSB0aGUgY2xvY2sgaXMgZGlzYWJsZWQ7IHRoZSBhY2Nlc3MgdGhl
biBmYXVsdHMgaW4gdGhlIGRyaXZlcjoKCiAgQlVHOiB1bmFibGUgdG8gaGFuZGxlIHBhZ2UgZmF1
bHQgZm9yIGFkZHJlc3M6IGZmZmZjOTAwMDAxZGUwMDgKICAjUEY6IHN1cGVydmlzb3IgcmVhZCBh
Y2Nlc3MgaW4ga2VybmVsIG1vZGUKICAjUEY6IGVycm9yX2NvZGUoMHgwMDAwKSAtIG5vdC1wcmVz
ZW50IHBhZ2UKICBPb3BzOiBPb3BzOiAwMDAwIFsjMV0gU01QIEtBU0FOIE5PUFRJCiAgV29ya3F1
ZXVlOiBldmVudHMgZG9fbnAgW2dhdGVfc3R1Yl0KICBSSVA6IDAwMTA6ZmltY19od19jbGVhcl9p
cnErMHgzMS8weDUwIFtzNXBfZmltY10KICBDYWxsIFRyYWNlOgogICA8SVJRPgogICBmaW1jX2ly
cV9oYW5kbGVyKzB4MTgvMHgyMzAgW3M1cF9maW1jXQogICA/IF9fcGZ4X2ZpbWNfaXJxX2hhbmRs
ZXIrMHgxMC8weDEwIFtzNXBfZmltY10KICAgX19oYW5kbGVfaXJxX2V2ZW50X3BlcmNwdSsweDEz
My8weDU3MAogICBoYW5kbGVfaXJxX2V2ZW50KzB4YTQvMHgxYjAKICAgaGFuZGxlX3NpbXBsZV9p
cnErMHgxYzYvMHgyNDAKICAgPyBfX3BmeF92aXJxX2ZuKzB4MTAvMHgxMCBbZ2F0ZV9zdHViXQoK
RnJlZSB0aGUgaW50ZXJydXB0IGJlZm9yZSB0aGUgY2xvY2sgaXMgZGlzYWJsZWQsIHNvIHRoZSBo
YW5kbGVyIGNhbm5vdCBydW4gb25jZQp0aGUgcmVnaXN0ZXIgd2luZG93IGlzIGdhdGVkLgoKRml4
ZXM6IDVmZDhmNzM4OGM5YSAoIlY0TC9EVkI6IHY0bDogQWRkIGRyaXZlciBmb3IgU2Ftc3VuZyBT
NVAgU29DIHZpZGVvIikKQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKUmVwb3J0ZWQtYnk6IFl1
YW5mdSBYaWUgPHl1YW5mdXhpZUBzdHUucGt1LmVkdS5jbj4KU2lnbmVkLW9mZi1ieTogWGlueXUg
V2FuZyA8eHl3YW5nMjAxOEBzdHUucGt1LmVkdS5jbj4KLS0tCiAKVGVzdGVkIG9uIHY3LjQtcmM2
IHdpdGggQ09ORklHX0tBU0FOPXkgYW5kIENPTkZJR19ERUJVR19PQkpFQ1RTPXkgaW4gUUVNVS4K
VGhlIHRlc3QgbW9kdWxlIG1vZGVscyB0aGUgY2xvY2sgZ2F0ZSBieSBtYXJraW5nIHRoZSBkcml2
ZXIncyBpb3JlbWFwKCllZApyZWdpc3RlciB3aW5kb3cgbm9uLXByZXNlbnQgd2hlbiB0aGUgY2xv
Y2sgaXMgZGlzYWJsZWQgYW5kIHJlc3RvcmluZyBpdCBhZnRlcgphIHdpZGVuZWQgd2luZG93LiAg
V2l0aG91dCB0aGlzIHBhdGNoIHRoZSBwYWdlIGZhdWx0IGFib3ZlIGFwcGVhcnMgaW4gMyBvZiAz
CnJ1bnM7IHdpdGggaXQgYXBwbGllZCB0aGUgc2FtZSB0cmlnZ2VyIHByb2R1Y2VzIG5vIGZhdWx0
ICgxIHJ1bikuICBUaGUgZHJpdmVyCmlzIHVubW9kaWZpZWQuICBUaGUgdGVzdCBtb2R1bGUgYW5k
IHJlcHJvZHVjZXIgY2FuIGJlIHByb3ZpZGVkIHByaXZhdGVseS4KCmRpZmYgLS1naXQgYS9kcml2
ZXJzL21lZGlhL3BsYXRmb3JtL3NhbXN1bmcvZXh5bm9zNC1pcy9maW1jLWNvcmUuYyBiL2RyaXZl
cnMvbWVkaWEvcGxhdGZvcm0vc2Ftc3VuZy9leHlub3M0LWlzL2ZpbWMtY29yZS5jCi0tLSBhL2Ry
aXZlcnMvbWVkaWEvcGxhdGZvcm0vc2Ftc3VuZy9leHlub3M0LWlzL2ZpbWMtY29yZS5jCisrKyBi
L2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vc2Ftc3VuZy9leHlub3M0LWlzL2ZpbWMtY29yZS5jCkBA
IC0xMDk3LDcgKzEwOTcsMTAgQEAKIHN0YXRpYyB2b2lkIGZpbWNfcmVtb3ZlKHN0cnVjdCBwbGF0
Zm9ybV9kZXZpY2UgKnBkZXYpCiB7CiAJc3RydWN0IGZpbWNfZGV2ICpmaW1jID0gcGxhdGZvcm1f
Z2V0X2RydmRhdGEocGRldik7Ci0KKwlpbnQgaXJxID0gcGxhdGZvcm1fZ2V0X2lycShwZGV2LCAw
KTsKKworCWlmIChpcnEgPiAwKQorCQlkZXZtX2ZyZWVfaXJxKCZwZGV2LT5kZXYsIGlycSwgZmlt
Yyk7CiAJcG1fcnVudGltZV9kaXNhYmxlKCZwZGV2LT5kZXYpOwogCWlmICghcG1fcnVudGltZV9z
dGF0dXNfc3VzcGVuZGVkKCZwZGV2LT5kZXYpKQogCQljbGtfZGlzYWJsZShmaW1jLT5jbG9ja1tD
TEtfR0FURV0pOwoKCg==

