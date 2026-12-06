Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796553236;
	b=PFa8w9vKWxLNKNr+2+L25NY+mwJmYPx3XyEtzNv24FOAtoGi2bUrf3z84PdKRQSrGz8a
	 hbQlcjDZEY2F77LVI7QRJr3mBzLPe1XJn3B2PeIO+NVFaIzp52QmOZZrNysw6phJ5ZJAB
	 NVfcqU/n2zr/N+hRS2Caq99XdUDK/LxJV8OGNdyfqck7JMLS4cYbkTYHuD1lnqYAMnC51
	 iX9jaBbjSRkHbcFJF79waX0jweE8O9k+z/Qb3PIIBDrrEah5cHx/j3HAn6cTojyvKuSOp
	 JRgfKI7xIspdDTZOaNAduNkx0urvdxRRfuEIMF5/vTkU8tCzo49bSHibTj3SrubYHKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553236;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:From:To:Cc:
	 Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Priority:Message-ID:X-QQ-MIME:X-Mailer:X-QQ-Mailer:References:
	 In-Reply-To:X-QQ-mid;
	bh=d/Oje3eSEfYzPduiSkPdgmo3XjVFRfMDG1vovJPyAZI=;
	b=P7hKeqHq+oHpAqfqoibtdGulQKvgbGmvUpODhm55mnzvFzOrISwbIig4o8yuBlyK8fJF
	 uoj9SEHXEt9gyRhQUlSq5lqNpYzi04VRylAZHljqjXrWo2GPaaqZ14Job6hbfh1jAdrGL
	 G76KgDlfdjyMOYAEdvrLCoWR23EN5p9HqDOklOg89ZrzXhcRsCr71FjZMXWfWJnSwLZqi
	 hDrKEOgNCmlKau13u9qdHcyHpoQNg43G/WCBOEgtxQoEGdyXJUepe9c1rDqobVxxoS3GR
	 kQE0zXBGw0gLz3Eu5s0qDpA8Ywfp/+EFF0KYzI8VXS/lfcGTpdK+rEBiK/+Luk1FZSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Dmdk6Yqx;
	arc=none smtp.remote-ip=203.205.221.155
Received: from out203-205-221-155.mail.qq.com (out203-205-221-155.mail.qq.com [203.205.221.155])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10898606A321;
	Sun,  6 Dec 2026 10:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10898606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Dmdk6Yqx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796553232; bh=d/Oje3eSEfYzPduiSkPdgmo3XjVFRfMDG1vovJPyAZI=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=Dmdk6YqxONKsX9ijM06uXyMFNw+tj7SNZyLuppSWsj7GcuUMcH4Zwx18mSRLFAQRy
	 R+dK+86ygEMwDXkZSQjnIs5B6bok8fILJwQxXhOVpe+DW04E510BQu+LqVzzz5LqlD
	 NINA0VGpm56O+o9DW4UIeqXQdC10A9fHJmlipILM=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-XMAILINFO: NcaYPc/ymW283S5mbBEISC3o48kDRnOwkj5jT9Oh9M3yhL/tEiZIRvPEONmbAD
	 Fq4QJw/jRB5CTozvBd4mrqloinBofYB52JXuXztnEZCQzTMov4/V3z42vvwPkb9FeCgaTeVyfUECh
	 Sc2yoJnSj8k9qFP7Pu0QdsuD4Dh1urKJEC26Pr5BX+nbziKQhTm0VAdJvvFH/Q8wgBygqueHWyqkk
	 eOxNZE0My0L1ZMsm0YSgJLKTm3g7pFIB1gXlk7UgFh+jc88uvPwfdrOqs245ZtF80iwm8lK0hpQxD
	 KLTASK7/ktJvztAJmO3uko2vsYIlo++TQ+s+15JKu4QXlOgZxTlc/qXVXAM7uoQqgAv8pYxEOlv3O
	 PKmLS6UwnJQhviSG9885cow73irhq4WBrkD8SSD5GpXbezc2mvCeHMLnXMIHh87LfS9frJEEczsoW
	 kFi4RZphkCUxUieuZIFOHL1DBbugB5G8Pg5QvyD4+QahpI/Mm8ijLosO9Xiz7rw632wDdCr+nBkl5
	 zaBUJ+4HsDMFBjEJ+oSKm61xGWNvW5lTgJukzL8BdcbjW+XK0oQdR5o6/Q4nE/xPoeqimflwaYBZM
	 9aKN/s4397rToUnsIwkhfr+8GbId4wSQuupiZuMt3GyeFAdCK0XaIxZzEN7ysZYcrsdqheyI0QvVb
	 Lz7CnYvS0eBgWL/cC7xi06VgAGVB8XfylD6QOegGmX/TfnB+RYXYA6+DUssvJbNCue7rhyQWQIaGU
	 ve7UCpRSPz2pNgsdEu/i1EHhWamy8y0XBWtVpQqXNlJjvZJ0kbKOwizazwZ5TGeQOffRt7SZSsF/j
	 YCi5RxKIXAaReBaosGiVO2a2fTmKWFio2skFh7yDzTz1eRpAqrDVvlOZyqKpUjfJswmxpCC3u7YRd
	 sUyVTvaDVIUlxWilO9BbLip13tRcY5ih7Nf2cEsIFcXcTnk+wC15QJ/HvxdQpdIL4CoiKFiLVKZ+p
	 5lv0Yh8xH1Nn74JWuLfFhd0o0IX5ueLC0y+z/a/9kWH/Aph66kS8QZrS8eNNsncIV+wlgreK4GHL4
	 pfHAwoFyVUsfz+h3c7fmtEVovwFxEkSWbJHnOxgntO+7U/7q51B2H+sV8wUF4Exb7h99J
