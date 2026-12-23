Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040587;
	b=2ZbGft3LSe8TsomjH6Rz4jGAgbru8DOR9ZogJxZX2ltQ7aZHDi9BIWtt1nMbsF8WsvcV
	 glO9n0phjWJGsCbki8rnB/uUvEd/qKxYWrG5/KJmhG4ZCNzM7N4mGmCJk6k5X347Ot9IG
	 jGmOsSyrUiP1/uwiCuTa0IyDIjqHVi6tBAdxA7ThlR9LyeS/cUytycqZXvV75F3ix1iWl
	 t3YTdHnU6KB7Yf6bW055rY3CJ68bMsqQMbcL6kRG07OPhgnVxxF++rbE3/n4lGtfkceDG
	 kkAlgw/C8nx8wh1swK7PIWGtoeBP/nY1BL3IzM48zv8HRT6iADY7RZMa+zTtcwbLsDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aMqQcTYBUWuVxtQpOAP6bd+Itex89DGAjafIZL5M4ys=;
	b=AVVPEfX2eB7KoK5X0L9Ve9sA4NRpOtCMFfi8BhRiA/aPhI8lKLB0ojiAuJfdYiI/avWe
	 JgY2U7Pns/8gDNu61HCgcT5snsNdpmQ1xjL+R3NqjItMbbPJxq7rZfsllf747Qn9aBtdG
	 qDeTpgd682RfOgOQERmbRHuvFUkjO31oNXEs12VRZtm/3Qqh9agsyWo8gfXWV1mT5mtY4
	 4s5aJQ1VzDXwNs9Y1paA6xzgDxVh9cZ6N0aIZuAqE/FY0yDzOPsZ3bL++/HgvAxJNu7Pz
	 +1YDBtFAlb0lQ0DIGA22o1H2PBbUlB/GGFxwuNmN0NibAkslirVaDXGgJvkhkT7rWNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lOryuQoV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LdzxdFZk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2028606A338
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 15:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2028606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lOryuQoV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LdzxdFZk
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCah3l083246
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 15:43:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=aMqQcTYBUWuVxtQpOAP6bd+I
	tex89DGAjafIZL5M4ys=; b=lOryuQoVSx968ew8PqfPNayO46W8U7xiDIFlm6Wl
	DVFwSbgnBTz098EC3sBJ211OE4CB37r/330NLO8u1lMCzj1qzucqcVGG7KvBXdx9
	UC60bf9BSjJB/f6CjqfTi0o+YHbUvepuffK2mnjhfZFdV7zzYVETBzB6W2qXBpfv
	SiwbBATcj1Dk5k2dRQXwTxizkWE2UlG6EKbUAsnlF74Lgsyu941vQ+4fHS6cPOG6
	CLlnbewnz9f541/UhY2bjDOlGwPNyy/SFUnrdxE6I+gOiMyzzUeaMPhddwM6VtjG
	AMWZqeCZdpFo9rz2MmLMEH+TCr/0XlxX4ML0XYjOxSaTSA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp2wg9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 15:43:05 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9534bc86563so343414485a.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 07:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798040585; x=1798645385; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aMqQcTYBUWuVxtQpOAP6bd+Itex89DGAjafIZL5M4ys=;
        b=LdzxdFZk0QPK/Eq2j7dh6rkPj1ylbup7UQLHPir0cDvhC7jSfufLhfC7pXjx+kVFGD
         6faLRKVzQ/lzlnSU/5+J09kJZ/yhZXCzw8NtM18y/XxhcbQnSvhGgeugBxgPKwOcdJYe
         q+qI07KoOg8wklK/BBvKz/fLBQbm6SR3A7C3NNRioSJgNbWUaoDi7/w0X/E32BLs7NRL
         KrpLTlAbtOvBNTCZF9opet3hqtDc0s8sTo8iIWrIDCDykpdtLxz2MjsFUqqoXADnssP1
         hNcKUdZJ5uorj1DEvI08YKoGS1YVx9QwDCtTmJwYwk5kUcx2HAXRxldt2uW1seCQYrvC
         jMVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040585; x=1798645385;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aMqQcTYBUWuVxtQpOAP6bd+Itex89DGAjafIZL5M4ys=;
        b=Vx04Jz5K2L93td5FwR3jskNRWylioQKuKBzllRbXO5lG73fXVAwgthOuQCPtDaT35X
         TymFxJ1OFWchVxQ6fueO3YDgohU/rYbO0r3FKUbMbpQ1XenhUNHESifN2dCKJy8LmLK+
         Q0+87ynyFk+wMsd5szur0hhNewgtUkE1z2mGOITUgpCAlSfCS7QUXA8A/4gevCQKD+j5
         q9gW2WtrKFenJoR2LysR3I39PvYkmpRf9tyuAcS+7hTTD8Aqe+ZhtWAnYkRMl42WMjRY
         WK7mcz9Gu+1AcSWDzl8/KZGmnJVDel71N45a84+5lQGd8HgithddmXE1vUNtXJybF1wo
         yjeA==
