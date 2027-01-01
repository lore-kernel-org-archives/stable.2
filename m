Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779370;
	b=LYM8fz72fULXaEKCo4RX0hYgKlhGNO0qG5N0QO4HL11wopwSJuR4B0CmWlmMdQ8r3VZv
	 H0+hLJ8FqmtwcCv27rSu+Cs+UyXKl4s93n8bAfw4j6yvN9T78Jwe7RM+oe06KLE31biIG
	 8+DtzNQ4i/u3jRXbUcsHQUURIWBYIM3lUtslCnmx8gzgGIF+RnWR9te006hyyLvXVIEK8
	 9MgPePs/bDB1Onr9RKMULrft82BKvENiMMu4vMHJA04vAN+9rUfQUxLNqW5wqG7u+UvRn
	 U5NRGaknTq81DnS2W6GHyWITK20Van0ooizBx4/LouHqojhwVoc1lLOT4hmNFLUF4XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779370;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=EnAnGpoHkjzZr13b5YZk6TR155tbCL4nLkIVMf2fwtM=;
	b=SDZBArESuPzFK5ANFROT4Wd3sn1F51EDxtfmMPMI6r2R+h2fz0nPQcf4xiNNjh43h4Mp
	 eeOy8f/vu03GenVmZYexzPg8O5iELL/baAvM6REPp7++yzxALACB940XdQIV7fuKh+9i+
	 tJezXRbFhCTWP0B24FwbTrSTn/0lMhqqWKXZtIe0ga/6FrZWqFXJYMmEufNQNThQgAfCv
	 BDlLfgWk5Z+EcEQNToxboKELwWH5RTeLR8rlM8pcfZj8ehLci2JGCM8+UxywYSsZD0b95
	 1GC/M3PMvPj4BWILpDM3GMDmMf6RGkIuULk95rVgqX6bkydtzPtaxhSNMRdHuaEWHmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jK679FeP;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF48606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 04:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF48606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=jK679FeP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798779366; x=1799038566;
	bh=EnAnGpoHkjzZr13b5YZk6TR155tbCL4nLkIVMf2fwtM=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=jK679FePBSgSnWs0XJFm8s/tzIT5dCPwcW/kGqY2hSzVDRUE+mkx1psdKKcr1tfsD
	 HU6x9HPDCnbk1KRvuJcamyXSOA/VTNmjzizosO02zvzd4V+CZSqDQZbKd4qsC2NGsc
	 +mGbaEyy1QHenXmILp76eLA0MhGp/aAvysO23YDnWfsI13hlnt7SH+HFS7lGQY2k8S
	 oN9I8bohaJhSqXCktL9+3hix8pikwOigzOH6h4kXdP9gY7eqygsE9phfIWMnzLcDvw
	 PG9NMxkqLe3FMMalYWJ/DOznXrLz7KZOa0s8ezWfZoQ2LWWPEHMSAXK47bxZ8b8C3F
	 ONTv//WcdjI/Q==
Date: Fri, 01 Jan 2027 04:56:02 +0000
To: seffox@proton.me
From: seffox <seffox@proton.me>
Cc: Aaron Conole <aconole@ovn.org>, Eelco Chaudron <echaudron@ovn.org>, Ilya Maximets <i.maximets@ovn.org>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, dev@openvswitch.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: openvswitch: keep room for the packet when an upcall dumps actions
Message-ID: <jdu3Qm0tY2cEaka2T6ZIvtPtHZt4-Xd_JzTechkf88g6WtVOaNivlSMrTpAVQ2AhXrM3n1pdXun7JbUqB7JzyfmeiuFObS1DUEmU3d6_XVc=@proton.me>
In-Reply-To: <20261227-ovs-upcall-room-v1-1-3e57c2fa7125@proton.me>
References: <20261227-ovs-upcall-room-v1-1-3e57c2fa7125@proton.me>
Feedback-ID: 59307760:user:proton
X-Pm-Message-ID: 8be44301b9c8cb311762fee2b574be28acac3afe
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------f96b0aa9e6b7a3449af52d0212b8ebcef12255f29555d2fd19219143302d4445"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------f96b0aa9e6b7a3449af52d0212b8ebcef12255f29555d2fd19219143302d4445
Content-Type: multipart/mixed;boundary=---------------------3ff74b94c19e61a96b49c28a5cbc3c2b

-----------------------3ff74b94c19e61a96b49c28a5cbc3c2b
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

Hi,

Sashiko left five points on this one:
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261227-ovs-upcall-ro=
om-v1-1-3e57c2fa7125%40proton.me

