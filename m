Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669506;
	b=erbDd3gTmuSgD4YnGEMVDgetWxldPOjLWU4kawOHB+XMdSmEVn02RlOTizh6ql6Co/4j
	 OE5BH3jZ7GhQhRA5JGsM4LsMWRaC/UvsI3yzRSwoqYeq/wvoaepYJKb9Dd7Zlq2hyg20b
	 Qh033uPY0nlYFm/br/dYh2hJoSGpQR4k/L7K5Rpp8tWWvK9oP4tm3UOBrvpUei3rmZuIt
	 7DbiG3cfyx68YUAlTCMCAAJKKPAok/4XzhnRRmVYg7W2boHxlU/Jf5JZ8lLUVJrZWsyRR
	 I0mRyK+SwmdbYjrc3VnSp7VmAAZXFN8wbTk69Q2ZveQsZ1CbCSeVTZSqZi6rAmbcOaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669506;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=Vf4byY2fQWeqei4LvrvGZO1wrJfRen1v3wbT3tsbF7I=;
	b=WZcr+gbys8/ycJ5e3CwrBe5QtCWmxMjfYvYk2j1sP6ybEDIINWbLxjfSwQKF8RV4Cm2g
	 bEvity7S7ht7TS2lK8YXzUsJAJTZAR6F2nrt8Dhficv3ARCHagpevBnAck8Dxt1IRQ5dc
	 JsfmLkumt8pCeIamw010UCX1dcB05MEBqyD0uAi+aqs8wOyjNsSC8lXLtzryqKqCy7HW5
	 gUGcnVGjWXwrsMRcrcOt/1yjAjESxcF0DxSv2umKGCG/OZgvBm+jGJ/mRmI9JX/Gv93X9
	 kH8Afoe+KjT+YiRU3PYiaC6MUmUljZA8ut0bxG2ZfJocMwvWp7WrFU+uwIlef0ZvMRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZqLpbSNx;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF78606A32F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 18:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF78606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZqLpbSNx
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cddc597d062so2078718a12.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 10:51:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669505; x=1797274305;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vf4byY2fQWeqei4LvrvGZO1wrJfRen1v3wbT3tsbF7I=;
        b=w/Y2NUXI3Gi3+tVVv0yzzIcNctp0PsQmu14vXjcMBHSRrVYlYl+ncS0Suf3HEleqyU
         0CJERB/Td0Yiq4W+1wgZYRhRzHw+zf+9ASf7+DrF4cyUN8ma9KGc1edv4NgSgk4XXS50
         /SKMUR1lpFqC0PgcpSsu0HNt11o5PQmycRhxwLpRYES+TfTDqfbFP+bp4UgLaIcUkPcP
         2/k3tZD1YmXfMaekBDLhRAF1e9VH22Q8VipIZF6RE63xvA71r49W337h3zzepLHQuxrX
         VIX2U+8z7SkyaN8sUdVS+YflgGXocUpU1z5xmyxWyjoKu2IltrW9J5r96KGgOzXf+zpd
         +jqw==
X-Forwarded-Encrypted: i=1; AL+hErGjQWOARSsheNde3cI0DrrYF4e2IQD+HPaG0C/6Lcv6AQFBWmSfysuEWh3qfUoSmF2GGf6fGB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKwZuErkmSFUdw4qETbpqXG4mP0zBZWCkJwRvJJL9OP5YsnV6W
	l2iGR4MHIqeseLjMwCqO/jQVumnrIHaysz072qZGks1zAzuPOsByn+Z79PFUVSz7J0EeiIwO0kB
	1O20f9LcV0TukUXsRSM4NOF9PQ9V/B4nqp6oDVEXSAhVnJP4pfCF6Ok69szSG85HeIrE/l5KadM
	SdQdAVoYVy4gKKnzNIRjYiwlRDgsk/K3mm8pOTRuK/EmdULpNEDCSYgH0OWFZ5xJqxrz4WGtrvE
	2koHtQx/kY=
X-Gm-Gg: AZFdTZfb8fwOPVgMj8mQGhS2DDqG/pqyLJiaKs+udLMDgn5hueg2feJlRPqk1x3Ej8S
	k9qoYJDT9LBI4wZmmj28300h/o7FetOB7wee/LlWzjX4g46PxzYVERtVVQ7glzVy5ET6RrG3HaO
	sjr+EtwtX/so/beG69xlLh4irrXJC2RUs6fbQCIih7Z/HZ1b5czOwbXfLDp/GP4MPENJG89nHTT
	ZBcxNPF2kXRuksTyr3KrncmWihGpK42s4qbxCFCPbUZH37LIHaEoGws0dXRgY5OMlVD8LYHM6uk
	g58HT8z8O/6qV2petBtf3j6NpqX37krhOF3bv2WOYslj6LPRBCg1yi/CARu1dIv2gJk95xrhsaT
	x2O0LS4yeZCQFLknBAPm19aPHwqGMhAkBSPQ37egO1BkpnMMCQ51abObyWKiAAXIUQSm1Xde5Qf
	XZsA6P4O3pv2WOBM2xksEGeH7WYjBvko+e4dU=
