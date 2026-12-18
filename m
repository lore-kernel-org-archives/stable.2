Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604225;
	b=yHbjaMinHid/YwDoUsIG/WQkPDpMSb4YYCSUuSj6Il37v4Tl+nmrexR4PjJ9axVB60j3
	 eVx12zx1kAyhgoHChqolxi05gWkw7MMsARcu7toMeckOWggL1+w8QVjS3evCk2jQwfFMq
	 APP8I4rFovaBC03DNmNHm5cD0vUC3647fArxZqOXQE5TqGTSkgvwIqo9RjKxx1GrHIvjF
	 SAn+2HK36m8Pp+eiu53XkFRbVPBSyddwTnW2f0289zFUbMoQdcsnTu7Nt5a8vuNhPu3ek
	 jG+qBdPZ7jwy4CwTaaC2IhazpRfleDXjpgZB49ZaO7A1vWIUkEX1RQxjcQ9f4IArvhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604225;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:User-Agent:
	 MIME-Version:Content-Type:X-CMS-MailID:X-Msg-Generator:X-RootMTR:
	 X-EPHeader:X-CMS-RootMailID:References;
	bh=tTSfnc7TwP0P0ojgNQai9OzamduYbWp+iuiLDm5cPq0=;
	b=Dax7JqWUndQJGuQLhoQ6kGBMfGbwpdvzbul2unj1ieTDOporplXbsWqYsrNZ9vtB0fiJ
	 U69UEWZ9W8oYVfOxW1ogrpjEe/yc/AnM/PuT/r384eVJoGbADTzP0oQNoxmjIHc9JyqnL
	 a1iwi+GYHt3XbRqjDOXKZhUOF6klh3e9Cg+CqaWabi0MnHYbQ8OokJH+44ygO5kX2iquv
	 Nz+N74N5uNeP4fw9flOQaR+FcpC8EbAIHQqrwGFwSGgnfpl+hurqVL6Q2D/YghBXyTS+c
	 qKGz4ag6UgyYBR+kfiRCUenh8ybO4hecjIiV9XJPORuIP7w3S2EmmfjQEz3QX/m6n9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=rALe1ir0;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B00606A333;
	Fri, 18 Dec 2026 14:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B00606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=rALe1ir0
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261218143022euoutp0116248b598b75a33e23b8fdb73d6d7e28~yX4Q2k6QC0403504035euoutp01X;
	Fri, 18 Dec 2026 14:30:22 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261218143022euoutp0116248b598b75a33e23b8fdb73d6d7e28~yX4Q2k6QC0403504035euoutp01X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797604222;
	bh=tTSfnc7TwP0P0ojgNQai9OzamduYbWp+iuiLDm5cPq0=;
	h=From:To:Cc:Subject:In-Reply-To:Date:References:From;
	b=rALe1ir0BALy2gcpF+oPw/mOSgLo3V4KIxlmyDLMeo8IbFZZUeq/CpbKV8SfoV8YI
	 +YEpc6smvEs+/zGeYFVZIv5nXnqs4FEP69/GONitqnlPaolRLtle3c2WhF+OwesKK0
	 rJwARMA2qXODuMZOUqAPGePVqE4n0TB3RBS01Y34=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261218143022eucas1p14f1bbc944547c63578a0bec4cb2bc92b~yX4QjRUs32640726407eucas1p1T;
	Fri, 18 Dec 2026 14:30:22 +0000 (GMT)
Received: from localhost (unknown [106.120.51.111]) by eusmtip1.samsung.com
	(KnoxPortal) with ESMTPA id
	20261218143022eusmtip171bf060b5f13e5fb7f57ec1b16c8864d~yX4QfVM372891828918eusmtip14;
	Fri, 18 Dec 2026 14:30:22 +0000 (GMT)
From: Lukasz Stelmach <l.stelmach@samsung.com>
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,  "David S. Miller"
	<davem@davemloft.net>,  Eric Dumazet <edumazet@kernel.org>,  Jakub Kicinski
	<kuba@kernel.org>,  Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: ax88796c: validate the packet length from the
 RX header
In-Reply-To: <oypijd1p7e8za2.fsf%l.stelmach@samsung.com> (Lukasz Stelmach's
	message of "Fri, 18 Dec 2026 15:00:05 +0100")
Date: Fri, 18 Dec 2026 15:30:18 +0100
Message-ID: <oypijdwlp67jb9.fsf%l.stelmach@samsung.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; boundary="=-=-="; micalg="pgp-sha256";
	protocol="application/pgp-signature"
X-CMS-MailID: 20261218143022eucas1p14f1bbc944547c63578a0bec4cb2bc92b
X-Msg-Generator: CA
X-RootMTR: 20261218143022eucas1p14f1bbc944547c63578a0bec4cb2bc92b
X-EPHeader: CA
X-CMS-RootMailID: 20261218143022eucas1p14f1bbc944547c63578a0bec4cb2bc92b
References: <20261218022406.136649-1-guozh23@xiaopeng.com>
	<oypijd1p7e8za2.fsf%l.stelmach@samsung.com>
	<CGME20261218143022eucas1p14f1bbc944547c63578a0bec4cb2bc92b@eucas1p1.samsung.com>

