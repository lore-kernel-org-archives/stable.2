Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.236.127.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800277;
	b=UeK6ebTVHVZtpJwwkYc+QRl8Rz+m0lzWTkfB6traPoldPGq0HMEfdMkIANq3MsoH1XYu
	 ZHgMy3E5Nv5cNeCcrdENRABN24wpI94DXfw0hqGPkZryCHSnLHHiEnGb1BCqK3MeA+Svh
	 CxBeEN/OkBLJS19WnjKoSoAQ0wdDsEuUhlEsRtZyPqy5vbmWPYwLfRtXdPt+WJf5A7szm
	 29EvUw999r8aZot1MWiguCqoUhaYh5LqYQx9/K1I0tCfAi44oITI5eVrmXbT7TPJ0DAK1
	 V/NBfPHv+wQaOTB7LBtUkRO/XvVTZSjy38LXT50Be1iNDiwnjmv89gKz6mEGlCRx35A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800277;
	h=DMARC-Filter:Content-Type:Content-Transfer-Encoding:Message-ID:To:Cc:
	 Subject:X-Priority:X-Mailer:X-Originating-IP:In-Reply-To:References:
	 MIME-Version:Received:From:Date:X-HM-Tid:X-HM-MType:X-HM-NTES-SC:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=zBPvwpPD7O9SdVTHY16UYmlayPeoNPmGNSKj/gjvmWw=;
	b=UjVgBbmBITbUgkWgidnS+J65wuPpLRVWyIB/Pt7StwkltIINhUZ3BXkvm/ZDWwh3OcV9
	 FRq62KkTdP5vDMFbiZX1U2ni5/+mY7dDXp1X6Ji8lrHhGPBfcX9miBonWKjrS9q3zSmXo
	 hzu7G9ao89y2ZTdk/TqEg3p7EOf1rkT2wyaAhXJb4jFjD0jVUmeWNjUC1VerS606tOFSv
	 xq0YTW3xUAPTcwZW/+mjLUhAukoqj3Bt/1y3H9MN4EH9j7huefrSFJf/P/PjJW7loC1YE
	 zXo/kYWo/04lru5QKM74R8aV/EdkE8qH2kk5MOFPIWXU5DOjF4Zd6SkjEKF/SsUD3lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=D6LZty5n;
	arc=none smtp.remote-ip=115.236.127.41
