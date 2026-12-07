Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657538;
	b=f81fIOoT9q8zBgE8pOFQiYqoxdx8iTsittTONmFD46MiuI8S61gm5gPK+6r8lF8Wprm+
	 F4oDijGupF+bqJ+NTUp+5QExhcpgVXNdhtWRoJLpjkL3deWAF9xQct/0OK1WA9AWwU8VI
	 GlbknN6As9nSq5FxZpZUHIdArYPzUu2MS/trRFq5L0Zy+GPLtCqhQ0GoT3XBJLwgLiTwW
	 PF4tG/xE+2Hbc6U0vRH6gZ4tva+VP0yh32XvDoBXSJEdQRE39zWGOD47YHEPx0ofG0ifc
	 fSWuQb2IUGxNHcntZUT/lZezfq1+JRc29RGTjhgmtFabHI5RElKmIDRVD5hr5mbAOuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657538;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=J+klfDP780+FP6JYSck5olqv0ikLD55tqgbXjJncvOE=;
	b=tYafpgcMRJ/stBOMfHYqSZ99ZVpuZ+DrY+f6sSOS/OUgAhGMzmDQSrYByAuA7ohu4ijF
	 U9AscRXDVtYKccvszxJIG1fNcxkJ0ReIQsdWMz95BpX6L4Mk/El8q5/YVeSNh0lt0gRXT
	 O9BpjNgJ5uVmDLZt4WxMYOj7kgUV58ll+KJQ7APv6xW9ZxMpN9l0+KZiZl7NjP+qcE75C
	 BcDRURKe57lPh1bStzbzMUOtwC9Uwgc3AmkC5o7KNQ9yMPnDxSIelRZXeyd4kg5r3+Ep7
	 aM5r0rvMk7Mrfh82K9Hs5bHF34c4zwpL+ItlZYpY415jJpQfngoafj+rnEzILdfXLEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GPRykAAq;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GPRykAAq;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B30606A6AD;
	Mon,  7 Dec 2026 15:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B30606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GPRykAAq;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GPRykAAq
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 460952210E;
	Mon,  7 Dec 2026 15:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796657535; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=J+klfDP780+FP6JYSck5olqv0ikLD55tqgbXjJncvOE=;
	b=GPRykAAqFBckUewtmzola/tgwvoEmS8b/7zJSDc56qoo+BuEWpe+zks/otrdpGUaeQubjE
	o18UTXRt7LZ8JoLZsNUpcqtXU1sHaEd7iCr110T2fQ77ohnhgHRaERVvi9T7rDzw4UZ8m9
	Hwbi98dDD9/r8rgAXHfA4AOXOd+YOb4=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=GPRykAAq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796657535; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=J+klfDP780+FP6JYSck5olqv0ikLD55tqgbXjJncvOE=;
	b=GPRykAAqFBckUewtmzola/tgwvoEmS8b/7zJSDc56qoo+BuEWpe+zks/otrdpGUaeQubjE
	o18UTXRt7LZ8JoLZsNUpcqtXU1sHaEd7iCr110T2fQ77ohnhgHRaERVvi9T7rDzw4UZ8m9
	Hwbi98dDD9/r8rgAXHfA4AOXOd+YOb4=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E0BF8137AC;
	Mon,  7 Dec 2026 15:32:14 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id miTXLH7RFmtUKgAAD6G6ig
	(envelope-from <jgross@suse.com>); Mon, 07 Dec 2026 15:32:14 +0000
Message-ID: <acb6c49d-a22f-45f7-b475-52104c80a92d@suse.com>
Date: Mon, 7 Dec 2026 16:32:14 +0100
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
Subject: Re: [PATCH] xen-pciback: Hold the device lock when initializing
 seized devices late
