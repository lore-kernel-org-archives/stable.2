Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888414;
	b=IFFZNeg3o0GZTcTT56HpA1/tVyR4mJY5XBTt29jFBgJwPDjcOzOJ26rUbmTrRKui48ng
	 XnYwwK2qzrslROAG2u1QJCtajnAz1EFA3S2hroJjmkWXPM217EN4XtA9WXxsdPU0k9vte
	 m3ISGgDj2VwONYKStmXWiEWxkJA5jAl710X8a1kxbJ7cVtLN/xhe5dVjfc1KQzH9KZo10
	 oZfJafgvjhxg+QUE5zpS6xHeuJccXbHyHxxARnbus33fC9wLQ1/Yx3+QlzMTebWpcmytR
	 hbB2mGqD8Mu318PXJDANBDdC5X06wc78um/FVd3vHhMmpmAIHEBZL+CuNWuEQsf2aOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888414;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=9rP8ltVOa8ZYaKUFAjFY/lOyMqtJN3T3AS76ccMZUio=;
	b=kKglswrpIwuxjaHFjJAfUHi9/R6FStVPCNdmbWS1V5cCB73IKR5kY1kjDdFkhaCsY954
	 nULphb0hhfFECw8i5pn6AFytpuFfgwDSftFLhcq78gHggG1N+63g7coqPMLTAC6TJKDLC
	 0k8fWPBsgAfxX/5rAbe5R6OzAgPPd9XP4qNXaC9vdnEQCptNg3O67VyErl37QMYAWprKV
	 Vmi3sr9K+KwMtdfsnCiuf8S1/qXpWfRgOD5fJdxdvPJ6BG0UywoF3j0vqLhKxDDYBOukh
	 +1uBe4sXWryxeH/Y6A0j0LOowmuH2i3kRrLbwB+7JDqApJd/Gs5NOMn6XKmVDYpgG3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=bfO7ZhMY;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1088606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 21:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1088606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=bfO7ZhMY
DKIM2-Signature:  i=1; m=1; t=1797888411;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:N39/STGpENndVyECtf7VhxpTwoQP
   O0bHvaB8eHPOjeANfKxTX7uHGqhSvXkYT8LHtZ5yN8ETvijTJs2zdWjGHDlR0S/aPA2t+HU/9Ql
   9YcPv+wUTQSpqT7Q3HQgNyczvqNgNqLh93CCSuGy2F77FJaCaiHBa8HExB3CZNnqN9skz82zKZw
   D+dsx7ZYreQxrewQ0Ox0MT1xe2cbCZy9IMH+fFzir2X6cFvCMRl+GzrNvK2HdiFvwzAd7XuzBWd
   G74AMvJ1hcM+3rCYOsivb6N3p5y2vyjc8Oii5zVk8r/ZnXkxeokF6VLHDe6NhKF2S+2a49f/7UN
   DIANIuE6p5C0vQ==;
Message-Instance:  m=1;
 h=sha256:
   czyTNZSNKoYx7nHAz8IeTnLu4ribc0jnZWZrgK9PGVA=:
   MvoZlPIBVfB9HG4LcqTIoTxYeskLFgRWsilPtCQt44E=,
  sha512:
   DKDnkkFKbEwPeFzwuI8dWnuQf1DQMf3VB7s8agLWuzE3bxQQRZK7c4RxT8Yqbdj1ncPAbL8h8yfcOKof5FUBuQ==:
   YpRPyne1UPX7FRQT8+DUM6F5AOSVkEOkemuR1owZd+LTkp1WbwMHqu61WmJli/wQoIy7/AdGZYNcU3DMfnqxPA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797888405; x=1798493205; i=deller@gmx.de;
	bh=9rP8ltVOa8ZYaKUFAjFY/lOyMqtJN3T3AS76ccMZUio=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=bfO7ZhMY04gIQCJeYvPSIgwAaVXcHtkzbYRXz1JtiWxz5akWmrLdL/tmAhnOl4Ib
	 snhWQZFpHSYodwTqf/cfutkWVZb8gZpBcgFQWRTM7IxrA+HO6S7/Dcep+DWEuvQEd
	 7SVhCsnLJ+5vNXMplj0m7v9JapB3VXgRTl3FD+CpYQiFTGxI/he4YsQ56C6vbAGH8
	 xGl7Wdo5TKj2SSzcYcSS/tWjM7M0PAvwBsWsh3xL3mMR1qiCUsL9tdbrV3wMMHm/V
	 sX6mUa4VOpUhbg9ipu14RDurJ1uyvY7ZYEkCxCahD/QusbkZfZ0ZfWSPuoHy/Z+dU
	 OcwDgQ6usGR1IKazgQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MZCbB-1xslU40dJx-00Ybxb; Mon, 21
 Dec 2026 22:26:45 +0100
