Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657634;
	b=4JrD40WwEeJ3BnK/qwvULKVV6voGI6aVncgjqSsYbVybIEF1d0mb7DFOqe0lwUuuAqhW
	 Ocarf2OzxMVVV4rQT3mraUvfCBi+qUH+rspokbi7VHRr39YNXNi2lCD5cw9OfYX+fxyP4
	 4jIf5pl0vdiy45VOBJXmrLUo/dceCyY6xh95utgRPTJGgpxdmhHKYZE/6tQYuIkJOMhwb
	 PrSyYI0nhsx4S3f0nOoh2a5vPwHNZsOCcP3jVe7xx7FFea+DQSDwDToHDm+hXdaSNTHVi
	 w92c1XxYoQMXYwxPUXBdyguBSBRp+Cdx2ZTGBgcVhE1sNSGiQyCEbmk1T1Pkcw89Cpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657634;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=gCpyCCb3FNQrGD8+PmqLPmZ0LOnQSSqVg74KEavVrhY=;
	b=DTllqeE3VwJCLOK/tBWUQYADih8r8ZUJP/H3CadkWYnYhxSmOuYp4alJe1E33QgJTCDb
	 hmojlzlawxTiJ8M72V85hon9auksNtoGfcrdvbKoctMHL5m0AYdLeMvvt8DncFcPYw35f
	 ij7XDK8Dy27VUb2ovLRvafF5XJfaKOiMNSPyEvtBL86gH5VUygrUG4fe/GDQPm9NNk4ke
	 fRuiHBtuEeuikSX0rezCFmeaPpoHEwEQYyesWpnNZcq3Jamjh+LdjypJQ/+TQGq2OMGz5
	 6cvpi40CfwMUhBiu7GR8HvnH4Z4tlTKP8SkDlillEnDpctklxATYK3pnAqH3kS9IyXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=U+6ELNKm;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=U+6ELNKm;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1F8606A339;
	Mon,  7 Dec 2026 15:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1F8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=U+6ELNKm;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=U+6ELNKm
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 866D61FE3B;
	Mon,  7 Dec 2026 15:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796657631; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=gCpyCCb3FNQrGD8+PmqLPmZ0LOnQSSqVg74KEavVrhY=;
	b=U+6ELNKmsII0daEtWX8Xsz/lKs4iG3/Z/GQyPePnLH3qCR5zxxX0Cwke9bGRZLYSiXz5Ps
	azBRGwTRXZ44IvHuoizm+T7HWRmG3DVSGPGcMJSXwiPu2Ci0+gbBnsLugLHGzrJ3GVuT3q
	fZfUiHxlnvguOnpsbmKiRJqgsnKg11A=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=U+6ELNKm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796657631; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=gCpyCCb3FNQrGD8+PmqLPmZ0LOnQSSqVg74KEavVrhY=;
	b=U+6ELNKmsII0daEtWX8Xsz/lKs4iG3/Z/GQyPePnLH3qCR5zxxX0Cwke9bGRZLYSiXz5Ps
	azBRGwTRXZ44IvHuoizm+T7HWRmG3DVSGPGcMJSXwiPu2Ci0+gbBnsLugLHGzrJ3GVuT3q
	fZfUiHxlnvguOnpsbmKiRJqgsnKg11A=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 30984137AC;
	Mon,  7 Dec 2026 15:33:51 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id rhlTAt/RFmtULAAAD6G6ig
	(envelope-from <jgross@suse.com>); Mon, 07 Dec 2026 15:33:51 +0000
Message-ID: <73b81bb7-7ad1-4071-858c-c3fec3b85973@suse.com>
Date: Mon, 7 Dec 2026 16:33:50 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/pvcalls: use free_page() for sring in
 pvcalls_front_remove()
