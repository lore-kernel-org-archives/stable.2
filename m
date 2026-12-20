Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786386;
	b=nbzRxGtz4z3bOl1/5i8xYo2muAd804mC9HKKuGInIUZ4HB0KyZGchz3LWNgt6y03Y9gv
	 GV3JtJ44owZl3YwatqgHVYmq8j9PMJkOjMg4bjyK2/b93WLQHU7LRYsAHatXJdj3NBzOS
	 mdSEsnVGWQ3WichlWCscBUyZi5Z3cNTZS/9iMEsnufnYpVXK0DLqZ/3LecgIsZuLQ/QQl
	 teRj9+VadBZLvWljjT2UiziABkZv440exsgyZh+qK5XGdPgUFfVObq184h2skLl5Hc2B0
	 kF1M4JdAawEmE+zKh9oH/b+4rdTw2eNXtBERjIKcRc6LNSnBl7s87GbDSfHe3XCgSSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786386;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type;
	bh=4ut3DoBGo5qjpd5CZK51AUnIc/ZwfWMhCssyGFFeMBE=;
	b=WIiUvw6s7hDoEd5GHG9wzzIRGj38jDlC2a98NrUoLCLvDNv0ySI8MAk5gqZADgurNu+P
	 kBZfu49H6JQuA2RHDP3g8byavZ4iA7IA7XIWXNCySYWVR+pqRBC/s21ZYw8/0y5kpKSS6
	 Q3WXNXzFGJM3/94XHuUeGNOn9pLoR98AkdwwACnS9tcYfAUIwYm1aM6Yr7D1lz70VvJAd
	 YuOaCji2qt8cL2VWZpeMB+tfUlulPqgLS5BZ9xnUIwBrvDsIVLlIZt3IqI7wXxUj7QHNR
	 sJcQ649i2ms6QuYqBS2VL6K8M07TqXXLBMzBsexcmfteYL8WY8tCQCh/CPH261ND+dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=qbrj3+HW;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F13606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=qbrj3+HW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797786383; x=1798045583;
	bh=4ut3DoBGo5qjpd5CZK51AUnIc/ZwfWMhCssyGFFeMBE=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=qbrj3+HWLXI4kpsHGdF3PA+5YMFBKL/3qrERxH+X8TOFZbK6QCbXCNvp//C5UhEa3
	 ZXoO7Y2ei4G7iXrHzDnbYF4e6Ko5AKYwF40HLX1E+OYLXiAureX/QSHPbhV7RgcvBZ
	 CJWMP8tFHB4SowA0R4vtyADHQKfS2555/msFXdhq4gF2tplVpLh3j/LnQ9XFoQ/Ln5
	 i5QeHXlOEx4X5J/ucXBQqDpyW6d9CbWarLiy5nGEKQ2UXzraMsoiYnD+DIKPrrrGyH
	 O4xQPPnuBDzfGCI/gUevp18Hio2Z8R8CqNg6Z67UyCQVhrKX6Lb5ny1bSVV9zi+sOH
	 mMj4EhDDMjUJQ==
Date: Sun, 20 Dec 2026 17:06:18 +0000
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
From: ma2sl@proton.me
Subject: Backport request for Linux 6.12.y: wifi: mt76: mt7921: add MBSSID support
Message-ID: <w1RatkyjFkIv597gy0UAFJgejNCRgRu--D6HTR-S2yisdJbISKIYcBFXAvSt_Iq2b2XlPtLAXTD6AzG16f-fmfiCg_QxMPZsoMh2wNKWx5I=@proton.me>
Feedback-ID: 126089820:user:proton
X-Pm-Message-ID: ab68082a07e59b7daf70cc669aa6c4a9b9f755ab
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed;
 boundary="b1=_ThsIxiauWqI0GelZPWuqR15IuoDpuNzEOz6Qma0Hutc"

--b1=_ThsIxiauWqI0GelZPWuqR15IuoDpuNzEOz6Qma0Hutc
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

Following a request from a Debian kernel maintainer, Salvatore Bonaccorso, =
I would like to request the backport of the following upstream commit to Li=
nux 6.12.y:

7ae99dd459ba1ea83a9b3d8de254f374182e602c
wifi: mt76: mt7921: add MBSSID support

On my MT7922 PCIe device, connecting to a non-transmitted 6 GHz BSSID cause=
s continuous beacon loss notifications and disconnections during scanning. =
Disabling MBSSID on the AP eliminates the continuous beacon loss.

I tested the attached backport on Debian Linux 6.12.122. Combined with the =
updated MT7922 firmware (build date 2026-12-02), no beacon loss notificatio=
ns, disconnections or packet loss were observed during scanning tests.

The attached patch also applies cleanly to upstream Linux 6.12.123, without=
 fuzz or offsets. Runtime testing was performed on Debian 6.12.122 only. MT=
