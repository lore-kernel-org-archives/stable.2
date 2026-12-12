Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.105.129.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082265;
	b=MHE7RHrKfxh/XUXtEiDcvodwkUxeWoJ0lhPA3CoJm9fFuUQVQ8o72dg5M+WNQrciKN/W
	 NGpLmvfTv8I3HEmi6J7LujXJ4YTnRTq0Kwq9lXmEV5uIWaDpoDUH2Hm6Sc05fNJj/Wwdo
	 4SuuE7hm73i4YSC91QXfN/div9dC2ud+JbbfY866P122JSD1nrSUGigLEAJ+uzY8Grj3x
	 0vaLzgORE/XjLM7FmsoGnpk7OUMM1yvYDmwFLb1ie4jmtxPXOzYoomIMSkHuaaWTEfSDn
	 WZDrIHtUrAYHCSDI9V/j+VU9KJ8AZ3ydumPiYg3p2Crzq+npCo6CA/fsKNNkwUTmXIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082265;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:
	 X-CM-CTRLMSGS:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=kjJLvvI0rcjuCksc0Jd/Bv5Tdm1PQkLHKAwL+qrwNZ0=;
	b=BoLPUquieYFEGiSRhBIfrO5SJBYTChyiPmEoJFBiuQUuWJBU1wKHYCaxjm6/V2Zd9jyE
	 p69xVQyhJyT0EuSP+GW8sCJ6F3F9WPln/Ujseu31UvwcG7GKBHOy7ggO7u2Hc4YjmYi1y
	 KOZSYmfmmyK7hB+FOo2pkqtKdezbYkSGxyeDMfKo1BLScqpeyBt50dTFYQgdyM7iVkvvd
	 3LFbOzlIpI21JqdtViR1nFaqd7yyUI4br79TbAbl72LBKR5Dun0q0pBFj92S3oXf38hZo
	 3ygMdQHcQLi/l0bzDdzNUSGgKP8Wz/abMAsQqCFn08L8NqG3q05QT73fx0622Ll4Kvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pku.edu.cn;
	spf=pass smtp.mailfrom=pku.edu.cn;
	dkim=pass header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=qKlXt2D2;
	arc=none smtp.remote-ip=162.105.129.180
