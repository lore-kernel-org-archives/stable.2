Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798177291;
	b=m8gdr98bG1cITxwRPAfvXNp4qtyfyUHgwie2Yj1FbwXqmoHuQeMSeT4UhGkjGtUSYU3n
	 GkbHBYqVjuCpvPMS1KoQpuUhjv6aT4IwPYlM6Kl2TWHrvmwr5NGm98xN75vPQASEuLJ4q
	 j1LGpSHiJJ94FwRVC/74+Pq7Hh95WXxsGb/1bXGOEFNQE3mRvV6q71tzHVtbTUsytCPV0
	 tsYVsgtvxriQilOyDZi701mQLZQtq7iQhVv6WN5UtIsPlmm2c/u+4zsGG20cMW+RuhTmt
	 m9UsLR4mWZXX+ZL2iJ0wXQN25+Tf227w+kr+W/9Y6vwDCLXSkIA9mAdlLwqk9McT0Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798177291;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Subject:X-Priority:X-Mailer:
	 X-NTES-SC:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=vs8ZuqsZUy1uFLadi05Pe9zAlVZck7JsYycDlucrR2Q=;
	b=16T3LZQuGRupUOwBdK0eGs8DAD7oYFqX2zRTBsnKsWttb6YVD1aVLg4FTZnKB33B2FEy
	 Hy2orHU212AhRXvahtD3oyV0NlIMyTxq4+BMhjwgIFEfBlV6b79uIEqJzKjHopkVqWVWt
	 ODesq+6M6cs1N7id2zZDnxhqYxauAvqXLNDqKZqQ8XwnCf4fPd17e8+vvJqpnLe5W7R+0
	 epu7Mi8uiJVwNgQL2SfBAGT+eF057La/JT4nH6kQ8/+AXaV3nA8cRLtG+bhfhnmDkoafq
	 DduXSpxnfhJzhvSLg9FIlJr50tFSbFTxYleieY1n6ETFXVKJvQ0GDgKv9/6kkf9yQUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Z6vSWQIa;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269A9606A31A;
	Fri, 25 Dec 2026 05:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Z6vSWQIa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=vs8ZuqsZUy1uFLadi05Pe9zAlVZck7JsYycDlucrR2Q=; b=Z
	6vSWQIadohm2V1z0e2D+JFJjGnKs2gHBWNPN4aGrez4/T2QATE26oQ2XcTQw7XJl
	FIvDCO10OWBBJMxbf73IX5fN38sVmR9O/nUXF9eNPa7+NDG4nnoTYCUQlIxNFOdi
	vXjJxQ52mGOdIlAY/Oov0hY1evtlZWgiGBu1oQ90x0=
Date: Fri, 25 Dec 2026 13:40:31 +0800 (CST)
From: River <riverzhou2000@163.com>
To: anandu.e@oss.qualcomm.com, srini@kernel.org, arnd@arndb.de,
	gregkh@linuxfoundation.org, ekansh.gupta@oss.qualcomm.com,
	jorge.ramirez@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: =?GBK?Q?Re:_[PATCH_v4_3/3]_misc:_fastrpc:?=
 =?GBK?Q?_fix_context_leak_and_hang_on_sign?=
 =?GBK?Q?al-interrupted_invoke_=A1=AA_tested_on?=
 =?GBK?Q?_SM8250_s2idle_(plain_text_resend)?=
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
X-NTES-SC: AL_Qu2SCv2cuEoo5ymcZukdnEwag+82WMC0vP0i1YFWc8IFhyP89yMlUXJTMmTGzN60DCOOsCCeXyVF7strYbFdWC1rnWwCRp159Q4NUT02wQ==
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
Message-ID: <2dc45838.4099.1a2abb71451.Coremail.riverzhou2000@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:hCgvCgD3n1DQAS5rhE6KAA--.15826W
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BDa3msuAdAlMwAA36
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

