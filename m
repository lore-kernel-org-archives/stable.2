Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709704;
	b=zVjBMjdSnshlRFQesOlEuZW55vzaM/RnNqN0VNawHg75Xm7TMUHEFGaI+V7aliLWBO+E
	 MscujeZPMgDBcOzoSubUUJe4dAUtez/smBER5s8/NAha/lcFuq4xagNBqAYDYOD4p1RoE
	 RZ+8mfqxiC1u2PfJLnrNJWIpLjj9RZmLlRmbIBDBjGhrIe6uxtQsP3P8ebt29MCJBKa6f
	 m2q/s5deUUVwfK4D6EjBn5EWu4OOpl7nyzyUl1b+dzJ9bf04T6qw2nYZkNiUyLEOcF5Uv
	 Xa8I+nJl5jyt1WSr9qGW2GTONRgjaOhnKSdROKsL0gqqhnUev7aAW5HYYA/vATZGqnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h2yQTlYBZr6kJiszqKCu0l0j28OnqJYbwsPQ0jSNcW8=;
	b=DvD5pzqWtHzY/B7VY0KISqIlrCufUrS2ZkrDwLtDx2LKyUeN8M3FhHh8iVwOBi6vwl5I
	 wKdS7sHd12FmPPf1cbpt51gqRJrUjwi34Qph8Z3XI6GzuCx/ZnoGv6NJX+iQOd8u+6qcu
	 9ErcACSX3dE0NXFUScYye65bpPBYmBrbkPcSVoxtJx25C95qGSlhd+eX8DK2IwoXio70i
	 mi/OIgbAeVofljnvz2BnhzCnZ+4Y35uDLyGS5uvNQiaepChHLjb/r8CuxMpBhbbZJG5JP
	 Or/y69EV3JDJxiJWDzuFspIbrq32WE9RR3VfQ4CMl15MFkKUKsXAjCRfM9gGAM0HySg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsdvs40N;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E370E606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E370E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsdvs40N
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38acbc73b74so7618462eec.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 01:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709703; x=1799314503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h2yQTlYBZr6kJiszqKCu0l0j28OnqJYbwsPQ0jSNcW8=;
        b=jsdvs40NfhqHDpm8GEiPsL9aPWUSgZezJevceW++LpoP5UFH9UWsAbm1pX0ofGVum5
         Sz/4g378v5GNT+w98jLiJWRUPx0FS48z1fvbSeyPLLw8LEpnHS5JgQoixXU/1OWO7Vji
         6im/3MqvcYjxTrb3JRBttD+WDcdNepkku9kAKS/RsOJGoTS4dxOFNRy97DpCc8NfLWVv
         Jom0++QJGiXDQsPGzakIbQQ0hJbchCKTvGrY4i5p2EUze/gVty6wYWCzgoLsfzvHdEce
         n0U/uRQxRd25GNEq3nsGfb68Xqvxr3QU8RX+x2Nd8xPSvDlsF2iGdp9nytW/UFiuNwSh
         V4QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709703; x=1799314503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h2yQTlYBZr6kJiszqKCu0l0j28OnqJYbwsPQ0jSNcW8=;
        b=W/NDlQSfWEb3H7waRftVMwj9V8pazhqUvzJ/29R2ObacrbnXfhnwaB/nEGHkX8o9Jh
         7XYJT49vYbkh7JPRtQHbrOqPWnsdDW+p9V2IX1tu8kaSL9d3T9ZnUms1BVx4+4B+9oNK
         pkJpLoQEq3KjbB1aslAROi0o3FAjXkssYYg0eQJm6Vcs5fNNQffE/SWUEXQGY4cDi8x4
         3NW4p1ugZXAq3LtgsBfrOjPZUkdjbYqj85+7Q/oC5EuG4VISpbzlpZKk2+J+carFoIcy
         cACi62JQ0AjpsY+JiQHdORFfFK+5vupBL38wwgr/XY4B1AASrn2nv/qMRxswJlm34s0f
         TK6A==
