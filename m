Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176260;
	b=tzR7Nxb5n8sMEhryRrMkcttd3ki4TLvPDaTNvRbwVC08S36WPV6GF01Qf8w9vsL70IzP
	 L1fjo/en+jZJ4WuqGZ0vXCX/wYSBkRre0hKoUP3j4yiOoxlpmq7ZvouroWWqegX3/TsgD
	 TgRTSs9bQNYgT1Y36gk3z4r3L+i75+Q4jqaYUWyGNpRJLp8B88tVx5waEjTkBRYl+CLxy
	 CozRdMZ++uuZEMaWUB7wKIJPsqgQMBSHvo2SIuukUEC9COjdBjN7fhhOGCCNyWUEnWk1M
	 bYBOgxzJ9LeMotjbqckmanOyLHCTpCVWwJ64yc/3MVTEF8YHAQpGz0uFk9ETEtHFJWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176260;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:From:To:
	 Cc:Subject:X-Priority:X-Mailer:In-Reply-To:References:X-NTES-SC:
	 Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=y0tkKqdhe8kAhQKKPmKMP5UCQzLuzJCAAwoVPwaBiA4=;
	b=4MZBAEqKwS4UlzRRdLMlhvWytZJqB5rdofBxRGwcdRpLimJtTJdsoicYsbt+MYHQ1hm4
	 WxZFYxvIZj4oIqYegyZfsOxNe3nnrzK/XU4vbdcfcBc04e6iXHtBGnY8dNuVZ1s0jEyZV
	 DXZjGK2VViDYpoDvmiopBPzxwDDbQ6DuP+9f3/j5EW0KHlvcEp4DOB2/XlhX4B34mraza
	 9dCM8nL0ASbq4NoYEJ721Cj4Sp/KgHpLJW7nTO9Z4KpeGVpgtrDqjN6eiVH1uuykGC5oi
	 U/a5bZs80xNsHyiXs6imbo5JjaxXw1OKe069/ynaJjX2Lm+wMa5zs54StayKbf+muww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Z+xzaspV;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDB9606A31A;
	Wed,  2 Dec 2026 01:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Z+xzaspV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=y0tkKqdhe8kAhQKKPmKMP5UCQzLuzJCAAwoVPwaBiA4=; b=Z
	+xzaspVDl4wd/sLxCVQqFuYUOS04lgG6fqmUVTH11hEkQdCy8VYvHbZbNodxpmJI
	Vi4JFX3vK7LmL/b5vXjJNOupMTc7xHQrZlfPqi+KgDA6m70s/slEwzjsRTK3AHly
	lmSduKkDbdlR/TuenJ/a+gE2lvcAgSXLQHmVtimf6c=
Received: from slark_xiao$163.com (
 [2409:895a:3875:a37f:c825:f731:a05a:c3ef] ) by ajax-webmail-wmsvr-40-135
 (Coremail) ; Wed, 2 Dec 2026 09:50:33 +0800 (CST)
Date: Wed, 2 Dec 2026 09:50:33 +0800 (CST)
From: "Slark Xiao" <slark_xiao@163.com>
To: "Jeff Hugo" <jeff.hugo@oss.qualcomm.com>
Cc: mani@kernel.org, krishna.chundru@oss.qualcomm.com,
	loic.poulain@oss.qualcomm.com, val@packett.cool, mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re:Re: [PATCH v3] bus: mhi: host: pci_generic: Update the default
 autosuspend_delay_ms as 5000ms
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <a34090f0-1843-4e04-a3f0-a53a62b1c1fd@oss.qualcomm.com>
References: <20261021105434.29897-1-slark_xiao@163.com>
 <a34090f0-1843-4e04-a3f0-a53a62b1c1fd@oss.qualcomm.com>