X-Received: by 2002:a17:90b:1845:b0:3b3:b0e5:57ee with SMTP id 98e67ed59e1d1-3b5e06a62edmr10983092a91.54.1796669504563;
        Mon, 07 Dec 2026 10:51:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bd58195sm198077a91.7.2026.12.07.10.51.44
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:51:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5270cbcdbeso237988666b.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 10:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796669502; x=1797274302; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vf4byY2fQWeqei4LvrvGZO1wrJfRen1v3wbT3tsbF7I=;
        b=ZqLpbSNxp00rPPt9qauG6mul3jzgKhd3dm8lAFTKIDpjIC/u3lMTp95uIOrBH7J68R
         hqNkr8v7JepXDvsX28aD9hhPUboQ2oWhpMwd1tVRMMunDyEjT/Qn2oC9QbipAhOg2sgZ
         1K9zcjLDircA+pTYxYrjKPHtVLDc/sFFbKxTU=
X-Forwarded-Encrypted: i=1; AL+hErEI+4AkCRAS9QkH5ocfFAv/z2gy/YhTSPf+Et1O+dDVIPWqIWc3QLpDJA6+8ICUpf3q0LcdmwE=@vger.kernel.org
X-Received: by 2002:a05:6402:5019:b0:6b6:fec8:d0a8 with SMTP id 4fb4d7f45d1cf-6bcc125e654mr6653261a12.43.1796669191207;
        Mon, 07 Dec 2026 10:46:31 -0800 (PST)
X-Received: by 2002:a05:6402:5019:b0:6b6:fec8:d0a8 with SMTP id
 4fb4d7f45d1cf-6bcc125e654mr6653239a12.43.1796669190805; Mon, 07 Dec 2026
 10:46:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207031637.42671-1-narcisav.kernel@gmail.com>
In-Reply-To: <20261207031637.42671-1-narcisav.kernel@gmail.com>
From: Michael Chan <michael.chan@broadcom.com>
Date: Mon, 7 Dec 2026 10:46:18 -0800
X-Gm-Features: Aa3M54qt3waQh8_KO13g6a_iuK76s_Rz950mSIO5fXnVPdXS1pmacnvzuTMz7-o
Message-ID: <CACKFLikvwoVbWqOMhsLyMqHtXwrF7Ra-TguVhU-vwBPkdfUwWQ@mail.gmail.com>
Subject: Re: [PATCH net v4] eth: bnxt: split TX buffers that don't fit in a
 single BD
To: Narcisa Vasile <narcisav.kernel@gmail.com>
Cc: Pavan Chebbi <pavan.chebbi@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Coco Li <lixiaoyan@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Joe Damato <joe@dama.to>, netdev@vger.kernel.org, 
	stable@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="00000000000080d11706620fb7f7"

