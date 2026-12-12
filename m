Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.105.129.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082230;
	b=16fbnLANIeyfsCJgVZxa6ZVAcfrsmYXx2zya1gIOBt9MA9y5+TNUAMK+0ehK7K30Wa1F
	 /Np441fK6olmlu33IftuDYWkMXfdinkYv9SgBLM/R49lHsTyqzpigvBKu/dyCemdYQ79D
	 JUWSSAIV1LRZkdLZk5sHF0FNAEh/5WglN8+tPIWTKl17wwhN8FekGagzu6IXa6iqbVZww
	 dpexZu6DKhkbvX6MQVj931V36KNu1EYCWHSwMzvf/KtDYIdsxVsMqenBS3KwE47Zi+Vey
	 +c/FYL0cWpra4Dg7OPU+cV4gNe7uZtS5qYG4+tIzve/9Ch0Whnwk5oLVEtINg20LN6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:
	 X-CM-CTRLMSGS:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=U8VtK+QfPbtgeL1VCV3tbGysS4GaFWIrVAen6m5s0HU=;
	b=4ugLVdF2PmUMpJDEYL6nGjVME7IXUMyK8VmWhGoDmU8gfKdxhTGpKZpJPBi9vNDNlKcf
	 wSsNDOpoSIaZQ8EJts1O+8AiBndQHW84cCoLRkzLXrwQqkkncbMZ7pwaNvSLaPYtyksEe
	 ohqFkvrpSenWcl4Wf+ZrYAgzIdpofpY0pNoIcAQIMxEG0sTnhqqe9XP3P7JbV3GEw8kq7
	 4dLKHeAvvcjjRgqIuTTwWxPVk0XxVGOKvVoQZbjKiH6evlQrrbqa1i4HnCnepoIS2fd6H
	 166GItM928tW8eZ+xZmhkvhWBQ5OWUtI2zlHAjGc3ny3aEsnvpw/VVrXyFAq2MPTYkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pku.edu.cn;
	spf=pass smtp.mailfrom=pku.edu.cn;
	dkim=pass header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=aRTxGI1Q;
	arc=none smtp.remote-ip=162.105.129.180
