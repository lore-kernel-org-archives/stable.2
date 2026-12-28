Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442455;
	b=A3av3wYWvs9FOzK2GJFqL1RZfzSUkqCFbZ3KSGcSonU42lJeVYZ5ylnwOKlQuHMed+nl
	 IDSOoOjzWkiq6SNpsAzMjyIvO+b28gI/MYD/p2aZLydFyLXEqWAvban9MjSqbmvK3hBL1
	 fMwu3tTWUKxyRU8QbLJATqCmePVp5uCzpmbz0SUszmXMnqZSTuyPGc99LhyniX/TAWcJh
	 f6SLCK4xTHtXGqlTN7NzedkFP0td405LhN7DYSmIlGPacAJItJ4e+yRPXNLCwAzQXDHvQ
	 hfFlbyYwKoNF99orUXGcQH0bjTcywDPN/HfNyJ/g5WsPIktMh1NXr848wAAkCTOKrGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BaUZxAv5P0EUoBLAc/PVQ5zeIMKCoxUqcIoyJXcqhXY=;
	b=d5EBY5GlNdgDQvsvtpnBAvX/T69o85g7RwtCbDOioMU0HGLsst3HViatbBpNEBMYFFtD
	 7L4upOuMn/R5bH9xqaXg9GtLTvqLUOC0smFK+nDfBBOK2Hq7iNInpArUP7VgjLpXmdGOU
	 2n2edv76OjROmdPQOh60MP6nQZexpvZ9SgUURIFrzia1rDTTkq2QE84B4n3kJctoscVBW
	 AJVsAtNTY1ZbKwo0wf/Q4bY1nhFaTRHrl6raaNiOLviSB+TfM82MSoDXCKmFNOLESzyb5
	 Lpwqygoql/Ra8yvgTgu9kP/icnepA6e7C0nIVgofN5JEJ0YSqXO33/C1zsT+uI1421A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgtFQU60;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EC5606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14EC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgtFQU60
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso3183242b3a.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442454; x=1799047254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BaUZxAv5P0EUoBLAc/PVQ5zeIMKCoxUqcIoyJXcqhXY=;
        b=bgtFQU602t+uVe0zBqazWRakCvVqSbSSw+gq2R0PCvq30RbZEFYeeAzu5HSARcOuvK
         Ep1RnW9uwO/qP1ry0JBWvluwS6lkW68F42585JlpofKuUgXx0ClAf2rj0q+25ZrKsKsD
         CzPKRvXNa2hzZhfkTQufySyBjkBSg9qcS4gK7YAZSiKDRScX/MW+qXT6bB9baWuriMhM
         HbE/gYYYDMjkpkrWrhWir9Z76FG9BuhHM2LLombmNkxsQEV0kelf8i6v1+ftywtIGg02
         RbBweieQPWCbbsr5irbcQ6A2RU/5uI+3DxlAxI0M/qLDHntBadhI3/PKQT8RyH3uDjbM
         Tdnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442454; x=1799047254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BaUZxAv5P0EUoBLAc/PVQ5zeIMKCoxUqcIoyJXcqhXY=;
        b=V06VYfxjEGfZmCwu1je9lMdIrdqW/06qJp6QCbNVyiROSw4TAeLAG1hWsbk//FX+JY
         zOziqK9gGfDf/HDh8LU6QpDZc7EhB0w768/Y6GERb9xKVrFNOfknaMbUxxslP7HZ8SlD
         E+keb7GPS9oWjgnA7g7PR140DJhXA+8idPzq1KFYdFTIRtGddZDbtb14N4jxqTjDvl8q
         EksqXPMhdD3hP50SuCwjV9xwjzjCu0O50dzWTfDuf/cSN7ylZYuCVk9qeIfIUTLuNtOj
         cFrvJA4bhgWxVwfqssyJrGnNmZXC/yeYTrAxd0UL+zkoI1kR04nDDhEcpdPJ3clybG9X
         qr6A==
X-Forwarded-Encrypted: i=1; AL+hErGtN3N967knxWoUHnlHmx+QpEl/b2mG3yFFJPYMhCdmNkzMHGqFiapm4GO9EZslOOr9esSZl5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy0fRqjkzfr7hIwzlKZKLIw3x8cGcHPfThhkxXB5oAJt1+Ifdv
	Hj1V+oj1E4PugzbmaumwXZMYDEldJ4ILzomlxiX8ExQOJl1juXiBr2T2uy/0pPcl