Message-ID: <07e90290-379b-400c-ace4-bb8e5a8630a6@gmx.de>
Date: Mon, 21 Dec 2026 22:26:43 +0100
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
Subject: Re: [PATCH] parisc: Drop csum_ipv6_magic() inline assembly
 implementation
To: Matt Turner <mattst88@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: linux-parisc@vger.kernel.org, stable@vger.kernel.org
References: <20261221-b4-parisc-csum-v1-1-6c740bf00fd0@gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 xsFNBF3Ia3MBEAD3nmWzMgQByYAWnb9cNqspnkb2GLVKzhoH2QD4eRpyDLA/3smlClbeKkWT
 HLnjgkbPFDmcmCz5V0Wv1mKYRClAHPCIBIJgyICqqUZo2qGmKstUx3pFAiztlXBANpRECgwJ
 r+8w6mkccOM9GhoPU0vMaD/UVJcJQzvrxVHO8EHS36aUkjKd6cOpdVbCt3qx8cEhCmaFEO6u
 CL+k5AZQoABbFQEBocZE1/lSYzaHkcHrjn4cQjc3CffXnUVYwlo8EYOtAHgMDC39s9a7S90L
 69l6G73lYBD/Br5lnDPlG6dKfGFZZpQ1h8/x+Qz366Ojfq9MuuRJg7ZQpe6foiOtqwKym/zV
 dVvSdOOc5sHSpfwu5+BVAAyBd6hw4NddlAQUjHSRs3zJ9OfrEx2d3mIfXZ7+pMhZ7qX0Axlq
 Lq+B5cfLpzkPAgKn11tfXFxP+hcPHIts0bnDz4EEp+HraW+oRCH2m57Y9zhcJTOJaLw4YpTY
 GRUlF076vZ2Hz/xMEvIJddRGId7UXZgH9a32NDf+BUjWEZvFt1wFSW1r7zb7oGCwZMy2LI/G
 aHQv/N0NeFMd28z+deyxd0k1CGefHJuJcOJDVtcE1rGQ43aDhWSpXvXKDj42vFD2We6uIo9D
 1VNre2+uAxFzqqf026H6cH8hin9Vnx7p3uq3Dka/Y/qmRFnKVQARAQABzRxIZWxnZSBEZWxs
 ZXIgPGRlbGxlckBnbXguZGU+wsGRBBMBCAA7AhsDBQsJCAcCBhUKCQgLAgQWAgMBAh4BAheA
 FiEERUSCKCzZENvvPSX4Pl89BKeiRgMFAl3J1zsCGQEACgkQPl89BKeiRgNK7xAAg6kJTPje
 uBm9PJTUxXaoaLJFXbYdSPfXhqX/BI9Xi2VzhwC2nSmizdFbeobQBTtRIz5LPhjk95t11q0s
 uP5htzNISPpwxiYZGKrNnXfcPlziI2bUtlz4ke34cLK6MIl1kbS0/kJBxhiXyvyTWk2JmkMi
 REjR84lCMAoJd1OM9XGFOg94BT5aLlEKFcld9qj7B4UFpma8RbRUpUWdo0omAEgrnhaKJwV8
 qt0ULaF/kyP5qbI8iA2PAvIjq73dA4LNKdMFPG7Rw8yITQ1Vi0DlDgDT2RLvKxEQC0o3C6O4
 iQq7qamsThLK0JSDRdLDnq6Phv+Yahd7sDMYuk3gIdoyczRkXzncWAYq7XTWl7nZYBVXG1D8
 gkdclsnHzEKpTQIzn/rGyZshsjL4pxVUIpw/vdfx8oNRLKj7iduf11g2kFP71e9v2PP94ik3
 Xi9oszP+fP770J0B8QM8w745BrcQm41SsILjArK+5mMHrYhM4ZFN7aipK3UXDNs3vjN+t0zi
 qErzlrxXtsX4J6nqjs/mF9frVkpv7OTAzj7pjFHv0Bu8pRm4AyW6Y5/H6jOup6nkJdP/AFDu
 5ImdlA0jhr3iLk9s9WnjBUHyMYu+HD7qR3yhX6uWxg2oB2FWVMRLXbPEt2hRGq09rVQS7DBy
 dbZgPwou7pD8MTfQhGmDJFKm2jvOwU0EXchrcwEQAOsDQjdtPeaRt8EP2pc8tG+g9eiiX9Sh
 rX87SLSeKF6uHpEJ3VbhafIU6A7hy7RcIJnQz0hEUdXjH774B8YD3JKnAtfAyuIU2/rOGa/v
 UN4BY6U6TVIOv9piVQByBthGQh4YHhePSKtPzK9Pv/6rd8H3IWnJK/dXiUDQllkedrENXrZp
 eLUjhyp94ooo9XqRl44YqlsrSUh+BzW7wqwfmu26UjmAzIZYVCPCq5IjD96QrhLf6naY6En3
 ++tqCAWPkqKvWfRdXPOz4GK08uhcBp3jZHTVkcbo5qahVpv8Y8mzOvSIAxnIjb+cklVxjyY9
 dVlrhfKiK5L+zA2fWUreVBqLs1SjfHm5OGuQ2qqzVcMYJGH/uisJn22VXB1c48yYyGv2HUN5
 lC1JHQUV9734I5cczA2Gfo27nTHy3zANj4hy+s/q1adzvn7hMokU7OehwKrNXafFfwWVK3OG
 1dSjWtgIv5KJi1XZk5TV6JlPZSqj4D8pUwIx3KSp0cD7xTEZATRfc47Yc+cyKcXG034tNEAc
 xZNTR1kMi9njdxc1wzM9T6pspTtA0vuD3ee94Dg+nDrH1As24uwfFLguiILPzpl0kLaPYYgB
 wumlL2nGcB6RVRRFMiAS5uOTEk+sJ/tRiQwO3K8vmaECaNJRfJC7weH+jww1Dzo0f1TP6rUa
 fTBRABEBAAHCwXYEGAEIACAWIQRFRIIoLNkQ2+89Jfg+Xz0Ep6JGAwUCXchrcwIbDAAKCRA+
 Xz0Ep6JGAxtdEAC54NQMBwjUNqBNCMsh6WrwQwbg9tkJw718QHPw43gKFSxFIYzdBzD/YMPH
 l+2fFiefvmI4uNDjlyCITGSM+T6b8cA7YAKvZhzJyJSS7pRzsIKGjhk7zADL1+PJei9p9idy
 RbmFKo0dAL+ac0t/EZULHGPuIiavWLgwYLVoUEBwz86ZtEtVmDmEsj8ryWw75ZIarNDhV74s
 BdM2ffUJk3+vWe25BPcJiaZkTuFt+xt2CdbvpZv3IPrEkp9GAKof2hHdFCRKMtgxBo8Kao6p
 Ws/Vv68FusAi94ySuZT3fp1xGWWf5+1jX4ylC//w0Rj85QihTpA2MylORUNFvH0MRJx4mlFk
 XN6G+5jIIJhG46LUucQ28+VyEDNcGL3tarnkw8ngEhAbnvMJ2RTx8vGh7PssKaGzAUmNNZiG
 MB4mPKqvDZ02j1wp7vthQcOEg08z1+XHXb8ZZKST7yTVa5P89JymGE8CBGdQaAXnqYK3/yWf
 FwRDcGV6nxanxZGKEkSHHOm8jHwvQWvPP73pvuPBEPtKGLzbgd7OOcGZWtq2hNC6cRtsRdDx
 4TAGMCz4j238m+2mdbdhRh3iBnWT5yPFfnv/2IjFAk+sdix1Mrr+LIDF++kiekeq0yUpDdc4
 ExBy2xf6dd+tuFFBp3/VDN4U0UfG4QJ2fg19zE5Z8dS4jGIbLg==