X-NTES-SC: AL_Qu2SBP2cuUoo5SmcZekckk4WhuY7WcOyuPkg2YZSc98FuyzCyAAgfXZpB1vP6em1CQ2LoQmGeTt1zv5/XYx/J8h88NqoucuaPpG0R+3TJQ==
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
Message-ID: <33d8aa60.1655.1a2347245e0.Coremail.slark_xiao@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:hygvCgD3t59peQ9rgu5CAA--.5329W
X-CM-SenderInfo: xvod2y5b0lt0i6rwjhhfrp/xtbC5woXe2sPeWoDYwAA3W
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkF0IDIwMjYtMTAtMjkgMDU6MzI6NDMsICJKZWZmIEh1Z28iIDxqZWZmLmh1Z29Ab3NzLnF1YWxj
b21tLmNvbT4gd3JvdGU6Cj5PbiAxMC8yMS8yMDI2IDQ6NTQgQU0sIFNsYXJrIFhpYW8gd3JvdGU6
Cj4+IEZvciBzb21lIE1ISSBkZXZpY2VzIGluIHNvbWUgc3BlY2lmaWMgc2NlbmFyaW9zLCB0aGUg
ZGVmYXVsdCB2YWx1ZQo+PiBvZiBhdXRvc3VzcGVuZF9kZWxheV9tcyBtYXkgbm90IGJlIGVub3Vn
aCB0byBoYW5kbGUgdGhlIGxhc3Qgd2FrZQo+PiBldmVudCwgcG90ZW50aWFsbHkgbGVhZGluZyB0
byBkZXZpY2UgdGltZW91dCBvciBsaW5rIGRyb3AgaXNzdWVzLgo+PiBUaGlzIGNhbiBsZWFkIHRv
IGEgcnVudGltZSByZXN1bWUgZmFpbHVyZSBhbmQgYSBzdWJzZXF1ZW50IHN5c3RlbQo+PiBlcnJv
cjoKPj4gCj4+ICAgIFsgODc0OS4wODk1NDVdIG1oaSBtaGkwOiBSZXN1bWluZyBmcm9tIG5vbiBN
MyBzdGF0ZSAoU1lTIEVSUk9SKQo+PiAgICBbIDg3NDkuMDg5NTczXSBtaGktcGNpLWdlbmVyaWMg
MDAwMDo3MzowMC4wOiBmYWlsZWQgdG8gcmVzdW1lIGRldmljZTogLTIyCj4+ICAgIFsgODc0OS4w
OTAyMThdIG1oaS1wY2ktZ2VuZXJpYyAwMDAwOjczOjAwLjA6IGRldmljZSByZWNvdmVyeSBzdGFy
dGVkCj4+ICAgIC4uLgo+PiAgICBbIDg3NTIuOTQwMzI0XSBtaGktcGNpLWdlbmVyaWMgMDAwMDo3
MzowMC4wOiByZXNldCBmYWlsZWQKPj4gCj4+IEZvbGxvd2luZyBRdWFsY29tbSdzIHJlY29tbWVu
ZGVkIHNldHRpbmdzIGZyb20gV2luZG93cyBhbmQgdGhlaXIKPj4gc3VnZ2VzdGlvbiBkdXJpbmcg
Y2FzZSBkaXNjdXNzaW9ucywgdXBkYXRlIHRoZSBkZWZhdWx0IGF1dG9zdXNwZW5kCj4+IGRlbGF5
IHRvIDUwMDBtcyBmb3IgTUhJIGRldmljZXMuCj4+IAo+PiBGaXhlczogZDM4MDBjMWRjZTI0ICgi
YnVzOiBtaGk6IHBjaV9nZW5lcmljOiBBZGQgc3VwcG9ydCBmb3IgcnVudGltZSBQTSIpCj4+IENj
OiBzdGFibGVAdmdlci5rZXJuZWwub3JnCj4+IFNpZ25lZC1vZmYtYnk6IFNsYXJrIFhpYW8gPHNs
YXJrX3hpYW9AMTYzLmNvbT4KPlJldmlld2VkLWJ5OiBKZWZmIEh1Z28gPGplZmYuaHVnb0Bvc3Mu
cXVhbGNvbW0uY29tPgpIaSBNYW5pLApETyB5b3UgbWlzcyB0aGlzIGNvbW1pdD8gSXQgc2VlbXMg
dGhlcmUgaXMgbm8gdXBkYXRlIGFib3V0IHRoaXMgcGF0Y2ggZm9yCmEgbG9uZyB0aW1lLgoK