X-Forwarded-Encrypted: i=1; AL+hErECoK3VgFjr5lIwj1EXwNGu/OWKvnsPPXD85FLDan98U/xd35HIceEJ04NEASGS053MtysiI3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHezZBCvTIu4CT6r9vkwyACEsv2Jgk6N6308p8wAAhKInbAeKoT
	F9+OxdwLPuHliPdt+knUMwYwyN8j0m5c4u5uFg/8vhhCIkBjAdgbSMqEGn6yl/SSSB1vCmSXqVg
	LmiNAsC0U0gK8cbcBBSDh5+MD2uUj/BjlFT40D+tw31PtgRVkyymgaT5Imd4=
X-Gm-Gg: AZFdTZfYYWYU5ZJAF0Rsh8ojOCJFbHVizCwTx/LSKSr1BSfj/sH0XlXxsiW8FzSe/CV
	3nTQfUWTYwN1ff5SK7rCvoMXoMHscOkcV7uVg5l2+Kyl9yLOGcGSdQTnqhyK1NMWrFqoWXqep+F
	L9sC1NG+BS7lUTIfizrJogm4QCWiGv2We5ho1ByUNQZdTPbWHUGJuOps5IjI8sbs/Fk67JK6Efo
	gUINL7DUCno2OsPlfTKOrYZznADUgRQuscyTBSSPpK/tJbHP3QcAa0yHgmVfdu9WxEFXnwAEvzQ
	fATIRTDpt222O1nuU3axViLKfRaef6xD0hsDlVVfOtnFgWsxxL89vWqJq9I8/L8FU/QtIcJYCj5
	xDf3cBz0/j1CctiQQMiOYkiX9rTmujE7a0dnkLBz6pgxWmCiVRy4T5S7T2f6PYn9U1AGTwtFqKf
	o=
X-Received: by 2002:a05:620a:40ce:b0:955:dc18:cadc with SMTP id af79cd13be357-9562ce9a262mr986804785a.65.1798040583354;
        Wed, 23 Dec 2026 07:43:03 -0800 (PST)
X-Received: by 2002:a05:620a:40ce:b0:955:dc18:cadc with SMTP id af79cd13be357-9562ce9a262mr986796785a.65.1798040582599;
        Wed, 23 Dec 2026 07:43:02 -0800 (PST)
Received: from localhost ([130.25.106.143])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm360565885e9.0.2026.12.23.07.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:43:01 -0800 (PST)
Date: Wed, 23 Dec 2026 16:43:00 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Arun Iyengar <aiyengar1990@gmail.com>,
        David Laight <david.laight.linux@gmail.com>,
        James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH net v3 1/2] net: stmmac: Explicitly limit normal
 descriptor buffer sizes
Message-ID: <ayvsBKuOAvxendnx@lore-desk>
References: <20261221184837.3003136-1-wens@kernel.org>
 <20261221184837.3003136-2-wens@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="OHvua4lWxMKdNBPf"