> Should the documentation be updated now that queue_userspace_packet()
> deliberately omits OVS_PACKET_ATTR_ACTIONS here and still sends the
> upcall?

The comment is wrong, but the old code already dropped them when they
didn't fit. If you want me to update the patch to add it I can.

The other four were there before this patch. The one about
user_features being read twice is what Minxi Hou's series is fixing.

Claude pointed me to the review and we went through it together.

Seth (SefFox)

-----------------------3ff74b94c19e61a96b49c28a5cbc3c2b
Content-Type: application/pgp-keys; filename="publickey - seffox@proton.me - 0xB8F3B45C.asc"; name="publickey - seffox@proton.me - 0xB8F3B45C.asc"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="publickey - seffox@proton.me - 0xB8F3B45C.asc"; name="publickey - seffox@proton.me - 0xB8F3B45C.asc"

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tCgp4c0ZOQkdYd1NlMEJFQURoR1Bq
MFdBNUVqZjByTHVpU2VwQm43Z0VzM080MDVmN3VncUw4dmpIZ0ZPODYKWnZ2STZ0U1VvQmprRmto
cE1TVlY5aTUrSTZSMWpzNnE3cVNCOXd4QlNQT3dkTHIrYmJPRi9CampLeUUyCk5aN1NDL2kxOWE2
cWlqSkFBVGlPZmRZMzF5TXlzQ3h6UE9WMytKRkJzMm5TUGR5Z0lraFByWHFJTVQyNgpqaXNBYVRi
NWVJZEJMZW1ZVnVBQUhFQlRReUlPazI4a1lTTDlHQjA0bUhkaUtyWmNTaXB3RmJJdE12ZlEKUEVn
Q0FjSGhTL0hWU3FJc2FWajNYOW1qcVcyRG9haHgxeElsUEdtWFE5aTI1cTIzVjVjR1BlOFlFOTAy
CnhOY3NnQUx2Q1hkbmtraWhxeklKSjBXVWVIOHVFSys3U2VGNkQ5aWFyLzBNL3hKbHkwaWowZVlM
VGFMSApRRTQ0cWRHUjRNYUFMdXJSYUlpVklscng5SWx6bWdIUnhISDRTTS9PN2Fsak1TZ0w3TjVw
Y0FCdURlWm0KVmZ4ZjhYcEhlWlU4bk9qTjYrTkNJZFpnWnIvVmJMNG1oUUs3YUlNTW5vRVNaMkF5
eTdVN2RiWUNNYjdyCkJ6eEpXb055RjZiL0NPQW5WS0drNXNTYldVWEI5SUZHVi9CQzdYUkZDczdo
dGNVTzZFODB2UWE3dkNUNAplMXFrMW5lM3NZMmw5RHpSZTcyZkc3NFZzb0tOdTdnQjFVZUFGellY
OUJuUHdFWDdJVThGenNmeXVEczYKaFlTaVRvWE1aSUlQQ2I1MDRUVDR5cjZrRDV0V3lWUDBYaWdK
T3Q5bUp5YTdHY1lZWnNvaURtZlBNSitTClJYSWVjQ2xOM2Yzd3VqYzd1amdONlZ0WW5xUjZwclNr
YUZodUJ3QVJBUUFCelNOelpXWm1iM2hBY0hKdgpkRzl1TG0xbElEeHpaV1ptYjNoQWNISnZkRzl1
TG0xbFBzTEJpZ1FRQVFnQVBnV0NaZkJKN1FRTENRY0kKQ1pCS1hiZTZrQURmbUFNVkNBb0VGZ0FD
QVFJWkFRS2JBd0llQVJZaEJManp0RndaOENWNjVybnpTa3BkCnQ3cVFBTitZQUFDUjhRLzlIMTdQ
VHpKbTFzNlkyaUdUMjVvNU9PaEc3WkJKeG1UY09ML3VwUEVxUFBZSgpvVlFLUGxiMU9VRWNpeWNi
R21TWEx5b0RzRjZlWDVDNURvY3VySjJnU2gvQktnV0Q2bUlBRStvUlpxNEkKeXpjWlNFVWpaTmZQ
RWNkSlBMUGFsS0dGMFlSRDJweitzZXNvcHdxSnpIdDlraEhWT1hPdzhVeGRpR2NvCm1pZWdmbzVN
bEg5M05JY0tVTjM3UWFxQlNIVm4xamZKYUlWM0Vkd3ovQ3VWUk96NVVRS3B4WVJNVXROUApIZDhD
RGJzS3BJQ1lGbnJ3d1o3Y1l2b0F1QzQxYUZpbFRqWjdsckZGVjlhL0lCdlByVDNMd0w1cHNOMTEK
cGt5Z0ZCTnJRQWpmOHk2RXlZQ0k2UWgyT3ZJWGh0VzdkMy85a2RwUExVOENIYThjdG5JODRzRFVO
eXBUCnRCOTB2V3BFL1lycEd0U3o1Z1UxN2g3ckJxbWk3dlhnemJwRXlrQVpyMC9wRW0rMEV2cUVO
dWVteGJySgo0WG9uV0JKTmpITkg5L3U0K2xlZzZMU3dNMnJwenROdDZTM01yZENBZWFvMHJhc1BD
WlVUU0V2ejNsQzkKWUZlUHFRZHZ0V0xWL3JqU2IvYmxqRVV3UXA5eDA1SmJyN0ZnbzdoTm9iUTFP
SFE3T2pGMm13SVZHMm9WCkhESDB5akNaeWRRb0gzOStvNEY5NDBEYVhQNDlzSGJTY0JwdmwzajVn
RVVtdFpnQmsvTGVIL3hWbUc1dwp3NTNPZU9MY0pkOVlHdmN6NXFDeVB4ZjFlN3lId3pwajBIcy8z
d3NIWmg3NDhSUXdYN0wveWptZm1VQWEKY096SXhtVmRqVGlCWjJVRUl2RGRRRUtPTmVwS3NMa3B0
bG1ISnFMT3dVMEVaZkJKN1FFUUFKZnNZZFVCCjVNMUI4c2diTFpMYVBrbTZRRFBWK0lPQjBmdXE2
Yk9Tc1ZDZ2E1STJhMnZCNk1qeFNNM016Wm1wcHpOUQpCNVZRYmNQY05ZTlRzbzNra1M1eWJib2pP
UVIrQVBQclNyZnR5RjdNV283SmNJS0NncFMyZXpVaVB1MkoKOGI5WkV6WTNqZm9iM1UxTTU2Ykdn
NCtseElYQWFobmtHbUJkNTg3Y2RrL1NXNk5RYmQvRDlaQ0NCWVAvCmNzdlJ4Vm11enRpOVQ1QlJi
Q1BGUXRhUnhBMkRSbHlla2dtMFM5ZDFrUXpIV3dtdktnWVBTd21DMk1lOAo4VXBuMndCdkJEcWY1
SUN5M05saUlOQXpOck1ZNU0rL211cCtnR2FLNU1ZMy9IbmlrcndXdzZBc1QvN2gKU3IzbFRHM2Jj
Qk5zbnIrR2ZybGZrRWNFNGtkbWZwU2hmWjhuVWZxQTZjTWZvYk5MbVhXajRXeVM3S0lYClRiNUVo
aHlqZ3ExTnJlSnlqWmZzc2RKWVFwM0hHOFNQZFl6MnhYR2pNemx4Y2V5RkFtQmc5aVBjbThYZAp0
QitqeC9sVkZJL0x3Q3JuMGlwKzUxLzh0UUZFbStZbjd2cHMwSGl6OTJET2NDSmJmbFFJa0JsODNS
N3cKSjhrTUVqK3pZT1Z1a3c0QTVXRXY0S1c1dDN3YUlBU2V4NURHbkE5WlMvM2RkdStSMFVUVmVr
NXp2V1FUCm5tUGJoTkNlZHRuVUNUeGFJazZoV0NVOU5NNmNqby9rbUNBc0NwVVBJdVB3eHBpTlFK
Tm03cXhIN3pPUQpoaWtPQzFTMEoxc2IzMFR3Y21yakRWY281TUpMdVk5L0lFZ0t3MFRyYUFwT0sr
Sk9FU2xNSDAyZTUzME0KL2tUdTZ4UU0wcXNpVFVGcEFCRUJBQUhDd1hZRUdBRUlBQ29GZ21Yd1Nl
MEprRXBkdDdxUUFOK1lBcHNNCkZpRUV1UE8wWEJud0pYcm11Zk5LU2wyM3VwQUEzNWdBQUdmNkQv
OWhndjRQeTdoejZaOXRwNStwWW1PdAp5MmlEVDRHZHZiQnozQ0NWcDN2eXg5QjdpaTdzSGpxN3RC
WFNUZWJrejBIZUoySFJEcVl0Zkx1WDlVMy8KTWtyTG54c2hrNkkzZm5FWWd6T3RtelZac3ZYajQy
WU8zWWtOWFlzc3ZZUFZwdjR4MTNWbC9zTzZWazlSClRVVWtjRzhoY1Rsc0VGRWVhL0pwVXd4MVJY
MXQ5VmtQUVNoOVVSOHMzTCtlZ1k3MTh5TU5xUWd3NTFPagpXSllHMEdPVFg5bHJOSHIydTlyS1Ri
NnJMOVVYSU1kN3dZYW1KRmV1MDIwS1NLRXMyTUw4ay9sQ0pPa0sKcGsxWDJZcElpRlNxbG84aUZL
cFZjdFNLVkxSdlptempOeTNyYkx6b3MrTGZRWnkwTkV3ZllWR2UzMGNJCjhQSXRaUTllUE9RU1dw
cHVnU2FISXc1eGYrL0JDQ2xGYzJlak1oc2FmNDdGbUFEbHVidVFWcnVpeWZINQpiUWlvajduY0Ux
YmxhTW9ETTVUbjhKeU13NGZzTDFpZG1odW5odEFVcU1SOWpxQlprSTBvRi8rZG9RazkKOVVyOUhV
MktLNGZPQllvS2ppMktUVFBENVhPTHZ0SWMyRy91WExjVjlXZnE3bjBGTU5sVzRTcmNqNWxsCnBZ
elZQaEZzYUMzSHY2QjJqSk9FRWdKdVNkRkhjMFd5YmlrRVM3M0hDMFBBNkpGb3hFSS9VaTI4QzQx
cwp1SWNHWXhTRTg2Y2dqcnlwazVocGxnU0hXd1JONDZiSmcyVzFnckJ3WXZxU2djdDd5dDZtQ3dY
eEVtOVYKNW95emtFS2NkanZVYlBrWWlSMVlhS0tWVHVlejlHV1lyaWxuM0hjN3NKd1h4S0Vycklo
UTQvbytnNE5NClVnPT0KPTZHWkQKLS0tLS1FTkQgUEdQIFBVQkxJQyBLRVkgQkxPQ0stLS0tLQo=
-----------------------3ff74b94c19e61a96b49c28a5cbc3c2b--

