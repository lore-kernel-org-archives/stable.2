Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607376;
	b=1+RkOMxpXsNwYIFjkyVJpdI8sIZbWyxncMW2ga2LZ4zuKyYUYo4nNXcY/ilpjlnm01Uj
	 GNJMmxcVbbpnVUWuymAWsRawdbsCOiSVIaIwI21KHtTV3Y8mB1Hvt/Fhhkr/siHXLyBlP
	 Dj/+TVjPRca1aoTviIGVIvU8IqKk/a2dR5zYepUcR7WyPBuURyAm7k9PbyEIAGziW9SpR
	 DXzwll74JPYBFIfB/npzS/BcLjCWTktxf6u05uWm8nEwlkLMsm7fmeeWEyeDB5BrQVaPE
	 6uxo6MzuFGA1NeIFcnvQzlK8gnFNMbIUhtqfnaDRQKpake0uV8RJs5OBvG/l9HoBmtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type;
	bh=hg8kw9U8R5TgtcMW+oBL0pFVDVyHjFc8ukm7ruSj70I=;
	b=JPp/Jm80ExThmuEjI/K28Zc55tJulSi57nekXHmvhO9t0DdXPy/DSMa4PMrX3c1Ie4s9
	 37mjRLhV7rIbBVNa7pvaG54Pr7gPCINJiuD++u7597gdpzlp8CIfuAjUoTw1u9I29OO7e
	 0QNs/UTem+3rOlFD4+wY5eerbjATzwZIbKqB0ABTj4ixKDPLxaZY0+6FZW69CZQ7BSwPi
	 JBsS213Zrn31u8TbgaZa4t7//4X8m9+JfESwijKP2d3qTHxmWNvdIi+SAzuq+M479MVbm
	 PCnBYUBXPa0ELyfyzlksf1g4YqAzIXfYVJZFqZFpeLjrnjJV1/HeN5t9davbRi7S9sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E56ihBeC;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733C0606A33E
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 01:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 733C0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E56ihBeC
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1469403a91.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 17:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607376; x=1797212176; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hg8kw9U8R5TgtcMW+oBL0pFVDVyHjFc8ukm7ruSj70I=;
        b=E56ihBeC+J4L16TB7xWNOXMHnPgc2Vp4H1H5NGIW94x08JcjsGfXxv5aX59x1UfJcZ
         yWi1A1ccqxd/2VfVYsozx1BoNR5cYjxcwJ0QLe2km4TpQZugR/XZQNQ3BzA543cyCCLC
         3IuveedGxZo6anLqYtlTJYCgVjvoW/jgjYdOwGNsHv1RtGDSVsU2QWpOBSFy6voCNh6s
         YMX5WsR0Qnu1i0DTCqr0Zhm5Gk3kx1ADT1pkeNDYEo4PP4vWyhb1BTOknfXli+ZnnK6u
         Zg8hgqen5lFncyC3NaNW9KOw1OvYfdv4fMp1QphkYMDWXN3pi1Wasa+D0Nc0PBYpXnfO
         wDQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607376; x=1797212176;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hg8kw9U8R5TgtcMW+oBL0pFVDVyHjFc8ukm7ruSj70I=;
        b=oV9+7rasETFrANOxXVAPPpwXDmfY48wHL8YGaiaaQkIn5qbO1S9ZAlxz5QcLsxeEUu
         kmfd8AFCSLjcg7BLksuCVecBIdiw++wjVbYk+ejGT5Q3Q8HnRIej666HEAMNCLGP4Ix3
         nrMbG6jgUR3/ULvH2ZOqCgXa93wy5tbLSPsIEuuO7XYqgu/UF6y/3X29ruosU2y3NP52
         yC/XTAYBQx4LhTyk3nL+OQaNtWN+27yrK5c1jx0ikpCkEc+v7SpEY4k2djwyJyfR8o40
         i76H0hP0xXbDEmX+kPbqfDLy97P6mkf3texLZ6oTCvmnO+VkrZXafBnvl41NedxlSBa0
         C1kQ==