--00000000000080d11706620fb7f7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 7:16=E2=80=AFPM Narcisa Vasile <narcisav.kernel@gmai=
l.com> wrote:
>
> The TX BD length field is 16 bits wide. Since BIG TCP raised
> tso_max_size to GSO_MAX_SIZE, skbs can exceed 64KB.
> A single frag can be 64KB or larger, e.g. with MSG_ZEROCOPY from a huge
> page or in the case of a frag filling a whole 64KB page on arm64.
>
> The driver silently truncates the length of these oversized buffers.
> For example, a 65536 byte frag becomes a zero length BD, so the NIC sends
> malformed LSO packets or stalls the TX queue.
>
> Split these buffers over multiple BDs, at the largest 4KB multiple that
> fits a BD (0xF000), so that a 64KB frag (e.g. a full page on 64KB-page
> systems) becomes 60KB + 4KB rather than ending with a 1-byte BD.
>
> Splitting can add up to 8 BDs to a GSO_MAX_SIZE skb. Raise the minimum
> TX ring size (BNXT_MIN_TX_DESC_CNT) and the point at which the TX queue
> is stopped, so that a packet of the largest size always fits. With
> MAX_SKB_FRAGS at 17, the minimum TX ring size grows from 19 to 27 BDs.
>
> With CONFIG_MAX_SKB_FRAGS raised above the default, an skb can need more
> data BDs than a packet can have, either because splitting added BDs or
> because it has more than TX_MAX_FRAGS frags. Clear the GSO features of
> such skbs in bnxt_features_check() so the stack segments them.
> Also drop skbs that still need more than TX_MAX_FRAGS data BDs in
> bnxt_start_xmit(), so that the BD count in the long BD never wraps.
> The check in bnxt_features_check() is not enough, since the skb size can
> be modified afterwards. For example, validate_xmit_vlan() can push a
> 4-byte VLAN tag into the head after bnxt_features_check() has counted the
> BDs.
>
> Found by enabling BIG TCP on a Broadcom NIC host.
> Tested on x86_64 with the tso.py selftest and with tcp_mmap sending
> MSG_ZEROCOPY BIG TCP traffic with frags larger than 64KB.
>
> This patch relies on commit 3cb430e62c83 ("net: bnxt: Use dma_unmap_len
> for TX completion unmapping"), so it can only be backported to stable
> trees as far back as 7.1.
>
> Fixes: b6488b161ab2 ("bnxt: Use generic HBH removal helper in tx path")
> Cc: stable@vger.kernel.org # 7.1.x
> Signed-off-by: Narcisa Vasile <narcisav.kernel@gmail.com>
> ---
> v4:
>  - bring back the TX_MAX_FRAGS check in bnxt_start_xmit(), the skb can
>    still change after bnxt_features_check() (e.g. a SW VLAN push) and
>    only xmit sees the final skb (Sashiko)
>  - update the commit message
>

If the check in bnxt_start_xmit() is really needed for a rare case,
should we linearize the SKB instead of dropping it?  We already have
the code block to linearize, so we can just add some logic to that
code block to cover this case.  Thanks.

--00000000000080d11706620fb7f7
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
DPVtLUtep/P3evQuAtTQRaKedjamBcUpJ7qUhBuv/Z07LlLIlB/vfNSPWe1V+njTezc8m3VfvNEC
qEpXasPSfDgfcuUhcPR+7++oUDaTt9iqGFOjwiURxx08pL6ogSuiT41O4Xu7msabnUE6RY0O0xR5
5UGwbpC1QSmnBq7TAy8oQg/nNw4vowEh3S2lmjdHCOdR270Ygd7jet8WQKa5ia4ZK4QdkS8+5uLt
rMMRyM3QurndiZZJBipjPvEWJR/+jod8867f3n0CAwEAAaOCAd0wggHZMA4GA1UdDwEB/wQEAwIF
oDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3Nl
Y3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEF
BQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1Ud
IAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIB
FiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAy
hjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJAYDVR0R
BB0wG4EZbWljaGFlbC5jaGFuQGJyb2FkY29tLmNvbTATBgNVHSUEDDAKBggrBgEFBQcDBDAfBgNV
HSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAdBgNVHQ4EFgQUJbO/Fi7RhZHYmATVQf6NlAH2
qUcwDQYJKoZIhvcNAQELBQADggIBABcLQEF8mPE9o6GHJd52vmHFsKsf8vRmdMEouFxrW+GhXXzg
2/AqqhXeeFZki82D6/5VAPkeVcgDeGZ43Bv89GHnjh/Vv0iCUGHgClZezpWdKCAXkn698xoh1+Wx
K/c/SHMqGWfBSVm1ygKAWkmzJLF/rd4vUE0pjvZVBpNSVkjXgc80dTZcs7OvoFnt14UgvjuYe+Ia
H/ux6819kbi0Tmmj5LwSZW8GXw3zcPmAyEYc0ZDCZk9QckL5yPzMlTAsy0Q+NMVpJ8onLj/mHgTk
Ev8zt1OUE8MlXZj2+wgVY+az2T8rGmqRU2iOzRlJnc86qVwuwjL9AA9v4R13Yt8zYyA7jL0NiBNP
WaOSajKBB5Z/4ZVtcvOMILD1+G+CVZX7GUWERT9NRXw/SyIEMU59lFbuvy4zxe3+RbOleCgp3pze
q8HE2p9rkOJT3MkCNLxe+ij4RytIvPQXACsZeLdfTDUnjeXCDDJ9KugVhuqMelAZc4NissPz8FOn
2NK++r5/QamlFqYRhsFxSBIvhkh2Q/hD3/zy4j17Yf/FUje5uyg03FblSBOk2WYpRpXEuCpyn5pb
bYVIzfhQJgwGfO+L8BAeZIFjO1QL3s/zzn+RBlTl4wdDzh8L9eS+QEDhMcSsqb4fFRDbsoVuRjpx
R5MunSUzk4GcmmM19m7oHhPGeKwIMYICVzCCAlMCAQEwYjBSMQswCQYDVQQGEwJCRTEZMBcGA1UE
ChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xvYmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0Eg
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCBLmEgL
ki/kbYrdVVOa/itvNQosjH2XXaJxFRRdtJu8ajAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMDcxODUxNDJaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBWdVaQ5TgVMg6v/6vpTdiAe9t5Xizu7Rqe9qD+HKz1
ampeWWdbLVA2/9eGCqvuGZhNIYledssoM///j83nKTdhnRT4qXFRW2UPoNWtXds8KqLBaYnbRVbJ
al4ZyiwKMy7ocgZiSSE1KW3dBVia5z2Fqn3Yj5UNXOHhIDRUiKlsQy88oc5hvkGGXNZku1UMw8E/
Admamlo9bpFE9lDCwqiCmqnPA+AYcFWQIAqnu4UgJN+aBpdZEosjXvGGpcZUWlGIYckLkqrElofR
kbt04wqBN+jvXfDhmjT4pF6uw3zdT3e1COMq1gi/XfpysA9eil90J617XM/M4w08tVyWa/eC
--00000000000080d11706620fb7f7--
