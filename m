Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796543983;
	b=z4ft1DjspX1kshaEUjb09POLRmTepPsj73lIFl9pA/cq2WMky/zkPWBYtyb686/o55D1
	 EFjFggtwmWH9sjQk+E9aOcPz2XJ52i7KlbIWUzJ9QkYyIbbRJkgnPQai4FyicN0o1Djqw
	 S7R48hSAv6X7wyVKvPebxu4KeGgzwQUL+iac79q4nk4XoDJbmAGVetSkdbdKRCrRTvyE9
	 Ix4z5hiqWE6DKz7tfkFTmAzzfY5Aj1OQaaZ36+ZX4L5wgPFYDcjdPGPC/NB/eBTetcGMd
	 3TyYQeFg0vArRf2ugzAGkMMubp14K3gnzdQC07SlyKhxAvoAd2tTb03D+P4TYwlC77Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796543983;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xV2flfx3e+vjJ3stIux3YxHXdxPM0z2WkXMjnWh6anE=;
	b=2cuqfvvcNoMyBRqg77An/7OESuFpDoQVwPqfgYLSwo6Ekj63fH/n4DN/2jY85YMk9/S9
	 hrbbeIJDr/KKOBbcsJIowyRbUchKHT6X3MLtKt6Rgkd6DabuaoaqlLKkjYUtUqPP4aetj
	 Jmhbeq3yk9O9Zez7TXkXmEADtT+3hp8/AvN+Vqa4eNW7H4M5OzT9yKgbBPo92+a/NxyNf
	 XiQOriROpbpYMqXOSOtYyFi4zi6oK/LrVjPmH+Uo6EBTatEMmjZyL2+vWilLISyeYRqPe
	 m6KtQz4Cx2mm0tq2C8/z9/KdpqnGEBvm902CNKvYdveEZJJiHY2gHDCatT7WS/oLHvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=PlYaMTxl;
	arc=none smtp.remote-ip=203.205.221.231
