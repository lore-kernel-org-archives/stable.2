Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262416;
	b=J6Jtyf9Tjeuv8Ss+MVnvzV+fC6YPDhjpBiG1TD/WiMuXuVkjMsB3NbxhcSHeGnNU/jdm
	 yrG0DMvadIX8wbRn5Bs1oI285oVVOwmOgh5WqZS+EJIzQ0WtlkF8qLKEh8s+wiGJJWjAS
	 R48BWRiPMcWpQ/jz7kwq+Q5EQhFK6/41B6S+X+BJDnVWXFz74QGH+wtQdJSU56PPxJ209
	 QEYkVfSygiIqngH64kWUQWgLzxwRL7FC5l/Ju99hREQwraQ8VVkUpUrSjW2jSfuaFRrZE
	 PvveTiqM6X/PFyIJkCbK3QFLiMidb4bTvsxPsC+22IrWRdnoCwdLeoMUDNsLzITw0jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262416;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:Disposition-Notification-To:In-Reply-To:References:X-NTES-SC:
	 Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=l2jEkbY5M333tI92RZ+UyyCHWza0tSh/MRDtgZxEDHo=;
	b=xH8XagS4Olugh1PvPTAOUXRBlN0rP/WmjFGab8Hb6973wcLY5ImCMb/ZvXQJ5gnoY+FO
	 1+TluiyQoGe7MpbqGYqFD9mxTH8DIEYNV9zPxEJZVU8hXTEJCa05skQW0cPYgmn9sz6Ty
	 8m5rKPekW4E3BlsmTryJtqXNMQBAxwAbjdozWB/dK/K8Kgfa3CotNomY8xCdwOhUulELI
	 LPSzNw1zvd/0ITwf/aEKBdddEmVOskEbUx/DIOYQG58G7yKfhTtaBIL04z9s234Jgm+1k
	 +40JLzKZZPwEqBOT3+SmcYrgzjNJK/g4FEof8nGDiWmeAr2dDjR/M8eXrn88x/GJ2Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CupcHkOX;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1B3606A322;
	Thu,  3 Dec 2026 01:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C1B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CupcHkOX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=l2jEkbY5M333tI92RZ+UyyCHWza0tSh/MRDtgZxEDHo=; b=C
	upcHkOXQLUQt/QrXiey4dej1Vc5R27UewnXpkPsWyh05fltGp5r/mTGDPYVLwvxH
	w9POIdoxR2SJaPcMKX1ODk5GPc4m099wDYSch732o424dg8HiFkmjxy+1kRQR0p9
	sqy13n2r87RBwjSD9+Xrt3VRGXKbGibM6Mu7TBb4Vg=
Date: Thu, 3 Dec 2026 09:46:24 +0800 (CST)
From: "Ju Nan" <junan76@163.com>
To: "Lee Jones" <lee@kernel.org>
Cc: "Antonio Borneo" <antonio.borneo@foss.st.com>,
	"Linus Walleij" <linusw@kernel.org>,
	"Maxime Coquelin" <mcoquelin.stm32@gmail.com>,
	"Alexandre Torgue" <alexandre.torgue@foss.st.com>,
	linux-gpio@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re:[PATCH 11/12] pinctrl: stm32: Protect irqmux restore with
 hwspinlock during resume
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <f5e091f326df21947e11a6c41b4f7544a461a16f.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
 <f5e091f326df21947e11a6c41b4f7544a461a16f.1796203691.git.lee@kernel.org>
