Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.105.129.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081841;
	b=gb7fSR9Ccv93xL3XOwEczxpPdDTeDklb7ClWymFgdZtyYFlz1YjKKcUW/ijXo9HrO6eV
	 iLMH0FE6sCyN+p/A4epc9hojIEuQhJRK5WHPBn7364ZUwL3qswyvC12dWa+UKiZUwBtLH
	 w6byHOvDJOScgEL0jPdHqvnNaCP/hlI8Ygv5MZudE5AcZs468sGK7XOh/boC6Ju/WgCTB
	 0UWzyJ3PKpSoGd1uaO545kIt5T/Oujej+ix7GEi1UusSsZFhCZHnTh/sHziz1NWoKUide
	 d0INFZo4iw4cG29b6PCdxQ3Sd4j6JWkN8VexFu97LVgdzwCWxZWqCK32LlCm3pxoLrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:
	 X-CM-CTRLMSGS:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=l2Q/r4PaAzcAyjwxtANwPmz9lGH4UbFv1iVsOPqfCp4=;
	b=QGf27va3qgCcXzwrpBsVfE7B6J1+mKOvHxNcATy7y8JaDmrT1ACX+kCtZndZqJB4J3uQ
	 UBItF1jn3k+1k+tjhKKKaIHVn8oa4S7ndiD9QtanytM7GoHGN/iNKUvDytu9GAaDNtpt6
	 2zXepQvYlBbjbFIfLbLvE9TjCHplTA1BBpE3vsb1hqv2YJg1uNNHWD3d+O0ajmPCdNti6
	 uy/VxK36HBd/Vdvs6Nu5y+RP1/eaCsbAqr3VfnGASSKrIH8RmraQnyDydvYTHcMo2OZ12
	 WkS3SqSPhhebZGK8v+PXTkYaKVNdNnuyehm9zLNOzORZQGXxoooH4eOs+2+msVXZDiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pku.edu.cn;
	spf=pass smtp.mailfrom=pku.edu.cn;
	dkim=pass header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=k1zIvoMR;
	arc=none smtp.remote-ip=162.105.129.180
