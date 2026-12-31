Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709714;
	b=lvphcJtbK8JFKBGAzszqy+t5nwPo5PvPS6+sIQ/dXOfyoZNI9vVxdblySXNw/FNN/CtZ
	 dNi4GUDI1wMOr8TSNWfjuNBJkc1oJDV9DtB5r9YmtMKGIeLhniOlyuo2/ObGv280Itrxo
	 U+n86y8qriLnRM0ljiDJHpPTnlrwiytUz3//j//YU80ENEAIe1uhdrvAPFbyRlU+LC11v
	 vtSqrUKIxbdRJYIuo8sNL3Uj+XSHEzVaDxa3VNQys3+/MGLNHcBOtTKebj61cWLnm71Zh
	 eh6r4rRdRSsCpC65EYJvz5JZmPgKkZURjG7WqL3wVZ+CqEKSWcKPsoNW/EAJwNlQAQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1tp/7HWEf43d+zpqybrW0JgF94oDyMGqicsbg4deiWI=;
	b=z4UKdacOZb87sMT5PX9eSVN1YPma2ocrcxaeiVeMPOiR9Q0k/ejPLVpdE8D0SYSDXO22
	 l1hbRC49CR9JKirPZhJsD4QH+RKUudt/yqQgfBGEIpxRiVpPbV1CHeFcTAgMRPGoKEwNY
	 8OTmXXF07TBaYziez2XxTw/8JZ3q48JD1pvmmr9iAgamx2BT8mJiRkYM7HTygPzJmtchO
	 jh8rv53h1QJZxXQBPeUa6L0TxU9raxOrD9bcCjZLQ8c/Ng54tKMUKTVSUMIIC5f/1FoNr
	 s+SIExfmyhz/vhScJbHUZb+7rixyERb+/uRaL32wAcZWrfYIpY4JqBMJzd52JLn9VTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjWUZWkV;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFFD606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AFFD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjWUZWkV
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b7839816d1so11537911c88.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 01:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709713; x=1799314513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tp/7HWEf43d+zpqybrW0JgF94oDyMGqicsbg4deiWI=;
        b=JjWUZWkV1U3ZAlttl8LldthE/UbFRmK1gCfEpNaZXJp8Q2Y1x0gQfpUbVchxwNKPQW
         4IdaLsjohQoVsT87G5wWzZwEgjj+jNywbI0sckoj3qnx0h5uhBtAgmX5MU++O2gxplX1
         0Aldzus4OChtLR4w9ZvU+0xmQrCGNzfHEEh50I1nsAhfkGQfHaX+eisYDc60QaJM/Ucm
         kVJtsA8IzRyyicFzGUz0ywKQr2qEfDDxXjSltP9iwUw4jRPM1p+wMvfu7/B1GxgzAVVK
         kbEP7R0bO3AIVjfEGUFze+X6v7b8iKXvza+GQj6bUhNFYYxcAm+FNwAPwwCacABobHp7
         +A8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709713; x=1799314513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tp/7HWEf43d+zpqybrW0JgF94oDyMGqicsbg4deiWI=;
        b=N7zQEmlXRiHtR3/dtaOTNFASivdv9CNQDYMtHJnmQ1V6wJV0Wnc9AbwZtslDGcXjTL
         beOFb8pflt11Lq1tYjehFKi3ZHPDK9PP64OG+RcvuDQLPVdNH4yqvIntRxY4h0Y8dXj2
         ypap+8VRx7amiYi/EEl1+JQKuyFEsTd2M1UA+CFAwyBEb6a4kQjTjfbaUZF70ILlDln5
         P7rtmiDnQ/tthPSRmXHbp0vKXCmp/UJwsM8/qM2/8AB+8/sN25PiWxJMhTpz+ZaWc6ej
         Aviro91w3rgprSMeageghrIdBW1l0pQ0k6doSOdgXEzlCDIKG+umQo6FyvJaLnlQAq7G
         fi9Q==
X-Forwarded-Encrypted: i=1; AL+hErF0dXKbUzr3x8U3U90FEf2jKWNsrnbYp9UH7Ty+OmS4C0BRZWYjXsoGfM/QaDL3ZVNeVraXL+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJbJTLt9PAiEjZR+McIBflBy72TZX7iCquETcEMjq83qcJ48Ay
	+FK4OxZfC7e7jibH9K3JiS1Gz/11saOnnUM3jAzc0Q2qRVjfY1aL53Ws