SGkgQW5hbmR1LCBTcmluaXZhcywKCkkgdGVzdGVkIHRoaXMgb24gYSBMZW5vdm8gTGVnaW9uIFk3
MDAgKFRCLTk3MDdGLCBTTTgyNTApIHJ1bm5pbmcgTGludXggNy4zLjEwIHdpdGggdGhlIGhleGFn
b25ycGNkLXNkc3AgKyBsaWJzc2MgKyBpaW8tc2Vuc29yLXByb3h5IHN0YWNrLgoKV2l0aG91dCAz
LzMsIGV2ZXJ5IHMyaWRsZSByZXN1bWUgd2hpbGUgdGhlIHNlbnNvciBkYWVtb25zIHdlcmUgcnVu
bmluZyBwcm9kdWNlZDoKCiAgUERNOiBzZXJ2aWNlICdzZW5zb3JfcHJvY2VzcycgY3Jhc2g6ICdF
WDpzZW5zb3JfcHJvY2VzczoweDE6ZnJwY19kc3A6MHg3MzpQQz0weGIyMDZkMTRjJwogIHFjb21f
cTZ2NV9wYXMgNWMwMDAwMC5yZW1vdGVwcm9jOiBmYXRhbCBlcnJvciByZWNlaXZlZDogZXJyX3Fk
aS5jOjEwMzg6RVg6c2Vuc29yX3Byb2Nlc3M6Li4uCiAgcmVtb3RlcHJvYyByZW1vdGVwcm9jMDog
Y3Jhc2ggZGV0ZWN0ZWQgaW4gc2xwaTogdHlwZSBmYXRhbCBlcnJvcgoKZm9sbG93ZWQgYnkgU0xQ
SSByZWNvdmVyeSBhbmQgYSBmYXN0cnBjIHJlLXByb2JlLiBBZnRlciByZXBlYXRlZCBjeWNsZXMg
dGhlIElPVkEgYWxsb2NhdG9yIHdhcyBjb3JydXB0ZWQgKFdBUk5JTkc6IGRyaXZlcnMvaW9tbXUv
aW92YS5jOjYzMiBhdCBpb3ZhX21hZ2F6aW5lX2ZyZWVfcGZucywgdGhlbiBfX2FybV9scGFlX21h
cCBkdXBsaWNhdGUtbWFwcGluZyB3YXJuaW5ncyBhbmQgYXRoMTFrIERNQSBmYWlsdXJlcyksIGxl
YXZpbmcgdGhlIGRpc3BsYXkgYmxhY2sgKE5WVC9URERJIHJlc2V0KSBvciBoYW5naW5nIHRoZSBk
ZXZpY2UuIFN0b3BwaW5nIGhleGFnb25ycGNkLXNkc3AgYW5kIGlpby1zZW5zb3ItcHJveHkgYmVm
b3JlIHN1c3BlbmQgYXZvaWRlZCBpdCBjb21wbGV0ZWx5ICg4MC84MCBzdXNwZW5kIGN5Y2xlcyBj
bGVhbikuCgo3LjMuMTAgYWxyZWFkeSBjb250YWlucyAxLzMgYW5kIDIvMyBidXQgbm90IDMvMy4g
V2l0aCAzLzMgYXBwbGllZCBvbiB0b3AgKG9uZSBtYW51YWwgY29udGV4dCBhZGp1c3RtZW50OiB0
aGUgaW52b2tlX2ludGVycnVwdGVkX21tYXBzIGxpc3Qgd2FzIGFscmVhZHkgZ29uZSBmcm9tIG15
IGJhc2UpOgoKLSBvbmUgczJpZGxlIHJlc3VtZTogMCBzZW5zb3JfcHJvY2VzcyBjcmFzaGVzIChw
cmV2aW91c2x5IGV4YWN0bHkgb25lIHBlciByZXN1bWUpCi0gODAgZnVydGhlciBzdXNwZW5kIGN5
Y2xlcyB3aXRoIGhleGFnb25ycGNkLXNkc3AgKyBpaW8tc2Vuc29yLXByb3h5IGFjdGl2ZSBhbmQg
bm8gc2xlZXAgaG9vazogc3VjY2Vzcz04MSwgMCBzZW5zb3JfcHJvY2VzcyBjcmFzaGVzLCAwIGlv
dmEgd2FybmluZ3MsIDAgTlZUL1REREkgcmVzZXRzLCAwIGF0aDExayByZXN1bWUgZmFpbHVyZXM7
IGJvdGggc2VydmljZXMgYWN0aXZlIGFmdGVyd2FyZHMKLSAzMCBtb3JlIGN5Y2xlcyBpbiBhIGxv
Z2dlZC1pbiBHTk9NRSBzZXNzaW9uOiBzdWNjZXNzPTMwLCBhbGwgemVyby4KClNvIHRoZSBzdXNw
ZW5kIHRhc2sgZnJlZXplciBpbnRlcnJ1cHRpbmcgdGhlIGZhc3RycGMgd2FpdCAod2FpdF9mb3Jf
Y29tcGxldGlvbl9pbnRlcnJ1cHRpYmxlKSBhbmQgdGhlIHJldHJpZWQgc3lzY2FsbCByZS1zZW5k
aW5nIHRoZSBSUEMgdG8gdGhlIERTUCBpcyB0aGUgcm9vdCBjYXVzZSBvZiB0aGUgcGVyLXJlc3Vt
ZSBzZW5zb3JfcHJvY2VzcyBjcmFzaCBoZXJlLiBUaGUgbmV3IGZsLT5pbnRlcnJ1cHRlZCBwYXJr
aW5nIGFuZCBtYXRjaGluZy1oYW5kbGUvc2MgcmV0cnkgcGF0aCBmaXhlcyBpdC4KClBsZWFzZSBh
ZGQ6CgpUZXN0ZWQtYnk6IFJpdmVyIFpob3UgPHJpdmVyemhvdTIwMDBAMTYzLmNvbT4KCkl0IHdv
dWxkIGFsc28gYmUgdXNlZnVsIHRvIG1lbnRpb24gdGhlIHMyaWRsZS9mcmVlemVyIGNhc2UgaW4g
dGhlIGNvbW1pdCBtZXNzYWdlOiBzYW1lIGludGVycnVwdGVkLXdhaXQgcGF0aCwganVzdCB0cmln
Z2VyZWQgYnkgdGhlIHN1c3BlbmQgZnJlZXplciByYXRoZXIgdGhhbiBhIHVzZXIgc2lnbmFsLgoK
VGhhbmtzLApSaXZlciBaaG91