To: Praneeth Balasubramanian <praneethb2002@gmail.com>,
 Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261204185143.1688493-1-praneethb2002@gmail.com>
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
In-Reply-To: <20261204185143.1688493-1-praneethb2002@gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------1Ch0LFHE2RZN5YI8k8JBRA08"
X-Rspamd-Queue-Id: 460952210E
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-13.34 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SIGNED_PGP(-2.00)[];
	NEURAL_SPAM_LONG(1.16)[0.330];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	DWL_DNSWL_LOW(-1.00)[suse.com:dkim];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_BASE64_TEXT(0.10)[];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_TO(0.00)[gmail.com,kernel.org];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	HAS_ATTACHMENT(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[7];
	DKIM_TRACE(0.00)[suse.com:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.34

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------1Ch0LFHE2RZN5YI8k8JBRA08
Content-Type: multipart/mixed; boundary="------------CylZtJx4JfiuIyptg7sgoB8u";
 protected-headers="v1"; hp="clear"
Message-ID: <acb6c49d-a22f-45f7-b475-52104c80a92d@suse.com>
Date: Mon, 7 Dec 2026 16:32:14 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen-pciback: Hold the device lock when initializing
 seized devices late
To: Praneeth Balasubramanian <praneethb2002@gmail.com>,
 Stefano Stabellini <sstabellini@kernel.org>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261204185143.1688493-1-praneethb2002@gmail.com>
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
In-Reply-To: <20261204185143.1688493-1-praneethb2002@gmail.com>

--------------CylZtJx4JfiuIyptg7sgoB8u
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMDQuMTIuMjYgMTk6NTEsIFByYW5lZXRoIEJhbGFzdWJyYW1hbmlhbiB3cm90ZToNCj4g
cGNpc3R1Yl9pbml0X2RldmljZSgpIHJlc2V0cyB0aGUgZGV2aWNlIHRocm91Z2gNCj4gcGNp
c3R1Yl9yZXNldF9kZXZpY2Vfc3RhdGUoKSwgd2hpY2ggY2FsbHMgX19wY2lfcmVzZXRfZnVu
Y3Rpb25fbG9ja2VkKCkuDQo+IFRoYXQgZnVuY3Rpb24gcmVxdWlyZXMgdGhlIGRldmljZSBs
b2NrLCBhbmQgc2luY2UgY29tbWl0IGYwNmUwYWQyMjZmZA0KPiAoIlBDSTogVXNlIGRldmlj
ZV9sb2NrX2Fzc2VydCgpIHRvIHZlcmlmeSBkZXZpY2UgbG9jayBpcyBoZWxkIikgaXQNCj4g
YXNzZXJ0cyBpdC4NCj4gDQo+IFdoZW4gdGhlIGRyaXZlciBpcyBwcm9iZWQgZm9yIGEgZGV2
aWNlIGFmdGVyIGluaXRpYWxpemF0aW9uLCBhcyBmb3IgYQ0KPiBkZXZpY2UgYm91bmQgdGhy
b3VnaCBzeXNmcywgcGNpc3R1Yl9zZWl6ZSgpIHJ1bnMgcGNpc3R1Yl9pbml0X2RldmljZSgp
DQo+IGZyb20gLT5wcm9iZSgpLCBzbyB0aGUgZHJpdmVyIGNvcmUgaG9sZHMgdGhlIGxvY2su
IERldmljZXMgdGhhdCBhcmUNCj4gc2VpemVkIHdoaWxlIHRoZSBkcml2ZXIgcmVnaXN0ZXJz
LCBzdWNoIGFzIHRob3NlIGxpc3RlZCBpbg0KPiB4ZW4tcGNpYmFjay5oaWRlPSwgYXJlIGlu
aXRpYWxpemVkIGxhdGVyIGJ5IHBjaXN0dWJfaW5pdF9kZXZpY2VzX2xhdGUoKSwNCj4gd2hp
Y2ggZG9lcyBub3QgdGFrZSB0aGUgbG9jay4gQSBkb20wIGtlcm5lbCB3aXRoIGxvY2tkZXAg
d2FybnMgb25jZSBmb3INCj4gZWFjaCBzdWNoIGRldmljZSBhdCBib290LCBhbmQgdGhlIHJl
c2V0IGlzIG5vdCBzZXJpYWxpemVkIGFnYWluc3Qgb3RoZXINCj4gdXNlcnMgb2YgdGhlIGRl
dmljZSBsb2NrLg0KPiANCj4gVGFrZSB0aGUgZGV2aWNlIGxvY2sgYXJvdW5kIHBjaXN0dWJf
aW5pdF9kZXZpY2UoKSBpbg0KPiBwY2lzdHViX2luaXRfZGV2aWNlc19sYXRlKCksIHNvIGl0
IHJ1bnMgaW4gdGhlIHNhbWUgY29udGV4dCBhcyBvbiB0aGUNCj4gcHJvYmUgcGF0aC4NCj4g
DQo+IFRoZSBtaXNzaW5nIGxvY2sgd2FzIGZvdW5kIGJ5IGEgc3RhdGljIGNoZWNrIHRoYXQg
dHVybnMgdGhlIGxvY2tpbmcgcnVsZQ0KPiBpbiBhIGZ1bmN0aW9uJ3MgY29tbWVudCBpbnRv
IGEgQ2xhbmcgY29udGV4dC1hbmFseXNpcyByZXF1aXJlbWVudCBvbiBpdHMNCj4gY2FsbGVy
cy4gQ29tcGlsZSB0ZXN0ZWQgb25seS4NCj4gDQo+IEZpeGVzOiBjZDlkYjgwZTUyNTcgKCJ4
ZW4vcGNpYmFjazogU3VwcG9ydCBwY2lfcmVzZXRfZnVuY3Rpb24sIGFrYSBGTFIgb3IgRDMg
c3VwcG9ydC4iKQ0KPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZw0KPiBTaWduZWQtb2Zm
LWJ5OiBQcmFuZWV0aCBCYWxhc3VicmFtYW5pYW4gPHByYW5lZXRoYjIwMDJAZ21haWwuY29t
Pg0KQWNrZWQtYnk6IEp1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT4NCg0KDQpKdWVy
Z2VuDQo=

--------------CylZtJx4JfiuIyptg7sgoB8u--

--------------1Ch0LFHE2RZN5YI8k8JBRA08
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsW0X4FAwAAAAAACgkQsN6d1ii/Ey9y
gwf/Y9YZEmeE7Shz/8VZzvxOg+662iUIRippdrjLVBdzr//YsphEycUUYX6GOdx0b6IUmWvAUpH5
/031CHgNtZa/1iw8CXy3PQKuGKNxrkhQuZCya/jbp0OhYXHKLnuWJGodQNJ99pCZDVOe+L4SqIf/
/+URf47fR7o0WZnJpIl+IeM3Vx0/oBlYHQ7XHUbuiBXC7QCQfIXyxGtlznIiyti4/1EIjCM7DJji
QAX7hDZ6kmqh3i0mSD3y/u0jPjfd64CMlBg+cHg3nMg1U/KBsoNV1cDfBeNwgqPlqaCNDVBVPV7Q
DlDjooeDDxeXzCMvcAw0EXewTODO5l22J2Xj8a1XeA==
=9mNf
-----END PGP SIGNATURE-----

--------------1Ch0LFHE2RZN5YI8k8JBRA08--