7925 was not tested.

Could you please consider this backport for Linux 6.12.y and review the ada=
ptation?

Debian bug: https://bugs.debian.org/1158397

Thanks for your time.

Regards,
matiux
--b1=_ThsIxiauWqI0GelZPWuqR15IuoDpuNzEOz6Qma0Hutc
Content-Type: text/x-patch; name=mt7921-mbssid-backport-6.12.patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename=mt7921-mbssid-backport-6.12.patch

LS0tIGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvbWVkaWF0ZWsvbXQ3Ni9tdDc2X2Nvbm5hY19tY3Uu
YworKysgYi9kcml2ZXJzL25ldC93aXJlbGVzcy9tZWRpYXRlay9tdDc2L210NzZfY29ubmFjX21j
dS5jCkBAIC0xNjY5LDYgKzE2NjksMzEgQEAKIAkJCXJldHVybiBlcnI7CiAJfQogCisJaWYgKGVu
YWJsZSAmJiB2aWYtPmJzc19jb25mLmJzc2lkX2luZGljYXRvcikgeworCQlzdHJ1Y3QgeworCQkJ
c3RydWN0IHsKKwkJCQl1OCBic3NfaWR4OworCQkJCXU4IHBhZFszXTsKKwkJCX0gX19wYWNrZWQg
aGRyOworCQkJc3RydWN0IGJzc19pbmZvX3VuaV9tYnNzaWQgbWJzc2lkOworCQl9IG1ic3NpZF9y
ZXEgPSB7CisJCQkuaGRyID0geworCQkJCS5ic3NfaWR4ID0gbXZpZi0+aWR4LAorCQkJfSwKKwkJ
CS5tYnNzaWQgPSB7CisJCQkJLnRhZyA9IGNwdV90b19sZTE2KFVOSV9CU1NfSU5GT18xMVZfTUJT
U0lEKSwKKwkJCQkubGVuID0gY3B1X3RvX2xlMTYoc2l6ZW9mKHN0cnVjdCBic3NfaW5mb191bmlf
bWJzc2lkKSksCisJCQkJLm1heF9pbmRpY2F0b3IgPSB2aWYtPmJzc19jb25mLmJzc2lkX2luZGlj
YXRvciwKKwkJCQkubWJzc19pZHggPSAgdmlmLT5ic3NfY29uZi5ic3NpZF9pbmRleCwKKwkJCX0s
CisJCX07CisKKwkJZXJyID0gbXQ3Nl9tY3Vfc2VuZF9tc2cobWRldiwgTUNVX1VOSV9DTUQoQlNT
X0lORk9fVVBEQVRFKSwKKwkJCQkJJm1ic3NpZF9yZXEsIHNpemVvZihtYnNzaWRfcmVxKSwgdHJ1
ZSk7CisJCWlmIChlcnIgPCAwKQorCQkJcmV0dXJuIGVycjsKKwl9CisKIAlyZXR1cm4gbXQ3Nl9j
b25uYWNfbWN1X3VuaV9zZXRfY2hjdHgocGh5LCBtdmlmLCBjdHgpOwogfQogRVhQT1JUX1NZTUJP
TF9HUEwobXQ3Nl9jb25uYWNfbWN1X3VuaV9hZGRfYnNzKTsKLS0tIGEvZHJpdmVycy9uZXQvd2ly
ZWxlc3MvbWVkaWF0ZWsvbXQ3Ni9tdDc5MnhfY29yZS5jCisrKyBiL2RyaXZlcnMvbmV0L3dpcmVs
ZXNzL21lZGlhdGVrL210NzYvbXQ3OTJ4X2NvcmUuYwpAQCAtNjQ5LDYgKzY0OSw4IEBACiAJaWVl
ZTgwMjExX2h3X3NldChodywgU1VQUE9SVFNfRFlOQU1JQ19QUyk7CiAJaWVlZTgwMjExX2h3X3Nl
dChodywgU1VQUE9SVFNfVkhUX0VYVF9OU1NfQlcpOwogCWllZWU4MDIxMV9od19zZXQoaHcsIENP
Tk5FQ1RJT05fTU9OSVRPUik7CisJaWVlZTgwMjExX2h3X3NldChodywgU1VQUE9SVFNfTVVMVElf
QlNTSUQpOworCWllZWU4MDIxMV9od19zZXQoaHcsIFNVUFBPUlRTX09OTFlfSEVfTVVMVElfQlNT
SUQpOwogCiAJaWYgKGRldi0+cG0uZW5hYmxlKQogCQlpZWVlODAyMTFfaHdfc2V0KGh3LCBDT05O
RUNUSU9OX01PTklUT1IpOwo=

--b1=_ThsIxiauWqI0GelZPWuqR15IuoDpuNzEOz6Qma0Hutc--