Content-Disposition: inline
In-Reply-To: <20261221184837.3003136-2-wens@kernel.org>
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2bec09 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S00WxFU/ru2S6GfaO9xsmw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=yBYpec10AAAA:8
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gOQt5rukfO3s7rVZKmAA:9
 a=CjuIK1q_8ugA:10 a=VyYEQGA0wTgbTrCw9MMA:9 a=NFOGd7dJGGMPyQGDc5-O:22
 a=zbxmTX4fiVD2UiCe4Dha:22
X-Proofpoint-GUID: WOJMGknP34LpfRFLHPms3k-nSM1wHZQD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2MCBTYWx0ZWRfX+KzfjyIi0zoP
 4X+1v6kGLFi1CdOXvqHMrTKaS4LPJy6GI9k8abwDpPNOfFPb1n3SVjikseB0tvxTTe3S6hoJSCo
 QtVpnbhqSU66iuW0Bzf+/yPnpOYo7LI=
X-Proofpoint-ORIG-GUID: WOJMGknP34LpfRFLHPms3k-nSM1wHZQD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2MCBTYWx0ZWRfX/NksyeSFb+Jk
 TDETCMKiibzKvtGb5lTX9R5cAfLnUEK5Gjni6P5+6L1NMOIrVMAHGfO3mfSbvoiTpDm4424LOr2
 lgPkDCSweUfRervPhNhxsryeIM8e1y2Wum6icS8EzislFgtCiNtpplslUtjtNBbDo28Zo85gQs6
 TAI4rHrjfC4MDLpBKeQG1q4oeUyoxKahDB6hpue47kWPpAHCOoUj8JzMEXpRSVC8vIeIuXm+cm2
 ffIjaySVSmU6UnBS7yzsx8JunHKp6Q+infICdmsOAlFE3ZYnuK1JZZjBm4VQfwEQaCpDZ9GEKqX
 zp92ZAh42wgXbdXmDaj6+AnzrmKZYZn49JHYuBuQmvfNGNYctglTApXu437WI8iYNfFdyLOK+vE
 eu/GdvYfsYtglR33L5enaquYYMT2+iTbOu5dox5+6UAleyTIpIMiHIwM/GZsSlb/dIN+p8tt8wj
 ogDOhBrg7U0ivHZEwTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1011 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230060