X-Gm-Gg: AZFdTZfdxKWpm4lfgrVK1tGrTBA5rwEA2cYENSTxSzEJNJHFP0kvn1CuLYj+75GHuOJ
	2mBnWWNr0dymp+AsAGwWBqTdqjBzh+/oIxj3TiNDdXUEjj6UJ+ARy0an5gsYW/mMeG3B5lHwn9H
	tuXWVrT7Xt4WZkhGW51toDX9EHXs2qW53DFDravgXLSFKyrlvYuiU+JzBotZ0JxAKo5m/QkbvxF
	MO54H4YF87hEXhfHn/hfkQVDT4X+dNY6AAULd9bF3fOkaxlpynAWPH4lVXdccgx97BOpQ04d4U0
	XFd1kd8VZCQ1Z9iD+gz6xAes8EilQWsyVPLvJfOxMj8tCjqVmkQVdI/nrYUbwRo0EYxP9eLdWwJ
	/JR6u/qMw4jkH09oVNqmXh3vdknwdmnr7kSZbVowZLIj+7m+kJxrsZDbAWoy6gg/0pRb3Orbuzw
	EyiubuiC7RGu2N0EGPK7osP7iFqVGugdhPWnvsG4p1nUf78mNrIyfxkRNf8L9gy1yBeDKVAFpPT
	CEnGIM6g2W1/pi1Kb1Hl8WGDGIhKnQ80wb2P0Dy53A7RsL7E+LbOuw/bb5Hp4FcaqtwI4qIpkYQ
	XPnsVeDP2ec+q/gnY7FBe96Q6EKEF3O/Jbo7fPOmQU0xlL9gLvdMj1Tz5rozF+Q87A==
X-Received: by 2002:a05:6a00:2da5:b0:8b6:5a07:7761 with SMTP id d2e1a72fcca58-8f26fc4c367mr11913630b3a.38.1798442454330;
        Sun, 27 Dec 2026 23:20:54 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm19273642b3a.40.2026.12.27.23.20.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:20:54 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Xin Xie <xiexinet@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: hsr: reserve tailroom for padding in prp_create_tagged_frame()
Date: Mon, 28 Dec 2026 16:20:15 +0900
Message-ID: <20261228072015.344-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

prp_create_tagged_frame() copies the frame with HSR_HLEN bytes of extra
tailroom for the PRP trailer (RCT). prp_fill_rct() first pads the copy to
the minimum Ethernet frame size, and only then appends the RCT with
skb_put(). For a short frame the padding can consume the tailroom that
was meant for the RCT. skb_put_padto() makes sure that the padding fits,
but leaves no room beyond it, so skb_put() can hit skb_over_panic().

Most copies are saved by the slack of the rounded up allocation. This
used to be the case for all of them while the copy had no headroom. Since
the headroom of the original frame is preserved, the end of the padded
frame can land right at the end of the buffer.

Take the padding into account when allocating the copy.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64 with KASAN, on
mainline and 6.18.71. The BUG triggers without the fix, and short frames
are forwarded with it.

Fixes: d977d7eb09fe ("net: hsr: Add VLAN support")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/hsr/hsr_forward.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
index 44f6d9c8318..8414a0d8310 100644
--- a/net/hsr/hsr_forward.c
+++ b/net/hsr/hsr_forward.c
@@ -374,6 +374,8 @@ struct sk_buff *hsr_create_tagged_frame(struct hsr_frame_info *frame,
 struct sk_buff *prp_create_tagged_frame(struct hsr_frame_info *frame,
 					struct hsr_port *port)
 {
+	int min_size = frame->is_vlan ? VLAN_ETH_ZLEN : ETH_ZLEN;
+	int tailroom = HSR_HLEN;
 	struct sk_buff *skb;
 
 	if (frame->skb_prp) {
@@ -390,8 +392,14 @@ struct sk_buff *prp_create_tagged_frame(struct hsr_frame_info *frame,
 		return skb_clone(frame->skb_std, GFP_ATOMIC);
 	}
 
+	/* prp_fill_rct() pads short frames before it appends the RCT, so the
+	 * copy needs tailroom for both.
+	 */
+	if (frame->skb_std->len < min_size)
+		tailroom += min_size - frame->skb_std->len;
+
 	skb = skb_copy_expand(frame->skb_std, skb_headroom(frame->skb_std),
-			      skb_tailroom(frame->skb_std) + HSR_HLEN,
+			      skb_tailroom(frame->skb_std) + tailroom,
 			      GFP_ATOMIC);
 	return prp_fill_rct(skb, frame, port);
 }

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