--------f96b0aa9e6b7a3449af52d0212b8ebcef12255f29555d2fd19219143302d4445
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wsG5BAEBCgBtBYJrNzHiCRBKXbe6kADfmEUUAAAAAAAcACBzYWx0QG5vdGF0
aW9ucy5vcGVucGdwanMub3JneLoTATB0H+jtWA04p7lb4CNSOCegb+LpKGDX
B5QrzEwWIQS487RcGfAleua580pKXbe6kADfmAAAaioQAK5TZtBAiAkK1GbL
YniQMgE2+w7V/RH2nQkFjGk+vjvIY5FfKLxjC1LV9el0ih4/l/nvBVU6qx1d
l/Uiu+vCThTozGMbdsO2WxRgwfcgZbR4ZBAqNNQDcBQGvdDGeFkljeRer6wo
j6U/VeivnryISVV22WqOBJOr7ucad9MtByNOehGLCXhbURasxks4zwAt/NC8
TPN/2HNxfkF5Fy/xaLLUmNYoP2nysW/84LLUdJSMTSaR38dSYIiFyOnfHJAP
3JkqT08w4FrqayUnlSoHJr8I1CBIJcX/w3fuy/G4al9mueObRPuswA3ILl+n
ELjptTxC9Zx06QLDUbUzNkRMnk8VPxL694ynpZ8ulSldsP9gNiXMmEXew2uw
Ez6/fk5nOCH5F/uC3i7LnecTvyIdoRSLRJjA7YoMnFDalRkumscMAOdadIBW
LxDvhkZPK7a+wfikhvCj6UMr8f5rFru5h7PIQZB7OqCiwRvBJ7hIx7Brr0lO
s5Zm1JbCLH9yYCT+xoZJviNL+oyXOJI6elTlLnJDXgMIVa7UDRSwcdjdFnH3
DZAPVY4LtSZ72IU8aJ/txyj2LT2FkfL63IXaMso/EoHqWDUIqPW6y7PwsmR7
4VY+oP/rfXHoC5xyyHY6dT3HZkDJgh1kLVhnd0JbntXLJzHCq4YQdn77iiRM
No8wez5z
=lJ7n
-----END PGP SIGNATURE-----


--------f96b0aa9e6b7a3449af52d0212b8ebcef12255f29555d2fd19219143302d4445--

