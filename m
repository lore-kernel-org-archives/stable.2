Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618311;
	b=coL95tYKkRMxHrCxKTnwznzjt4QIyeV0ccJ/lS77BufYS9tWl+OcRo4uV1UIrK+c7YN5
	 h/qLBU2duLQ5Ig2CAQHY+U5udHE1mdkmp48jdqTAG+mfFMPQ4j3mRaUIcNj+f/KrzDgY+
	 sW7MNL/6tpgatv5+EgQUWnfiGJwu/z2ZjLxvq299zEuu1AYOiwd6077OD2tPVGL7EMDrO
	 gM9b/lr/xo+ePCfT61r4NQi1UJv2da7yEANmuVn8a24UcUTxIyR2vtZ5ynTqGFC42mDvb
	 oovKWep3avYEF8J+6NXjTB/ywypPVTVvglJbZ4USgCOh4lBgQRVO48pZsZHrXEusqcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618311;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=xSpum95aSbEhWGSDeHddK5uxwBf6GQ1Vk9htE8DTmcE=;
	b=Nkqys2xaVNhz5wBk85Wv3gs11hDHSDANEr/l7wUJF0pE/E6tQ2nuf1ZFyaFPaLGEeWKs
	 x6FSfdmVOueCuA4+fZF9gRb9wtnWS4whM0uW5MiGxP5fVj5/jnJC8J+L9N5Jb6P/ZRUaF
	 bpYQNCgIuBr2G1Uo6sBQYQkbYBH04LT598UbHMApNRgPvWF44zrNo0tzvks3kdh/vI5ZI
	 5gujkshgDcZUKPkunp3EWD5shWs+RlL8Js9QEfRSoK34QbOXoTgSR/l6O3d9IXOTABiPY
	 pXLZ3MKxNQqY1JrD8rrjnY8Vs32Kaj7wd3wXnqEI8WK1sQObyxNa6ZKAaaMXyo+v+RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GU16JzUV;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE35C606A335;
	Wed, 30 Dec 2026 08:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE35C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GU16JzUV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=xSpum95aSbEhWGSDeHddK5uxwBf6GQ1Vk9htE8DTmcE=;
	b=GU16JzUVUyoMTpqu/g0iwh6YwJjoUaBSOvMJCEjoul1vV91jOIBDYzpKKYUTkH
	hCgK6tE5N9i2TMwh+U7E4R4A4qqhCdafYwtUf5EMe8GWviTczxpHT/Jyux1lllPg
	S4TTo+oFO71bJEV8ShKlJWKQwfeDEiyHrcr9YRqVKlob4=
Received: from NUCI9.lan (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P6OxvDRr7J5aOw--.47759S2;
	Wed, 30 Dec 2026 16:11:29 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vikash.garodia@oss.qualcomm.com
Cc: dikshita.agarwal@oss.qualcomm.com, abhinav.kumar@linux.dev, bod@kernel.org,
 mchehab@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject:
 [PATCH v4 0/2] media: iris: SM8250 HFI Gen1 EOS fix and VA-API support
Date: Wed, 30 Dec 2026 16:11:29 +0800
Message-ID: <179861828923.16808.2897437674128774030@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PygvCgD3P6OxvDRr7J5aOw--.47759S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtrW7CFW3Jw17trW8Jr17GFg_yoW3urbE93
	98Wa4UWayxAF93Grs3GrsIvasIv348Jr1qvFn8Xr42kFy5Jrn8uayqyF1fJr4xZayvkFn8
	tF9Yq392krZ0vjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1KiiDUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xFDR2s0vLHeCQAA37

This is v4 of the media iris series. v3 split the combined patch into the
SM8250 EOS/drain fix and the VA-API/10-bit decode support. The VA-API patch
was still based on 7.3.11 and did not apply to current linux-next, which now
has additional AV1 and slice controls. Rebase that patch onto current
linux-next; the EOS/drain patch is unchanged and still applies cleanly.

The lab-only module parameter from the earlier version remains removed.

Testing was done on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support. Both patches apply
in order to current linux-next and pass checkpatch --strict.

River Zhou (2):
  media: iris: fix SM8250 HFI Gen1 decode EOS and drain handling
  media: iris: add VA-API and 10-bit decode support for SM8250 HFI Gen1
---