To: Ziheng Wei <zihengw03@163.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261206081431.97210-1-zihengw03@163.com>
Content-Language: en-US
From: Juergen Gross <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261206081431.97210-1-zihengw03@163.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------PQ7LoYoSj0s8IqKaAatUozkh"
X-Rspamd-Queue-Id: 866D61FE3B
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.92 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SIGNED_PGP(-2.00)[];
	NEURAL_SPAM_LONG(1.58)[0.452];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	DWL_DNSWL_LOW(-1.00)[suse.com:dkim];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_BASE64_TEXT(0.10)[];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_TO(0.00)[163.com,kernel.org,epam.com];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	FREEMAIL_ENVRCPT(0.00)[163.com];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_COUNT_TWO(0.00)[2];
	MID_RHS_MATCH_FROM(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.com:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	HAS_ATTACHMENT(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.92

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------PQ7LoYoSj0s8IqKaAatUozkh
Content-Type: multipart/mixed; boundary="------------9LENMvL9WE1QZkEOa6zBSNM9";
 protected-headers="v1"; hp="clear"
Message-ID: <73b81bb7-7ad1-4071-858c-c3fec3b85973@suse.com>
Date: Mon, 7 Dec 2026 16:33:50 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/pvcalls: use free_page() for sring in
 pvcalls_front_remove()
To: Ziheng Wei <zihengw03@163.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261206081431.97210-1-zihengw03@163.com>
Content-Language: en-US
From: Juergen Gross <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261206081431.97210-1-zihengw03@163.com>

--------------9LENMvL9WE1QZkEOa6zBSNM9
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDYuMTIuMjYgMDk6MTQsIFppaGVuZyBXZWkgd3JvdGU6DQo+IHB2Y2FsbHNfZnJvbnRf
cHJvYmUoKSBhbGxvY2F0ZXMgYmVkYXRhLT5yaW5nLnNyaW5nIHdpdGgNCj4gX19nZXRfZnJl
ZV9wYWdlKCksIGJ1dCBwdmNhbGxzX2Zyb250X3JlbW92ZSgpIGZyZWVzIGl0IHdpdGgga2Zy
ZWUoKSwNCj4gY2F1c2luZyBhIHBhZ2UtYWxsb2NhdG9yIHZzIHNsYWItYWxsb2NhdG9yIG1p
c21hdGNoIG9uIGRpc2Nvbm5lY3Qgb3INCj4gcHJvYmUgZXJyb3IgdW53aW5kLg0KPiANCj4g
VXNlIGZyZWVfcGFnZSgodW5zaWduZWQgbG9uZyliZWRhdGEtPnJpbmcuc3JpbmcpIGluc3Rl
YWQsIG1hdGNoaW5nDQo+IHB2Y2FsbHNfZnJvbnRfZnJlZV9tYXAoKS4NCj4gDQo+IEZvdW5k
IGJ5IExMTS1hc3Npc3RlZCBzdGF0aWMgYW5hbHlzaXMuIENvbXBpbGUtdGVzdGVkIG9uIHg4
Nl82NC4NCj4gDQo+IEZpeGVzOiBhYTdiYTM3Njc4MzAgKCJ4ZW4vcHZjYWxsczogaW1wbGVt
ZW50IGZyb250ZW5kIGRpc2Nvbm5lY3QiKQ0KPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9y
Zw0KPiBTaWduZWQtb2ZmLWJ5OiBaaWhlbmcgV2VpIDx6aWhlbmd3MDNAMTYzLmNvbT4NClJl
dmlld2VkLWJ5OiBKdWVyZ2VuIEdyb3NzIDxqZ3Jvc3NAc3VzZS5jb20+DQoNCg0KSnVlcmdl
bg0K

--------------9LENMvL9WE1QZkEOa6zBSNM9--

--------------PQ7LoYoSj0s8IqKaAatUozkh
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsW0d4FAwAAAAAACgkQsN6d1ii/Ey/O
Cwf+MbZMqBeHZkV0yCYICl547wUhiit2oCFC+7sfMw5PRHQq/ANR+6yo7cTljNqTzQlTGIChEE3C
5jn4vQHPNy9SrEISusqPe6kCTMyTEgrYIs032fCrdY96pKBB6zZ234NaDD/dRa9xVdO4SNZKiaFc
Fu3ikS8VhrzixrSMUKEBHL3f7Rg98Por5p30ObONhTV3dzRmHrIxX+4C3FUdA17OsR2NpWaXxld7
NkIN3BuQ0PFTOQgmqDo3KO5uT98CDCq/Mm4k3XwRg1ToEbM+W85XY8E7Iuwar52c2LRrtcI6YJ5h
x8Oddci84JcKGVKMWoDRSPc+K1QdSw5BB5dB+hwSfg==
=s3ie
-----END PGP SIGNATURE-----

--------------PQ7LoYoSj0s8IqKaAatUozkh--