Received: from pku.edu.cn (mx17.pku.edu.cn [162.105.129.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880EF606A31A;
	Sat, 12 Dec 2026 13:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 880EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=pku.edu.cn header.i=@pku.edu.cn header.a=rsa-sha256 header.s=dkim header.b=k1zIvoMR
Received: from pku.edu.cn (unknown [120.244.216.120])
	by mtasvr (Coremail) with SMTP id _____7DwwzbiSh1rJNoCAA--.7956S3;
	Sat, 12 Dec 2026 21:23:47 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=pku.edu.cn; s=dkim; h=Received:Date:From:To:Cc:Subject:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID;
	bh=l2Q/r4PaAzcAyjwxtANwPmz9lGH4UbFv1iVsOPqfCp4=; b=k1zIvoMRxfI5x
	GNjTNyLlKYsfD4jZ5aeaz3o4CA7SJxpJkQwiX5Xl1pD5klCZxhCD32qKw5tlHg8Y
	eYTjQo8BA1OcX10jKmnFfXPlyMZ3CP0vvpbcba80gYkpxxtv4ZpRXnpHYxzYc3Vl
	ShyJIGnrtfcIn51jEs20T2byrG5y+c=
Received: from xywang2018$pku.edu.cn ( [120.244.216.120] ) by
 ajax-webmail-front01 (Coremail) ; Sat, 12 Dec 2026 21:22:32 +0800
 (GMT+08:00)
Date: Sat, 12 Dec 2026 21:22:32 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Xinyu Wang" <xywang2018@pku.edu.cn>
To: "Laurent Pinchart" <laurent.pinchart@ideasonboard.com>,
	"Mauro Carvalho Chehab" <mchehab@kernel.org>,
	"Michal Simek" <michal.simek@amd.com>, linux-media@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	yuanfuxie@stu.pku.edu.cn
Subject: [PATCH] media: xilinx-csi2rxss: free the IRQ before disabling the
 clocks
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2026.1-cmXT5 build
 20260918(16c4a0c3) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-1ea67e80-64e4-49d5-bd9f-3beeae24b9f2-pku.edu.cn
X-CM-CTRLMSGS: =?B?b94MnTiH6nJ5xwDR7hwMki1N8jM=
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
Message-ID: <34f7f447.412c7.1a26a6b61e3.Coremail.xywang2018@pku.edu.cn>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:5oFpogDHCzGYSh1rGH5wAQ--.19083W
X-CM-SenderInfo: ystqiiirqxkio6sn3hxhgxhubq/1tbiAgETEmsdBioBigABsS
X-CM-DELIVERINFO: =?B?bZWJCKaAH6dYjNjDbLdWX9VB7tuq1FdBLAfzgqlswLboOekkiQzWkXxQs/ykEse+A/
	76NGDB1V+/qPNYJIXrEi074szVc033urnVgbmqzJCp6nSvqvXKQoGbkfjOJc6MaNjrWdOG
	JQUmopxlvgyEn9KmyXP8WMHUgdJ1+3flNh2sdgByNbKt/XZzeZOgArlAVuvbaw==
X-Coremail-Antispam: 1Uk129KBj93XoW7Kw4DAFW5ZFWrtw4DuFWrCrX_yoW5JFyxpF
	W7Wa4qyrWUGF40gF4xAw12kF98AayftF47Jr9rWF98Zws8Kr45tryrua4kAF9rX34ru3Wj
	yF15trW5AFWUuFcCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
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
	14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxAIcVC0I7IYx2IY67AKxVWUCVW8Jw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UMVCEFc
	xC0VAYjxAxZFUvcSsGvfC2KfnxnUUI43ZEXa7IU8tUU5UUUUU==

eGNzaTJyeHNzX3JlbW92ZSgpIGRpc2FibGVzIHRoZSBjbG9ja3Mgd2hpbGUgdGhlIHRocmVhZGVk
IGludGVycnVwdCByZXF1ZXN0ZWQKYnkgZGV2bV9yZXF1ZXN0X3RocmVhZGVkX2lycSgpIGluIHhj
c2kycnhzc19wcm9iZSgpIGlzIHN0aWxsIGluc3RhbGxlZC4gIFRoZQpkZXZyZXMgYWN0aW9uIHJ1
bnMgb25seSBhZnRlciByZW1vdmUoKSByZXR1cm5zOyBhbiBpbnRlcnJ1cHQgaW4gdGhhdCB3aW5k
b3cKcnVucyB4Y3NpMnJ4c3NfaXJxX2hhbmRsZXIoKSB3aXRoIHRoZSByZWdpc3RlciB3aW5kb3cg
Z2F0ZWQuICBUaGUgaGFuZGxlciBhbHNvCnJ1bnMgYWZ0ZXIgbXV0ZXhfZGVzdHJveSgpIG9uIHRo
ZSBzYW1lIHBhdGguCgpPbiBhIHJlYWwgU29DIHRoZSBnYXRlZCBibG9jayBhYm9ydHMgdGhlIGFj
Y2Vzcy4gIEluIHRoZSB0ZXN0IGVudmlyb25tZW50IHRoZQpjbG9jayBnYXRlIGlzIG1vZGVsbGVk
IGJ5IG1ha2luZyB0aGUgZHJpdmVyJ3MgaW9yZW1hcCgpZWQgcmVnaXN0ZXIgd2luZG93Cm5vbi1w
cmVzZW50IHdoaWxlIHRoZSBjbG9jayBpcyBkaXNhYmxlZDsgdGhlIGFjY2VzcyB0aGVuIGZhdWx0
cyBpbiB0aGUgZHJpdmVyOgoKICBCVUc6IHVuYWJsZSB0byBoYW5kbGUgcGFnZSBmYXVsdCBmb3Ig
YWRkcmVzczogZmZmZmM5MDAwMDE4ZDAyNAogICNQRjogc3VwZXJ2aXNvciByZWFkIGFjY2VzcyBp
biBrZXJuZWwgbW9kZQogICNQRjogZXJyb3JfY29kZSgweDAwMDApIC0gbm90LXByZXNlbnQgcGFn
ZQogIE9vcHM6IE9vcHM6IDAwMDAgWyMxXSBTTVAgS0FTQU4gTk9QVEkKICBSSVA6IDAwMTA6aW9y
ZWFkMzIrMHgzMi8weDYwCiAgQ2FsbCBUcmFjZToKICAgPFRBU0s+CiAgIHhjc2kycnhzc19pcnFf
aGFuZGxlcisweDc0LzB4NTIwIFt4aWxpbnhfY3NpMnJ4c3NdCiAgID8gX19wZnhfeGNzaTJyeHNz
X2lycV9oYW5kbGVyKzB4MTAvMHgxMCBbeGlsaW54X2NzaTJyeHNzXQogICBpcnFfdGhyZWFkX2Zu
KzB4ODYvMHgxNTAKICAgaXJxX3RocmVhZCsweDJkYS8weDU4MAogICA/IF9fcGZ4X2lycV90aHJl
YWRfZm4rMHgxMC8weDEwCiAgID8gX19wZnhfaXJxX3RocmVhZCsweDEwLzB4MTAKCkZyZWUgdGhl
IGludGVycnVwdCBiZWZvcmUgdGhlIGNsb2NrIGlzIGRpc2FibGVkLCBzbyB0aGUgaGFuZGxlciBj
YW5ub3QgcnVuIG9uY2UKdGhlIHJlZ2lzdGVyIHdpbmRvdyBpcyBnYXRlZC4KCkZpeGVzOiA5OTNi
ZmQxNGQyMDAgKCJtZWRpYTogeGlsaW54LWNzaTJyeHNzOiBDb252ZXJ0IHRvIHBsYXRmb3JtIHJl
bW92ZSBjYWxsYmFjayIpCkNjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnClJlcG9ydGVkLWJ5OiBZ
dWFuZnUgWGllIDx5dWFuZnV4aWVAc3R1LnBrdS5lZHUuY24+ClNpZ25lZC1vZmYtYnk6IFhpbnl1
IFdhbmcgPHh5d2FuZzIwMThAcGt1LmVkdS5jbj4KLS0tCiAKVGVzdGVkIG9uIHY3LjQtcmM2IHdp
dGggQ09ORklHX0tBU0FOPXkgYW5kIENPTkZJR19ERUJVR19PQkpFQ1RTPXkgaW4gUUVNVS4KVGhl
IHRlc3QgbW9kdWxlIG1vZGVscyB0aGUgY2xvY2sgZ2F0ZSBieSBtYXJraW5nIHRoZSBkcml2ZXIn
cyBpb3JlbWFwKCllZApyZWdpc3RlciB3aW5kb3cgbm9uLXByZXNlbnQgd2hlbiB0aGUgY2xvY2sg
aXMgZGlzYWJsZWQgYW5kIHJlc3RvcmluZyBpdCBhZnRlcgphIHdpZGVuZWQgd2luZG93LiAgV2l0
aG91dCB0aGlzIHBhdGNoIHRoZSBwYWdlIGZhdWx0IGFib3ZlIGFwcGVhcnMgaW4gMyBvZiAzCnJ1
bnM7IHdpdGggaXQgYXBwbGllZCB0aGUgc2FtZSB0cmlnZ2VyIHByb2R1Y2VzIG5vIGZhdWx0ICgx
IHJ1bikuICBUaGUgZHJpdmVyCmlzIHVubW9kaWZpZWQuICBUaGUgdGVzdCBtb2R1bGUgYW5kIHJl
cHJvZHVjZXIgY2FuIGJlIHByb3ZpZGVkIHByaXZhdGVseS4KCmRpZmYgLS1naXQgYS9kcml2ZXJz
L21lZGlhL3BsYXRmb3JtL3hpbGlueC94aWxpbngtY3NpMnJ4c3MuYyBiL2RyaXZlcnMvbWVkaWEv
cGxhdGZvcm0veGlsaW54L3hpbGlueC1jc2kycnhzcy5jCi0tLSBhL2RyaXZlcnMvbWVkaWEvcGxh
dGZvcm0veGlsaW54L3hpbGlueC1jc2kycnhzcy5jCisrKyBiL2RyaXZlcnMvbWVkaWEvcGxhdGZv
cm0veGlsaW54L3hpbGlueC1jc2kycnhzcy5jCkBAIC0xMDEwLDYgKzEwMTAsOCBAQAogCXN0cnVj
dCB2NGwyX3N1YmRldiAqc3ViZGV2ID0gJnhjc2kycnhzcy0+c3ViZGV2OwogCWludCBudW1fY2xr
cyA9IEFSUkFZX1NJWkUoeGNzaTJyeHNzX2Nsa3MpOwogCisJZGV2bV9mcmVlX2lycSgmcGRldi0+
ZGV2LCBwbGF0Zm9ybV9nZXRfaXJxKHBkZXYsIDApLCB4Y3NpMnJ4c3MpOworCiAJdjRsMl9hc3lu
Y191bnJlZ2lzdGVyX3N1YmRldihzdWJkZXYpOwogCW1lZGlhX2VudGl0eV9jbGVhbnVwKCZzdWJk
ZXYtPmVudGl0eSk7CiAJbXV0ZXhfZGVzdHJveSgmeGNzaTJyeHNzLT5sb2NrKTsKCgo=