--OHvua4lWxMKdNBPf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 22, Chen-Yu Tsai wrote:
> Normal descriptors use an 11-bit buffer size field (RDES1/TDES1 bits
> 10:0, maximum 2047), and the DWMAC documentation [1] requires RX buffer
> sizes to be a multiple of the DMA bus width (4, 8, or 16 bytes for 32-,
> 64-, or 128-bit buses); otherwise hardware behavior is undefined.
>=20
> Currently, stmmac_setup_dma_desc() sizes normal-descriptor RX buffers
> through stmmac_set_bfsize() using BUF_SIZE_2KiB (2048) and larger steps.
> As a result:
>=20
> - ndesc_init_rx_desc() works around the 11-bit overflow with
>   BUF_SIZE_2KiB - 1 (2047), producing an unaligned RX buffer size. On
>   Allwinner H616 (dwmac-sun8i, 32-bit DMA, chain mode) at MTU 2030,
>   RDES1 =3D 0x10007ff (RBS1 =3D 2047) only fills 2044 bytes per buffer [2=
]:
>   2042..2044 B frames (w/ FCS) pass while 2045..2047 B frames spill into
>   a second descriptor and are dropped (rx_length++).
> - ndesc_rx_set_on_ring() splits buffers >=3D 2048 B by programming a
>   non-zero RBS2, even though the second buffer address (RDES3) is never
>   programmed for normal descriptors. On Rockchip RK3328 (DWMAC1000
>   v3.50a, 64-bit DMA, ring mode) at MTU 2030, hardware truncates
>   RBS1 =3D 2047 to 2040 B, writes trailing bytes to 0x0, and passes stale
>   unwritten buffer data back to userspace with CHECKSUM_UNNECESSARY and
>   zero errors.
>=20
> Leave BUF_SIZE_2KiB (2048) unchanged so enhanced-descriptor, GMAC4, and
> XGMAC cores are unaffected, and explicitly limit normal descriptor
> buffer sizes from their 11-bit descriptor masks:
>=20
> - Add a new macro for the 16-byte-aligned 11-bit RX buffer size limit
>   (2032 bytes) and use it for allocating RX buffers and setting the buffer
>   size field in normal RX DMA descriptors.
> - In stmmac_setup_dma_desc(), use either the default buffer size or the
>   new limit for normal descriptors without calling stmmac_set_bfsize(),
>   and remove the broken RBS2 programming from ndesc_rx_set_on_ring().
> - Replace BUF_SIZE_2KiB - 1 with FIELD_MAX(TDES1_BUFFER1_SIZE_MASK)
>   (2047) in norm_set_tx_desc_len_on_ring() so the normal-descriptor TX
>   buffer 1 limit is likewise derived directly from the 11-bit mask.
>=20
> Note that until normal descriptors either cap max_mtu to one aligned RX
> buffer or support multi-descriptor RX, reducing RBS1 from 2047 (2044
> effective bytes on 32-bit DMA) to the spec-compliant 2032 means RX
> frames of 2033..2044 bytes span two descriptors and are dropped by
> ndesc_get_rx_status().
>=20
> This patch was inspired by Arun Iyengar's recent patches. The author
> found the referenced manuals and reviewed the bus width alignment
> requirement; the patch and commit message were drafted with Antigravity
> (AI coding assistant) under the author's direction and review.
> Hardware-tested on Rockchip RK3328/RK3568 and Allwinner
> H3/H616/T527/A733.
>=20
> [1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
>     section 33.6.8 "Rx DMA configuration" (RDES1 RBS1/RBS2);
>     Intel Arria 10 Hard Processor System Technical Reference Manual
>     (683711, 2023.07.23), section 18.5.3.2.2, Table 192 (RDES1):
>     https://docs.altera.com/r/docs/683711/22.3/intel-arria-10-hard-proces=
sor-system-technical-reference-manual/mac
> [2] Arun Iyengar, "[PATCH net-next v2 2/2] net: stmmac: dwmac-sun8i":
>     https://lore.kernel.org/r/20261112-sun8i-emac-jumbo-v2-2-aca0cf23cf17=
@gmail.com
>=20
> Fixes: 48febf7e6476 ("stmmac: allow mtu bigger than 1500 in case of norma=
l desc (V4)")
> Fixes: 583e63614149 ("net: stmmac: use correct DMA buffer size in the RX =
descriptor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

> ---
> Changes since v2:
> - Leave BUF_SIZE_2KiB at 2048 so enhanced-descriptor, GMAC4, and XGMAC
>   cores are unaffected (no order-0 -> order-1 bump for MTU 2007..2022),
>   and define NDESC_RX_BUF_MAX =3D
>   ALIGN_DOWN(FIELD_MAX(RDES1_BUFFER1_SIZE_MASK), 16) for normal
>   descriptors in stmmac_setup_dma_desc() and ndesc_init_rx_desc()
>   (addresses Sashiko Low finding, per discussion with Maxime).
> - Correct first Fixes tag from 286a83721720 to 48febf7e6476.
> - Fold runtime reproduction symptoms (H616 RDES1=3D0x10007ff drop and
>   RK3328 RDES3=3D0 silent payload corruption) into the commit message.
> - Drop Maxime's and Lorenzo's Reviewed-by tags due to code changes in v3.
>=20
> Changes since v1:
> - Remove broken RBS2 programming in ndesc_rx_set_on_ring() and cap
>   dma_buf_sz for normal descriptors in stmmac_setup_dma_desc().
> - Switch norm_set_tx_desc_len_on_ring() to
>   FIELD_MAX(TDES1_BUFFER1_SIZE_MASK).
>=20
> Testing details:
> - Ring mode (normal descriptors): Rockchip RK3328 (ROC-RK3328-CC,
>   DWMAC1000 v3.50a) verified on unmodified kernels at MTU 2022/2030
>   with UDP frames across 2032..2047 B (RDES1 =3D 0x800007f0, RBS1 =3D 203=
2,
>   RBS2 =3D 0, RDES3 =3D 0).
> - Chain mode (normal descriptors): Allwinner H616 (Orange Pi Zero 2)
>   verified on unmodified kernels at MTU 2022/2030 across 2032..2047 B,
>   and Allwinner H3 (Banana Pi M2+, arm32) verified at MTU 2020..9000
>   (RDES1 =3D 0x010007f0, RBS1 =3D 2032).
> - DWMAC4/5 (BUF_SIZE_2KiB =3D 2048 unchanged at MTU 2020): Allwinner T527
>   (Orange Pi 4A, v5.20a), Allwinner A733 (Radxa Cubie A7A, v5.30a), and
>   Rockchip RK3568 (ROCK 3A, v5.10a) verified across MTU 2020..9000.
> - Compile-tested with W=3D1 C=3D1 (sparse) on arm and arm64.
> ---
>  drivers/net/ethernet/stmicro/stmmac/descs.h     |  4 ++++
>  drivers/net/ethernet/stmicro/stmmac/descs_com.h | 12 ++----------
>  drivers/net/ethernet/stmicro/stmmac/norm_desc.c |  4 ++--
>  .../net/ethernet/stmicro/stmmac/stmmac_main.c   | 17 +++++++++++------
>  4 files changed, 19 insertions(+), 18 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/stmicro/stmmac/descs.h b/drivers/net/et=
hernet/stmicro/stmmac/descs.h
> index 0af819a98fda..f513dd2e72d1 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/descs.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/descs.h
> @@ -10,6 +10,8 @@
>  #ifndef __DESCS_H__
>  #define __DESCS_H__
> =20
> +#include <linux/align.h>
> +#include <linux/bitfield.h>
>  #include <linux/bitops.h>
> =20
>  /* Normal receive descriptor defines */
> @@ -36,6 +38,8 @@
>  #define	RDES0_OWN		BIT(31)
>  			/* RDES1 */
>  #define	RDES1_BUFFER1_SIZE_MASK		GENMASK(10, 0)
> +#define	NDESC_RX_BUF_MAX		\
> +	ALIGN_DOWN(FIELD_MAX(RDES1_BUFFER1_SIZE_MASK), 16)
>  #define	RDES1_BUFFER2_SIZE_MASK		GENMASK(21, 11)
>  #define	RDES1_SECOND_ADDRESS_CHAINED	BIT(24)
>  #define	RDES1_END_RING			BIT(25)
> diff --git a/drivers/net/ethernet/stmicro/stmmac/descs_com.h b/drivers/ne=
t/ethernet/stmicro/stmmac/descs_com.h
> index 9d1a94a4fa49..9ac37f53d556 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/descs_com.h
> @@ -55,16 +55,8 @@ static inline void enh_set_tx_desc_len_on_ring(struct =
dma_desc *p, int len)
>  }
> =20
>  /* Normal descriptors */
> -static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end, int=
 bfsize)
> +static inline void ndesc_rx_set_on_ring(struct dma_desc *p, int end)
>  {
> -	if (bfsize >=3D BUF_SIZE_2KiB) {
> -		int bfsize2;
> -
> -		bfsize2 =3D min(bfsize - BUF_SIZE_2KiB + 1, BUF_SIZE_2KiB - 1);
> -		p->des1 |=3D cpu_to_le32(FIELD_PREP(RDES1_BUFFER2_SIZE_MASK,
> -						  bfsize2));
> -	}
> -
>  	if (end)
>  		p->des1 |=3D cpu_to_le32(RDES1_END_RING);
>  }
> @@ -80,7 +72,7 @@ static inline void ndesc_end_tx_desc_on_ring(struct dma=
_desc *p, int end)
>  /* The maximum buffer 1 size is 2KiB - 1, limited by the mask width */
>  static inline void norm_set_tx_desc_len_on_ring(struct dma_desc *p, int =
len)
>  {
> -	unsigned int buffer1_max_length =3D BUF_SIZE_2KiB - 1;
> +	unsigned int buffer1_max_length =3D FIELD_MAX(TDES1_BUFFER1_SIZE_MASK);
> =20
>  	if (unlikely(len > buffer1_max_length)) {
>  		p->des1 |=3D cpu_to_le32(FIELD_PREP(TDES1_BUFFER2_SIZE_MASK,
> diff --git a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c b/drivers/ne=
t/ethernet/stmicro/stmmac/norm_desc.c
> index d19bf7ca4db3..8ce97a8fdec3 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/norm_desc.c
> @@ -115,13 +115,13 @@ static void ndesc_init_rx_desc(struct dma_desc *p, =
int disable_rx_ic,
> =20
>  	p->des0 |=3D cpu_to_le32(RDES0_OWN);
> =20
> -	bfsize1 =3D min(bfsize, BUF_SIZE_2KiB - 1);
> +	bfsize1 =3D min_t(int, bfsize, NDESC_RX_BUF_MAX);
>  	p->des1 |=3D cpu_to_le32(bfsize1 & RDES1_BUFFER1_SIZE_MASK);
> =20
>  	if (descriptor_mode =3D=3D STMMAC_CHAIN_MODE)
>  		ndesc_rx_set_on_chain(p, end);
>  	else
> -		ndesc_rx_set_on_ring(p, end, bfsize);
> +		ndesc_rx_set_on_ring(p, end);
> =20
>  	if (disable_rx_ic)
>  		p->des1 |=3D cpu_to_le32(RDES1_DISABLE_IC);
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 296ada1990f9..3517f1718552 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -4125,13 +4125,18 @@ stmmac_setup_dma_desc(struct stmmac_priv *priv, u=
nsigned int mtu)
> =20
>  	len =3D mtu + ETH_HLEN + 2 * VLAN_HLEN + ETH_FCS_LEN;
> =20
> -	/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode */
> -	bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> -	if (bfsize < 0)
> -		bfsize =3D 0;
> +	if (!dwmac_is_xmac(priv->plat->core_type) && !priv->plat->enh_desc) {
> +		bfsize =3D len > DEFAULT_BUFSIZE ? NDESC_RX_BUF_MAX :
> +						 DEFAULT_BUFSIZE;
> +	} else {
> +		/* Returns 0 or BUF_SIZE_16KiB if len > 8KiB and dwmac4 or ring mode */
> +		bfsize =3D stmmac_set_16kib_bfsize(priv, len);
> +		if (bfsize < 0)
> +			bfsize =3D 0;
> =20
> -	if (bfsize < BUF_SIZE_16KiB)
> -		bfsize =3D stmmac_set_bfsize(len);
> +		if (bfsize < BUF_SIZE_16KiB)
> +			bfsize =3D stmmac_set_bfsize(len);
> +	}
> =20
>  	dma_conf->dma_buf_sz =3D bfsize;
>  	/* Chose the tx/rx size from the already defined one in the
> --=20
> 2.53.0
>=20

--OHvua4lWxMKdNBPf
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayvsBAAKCRA6cBh0uS2t
rDZAAQDInL2S7saARybmhCUhCxFErIoT4gE7V/fn1bVRTeJ/dAEA0xsaeQNzCKMP
1wA3gedb/fgFItFJthJ2M7EFqwiDAgQ=
=ekIR
-----END PGP SIGNATURE-----

--OHvua4lWxMKdNBPf--