Received: from mail-m12741.qiye.163.com (mail-m12741.qiye.163.com [115.236.127.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEE4606A32D;
	Wed,  9 Dec 2026 07:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBEE4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=D6LZty5n
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64
Message-ID: <AM*A6QCZLYkXJlSf8qK6xaq8.3.1796800265993.Hmail.202321181@mail.sdu.edu.cn>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>, abelvesa@kernel.org, 
	peng.fan@nxp.com, shengjiu.wang@nxp.com, mturquette@baylibre.com, 
	sboyd@kernel.org, linux-clk@vger.kernel.org, imx@lists.linux.dev
Subject: =?UTF-8?B?UmU6UmU6IFtQQVRDSCA2LjEyLnkgNi4xOC55XSBjbGs6IGlteDogYXVkaW9taXg6IFByZXZlbnQgYSBkb3VibGUgZnJlZSBvbiByZXNldCBkZXZpY2UgYWRkIGZhaWx1cmU=?=
X-Priority: 3
X-Mailer: HMail Webmail Server V2.0 Copyright (c) 2016-163.com web
In-Reply-To: <2026-12-08-1-daily-reply-0015@kernel.org>
References: <20261208084118.2613916-1-liguangshuo@mail.sdu.edu.cn> <2026-12-08-1-daily-reply-0015@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 202321181@mail.sdu.edu.cn( [101.76.249.61] ) by ajax-webmail ( [127.0.0.1] ) ; Wed, 9 Dec 2026 15:11:05 +0800 (GMT+08:00)
From: =?UTF-8?B?5p2O5bm/56GV?= <liguangshuo@mail.sdu.edu.cn>
Date: Wed, 9 Dec 2026 15:11:05 +0800 (GMT+08:00)
X-HM-Tid: 0aa259a38de6d0cdkusya332d0ba2ac1
X-HM-MType: 1
X-HM-NTES-SC: AL0_4z5B86Wr4Tz9jdMF+bhXMVHpP02bZAKsMEiErRSAekjx+ys+KNZNl0PLwl
	f2MeqR5lbiqKsoq8sm3hZVy9q3VZbEOMDFEZa4X+UkMOBlAr+n1bFFLM0Kg8ILeWXrRW/rGOUvqZ
	Eh7uCCMTC928ucgy+if+96ezVFUMzxZ2fMYm4=
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHUJJVkofTkMfTRofQ0tDGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0
	lITkNDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=D6LZty5n658ihslMgvIRTl/f5caqgvQ6Xvy2eMCc6/jSamY3Rg7wmG9BHfqp9UhbGfKst5a11K57Ud48705yBKJu9xWvVZt8LFqxP5eBoDeSKRQ9mKA/Wxdika7LaGSl6H61gDIJTV0Pj/qzlDcOv0EBp+rcQp1l7Auxc8dhDBo=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=zBPvwpPD7O9SdVTHY16UYmlayPeoNPmGNSKj/gjvmWw=;
	h=date:mime-version:subject:message-id:from;

SGkgU2FzaGEsCgpUaGFua3MgZm9yIHRoZSByZXZpZXcuCgpGcm9tOiBTYXNoYSBMZXZpbiA8c2Fz
aGFsQGtlcm5lbC5vcmc+CkRhdGU6IDIwMjYtMTItMDkgMDE6MDE6MTgKVG86ICBzdGFibGVAdmdl
ci5rZXJuZWwub3JnCkNjOiAgU2FzaGEgTGV2aW4gPHNhc2hhbEBrZXJuZWwub3JnPixhYmVsdmVz
YUBrZXJuZWwub3JnLHBlbmcuZmFuQG54cC5jb20sc2hlbmdqaXUud2FuZ0BueHAuY29tLG10dXJx
dWV0dGVAYmF5bGlicmUuY29tLHNib3lkQGtlcm5lbC5vcmcsbGludXgtY2xrQHZnZXIua2VybmVs
Lm9yZyxpbXhAbGlzdHMubGludXguZGV2LEd1YW5nc2h1byBMaSA8bGlndWFuZ3NodW9AbWFpbC5z
ZHUuZWR1LmNuPgpTdWJqZWN0OiBSZTogW1BBVENIIDYuMTIueSA2LjE4LnldIGNsazogaW14OiBh
dWRpb21peDogUHJldmVudCBhIGRvdWJsZSBmcmVlIG9uIHJlc2V0IGRldmljZSBhZGQgZmFpbHVy
ZT4+IFsgVXBzdHJlYW0gY29tbWl0IDlkOTdhMmZlNDhhZTc3OTc2YmFmZjQ0MWVkZDViMzBlYTRl
MTc5YzAgXQo+Cj5UaGlzIGlzIGEgb25lLWxpbmUgc3RhYmxlLW9ubHkgZml4LCBidXQgOWQ5N2Ey
ZmU0OGFlICgiY2xrOiBpbXg6Cj5pbXg4bXAtYXVkaW9taXg6IHVzZSBkZXZtX2F1eGlsaWFyeV9k
ZXZpY2VfY3JlYXRlKCkgdG8gc2ltcGxlIGNvZGUiKSBpcyBhCj5kaWZmZXJlbnQgYW5kIGxhcmdl
ciBjaGFuZ2UgdGhhdCBvbmx5IHJlbW92ZXMgdGhlIGJ1ZyBpbiBwYXNzaW5nLCBzbyB3aXRoIHRo
aXMKPnRhZyA2LjE4IGFuZCA2LjEyIHdvdWxkIHJlYWQgYXMgaGF2aW5nIGEgY29tbWl0IHRoZXkg
ZG9uJ3QgaGF2ZS4KPgo+Q291bGQgeW91IHJlc2VuZCBpdCBhcyBhIHN0YWJsZS1vbmx5IGZpeCB3
aXRob3V0IHRoYXQgdGFnLCBzYXlpbmcgd2h5Cj50aGUgdXBzdHJlYW0gY29tbWl0IGlzbid0IGJh
Y2twb3J0ZWQsIGFuZCBnZXQgYSBtYWludGFpbmVyIGFjaz8KPgo+LS0gCj5UaGFua3MsCj5TYXNo
YQo+CgpVcHN0cmVhbSBjb21taXQgOWQ5N2EyZmU0OGFlIGNvbnZlcnRzIHRoZSByZWdpc3RyYXRp
b24gY29kZSB0bwpkZXZtX2F1eGlsaWFyeV9kZXZpY2VfY3JlYXRlKCksIHdoaWNoIGlzIHVuYXZh
aWxhYmxlIGluIDYuMTIueS4KRm9yIGJvdGggc3RhYmxlIGJyYW5jaGVzLCB0aGUgZG91YmxlIGZy
ZWUgY2FuIGJlIGZpeGVkIHdpdGggYQpvbmUtbGluZSBjaGFuZ2Ugd2l0aG91dCBiYWNrcG9ydGlu
ZyB0aGUgbGFyZ2VyIGNvbnZlcnNpb24uCgpJJ2xsIHJlc2VuZCB0aGlzIGFzIGEgc3RhYmxlLW9u
bHkgZml4IHdpdGhvdXQgdGhlIHVwc3RyZWFtIGNvbW1pdAp0YWcgYW5kIGV4cGxhaW4gdGhpcyBp
biB0aGUgY29tbWl0IG1lc3NhZ2UuCgpUaGFua3MsCkd1YW5nc2h1bw==