--=-=-=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

It was 2026-12-18 pi=C4=85 15:00, when Lukasz Stelmach wrote:
> It was 2026-12-18 pi=C4=85 10:24, when Guo Zihao wrote:
>> ax88796c_rx_fixup() takes the packet length from the RX header and trusts
>> it: the only check is that it is the complement of the value in the next
>> header word, so a frame whose two fields agree with each other passes no
>> matter how large the length is.  The buffer, on the other hand, is sized
>> from the word count the bridge reported in P0_RCPHR, and may be much
>> shorter than RX_HDR1_PKT_LEN allows.
>>
>> With netif_msg_pktdata() enabled, the length is then passed straight to
>> print_hex_dump(), which reads that many bytes out of the skb -- past the
>> end of the allocation when the two lengths disagree.  A malformed frame
>> is enough to read roughly 2 KiB of adjacent heap into the kernel log.
>>
>> Reject the frame when the header length does not fit into what was
>> received.  Such a frame is corrupt in any case, and this also keeps the
>> length used by skb_pull() and pskb_trim() inside the buffer.
>>
>> A userspace copy of ax88796c_rx_fixup(), given a 64-byte buffer from
>> P0_RCPHR and a header whose length and complement say 2047 bytes, is
>> reported by AddressSanitizer:
>>
>>   ERROR: AddressSanitizer: heap-buffer-overflow
>>   READ of size 1
>>   0 bytes to the right of 64-byte region
>>
>> Fixes: a97c69ba4f30 ("net: ax88796c: ASIX AX88796C SPI Ethernet Adapter =
Driver")
>> Cc: stable@vger.kernel.org
>> Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
>> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
>> ---
>>  drivers/net/ethernet/asix/ax88796c_main.c | 8 ++++++++
>>  1 file changed, 8 insertions(+)
>>
>> diff --git a/drivers/net/ethernet/asix/ax88796c_main.c b/drivers/net/eth=
ernet/asix/ax88796c_main.c
>> index 11e8996b33d7..5f7c1902152a 100644
>> --- a/drivers/net/ethernet/asix/ax88796c_main.c
>> +++ b/drivers/net/ethernet/asix/ax88796c_main.c
>> @@ -469,6 +469,14 @@ ax88796c_rx_fixup(struct ax88796c_device *ax_local,=
 struct sk_buff *rx_skb)
>>  	}
>>=20=20
>>  	len =3D rxhdr->flags_len & RX_HDR1_PKT_LEN;
>> +	if (unlikely(len + sizeof(*rxhdr) > rx_skb->len)) {
>
> This is never going to happen because the rx_skb->len as calculated on
> line 514[1] is large enough to accomodate struct rx_header.
>
> 512        pkt_len =3D AX_READ(&ax_local->ax_spi, P0_RCPHR) & 0x7FF;
> 513=20
> 514        w_count =3D round_up(pkt_len + 6, 4) >> 1; // <--- 6 is the si=
ze of struct rx_header
> 515=20
> 516        skb =3D netdev_alloc_skb(ndev, w_count * 2);

The values in struct rx_header are generated by the hardweare (not by
a remote station) and are assumed to be equal to those accessible via
P0_RCPHR.

>
>> +		netif_err(ax_local, rx_err, ndev,
>> +			  "Invalid packet length %d\n", len);
>> +		this_cpu_inc(ax_local->stats->rx_frame_errors);
>> +		kfree_skb(rx_skb);
>> +		return;
>> +	}
>> +
>>  	if (netif_msg_pktdata(ax_local)) {
>>  		char pfx[IFNAMSIZ + 7];
>
> [1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tr=
ee/drivers/net/ethernet/asix/ax88796c_main.c?h=3Dv7.3#n512

=2D-=20
=C5=81ukasz Stelmach
Samsung R&D Institute Poland
Samsung Electronics

--=-=-=
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAEBCAAdFiEEXpuyqjq9kGEVr9UQsK4enJilgBAFAmslQ3oACgkQsK4enJil
gBDHpAf+MnmMPeftvv3bzXPOrJKU1EbcSJEe+lUwdohphfToBKTLTkycoFMsKdtJ
onOE5Jmv2qYzGxjjHxKZXJ3GLn70c/+T9yAi8tYMPT1fBRa+QQKqSYm/hVKRDTfc
sUqJUWC/dMVj89V8aLTf40jt+EJ51DdKCxQY7W1Q5k0K3r8e0bfnsk+f+JEqABjR
bYXApvUM/C4GKGudJkVMZZyaxVApK+1nbcMooTUPBZ0Td5GcFLbTbIvUBJrwb0TU
aEz+ADE/fNJRBfjXeicXiEa0U+akDG/HQwIO4gju8WmQMt0NFMZilzdUKC5xacHD
0cm4/ShA5CF07+FbhuAqG8sNlNpYxg==
=0LuY
-----END PGP SIGNATURE-----
--=-=-=--