In-Reply-To: <20261221-b4-parisc-csum-v1-1-6c740bf00fd0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Tmc2fOvVDQI8eItLNxPY00Rm4wHrWVGRWNgZRwBUs5HWx6aHMvD
 SQOQq+rTfYDtKRAMv+Vgv3Ft6sNs2h8/1SeEmL69uNRaIhQk0aA4VUVD5krzHGW9njFcGSD
 tY3PznqWkqbIQlf0lTVcOcyeBPF5ynOy1RjejY/kOo36kiTDxiiM8s7ZkbbtdhXs2NITfgx
 +5iSeLtP2YROuxp9Rps2g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:4ZgjtnOn0k0=;7ZYEr21UeVFUn5lP6uf6iiPdVjV
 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

Hi Matt,

On 12/21/26 21:32, Matt Turner wrote:
> On 64-bit kernels, csum_ipv6_magic() loads the source and destination
> addresses with ldd, but struct in6_addr is only 4-byte aligned, so
> sending an IPv6 Neighbor Discovery packet traps on an HP C8000:
>=20
>   Kernel: unaligned access to 0x690baaec in ndisc_send_skb+0xb4/0x5d4 (i=
ir 0x0e7010f5)
>   Kernel: unaligned access to 0x690baaf4 in ndisc_send_skb+0xc0/0x5d4 (i=
ir 0x0e7010f7)
>=20
> Use the generic implementation in net/ipv6/ip6_checksum.c, which only
> does 4-byte loads, as commit 3dd31a370c1d ("parisc: Drop ip_fast_csum()
> inline assembly implementation") did for ip_fast_csum(). The 32-bit
> assembly does not have this problem, but is not worth keeping on its own=
.

I'm not against your patch, but...
would it make sense to drop the 64-bit variant, and keep the 32-bit
assembly only for 64-bit as well?
Looking at the generic implementation, it looks very much like our 32-bit
assembly code. Could our 32-bit asm code be more efficient than the generi=
c
implementation?

Helge

 =20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Link: https://lore.kernel.org/all/Zc9XW-TxQKp84vMt@p100/
> Cc: stable@vger.kernel.org # v6.18+
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> ---
>   arch/parisc/include/asm/checksum.h | 71 ------------------------------=
=2D-------
>   1 file changed, 71 deletions(-)
>=20
> diff --git a/arch/parisc/include/asm/checksum.h b/arch/parisc/include/as=
m/checksum.h
> index 382758808726..cefdfa51dc77 100644
> --- a/arch/parisc/include/asm/checksum.h
> +++ b/arch/parisc/include/asm/checksum.h
> @@ -2,8 +2,6 @@
>   #ifndef _PARISC_CHECKSUM_H
>   #define _PARISC_CHECKSUM_H
>  =20
> -#include <linux/in6.h>
> -
>   #define csum_tcpudp_nofold csum_tcpudp_nofold
>   static inline __wsum csum_tcpudp_nofold(__be32 saddr, __be32 daddr,
>   					__u32 len, __u8 proto,
> @@ -21,74 +19,5 @@ static inline __wsum csum_tcpudp_nofold(__be32 saddr,=
 __be32 daddr,
>  =20
>   #include <asm-generic/checksum.h>
>  =20
> -#define _HAVE_ARCH_IPV6_CSUM
> -static __inline__ __sum16 csum_ipv6_magic(const struct in6_addr *saddr,
> -					  const struct in6_addr *daddr,
> -					  __u32 len, __u8 proto,
> -					  __wsum sum)
> -{
> -	unsigned long t0, t1, t2, t3;
> -
> -	len +=3D proto;	/* add 16-bit proto + len */
> -
> -	__asm__ __volatile__ (
> -
> -#if BITS_PER_LONG > 32
> -
> -	/*
> -	** We can execute two loads and two adds per cycle on PA 8000.
> -	** But add insn's get serialized waiting for the carry bit.
> -	** Try to keep 4 registers with "live" values ahead of the ALU.
> -	*/
> -
> -"	depdi		0, 31, 32, %0\n"/* clear upper half of incoming checksum */
> -"	ldd,ma		8(%1), %4\n"	/* get 1st saddr word */
> -"	ldd,ma		8(%2), %5\n"	/* get 1st daddr word */
> -"	add		%4, %0, %0\n"
> -"	ldd,ma		8(%1), %6\n"	/* 2nd saddr */
> -"	ldd,ma		8(%2), %7\n"	/* 2nd daddr */
> -"	add,dc		%5, %0, %0\n"
> -"	add,dc		%6, %0, %0\n"
> -"	add,dc		%7, %0, %0\n"
> -"	add,dc		%3, %0, %0\n"  /* fold in proto+len | carry bit */
> -"	extrd,u		%0, 31, 32, %4\n"/* copy upper half down */
> -"	depdi		0, 31, 32, %0\n"/* clear upper half */
> -"	add,dc		%4, %0, %0\n"	/* fold into 32-bits, plus carry */
> -"	addc		0, %0, %0\n"	/* add final carry */
> -
> -#else
> -
> -	/*
> -	** For PA 1.x, the insn order doesn't matter as much.
> -	** Insn stream is serialized on the carry bit here too.
> -	** result from the previous operation (eg r0 + x)
> -	*/
> -"	ldw,ma		4(%1), %4\n"	/* get 1st saddr word */
> -"	ldw,ma		4(%2), %5\n"	/* get 1st daddr word */
> -"	add		%4, %0, %0\n"
> -"	ldw,ma		4(%1), %6\n"	/* 2nd saddr */
> -"	addc		%5, %0, %0\n"
> -"	ldw,ma		4(%2), %7\n"	/* 2nd daddr */
> -"	addc		%6, %0, %0\n"
> -"	ldw,ma		4(%1), %4\n"	/* 3rd saddr */
> -"	addc		%7, %0, %0\n"
> -"	ldw,ma		4(%2), %5\n"	/* 3rd daddr */
> -"	addc		%4, %0, %0\n"
> -"	ldw,ma		4(%1), %6\n"	/* 4th saddr */
> -"	addc		%5, %0, %0\n"
> -"	ldw,ma		4(%2), %7\n"	/* 4th daddr */
> -"	addc		%6, %0, %0\n"
> -"	addc		%7, %0, %0\n"
> -"	addc		%3, %0, %0\n"	/* fold in proto+len */
> -"	addc		0, %0, %0\n"	/* add carry */
> -
> -#endif
> -	: "=3Dr" (sum), "=3Dr" (saddr), "=3Dr" (daddr), "=3Dr" (len),
> -	  "=3Dr" (t0), "=3Dr" (t1), "=3Dr" (t2), "=3Dr" (t3)
> -	: "0" (sum), "1" (saddr), "2" (daddr), "3" (len)
> -	: "memory");
> -	return csum_fold(sum);
> -}
> -
>   #endif
>  =20
>=20
> ---
> base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
> change-id: 20261220-b4-parisc-csum-ac3d38d6a5c2
>=20
> Best regards,