Received: from pku.edu.cn (mx17.pku.edu.cn [162.105.129.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D84606A31A;
	Sat, 12 Dec 2026 13:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=aRTxGI1Q
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7DwXYpqTB1roXsDAA--.7971S3;
	Sat, 12 Dec 2026 21:30:18 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=U8VtK+QfPbtgeL1VCV3tbGysS4GaFWIrVAen6m5s0HU=; b=aRTxGI1QBtaha
	ue80jPmqDHSwQb9C+Pwbao6E5Bio++7wslteusz8Hjmxd/JAYMpc76WzrgJQCwBr
	O+08woYHPmBRapRnQ9Nh8bPv70bacwq/Cm+lS4QaIpECrcHb5xxDUPmPkiTBKE2b
	ZR9VA+lTukHGo4Odgs6M+hyYRXxhoE=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 21:28:47 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 21:28:47 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Miquel Raynal" <miquel.raynal@bootlin.com>,
	"Richard Weinberger" <richard@nod.at>,
	"Vignesh Raghavendra" <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: [PATCH] mtd: rawnand: mxic: free the IRQ before disabling the
 clocks
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?s/PbkTiH6nJ5xwDR7hwMki1N8jM=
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
Message-ID: <68a590bd.412e1.1a26a711d0c.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:5oFpogD3Ny0PTB1rGIFwAQ--.19998W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBigAFsW
X-CM-DELIVERINFO: =?B?h/vbDKaAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074sx7Oh53Jc7jmvjaFNXYjlniuLLy2OoRkwilrdD1hU+nLPrV
	w0+toDGnuvUDwKsqv5Guluzd22NT7MpH0NRT/7NsShRwzvhWcvz/wTQa3TDmgw==
X-Coremail-Antispam: 1Uk129KBj93XoW7Kw1kuFW5Zr43CryfJrWrWFX_yoW5JrWxpF
	WUGa9Ykr4UtF10qanFya1IyFy5Aa1rAa1xCryvqa4UuwnxZ34Utry8uFWkZFWDJ348Za1j
	9rZ0q345uF98ZabCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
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

bXhpY19uZmNfcmVtb3ZlKCkgZGlzYWJsZXMgdGhlIE5BTkQgY29udHJvbGxlciBjbG9ja3Mgd2hp
bGUgdGhlIGludGVycnVwdApyZXF1ZXN0ZWQgYnkgZGV2bV9yZXF1ZXN0X2lycSgpIGluIG14aWNf
bmZjX3Byb2JlKCkgaXMgc3RpbGwgaW5zdGFsbGVkLiAgVGhlCmRldnJlcyBhY3Rpb24gdGhhdCBm
cmVlcyB0aGUgaW50ZXJydXB0IHJ1bnMgb25seSBhZnRlciByZW1vdmUoKSByZXR1cm5zOyBhbgpp
bnRlcnJ1cHQgaW4gdGhhdCB3aW5kb3cgZW50ZXJzIG14aWNfbmZjX2lzcigpIGFuZCByZWFkcyBJ
TlRfU1RTIHdpdGggdGhlCmNsb2NrcyBnYXRlZC4KCk9uIGEgcmVhbCBTb0MgdGhlIGdhdGVkIGJs
b2NrIGFib3J0cyB0aGUgYWNjZXNzLiAgSW4gdGhlIHRlc3QgZW52aXJvbm1lbnQgdGhlCmNsb2Nr
IGdhdGUgaXMgbW9kZWxsZWQgYnkgbWFraW5nIHRoZSBkcml2ZXIncyBpb3JlbWFwKCllZCByZWdp
c3RlciB3aW5kb3cKbm9uLXByZXNlbnQgd2hpbGUgdGhlIGNsb2NrIGlzIGRpc2FibGVkOyB0aGUg
YWNjZXNzIHRoZW4gZmF1bHRzIGluIHRoZSBkcml2ZXI6CgogIEJVRzogdW5hYmxlIHRvIGhhbmRs
ZSBwYWdlIGZhdWx0IGZvciBhZGRyZXNzOiBmZmZmYzkwMDAwMTk3MDA0CiAgI1BGOiBzdXBlcnZp
c29yIHJlYWQgYWNjZXNzIGluIGtlcm5lbCBtb2RlCiAgI1BGOiBlcnJvcl9jb2RlKDB4MDAwMCkg
LSBub3QtcHJlc2VudCBwYWdlCiAgT29wczogT29wczogMDAwMCBbIzFdIFNNUCBLQVNBTiBOT1BU
SQogIFJJUDogMDAxMDpteGljX25mY19pc3IrMHgyYi8weDYwIFtteGljX25hbmRdCiAgQ2FsbCBU
cmFjZToKICAgPElSUT4KICAgX19oYW5kbGVfaXJxX2V2ZW50X3BlcmNwdSsweDEzMy8weDU3MAog
ICBoYW5kbGVfaXJxX2V2ZW50KzB4YTQvMHgxYjAKICAgaGFuZGxlX3NpbXBsZV9pcnErMHgxYzYv
MHgyNDAKICAgPyBfX3BmeF92aXJxX2ZuKzB4MTAvMHgxMCBbZ2F0ZV9zdHViXQogICBoYW5kbGVf
aXJxX2Rlc2MrMHg5ZC8weGQwCiAgIHZpcnFfZm4rMHgyOC8weDcwIFtnYXRlX3N0dWJdCgpGcmVl
IHRoZSBpbnRlcnJ1cHQgYmVmb3JlIHRoZSBjbG9ja3MgYXJlIGRpc2FibGVkLCBzbyB0aGUgaGFu
ZGxlciBjYW5ub3QgcnVuCm9uY2UgdGhlIHJlZ2lzdGVyIHdpbmRvdyBpcyBnYXRlZC4KCkZpeGVz
OiBlYzE4NWIxOGMyMjMgKCJtdGQ6IG5hbmQ6IENvbnZlcnQgdG8gcGxhdGZvcm0gcmVtb3ZlIGNh
bGxiYWNrIHJldHVybmluZyB2b2lkIikKQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKUmVwb3J0
ZWQtYnk6IFl1YW5mdSBYaWUgPHl1YW5mdXhpZUBzdHUucGt1LmVkdS5jbj4KU2lnbmVkLW9mZi1i
eTogWGlueXUgV2FuZyA8eHl3YW5nMjAxOEBwa3UuZWR1LmNuPgotLS0KVGVzdGVkIG9uIHY3LjQt
cmM2IHdpdGggQ09ORklHX0tBU0FOPXkgYW5kIENPTkZJR19ERUJVR19PQkpFQ1RTPXkgaW4gUUVN
VS4KVGhlIHRlc3QgZW52aXJvbm1lbnQgbmVlZHMgYSBOQU5EIG1vZGVsIHRvIHJlYWNoIHJlbW92
ZSgpOiBuYW5kX3NjYW5fd2l0aF9pZHMoKQppcyBtYWRlIHRvIHJlcG9ydCBzdWNjZXNzIHRocm91
Z2ggYSBrcmV0cHJvYmUsIGEgbWluaW1hbCBmYWtlIG10ZCBpcwppbml0aWFsaXplZCBmb3IgbXRk
X2RldmljZV9wYXJzZV9yZWdpc3RlcigpLCBhbmQgdGhlIHRocmVlIGNvbnRyb2xsZXIgY2xvY2tz
CmFyZSBwcmUtZW5hYmxlZCBiZWZvcmUgdW5iaW5kLiAgVGhlIGNsb2NrIGdhdGUgaXMgbW9kZWxs
ZWQgYnkgbWFya2luZyB0aGUKZHJpdmVyJ3MgaW9yZW1hcCgpZWQgcmVnaXN0ZXIgd2luZG93IG5v
bi1wcmVzZW50IHdoZW4gYSBjbG9jayBpcyBkaXNhYmxlZCBhbmQKcmVzdG9yaW5nIGl0IGFmdGVy
IGEgd2lkZW5lZCB3aW5kb3cuICBXaXRob3V0IHRoaXMgcGF0Y2ggdGhlIHBhZ2UgZmF1bHQgYWJv
dmUKYXBwZWFycyBpbiAzIG9mIDMgcnVuczsgd2l0aCBpdCBhcHBsaWVkIHRoZSBzYW1lIHRyaWdn
ZXIgcHJvZHVjZXMgbm8gZmF1bHQKKDEgcnVuKS4gIFRoZSBkcml2ZXIgaXRzZWxmIGlzIHVubW9k
aWZpZWQuICBUaGUgdGVzdCBtb2R1bGUgYW5kIHJlcHJvZHVjZXIgY2FuCmJlIHByb3ZpZGVkIHBy
aXZhdGVseS4KCmRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL3Jhdy9teGljX25hbmQuYyBi
L2RyaXZlcnMvbXRkL25hbmQvcmF3L214aWNfbmFuZC5jCi0tLSBhL2RyaXZlcnMvbXRkL25hbmQv
cmF3L214aWNfbmFuZC5jCisrKyBiL2RyaXZlcnMvbXRkL25hbmQvcmF3L214aWNfbmFuZC5jCkBA
IC01NjIsNiArNTYyLDcgQEAKIAlXQVJOX09OKHJldCk7CiAJbmFuZF9jbGVhbnVwKGNoaXApOwog
CisJZGV2bV9mcmVlX2lycSgmcGRldi0+ZGV2LCBwbGF0Zm9ybV9nZXRfaXJxKHBkZXYsIDApLCBu
ZmMpOwogCW14aWNfbmZjX2Nsa19kaXNhYmxlKG5mYyk7CiB9CiAKCgo=