Received: from out203-205-221-231.mail.qq.com (out203-205-221-231.mail.qq.com [203.205.221.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D39606A322;
	Sun,  6 Dec 2026 07:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17D39606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=PlYaMTxl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796543974;
	bh=xV2flfx3e+vjJ3stIux3YxHXdxPM0z2WkXMjnWh6anE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PlYaMTxlLTf2gDHdEJE0AjJiUxvSIy7hHOrkHijeCizSnkAHGqCvcCjfKUPrvCZ0y
	 TObGwKqJFdxHgIypq+Kb1ldpZcdNmn/xopjgKSPiN8qbD6cfY3+DhjwVnkeqU+GJoK
	 f77viVIZf8BX7S5hg6Am/3zYl9cgRlbF29wRt6bc=
Received: from localhost.localdomain ([240e:3bb:3030:71a1:74f5:677:abaa:2669])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id EE00924C; Sun, 06 Dec 2026 15:59:32 +0800
X-QQ-mid: xmsmtpt1796543972tymdiie54
Message-ID: <tencent_36A647948CD791B60C962519DE290C80A609@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GV2strXrWIBU/4w4rPENE6YQaOc0s09G6v0zrljVS8nbjvQFXZZ
	 zR+R5wX83uOgLhJcw1Zd1d8gAB3zp8MzFY8i7xfhNfzT1BOI8uSaU+JcFwdGiQT62r/uLsAkl8Wx
	 LDqUbAOBBXn/MprE8N8kwsTd2tBMLAYbE7IS1uNmwFVWig3gIxA8sSJTbF/dhpQKlMv0wd/Por+y
	 ED2P1RqA2E/HhxHaJUTr2xP/9z5ShcuZEGOQMi83iUqPbRq03tY4NJRvPUuuOU7luzYNAVNsnrsA
	 ecQwrTNR87+MXZZRQ3Fi4tEveOT+zMyFkqa3rwpzdZP1w6ROVTmbd7q8vIeqMaE5gCJuF9wCq8bA
	 r7qaq062pGcPgRBctK1/xxCfT5VCwxPYrWOdC+PtbU58lYFe0KInXwb+0SD66mXltyJZq6f3HuOg
	 QvHt1XFA8Hl+Ida3K0fwIOR8oCDIvzHIY5k0GsHVFQj/fJjCIAfzx7g8i6jz6CaoqSiquiQo6NE9
	 pTQLZzXDgLJ33u9TmqT8IytkotbRP793v6lqkX93STsm3SbuEguE/Rza9bjMKm0jsIn2leicT7FA
	 IaPh/b3jwGC7oVJbWeohm9RdtPZ9vjoXJpqG5XL3FRr+vf3ehyTlGwhg6V2ofDd3vsyxPZZJk4hN
	 lG6L38/mtSuvo6HDoxkCeTRjPJYtp1iOdqN1NQoQ6x86yN4E/QcVMdCSZAr7/tubnEQY87J6SvHj
	 vetqOZj0mi6p2g7cOjaNWcQt9MJqDiOvt+Y+qDVuvXAFdQh3bdSaQGekvTEnnyQovkN7iJ9qihID
	 eGYhegawVjaHpJgo5UppGtCPpLaqlq0qFi/aeSRYYH3aIo9ZaWWIIyJ+5qHHkNLDvK/TGv5vebwZ
	 uHaQ2haRXoOwtTwUTRLv6JqiS8lFK2+9W3eDQcKWxT+tbEHvewmoVZL9vg/xcEk05WXGl6g87/Z0
	 fGNowhrb9P22DvCyPgZU696FRq33z3SDfcujwPF3+qoAaU59BVVSG1KbCJ8G2f3aI1O0CPiJe3A0
	 cp2NP/9YcxhpyjzGT52wAe6tSFfohe7xDcX7elCBHC6cyFRu1QXdL4nx03cA792iMyMEGLSkUW9l
	 2kGwBLLT0yKUHgFW0=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: memoriaru@foxmail.com
To: heikki.krogerus@linux.intel.com
Cc: linux-usb@vger.kernel.org,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [PATCH usb v5 0/2] tcpm: make responder Soft Reset channel-aware and fix SOP' MessageID handling
Date: Sun,  6 Dec 2026 15:59:31 +0800
X-OQ-MSGID: <1764988800.0.cover.tcpm-v5@foxmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <aw2IyJVORX2mavpJ@black.igk.intel.com>
References: <tencent_443620EAE95525A375BB2D8A653406630A07@qq.com> <awBIRnc9lBkdVhEK@black.igk.intel.com> <1795204201.patch.tcpm-v4@foxmail.com> <aw2IyJVORX2mavpJ@black.igk.intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

From: Zhang Hewei <memoriaru@foxmail.com>

Hi Heikki,

On Mon, Nov 30, 2026 at 03:31:36PM +0100, Heikki Krogerus wrote:
> It sounds like this patch needs more work. Please take your time,
> and prepare a complete solution.

Here it is, as a two-patch series.

While preparing it I found that the responder side of Soft Reset is
mis-handled beyond the duplicate check my v4 targeted: a Soft Reset
received on SOP' resets the SOP MessageID counters, sends
PD_CTRL_ACCEPT on TCPC_TX_SOP, and tears down the explicit contract
with the port partner -- none of which targets the cable plug.

Patch 1/2 fixes that by tracking the receive channel (mirroring the
existing tx_sop_type field) and handling the two channels separately
in the SOFT_RESET state, so the responder now mirrors the per-channel
handling that SOFT_RESET_SEND already has.

Patch 2/2 is the v4 duplicate-check exemption, unchanged in content,
rebased on top of 1/2.

Both are needed for a cable-initiated Soft Reset over SOP' to work end
to end. Each patch lists its changes below the scissors line. Both are
build-tested with CONFIG_TYPEC_TCPM=y.

Best regards,
memoriaru