X-NTES-SC: AL_Qu2SBP6dvUsj4iiebekamk0bg+49W8Gzs/gu2YZSc+4EhCfq8yEGWEVcAGr46+CAEhyUujy8fhFW+sFdW6VlHShcatYt6UF788qLDG+5CA==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <5b7dec9d.16c0.1a23994d4ed.Coremail.junan76@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:aSgvCgD3NxzwyRBr4Mt4AA--.687W
X-CM-SenderInfo: pmxqt0ixw6il2tof0z/xtbC0xCNP2sQyfChWQAA3L
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CgoKCgoKCgoKCgoKCgoKCgpBdCAyMDI2LTEyLTAyIDE3OjMwOjA1LCAiTGVlIEpvbmVzIiA8bGVl
QGtlcm5lbC5vcmc+IHdyb3RlOgo+Rm91ciBJUlEgbGluZXMgc2hhcmUgZWFjaCAzMi1iaXQgRVhU
SSBtdXggcmVnaXN0ZXIgaW4gU1lTQ0ZHLCBhbmQgb24KPmhldGVyb2dlbmVvdXMgbXVsdGktY29y
ZSBTb0NzIChzdWNoIGFzIFNUTTMyTVAxKSB0aG9zZSByZWdpc3RlcnMgYXJlCj5zaGFyZWQgd2l0
aCBhIHJlbW90ZSBjb3Byb2Nlc3Nvci4gIFdoaWxlIHN0bTMyX2dwaW9fZG9tYWluX2FsbG9jKCkK
PnNlcmlhbGlzZXMgcmVnbWFwX2ZpZWxkX3dyaXRlKHBjdGwtPmlycW11eFsuLi5dKSB3aXRoIGJv
dGgKPnBjdGwtPmlycW11eF9sb2NrIGFuZCBwY3RsLT5od2xvY2ssIHN0bTMyX3BpbmN0cmxfcmVz
dG9yZV9ncGlvX3JlZ3MoKQo+dXBkYXRlcyBwY3RsLT5pcnFtdXhbb2Zmc2V0XSBkdXJpbmcgcmVz
dW1lIHdpdGhvdXQgYWNxdWlyaW5nIGVpdGhlcgo+bG9jaywgcmlza2luZyBhIHJlYWQtbW9kaWZ5
LXdyaXRlIHJhY2Ugd2l0aCB0aGUgY29wcm9jZXNzb3IuCj4KPkFjcXVpcmUgcGN0bC0+aXJxbXV4
X2xvY2sgYW5kIHBjdGwtPmh3bG9jayBhcm91bmQgdGhlIGlycW11eCByZWdpc3Rlcgo+cmVzdG9y
ZSBpbiBzdG0zMl9waW5jdHJsX3Jlc3RvcmVfZ3Bpb19yZWdzKCkuCj4KPkZpeGVzOiBlMmYzY2Yx
OGMzZTIgKCJwaW5jdHJsOiBzdG0zMjogYWRkIHN1c3BlbmQvcmVzdW1lIG1hbmFnZW1lbnQiKQo+
Q2xvc2VzOiBodHRwczovL3Nhc2hpa28uZGV2LyMvYnVnL2xpbnV4LWY0MjhhMjVlLTM0MmQtNGU4
MS1iZGJhLTA5NDhjZmY2YzIyZAo+Q2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPlNpZ25lZC1v
ZmYtYnk6IExlZSBKb25lcyA8bGVlQGtlcm5lbC5vcmc+Cj4tLS0KPiBkcml2ZXJzL3BpbmN0cmwv
c3RtMzIvcGluY3RybC1zdG0zMi5jIHwgMjAgKysrKysrKysrKysrKysrKysrKy0KPiAxIGZpbGUg
Y2hhbmdlZCwgMTkgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Cj5kaWZmIC0tZ2l0IGEv
ZHJpdmVycy9waW5jdHJsL3N0bTMyL3BpbmN0cmwtc3RtMzIuYyBiL2RyaXZlcnMvcGluY3RybC9z
dG0zMi9waW5jdHJsLXN0bTMyLmMKPmluZGV4IDAxYzhhNjQ2ZDlhMC4uODk3ZGE1ZmFmYWY0IDEw
MDY0NAo+LS0tIGEvZHJpdmVycy9waW5jdHJsL3N0bTMyL3BpbmN0cmwtc3RtMzIuYwo+KysrIGIv
ZHJpdmVycy9waW5jdHJsL3N0bTMyL3BpbmN0cmwtc3RtMzIuYwo+QEAgLTIwOTQsOSArMjA5NCwy
NyBAQCBzdGF0aWMgaW50IF9fbWF5YmVfdW51c2VkIHN0bTMyX3BpbmN0cmxfcmVzdG9yZV9ncGlv
X3JlZ3MoCj4gCQkJcmV0dXJuIHJldDsKPiAJfQo+IAo+LQlpZiAocGluX2lzX2lycSkKPisJaWYg
KHBpbl9pc19pcnEpIHsKPisJCXVuc2lnbmVkIGxvbmcgZmxhZ3M7Cj4rCj4rCQlzcGluX2xvY2tf
aXJxc2F2ZSgmcGN0bC0+aXJxbXV4X2xvY2ssIGZsYWdzKTsKPisJCWlmIChwY3RsLT5od2xvY2sp
IHsKPisJCQlyZXQgPSBod3NwaW5fbG9ja190aW1lb3V0X2luX2F0b21pYyhwY3RsLT5od2xvY2ss
Cj4rCQkJCQkJCSAgICBIV1NQTkxDS19USU1FT1VUX01TKTsKPisJCQlpZiAocmV0KSB7Cj4rCQkJ
CWRldl9lcnIocGN0bC0+ZGV2LCAiQ2FuJ3QgZ2V0IGh3c3BpbmxvY2tcbiIpOwo+KwkJCQlzcGlu
X3VubG9ja19pcnFyZXN0b3JlKCZwY3RsLT5pcnFtdXhfbG9jaywgZmxhZ3MpOwo+KwkJCQlyZXR1
cm4gcmV0Owo+KwkJCX0KPisJCX0KPisKPiAJCXJlZ21hcF9maWVsZF93cml0ZShwY3RsLT5pcnFt
dXhbb2Zmc2V0XSwgYmFuay0+YmFua19pb3BvcnRfbnIpOwo+IAo+KwkJaWYgKHBjdGwtPmh3bG9j
aykKPisJCQlod3NwaW5fdW5sb2NrX2luX2F0b21pYyhwY3RsLT5od2xvY2spOwo+KwkJc3Bpbl91
bmxvY2tfaXJxcmVzdG9yZSgmcGN0bC0+aXJxbXV4X2xvY2ssIGZsYWdzKTsKPisJfQo+Kwo+IAly
ZXR1cm4gMDsKPiB9Cj4gCj4tLSAKPjIuNTYuMS45MTEuZzg4M2Q4YmNiMjAtZ29vZwoKSGkgTGVl
LAoKQ2FuIHdlIGRvIHRoaXMgd2l0aG91dCBob2xkaW5nIGAmcGN0bC0+aXJxbXV4X2xvY2tgID8g
c2luY2UgYHBjdGwtPmlycW11eF9tYXBgIGlzIG5vdCB0b3VjaGVkLgoKUmV2aWV3ZWQtYnk6IEp1
IE5hbiA8anVuYW43NkAxNjMuY29tPgoKVGhhbmtzLApKdSBOYW4KCg==