X-Gm-Gg: AZFdTZcIhEoy/s0Evkd+1U+0pvj/+sYbeuoNHfQRTwZjlxuStt4M/xVmt3DFGDwXhYM
	xcE4+hS2urwFk7EbRNupj5YB1yUGeC4lmpzZ00Gmce2Mic/bx/NmRxrcAcNatcdMKos76XVlGAI
	oFS8M9vE6MyfKunXC1dQa5Mm9AnJHjrjs2jAnsPtDcV/kwOSP9x14mFOUm977d22Ds2s62InVtT
	Bv40Dt2oUKnuskdtkhK28Pg6GtkiHQQL8+ecCnl8uXIVAt1UYv7U/nu+tjuKsaBNMsSdfdgvwpr
	Ny3IUkMERGNjHCjZ8pZhLzVU6pAlOJP56WxJ97Z9le9xNbCr10NEKVk6hWJp52Ik+nZj2cZNpWy
	XrjIY6GUYBsu2pW0XkIlL9jF6g9py0JBMLcgGmqD9aOF6RZtjaRBYGsHlxcP7OD9WnBNeNPFfVa
	AF/XKyqGNLCTe5EowtM6mQSU94HuzvFvX3PLRD0LyjqFjsFN+3kqK+I+efIAzEI2aokgfBBfQTE
	MgKFJo/VnoJBCDBa3bsnJ9OTiL1sMKCSjB9xpeP3Brz6f5IHT/l52kjSQl6K0L6nG5fQ68RqxMF
	VQeogdYTKyezUK9Qp5qvg+ZuvET9fG2k74ySLiEp9RASobK5BQSXNdxusKZAuSL+
X-Received: by 2002:a05:7300:3b1a:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38d7240d562mr9985295eec.3.1798709713376;
        Thu, 31 Dec 2026 01:35:13 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm48225251eec.19.2026.12.31.01.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:35:13 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: james@jamessawyer.co.uk
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	stephen@networkplumber.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+433fcdf30a7bbd08fe2f@syzkaller.appspotmail.com
Subject: Re: [PATCH net 2/2] net/sched: cls_flow: fix reading of the VLAN tag
Date: Thu, 31 Dec 2026 09:35:03 +0000
Message-ID: <20261231093503.198131-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230-tc-vlan-ingress-v1-2-80bb9c34e2b4@jamessawyer.co.uk>
References: <20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4@jamessawyer.co.uk> <20261230-tc-vlan-ingress-v1-2-80bb9c34e2b4@jamessawyer.co.uk>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi James,

Tested together with 1/2, on net (32e1a4804), arm64 under QEMU with
KASAN and PROVE_LOCKING, over veth and tun. flow map key vlan-tag,
packets classified as VLAN 2 out of 20 sent per case:

  txvlan on                                        before   after
    accelerated tag, real vlan device (control)        20      20
    tag in payload, protocol 0x8100                     0      20
    tag-shaped bytes, protocol 0x88b5 (control)          0       0
    16-byte frame (too short)                            0       0
    17-byte frame (too short)                            0       0
    18-byte frame (full tag)                             0      20

  txvlan off                                       before   after
    accelerated tag, real vlan device                    0      20
    tag in payload, protocol 0x8100 (control)           20      20
    tag-shaped bytes, protocol 0x88b5                   20       0
    16-byte frame (too short)                           20       0
    17-byte frame (too short)                           20       0
    18-byte frame (full tag, control)                   20      20

  tun, untagged, txvlan on (control)                     0       0
  tun, untagged, txvlan off                             20       0

This is a fuller picture than just the length check: vlan_get_tag()
branches on NETIF_F_HW_VLAN_CTAG_TX, so with txvlan on the base kernel
only ever consults the accelerated tag and ignores payload bytes
entirely (correct for the real-tag row, but it also means a genuine
payload tag is missed, row "tag in payload, protocol 0x8100" above).
With txvlan off, the base kernel reads payload bytes unconditionally,
with no length or protocol check, which is where the real bugs are:
wrong protocol and short frames both wrongly match. tcf_vlan_get_tag()
removes the txvlan branch entirely, so it now checks the accelerated
tag first and falls back to a length- and protocol-checked payload read
regardless of txvlan, fixing both sides. The tun row confirms the same
mechanism applies to devices with no Ethernet header at all.

Not covered: the KMSAN report itself (this machine has no x86/s390 to
run KMSAN on).

Non-blocking: 2/2 needs 1/2's tcf_vlan_get_tag() to compile, and the two
carry different Fixes: tags, so it may be worth telling stable that 2/2
depends on 1/2.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