X-Forwarded-Encrypted: i=1; AL+hErHd8CsFda+duMK+iI6PBO9kZKX/QXaC9uL3reXHga4rgZZcJ/C8jXlBwrYaT+5eilrReHBs5j0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHikJa8kZbtJ2Y5upRZhL/Di7JqUjGWT7FDprG2Bv4BU4hAqswN
	jxaKTkPMAbr2XOG2OQWn9XiDSTlJy/AwllelDyypoLpoSTKOoU2scBBl
X-Gm-Gg: AZFdTZc2sH3YVen9VWxkmXLP57Fh0UQFTPotw6OQOF1AsducpOAZxHC7lVVL6MIJ4dW
	kvva81zSkftLMKNtdpD4kC70aUG8Lvc/OAYtiOTxyRqk7nBdzLQ4lHfeCtelrfowwtH35hhZC4d
	Pex+a4A42rV8yaRvO3uRwxGrgfRSTjMZ08m9RxLvFWkZWzruRmNn4IxudUwJsvl8Kb8YpaA0CiC
	WOmew9w8CK8M0Y+EJEQwr0Y57j74sn5PXf0f/vaQ+2PiKjbNbaNe/rCngeRwdc7AP1S2nsQSOCX
	VwECALM4nhkiX9pC/WD6O+0YximZJ3CIGXRuepBwm+By36BehbBFCy+lV06FkOlDtdogW4XSY2O
	VrPkmLTweOjmLB+W7MxtvHH94n5UPlm+RLQctb8zczNHrC1+X7Gx0JsS1cZ9X9OSrBVdBF6aBwy
	5RQz64qxIrtF1PtqYooboLyTwPW3w4fVDqn2WiwNoLuk/LGL+cSQaCo+HqITyT79LWS4pwZbgXh
	TSt9afyVejAAe/uv7yCHsiDiGs1qh096I7Jba1IbNsc6lIy/sWyj1gHJG232wLx+QoffG+6QBEG
	eVxTzEEXLbITBk842qkRm4BQeyC1aHxgS7frEy1ePj0tv68tWxJNt6C9xWnqp5bm
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr48919961eec.3.1798709702878;
        Thu, 31 Dec 2026 01:35:02 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm89810344eec.16.2026.12.31.01.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:35:02 -0800 (PST)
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
	stable@vger.kernel.org
Subject: Re: [PATCH net 1/2] net/sched: em_meta: do not read the VLAN tag from the network header
Date: Thu, 31 Dec 2026 09:34:54 +0000
Message-ID: <20261231093454.197806-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230-tc-vlan-ingress-v1-1-80bb9c34e2b4@jamessawyer.co.uk>
References: <20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4@jamessawyer.co.uk> <20261230-tc-vlan-ingress-v1-1-80bb9c34e2b4@jamessawyer.co.uk>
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

Tested on net (32e1a4804), arm64 under QEMU with KASAN and PROVE_LOCKING.
meta(vlan mask 0xfff eq 2), packets matched out of 20 sent per case:

                                                     before   after
  veth ingress, untagged, src 10.9.0.1 (control)          0       0
  veth ingress, untagged, src 129.0.0.2                  20       0
  veth ingress, real VID 2 tag (control)                 20      20
  veth egress (txvlan on), accelerated VID 2 (control)   20      20
  veth egress (txvlan on), VID 2 in payload (control)    20      20
  veth egress (txvlan on), VID 2 payload bytes under
    skb->protocol 0x88b5                                 20       0
  veth egress, 16-byte frame with TCI (no ethertype)     20       0
  veth egress, 17-byte frame with TCI (truncated)        20       0
  veth egress, 18-byte frame with TCI (full, control)    20      20
  tun ingress, untagged, src 129.0.0.2                   20       0
  tun egress, untagged, src 129.0.0.2 (txvlan on/off)    20       0

Row 2 is the bug: on ingress skb->data is the IP header, so the source
address 81 00 00 02 is read as TPID and TCI. Row 6 is the behaviour
change your changelog describes, reproduced with a packet socket
setting skb->protocol directly, as you note is needed to trigger it.
Rows 7-8 confirm the length check; row 9 (a complete, real tag) still
matches on both. tun has no Ethernet header at all, same mechanism as
row 2.

Not covered: the KMSAN report itself (this machine has no x86/s390 to
run KMSAN on).

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