From: "=?utf-8?B?44G+44Gg5pil44KS5b6F44Gk?=" <1691565877@qq.com>
To: "=?utf-8?B?YWxtYXouYWxleGFuZHJvdmljaA==?=" <almaz.alexandrovich@paragon-software.com>, "=?utf-8?B?bnRmczM=?=" <ntfs3@lists.linux.dev>
Cc: "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>, "=?utf-8?B?c3RhYmxl?=" <stable@vger.kernel.org>, "=?utf-8?B?cmVncmVzc2lvbnM=?=" <regressions@lists.linux.dev>
Subject: Re: [REGRESSION] ntfs3: delalloc support reintroduces infinite loop in ntfs_compress_write
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Sun, 6 Dec 2026 18:33:48 +0800
X-Priority: 3
Message-ID: <tencent_F31E96AE584E62A61E12C0C2B708EF777705@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <tencent_A3771C56A07857C2A65E1D20D15702CF6605@qq.com>
In-Reply-To: <tencent_A3771C56A07857C2A65E1D20D15702CF6605@qq.com>
X-QQ-mid: xmseub15-2t1796553228t9wlq2zgx

SGkgS29uc3RhbnRpbiwKCkEgY29ycmVjdGlvbiB0byBteSBlYXJsaWVyIHJlcG9ydDogdGhl
IG9yaWdpbmFsIHN5emJvdCBoYW5nCmJjZjllMTg2OGMxYTBjN2UwNGYxIHdhcyBhc3NpZ25l
ZCBDVkUtMjAyNi00NTg2NCBhbmQgZml4ZWQgYnkKMjdiNzVjYTRlNTFlLiBUaGUgdjcuMy43
IGlzc3VlIGlzIGEgcmVncmVzc2lvbi9yZWludHJvZHVjdGlvbiBvZiB0aGF0CmZpeCwgbm90
IGFuIHVuYXNzaWduZWQgbmV3IGJ1Zy4KClRoZSBjdWxwcml0IGlzIHN0aWxsIDEwZDdjOTVh
ZjA0MyAoImZzL250ZnMzOiBhZGQgZGVsYXllZC1hbGxvY2F0aW9uCihkZWxhbGxvYykgc3Vw
cG9ydCIpLCB3aGljaCBkcm9wcGVkIHRoZSBpX3ZhbGlkIHByb2dyZXNzIGd1YXJkLiBBIGZp
eApzaG91bGQgY2Fycnk6CgpGaXhlczogMTBkN2M5NWFmMDQzICgiZnMvbnRmczM6IGFkZCBk
ZWxheWVkLWFsbG9jYXRpb24gKGRlbGFsbG9jKSBzdXBwb3J0IikKCiNyZWd6Ym90IGludHJv
ZHVjZWQ6IDEwZDdjOTVhZjA0M2I0NWE4NWRjNzM4YzMyNzFiZjc2MGZmMzU3N2UKI3JlZ3pi
b3QgdGl0bGU6IG50ZnMzOiBkZWxhbGxvYyBzdXBwb3J0IHJlaW50cm9kdWNlcyBDVkUtMjAy
Ni00NTg2NCBpbmZpbml0ZSBsb29wIGluIG50ZnNfY29tcHJlc3Nfd3JpdGUKI3JlZ3pib3Qg
bGluazogaHR0cHM6Ly9zeXprYWxsZXIuYXBwc3BvdC5jb20vYnVnP2V4dGlkPWJjZjllMTg2
OGMxYTBjN2UwNGYxCgpUaGFua3MsCmtrVTE0NDQKMTY5MTU2NTg3N0BxcS5jb20K

