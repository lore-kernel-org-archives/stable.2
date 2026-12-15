Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353712;
	b=2Tsa35nKBbpPzlpS5bagn5btJikFQWGhR6agcb/3cKNK1SATHuacP6hB4VgNGmr8GXwr
	 BjUiShVkq+jAE5sSmiz0IYD2o4ZVgtuvyHNsK4xoKpqMiVxfPOtask9EhycYOBGnJfMD6
	 PBkZokO41964KO4SAhkt9KKzOfcssIm2yBKNNuEEn+L1D9uQkolbqLVJ39rE2nQ3/4fhO
	 WKPILrDWSfuQM8qqeIlxOAOYfSUyg7hVgNFLAqD/zHnncoOg+9KcWjAHWJScSqf2ZvMxd
	 SIDkbDXSbmfM33lBT92Frnicg6ZVOgUUEBYH/F2SZwE+QLLMnD/bNJ3DJdwAMkEtQIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353712;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1Gob0jM6559EetCR0Cnh5JPiZ0aBoIxfJl2ivzf8q7w=;
	b=5l7l60TctgLaD7fUpJqy+zP3wq0KoV0fGrq23xEqWzEjWP1p5POOonmY+djrBoJLKQpw
	 JLBiLHk6bNxCqlceINyctH3yhQ7A7hshlDYJOoi8u5HDzYJtvY3ie/eSRUl6JlX8/n19I
	 1I9ZTTPkYvfkW/35RPwFvEutSfC2SfBxDOuOY8V9Jn5HdW/dmIzNcuiO4FCVUzWPB2d/k
	 3mojxXxDn/3Qn/5fUyjhmCzWDP72m5DiWfNMmi9yiqCWm9SaURT0B71S0wkkqKjl4UpVm
	 6pJOHa4f3gZ9fwEQNNIke4kBCc95cPSecNp6BT5kFbAe8oTl27YCqUqhlluHJD2XUfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OKQ8gCw9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A26606A31D;
	Tue, 15 Dec 2026 16:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OKQ8gCw9
Received: from pengutronix.de (p20030102af17cb0001c2620096965fa7.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:1c2:6200:9696:5fa7])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 25DFB202B03;
	Tue, 15 Dec 2026 17:55:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797353705;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=1Gob0jM6559EetCR0Cnh5JPiZ0aBoIxfJl2ivzf8q7w=;
	b=OKQ8gCw920cVo74skhgkL+ht9WO40ypKykbbWdyfDqGmBRRj3RqVTiULi740C7ct/nFCbZ
	qg77JABleC6k2m61Crx9enWJKVPX+FqTFQYS4tQE2wueB+xYqN1M96XEFiEmrAH00AW+4O
	ubRcnXogNPA0en8W2iLwYmmsjaH5yhjqBsaRllGtuxBHX3TS3G0n5navcdjZ87ibWacwSU
	/aLa7v+eOpb2OeOWKhW7VkVha9eE5fG0MinSu+ukcxZGWC2pYgwk5E7homcQj46jeR6TA2
	B2U/wTmgD2Vdvgd8G1EK5qn83H5Qpt7g/O4oT5CbGdCtpbM1s+WKeYk1nNFUeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797353705;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=1Gob0jM6559EetCR0Cnh5JPiZ0aBoIxfJl2ivzf8q7w=;
	b=PklJ8Y4B6igBTKMC4OJm0bTZgD4BC2CHPXSzRbhzUPAL2TJcqwreXlw17UEbrhkKQgiisg
	Jzwixvi93ARj2pYvV0UecLNpBickL6Hjd3bJWUcGTNA7oKfg2MQRWpg7w2icNQ4YbTiZeJ
	/a+/EAzLTQKh8DhqQ8eCqVS7zbovU9Vwv8yBCSXFQpl6SMXVk65AVxm1Tgjal8ni1CoAdh
	NqE0eIRj2WHC0g+KbOUACPwWtSgMfunA3IcqxrqeamCzLxtx568NdzrKUo9zCnhQlxUz8t
	2fc50Kyg9lLEIHipXVWA71dXqbrKluX9wFwwvxPA7N2xU0gnh4W0m4LkNvY+Cw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797353705; a=rsa-sha256;
	cv=none;
	b=Wi/A/4Su7lkaEt2ni3nuzTa/rj7Tf8Q2b9PMa1kv6U3GG9YllpwuDFPydN8hFLJv7YeH4W
	GvPhBqTO0idRpMWRZ/o0GcAWN9cdFpWGprpIDnvvnMDQ3J1QB4/QkhzSSbiL+BndDqFE0a
	nngGm9L8PQLDZtSSnX7LsQp0nsm+rC8AkUvgrrZD8QeKZoXs+g8xikWid5UiM0Stje9dmD
	DGXgpG/8gPq2UzIC58pxg2z0+VNkrvrOtbTCN7q8rw7MiFQ9JYdxTD+cHQobMD6Cj4Ri1R
	taZsO9FTabErUZ55eeZGBb9uciahMa+kS+m77VsoUA2yHBLQjG/wIOrrLiD+mQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH next 0/3] siox: collected fixes for mem and kthread leaks
Date: Tue, 15 Dec 2026 17:54:52 +0100
Message-Id: <20261215-b4-siox-fixes-v1-0-dd1090dfb875@pengutronix.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ6CMBBEf4XM2U3aBsH4K8YDha2sh2q6QJoQ/
 t1Vj29m3uxQLsKKa7Oj8CYqr2zgTw3GecgPJpmMEVzofPBnii3ZplKSykopunTpXOj9NMCcd+F
 fYcoNmeuC+z/VNT55XL5XOI4PGWme/XcAAAA=
X-Change-ID: 20261215-b4-siox-fixes-fb0f860271da
To: Thorsten Scherer <t.scherer@eckelmann.de>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@pengutronix.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Gavin Schenk <g.schenk@eckelmann.de>
Cc: kernel@pengutronix.de, linux-kernel@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, 
 Guangshuo Li <lgs201920130244@gmail.com>, stable@vger.kernel.org, 
 Haotian Zhang <vulab@iscas.ac.cn>, 
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1140; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=nQAxIuUuXcyc4g3klVpEgti8c+ln92WNpV8sm3pTN0o=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWLHjs8uz69FDntFufjMInM4reFOy595dj0tz/DtZl6
 yZusl6yr6OUhUGMi0FWTJFl6Y8TigKBDqW9LxMmwcxhZQIZwsDFKQAT2RvI8D+r22vmF969ATpG
 30qvFOVN3qZhIJ20MGbPpfcvA3ZZZE1h+O88lWn5YYvZDOk3jl44l/y94MK1qbqeh38zeL22Pxn
 YE8wHAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Hello,

This series collects the various patches that are currently in circulation
for the SIOX driver framework.

All fixes are created with tool/LLM assistance by their respective authors
and fix memory leaks (1 in error handling path and 1 in device remove) and
a kthread leak on master unregister.

These problems have not been reported by any users, so I consider this next
material.

regards,
Marc

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
Guangshuo Li (2):
      siox: siox_master_register(): fix master memory leak on registration failure
      siox: siox_master_unregister(): fix potential polling thread leak on master unregister

Haotian Zhang (1):
      siox: siox_master_release(): fix memory leak of master buffer on device release

 drivers/siox/siox-core.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261215-b4-siox-fixes-fb0f860271da

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