X-Gm-Message-State: AB4q+uHc8cuasbbU4AGIWE8NlX+rgKQ/FcJ5tJKNH8XX6qO+CyL2lU1Q
	UkrdLcqRWI6pyhvZSPBeRG9dePX4QtY0X2y+vdvblPHbDFhv6uoLpE0=
X-Gm-Gg: AZFdTZf6yvYbUTdnpaZ7+UPkKPb0zyWtP2xvVP7vLe94WZRXJg4JTfmFduZVIWyWoYR
	fAwG8pckuhJi+Jta264/DhtEPmuKgkt5wCvI9SM4u6PZx64z8zDJbtfG+7e5rIrMFe1BMMtzBng
	V6WthhilDNtWey0oKkB+iSQ4DPIrSJQV7xrI539MnCOYJN07m+sAnZ88tOclew574RrzO0vuy+3
	v5/OsJBKo0XtZ14An656kOgB4RkkaSQPvRFm6HFcVXYsJT66ZgJSsgrsYvZfBGi/AFGgwPGbui8
	STEAz8JN5qLFwCEh6EzlsbZ7YJ5CbInW2i+qGzBWreTGaqjyRx06+jZMg7PmkzQkMEVEFLHBn1r
	XL69m3/CCDkYc/4QPkvkSvX38aekpW57Fn9aqYUnhQf457/BpxdLYsQ/i2JKPbucbjmPyZD+t5s
	FhlRbeA79odwHFmKSESAmAmIRoWEAJR0NMn4lIvvZfPg8LYyfI+LTupNiUxOgxW8pHHS0r3Bz6o
	qcwW1v+Rjb5J/xsbOagxZwWmlwK1RCqZlbEfYQFCqEYtUFeXm1u5nFHfh9Lzb8TgU1tGxRbZhop
	XcmSNG5pW/I8/pfV+fSbi/N4zBcy2YJUvaUK/ok0Qb+gMUaZQuMYc89zafJuEkryu8MHTULTA7z
	GlktbjTagjAysgjXU88UNoq/n05NBzPI=
X-Received: by 2002:a17:90b:5608:b0:3b4:12a9:2d8 with SMTP id 98e67ed59e1d1-3b5e056752emr7514325a91.2.1796607375553;
        Sun, 06 Dec 2026 17:36:15 -0800 (PST)