Received: from pku.edu.cn (mx17.pku.edu.cn [162.105.129.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA5D606A31A;
	Sat, 12 Dec 2026 13:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=qKlXt2D2
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7DwTDyKTB1r3nsDAA--.8473S3;
	Sat, 12 Dec 2026 21:30:50 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=kjJLvvI0rcjuCksc0Jd/Bv5Tdm1PQkLHKAwL+qrwNZ0=; b=qKlXt2D2n8fJQ
	Kii9rWC5xUYSYNjyph5TQ6bjF5/9RvRNabmbl1cVkvssLkF0uYpGR99IaeSwCvR9
	CaOqiIPsit8v63tS6ycU2jH6xsVdV9CmF6yTrmQg8ENQ2SimL25REK28Ft1fqQOR
	DeJ3riZ6YnWkikRCPXGQpGOrCSCgqI=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 21:29:44 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 21:29:44 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Andrew Lunn" <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	"Eric Dumazet" <edumazet@kernel.org>,
	"Jakub Kicinski" <kuba@kernel.org>,
	"Paolo Abeni" <pabeni@redhat.com>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: [PATCH] net: ethernet: ti: free the CPTS IRQ before disabling the
 clock
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?EXeGGziH6nJ5xwDR7hwMki1N8jM=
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
Message-ID: <68ab7642.412e3.1a26a71fa45.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:5oFpogAXWC1ITB1rboFwAQ--.18410W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBigAGsV
X-CM-DELIVERINFO: =?B?5yPd86aAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074swCwfNIjWc2dKvhNrt5Ro2itBFoNje2s8hygjWXP7Qrg4CP
	/0bysV6PxWDwQEDlUkFmQTmvzxVNUdAyJoYANJzU+24Y4mvnCs91YpjrHHoY5A==
X-Coremail-Antispam: 1Uk129KBj93XoW7CF48XFyktw4Dtw17GFyDurX_yoW5JrW5pr
	W5GayFyr1vqF40vanrAa10vFnYvan5ta13CrykJw1rZwn8A345X34rZFWUXFy5K34xJr4j
	yrs0q347Za4DZabCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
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
	14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxAIcVC0I7IYx2IY67AKxVW8JVW5Jw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJwCE64
	xvF2IEb7IF0Fy7YxBIdaVFxhVjvjDU0xZFpf9x07jwUUbUUUUU=

YW02NV9jcHRzX3JlbGVhc2UoKSBkaXNhYmxlcyB0aGUgcmVmZXJlbmNlIGNsb2NrIHdoaWxlIHRo
ZSB0aHJlYWRlZCBpbnRlcnJ1cHQKcmVxdWVzdGVkIGJ5IGRldm1fcmVxdWVzdF90aHJlYWRlZF9p
cnEoKSBpbiBhbTY1X2NwdHNfY3JlYXRlKCkgaXMgc3RpbGwKaW5zdGFsbGVkLiAgVGhlIGRldnJl
cyBhY3Rpb24gcnVucyBvbmx5IGFmdGVyIHRoZSBjbGllbnQgcmVsZWFzZSByZXR1cm5zOyBhbgpp
bnRlcnJ1cHQgaW4gdGhhdCB3aW5kb3cgcnVucyBhbTY1X2NwdHNfaW50ZXJydXB0KCkgd2l0aCB0
aGUgQ1BUUyByZWdpc3Rlcgp3aW5kb3cgZ2F0ZWQuCgpGb3VuZCBieSBhIHN0YXRpYyBhbmFseXNp
cyBvZiBwcm9iZSgpIG9yZGVyaW5nIGluIG5ldHdvcmsgZHJpdmVycy4KCk9uIGEgcmVhbCBTb0Mg
dGhlIGdhdGVkIGJsb2NrIGFib3J0cyB0aGUgYWNjZXNzLiAgSW4gdGhlIHRlc3QgZW52aXJvbm1l
bnQgdGhlCmNsb2NrIGdhdGUgaXMgbW9kZWxsZWQgYnkgbWFraW5nIHRoZSBkcml2ZXIncyBpb3Jl
bWFwKCllZCByZWdpc3RlciB3aW5kb3cKbm9uLXByZXNlbnQgd2hpbGUgdGhlIGNsb2NrIGlzIGRp
c2FibGVkOyB0aGUgYWNjZXNzIHRoZW4gZmF1bHRzIGluIHRoZSBkcml2ZXI6CgogIEJVRzogdW5h
YmxlIHRvIGhhbmRsZSBwYWdlIGZhdWx0IGZvciBhZGRyZXNzOiBmZmZmYzkwMDAwMDNlMDIwCiAg
I1BGOiBzdXBlcnZpc29yIHJlYWQgYWNjZXNzIGluIGtlcm5lbCBtb2RlCiAgI1BGOiBlcnJvcl9j
b2RlKDB4MDAwMCkgLSBub3QtcHJlc2VudCBwYWdlCiAgT29wczogT29wczogMDAwMCBbIzFdIFNN
UCBLQVNBTiBOT1BUSQogIFJJUDogMDAxMDpfX2FtNjVfY3B0c19maWZvX3JlYWQuaXNyYS4wKzB4
MTAwLzB4OTkwIFthbTY1X2NwdHNdCiAgQ2FsbCBUcmFjZToKICAgPFRBU0s+CiAgID8gX19wZnhf
X19hbTY1X2NwdHNfZmlmb19yZWFkLmlzcmEuMCsweDEwLzB4MTAgW2FtNjVfY3B0c10KICAgPyBf
X3BmeF9kb19yYXdfc3Bpbl9sb2NrKzB4MTAvMHgxMAogICA/IGFtNjVfY3B0c19pbnRlcnJ1cHQr
MHgxYS8weDQwIFthbTY1X2NwdHNdCiAgIGFtNjVfY3B0c19pbnRlcnJ1cHQrMHgyNS8weDQwIFth
bTY1X2NwdHNdCiAgID8gX19wZnhfYW02NV9jcHRzX2ludGVycnVwdCsweDEwLzB4MTAgW2FtNjVf
Y3B0c10KICAgaXJxX3RocmVhZF9mbisweDg2LzB4MTUwCgpGcmVlIHRoZSBpbnRlcnJ1cHQgYmVm
b3JlIHRoZSBjbG9jayBpcyBkaXNhYmxlZCwgc28gdGhlIGhhbmRsZXIgY2Fubm90IHJ1biBvbmNl
CnRoZSByZWdpc3RlciB3aW5kb3cgaXMgZ2F0ZWQuCgpGaXhlczogZjZiZDU5NTI2Y2E1ICgibmV0
OiBldGhlcm5ldDogdGk6IGludHJvZHVjZSBhbTY1NCBjb21tb24gcGxhdGZvcm0gdGltZSBzeW5j
IikKQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKUmVwb3J0ZWQtYnk6IFl1YW5mdSBYaWUgPHl1
YW5mdXhpZUBzdHUucGt1LmVkdS5jbj4KU2lnbmVkLW9mZi1ieTogWGlueXUgV2FuZyA8eHl3YW5n
MjAxOEBwa3UuZWR1LmNuPgotLS0KIApUZXN0ZWQgb24gdjcuNC1yYzYgd2l0aCBDT05GSUdfS0FT
QU49eSBhbmQgQ09ORklHX0RFQlVHX09CSkVDVFM9eSBpbiBRRU1VLgpUaGUgdGVzdCBtb2R1bGUg
bW9kZWxzIHRoZSBjbG9jayBnYXRlIGJ5IG1hcmtpbmcgdGhlIGRyaXZlcidzIGlvcmVtYXAoKWVk
CnJlZ2lzdGVyIHdpbmRvdyBub24tcHJlc2VudCB3aGVuIHRoZSBjbG9jayBpcyBkaXNhYmxlZCBh
bmQgcmVzdG9yaW5nIGl0IGFmdGVyCmEgd2lkZW5lZCB3aW5kb3cuICBXaXRob3V0IHRoaXMgcGF0
Y2ggdGhlIHBhZ2UgZmF1bHQgYWJvdmUgYXBwZWFycyBpbiAzIG9mIDMKcnVuczsgd2l0aCBpdCBh
cHBsaWVkIHRoZSBzYW1lIHRyaWdnZXIgcHJvZHVjZXMgbm8gZmF1bHQgKDEgcnVuKS4gIFRoZSBk
cml2ZXIKaXMgdW5tb2RpZmllZC4gIFRoZSB0ZXN0IG1vZHVsZSBhbmQgcmVwcm9kdWNlciBjYW4g
YmUgcHJvdmlkZWQgcHJpdmF0ZWx5LgoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0
L3RpL2FtNjUtY3B0cy5jIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvdGkvYW02NS1jcHRzLmMKLS0t
IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvdGkvYW02NS1jcHRzLmMKKysrIGIvZHJpdmVycy9uZXQv
ZXRoZXJuZXQvdGkvYW02NS1jcHRzLmMKQEAgLTExODYsNiArMTE4Niw3IEBACiB7CiAJcHRwX2Ns
b2NrX3VucmVnaXN0ZXIoY3B0cy0+cHRwX2Nsb2NrKTsKIAlhbTY1X2NwdHNfZGlzYWJsZShjcHRz
KTsKKwlkZXZtX2ZyZWVfaXJxKGNwdHMtPmRldiwgY3B0cy0+aXJxLCBjcHRzKTsKIAljbGtfZGlz
YWJsZV91bnByZXBhcmUoY3B0cy0+cmVmY2xrKTsKIH0KIEVYUE9SVF9TWU1CT0xfR1BMKGFtNjVf
Y3B0c19yZWxlYXNlKTsKCgo=