Received: from [127.0.0.1] (ec2-184-36-114-135.us-west-2.compute.amazonaws.com. [184.36.114.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm19567448a91.4.2026.12.06.17.36.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:15 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: stable@vger.kernel.org
Subject:
 Re: [PATCH] HID: logitech-hidpp: request stable backport of e606d8329be1
Date: Mon, 07 Dec 2026 03:36:14 +0200
Message-ID: <179660737459.37219.11969578786527599502@gmail.com>
In-Reply-To: <2026120711-cozy-catapult-54fb@gregkh>
References:
 <CAH+LAqS-AV_sSM4fFNmHdgnQOKWH3uf80EtcmSukaZ1kyhffaQ@mail.gmail.com>
 <2026120711-cozy-catapult-54fb@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="===============3447980334037688962=="

--===============3447980334037688962==
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Backports for both series are attached, compile-tested against the tips:

- linux-6.6.y 5988c32aec6c (6.6.164): patch applies, hid-logitech-hidpp.o com=
piles clean with W=3D1 on x86_64 defconfig, and the drivers/hid subtree build=
s.
- linux-6.12.y 9d1a0a88d90a (6.12.121): same.

Not boot-tested - there is no HID++ force-feedback hardware here. The hunk is=
 identical to what mainline has carried since April; the only differences in =
these files are the base index line, the hunk offset, and the pre-existing "d=
estoyed" spelling in both series, which the patch keeps so the diff stays one=
 hunk.

Thanks,
Ibrahim Zain

--===============3447980334037688962==
Content-Type: text/x-patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="hidpp-ff-destroy-bounds-linux-6.6.y.patch"
MIME-Version: 1.0

RnJvbSBkZjUxMzgwYTYxMzRlYWI5YzY1NjViNjM2ZmE2NjgwZmI5Mzk4ZWQzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiA9P1VURi04P3E/Rz1DMz1CQ250aGVyPTIwTm9hY2s/PSA8Z25v
YWNrQGdvb2dsZS5jb20+CkRhdGU6IFR1ZSwgMzEgTWFyIDIwMjYgMDc6NDA6NTEgKzAwMDAKU3Vi
amVjdDogW1BBVENIIDYuNi55XSBISUQ6IGxvZ2l0ZWNoLWhpZHBwOiBDaGVjayBib3VuZHMgd2hl
biBkZWxldGluZwogZm9yY2UtZmVlZGJhY2sgZWZmZWN0cwpNSU1FLVZlcnNpb246IDEuMApDb250
ZW50LVR5cGU6IHRleHQvcGxhaW47IGNoYXJzZXQ9VVRGLTgKQ29udGVudC1UcmFuc2Zlci1FbmNv
ZGluZzogOGJpdAoKY29tbWl0IGU2MDZkODMyOWJlMWUxOWI3ZWIzZTBjNmM3MmE3M2NiYmIyNWFl
M2QgdXBzdHJlYW0uCgpXaXRob3V0IHRoaXMgYm91bmRzIGNoZWNrLCB0aGlzIG1pZ2h0IG90aGVy
d2lzZSBvdmVyd3JpdGUgaW5kZXggLTEuCgpUcmlnZ2VyaW5nIHRoaXMgY29uZGl0aW9uIHJlcXVp
cmVzIGFjdGlvbiBib3RoIGZyb20gdGhlIFVTQiBkZXZpY2UgYW5kIGZyb20KdXNlcnNwYWNlLCB3
aGljaCByZWR1Y2VzIHRoZSBzY2VuYXJpb3MgaW4gd2hpY2ggaXQgY2FuIGJlIGV4cGxvaXRlZC4K
CkNjOiBMZWUgSm9uZXMgPGxlZUBrZXJuZWwub3JnPgpTaWduZWQtb2ZmLWJ5OiBHw7xudGhlciBO
b2FjayA8Z25vYWNrQGdvb2dsZS5jb20+ClJldmlld2VkLWJ5OiBMZWUgSm9uZXMgPGxlZUBrZXJu
ZWwub3JnPgpTaWduZWQtb2ZmLWJ5OiBKaXJpIEtvc2luYSA8amtvc2luYUBzdXNlLmNvbT4KU2ln
bmVkLW9mZi1ieTogSWJyYWhpbSBaYWluIDx6ZXJveGphY2tzQGdtYWlsLmNvbT4KLS0tCiBkcml2
ZXJzL2hpZC9oaWQtbG9naXRlY2gtaGlkcHAuYyB8IDE1ICsrKysrKysrKy0tLS0tLQogMSBmaWxl
IGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9k
cml2ZXJzL2hpZC9oaWQtbG9naXRlY2gtaGlkcHAuYyBiL2RyaXZlcnMvaGlkL2hpZC1sb2dpdGVj
aC1oaWRwcC5jCmluZGV4IGViMzA2NmMuLjQzNDRiNjggMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvaGlk
L2hpZC1sb2dpdGVjaC1oaWRwcC5jCisrKyBiL2RyaXZlcnMvaGlkL2hpZC1sb2dpdGVjaC1oaWRw
cC5jCkBAIC0yNTMwLDEyICsyNTMwLDE1IEBAIHN0YXRpYyB2b2lkIGhpZHBwX2ZmX3dvcmtfaGFu
ZGxlcihzdHJ1Y3Qgd29ya19zdHJ1Y3QgKncpCiAJCX0KIAkJYnJlYWs7CiAJY2FzZSBISURQUF9G
Rl9ERVNUUk9ZX0VGRkVDVDoKLQkJaWYgKHdkLT5lZmZlY3RfaWQgPj0gMCkKLQkJCS8qIHJlZ3Vs
YXIgZWZmZWN0IGRlc3Ryb3llZCAqLwotCQkJZGF0YS0+ZWZmZWN0X2lkc1t3ZC0+cGFyYW1zWzBd
LTFdID0gLTE7Ci0JCWVsc2UgaWYgKHdkLT5lZmZlY3RfaWQgPj0gSElEUFBfRkZfRUZGRUNUSURf
QVVUT0NFTlRFUikKLQkJCS8qIGF1dG9jZW50ZXIgc3ByaW5nIGRlc3RveWVkICovCi0JCQlkYXRh
LT5zbG90X2F1dG9jZW50ZXIgPSAwOworCQlzbG90ID0gd2QtPnBhcmFtc1swXTsKKwkJaWYgKHNs
b3QgPiAwICYmIHNsb3QgPD0gZGF0YS0+bnVtX2VmZmVjdHMpIHsKKwkJCWlmICh3ZC0+ZWZmZWN0
X2lkID49IDApCisJCQkJLyogcmVndWxhciBlZmZlY3QgZGVzdHJveWVkICovCisJCQkJZGF0YS0+
ZWZmZWN0X2lkc1tzbG90LTFdID0gLTE7CisJCQllbHNlIGlmICh3ZC0+ZWZmZWN0X2lkID49IEhJ
RFBQX0ZGX0VGRkVDVElEX0FVVE9DRU5URVIpCisJCQkJLyogYXV0b2NlbnRlciBzcHJpbmcgZGVz
dG95ZWQgKi8KKwkJCQlkYXRhLT5zbG90X2F1dG9jZW50ZXIgPSAwOworCQl9CiAJCWJyZWFrOwog
CWNhc2UgSElEUFBfRkZfU0VUX0dMT0JBTF9HQUlOUzoKIAkJZGF0YS0+Z2FpbiA9ICh3ZC0+cGFy
YW1zWzBdIDw8IDgpICsgd2QtPnBhcmFtc1sxXTsKLS0gCjIuMzQuMQoK

--===============3447980334037688962==
Content-Type: text/x-patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="hidpp-ff-destroy-bounds-linux-6.12.y.patch"
MIME-Version: 1.0

RnJvbSBhYjE5NGNjZWQyYTEzNDliNjdlMWM1MTMwMDUyOTMwMmQzMzEwYmRmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiA9P1VURi04P3E/Rz1DMz1CQ250aGVyPTIwTm9hY2s/PSA8Z25v
YWNrQGdvb2dsZS5jb20+CkRhdGU6IFR1ZSwgMzEgTWFyIDIwMjYgMDc6NDA6NTEgKzAwMDAKU3Vi
amVjdDogW1BBVENIIDYuMTIueV0gSElEOiBsb2dpdGVjaC1oaWRwcDogQ2hlY2sgYm91bmRzIHdo
ZW4gZGVsZXRpbmcKIGZvcmNlLWZlZWRiYWNrIGVmZmVjdHMKTUlNRS1WZXJzaW9uOiAxLjAKQ29u
dGVudC1UeXBlOiB0ZXh0L3BsYWluOyBjaGFyc2V0PVVURi04CkNvbnRlbnQtVHJhbnNmZXItRW5j
b2Rpbmc6IDhiaXQKCmNvbW1pdCBlNjA2ZDgzMjliZTFlMTliN2ViM2UwYzZjNzJhNzNjYmJiMjVh
ZTNkIHVwc3RyZWFtLgoKV2l0aG91dCB0aGlzIGJvdW5kcyBjaGVjaywgdGhpcyBtaWdodCBvdGhl
cndpc2Ugb3ZlcndyaXRlIGluZGV4IC0xLgoKVHJpZ2dlcmluZyB0aGlzIGNvbmRpdGlvbiByZXF1
aXJlcyBhY3Rpb24gYm90aCBmcm9tIHRoZSBVU0IgZGV2aWNlIGFuZCBmcm9tCnVzZXJzcGFjZSwg
d2hpY2ggcmVkdWNlcyB0aGUgc2NlbmFyaW9zIGluIHdoaWNoIGl0IGNhbiBiZSBleHBsb2l0ZWQu
CgpDYzogTGVlIEpvbmVzIDxsZWVAa2VybmVsLm9yZz4KU2lnbmVkLW9mZi1ieTogR8O8bnRoZXIg
Tm9hY2sgPGdub2Fja0Bnb29nbGUuY29tPgpSZXZpZXdlZC1ieTogTGVlIEpvbmVzIDxsZWVAa2Vy
bmVsLm9yZz4KU2lnbmVkLW9mZi1ieTogSmlyaSBLb3NpbmEgPGprb3NpbmFAc3VzZS5jb20+ClNp
Z25lZC1vZmYtYnk6IElicmFoaW0gWmFpbiA8emVyb3hqYWNrc0BnbWFpbC5jb20+Ci0tLQogZHJp
dmVycy9oaWQvaGlkLWxvZ2l0ZWNoLWhpZHBwLmMgfCAxNSArKysrKysrKystLS0tLS0KIDEgZmls
ZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9oaWQvaGlkLWxvZ2l0ZWNoLWhpZHBwLmMgYi9kcml2ZXJzL2hpZC9oaWQtbG9naXRl
Y2gtaGlkcHAuYwppbmRleCA0MWRhYTQyLi45YWY3MmFkIDEwMDY0NAotLS0gYS9kcml2ZXJzL2hp
ZC9oaWQtbG9naXRlY2gtaGlkcHAuYworKysgYi9kcml2ZXJzL2hpZC9oaWQtbG9naXRlY2gtaGlk
cHAuYwpAQCAtMjUyOSwxMiArMjUyOSwxNSBAQCBzdGF0aWMgdm9pZCBoaWRwcF9mZl93b3JrX2hh
bmRsZXIoc3RydWN0IHdvcmtfc3RydWN0ICp3KQogCQl9CiAJCWJyZWFrOwogCWNhc2UgSElEUFBf
RkZfREVTVFJPWV9FRkZFQ1Q6Ci0JCWlmICh3ZC0+ZWZmZWN0X2lkID49IDApCi0JCQkvKiByZWd1
bGFyIGVmZmVjdCBkZXN0cm95ZWQgKi8KLQkJCWRhdGEtPmVmZmVjdF9pZHNbd2QtPnBhcmFtc1sw
XS0xXSA9IC0xOwotCQllbHNlIGlmICh3ZC0+ZWZmZWN0X2lkID49IEhJRFBQX0ZGX0VGRkVDVElE
X0FVVE9DRU5URVIpCi0JCQkvKiBhdXRvY2VudGVyIHNwcmluZyBkZXN0b3llZCAqLwotCQkJZGF0
YS0+c2xvdF9hdXRvY2VudGVyID0gMDsKKwkJc2xvdCA9IHdkLT5wYXJhbXNbMF07CisJCWlmIChz
bG90ID4gMCAmJiBzbG90IDw9IGRhdGEtPm51bV9lZmZlY3RzKSB7CisJCQlpZiAod2QtPmVmZmVj
dF9pZCA+PSAwKQorCQkJCS8qIHJlZ3VsYXIgZWZmZWN0IGRlc3Ryb3llZCAqLworCQkJCWRhdGEt
PmVmZmVjdF9pZHNbc2xvdC0xXSA9IC0xOworCQkJZWxzZSBpZiAod2QtPmVmZmVjdF9pZCA+PSBI
SURQUF9GRl9FRkZFQ1RJRF9BVVRPQ0VOVEVSKQorCQkJCS8qIGF1dG9jZW50ZXIgc3ByaW5nIGRl
c3RveWVkICovCisJCQkJZGF0YS0+c2xvdF9hdXRvY2VudGVyID0gMDsKKwkJfQogCQlicmVhazsK
IAljYXNlIEhJRFBQX0ZGX1NFVF9HTE9CQUxfR0FJTlM6CiAJCWRhdGEtPmdhaW4gPSAod2QtPnBh
cmFtc1swXSA8PCA4KSArIHdkLT5wYXJhbXNbMV07Ci0tIAoyLjM0LjEKCg==

--===============3447980334037688962==--
