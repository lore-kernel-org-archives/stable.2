Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435448;
	b=g34CalEu/sDmVIXl7eenhwPEs5s6W4a1GEbJ1dx9j0P0qNYOJjOzlFbQWolJ3i+WqTDF
	 v2a94hi9VAO9HGgLZqVCAjPQhbJqe3gcT5G2Xhsq4bzX+xCrJQz0YjCAAaPsfXcKmdM9o
	 9wi/dIcubkSnqqiyY3ZGwzCcoRunD5zgM8JHq3rJHENgUVj7o0vOM06l7V1UFS2TK+i6N
	 fBQF/yuc1RPOOGsU2QONaYHJHlgsEXkV1UsROMExnKUGc3YSeP/FU81xAO9kMNVW2pa2c
	 y95JNQil1TZ5GLzQ+1OKAASq7+s72eLLNESg7qLbewHjXlp3EI2cCsSQWCgH0BWP9RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435448;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Qf56dqSYZnRaB24cbBiLZWQFsScWPuKLzhFjFTncpDI=;
	b=KknNUB8uIoyIRdoEH0xDTbDZGoKf8WSNvKOD4JdNqXdTtn4oRRhsTfXDzfTCq8E+5uoA
	 wbBhzrNC0tCCTsTLpD+XrLyHBU17EpvV6nhbjV91+q/wKP0Vvhz1C9PM9pq+EW4/4bICO
	 ggzwlrxgOW76C6/OTJPSymx0aHxEyoFQKR6kqMLxe9ZO+7GEFU7dPrAsdVBg0XyLzGmWe
	 wg2PJApG/OJ8xgcCcWU9TGgM9adK7Ky7IHpg+YOcrSl1BnNX7J4H4zlfocY5Evtu/idf5
	 jxY0f1o1OSVKbTTD8TYKc2/+sBvTduFp/IGBaBxl79iZjuVSM9GrUdbrUc1YETIUBrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="BZAI/nVG";
	arc=none smtp.remote-ip=203.205.221.236
Received: from out203-205-221-236.mail.qq.com (out203-205-221-236.mail.qq.com [203.205.221.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C0EE606A31D;
	Wed, 16 Dec 2026 15:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C0EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=BZAI/nVG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797435444;
	bh=Qf56dqSYZnRaB24cbBiLZWQFsScWPuKLzhFjFTncpDI=;
	h=From:To:Cc:Subject:Date;
	b=BZAI/nVGFyC2/rgVoI16os0TeGd9lSiTk/wdtl00eF0iCT4xcztZyBLpvS1cENNOt
	 xFn/Q6QbcJm2hYad6bH1xQ45nWmCo7ru75rU7oz2dpWVqkcSNIyJ3JpkaQT5HJz0+K
	 Ijm6Yg5pStPjmnOVS3Z2OHrP+BBit47y0wUVhIGA=
Received: from localhost.localdomain ([240e:3bb:3015:5831:14db:2b02:6751:383d])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 9562C8C8; Wed, 16 Dec 2026 23:37:22 +0800
X-QQ-mid: xmsmtpt1797435442taxqvja87
Message-ID: <tencent_DB8BADA6E57E06450A05209CE92D25EE7507@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJlBbNNBChw8pUg3VF7laoqUPaK0QV881eut3zCxq+Y2c1kdqugw
	 0ElDie35fmhHK8vPOrALyGEYhMm1LZPARDdO7wkc4krW2VhY0nTIaLWzhuLfzaL9bLMVfiHnKEuO
	 atRqDAn7METYry8fqk2PrHWCWNpA1zIqXUQp4Wezb2zGxCLX3cqbGfwbP9XFKKPMk22MnTVfh7TA
	 MA61pHQde+h7LPLRCUlbIaISWuBC4oJj5dkDRX8NFEinJYxLYW5/mkqSGaHlStg2PQeY1NwgIdse
	 VHElvs9lTz/g/vbftHOdTa54t33s4rjAj+Pr1n36X8UFRXqBuSQFMwAmZg1EVGc+307SLF0x6zbt
	 x92RoPeddb7LRP0r93R6QtNEiE0ilmYTH4wHLaocZuJg4nAcxFmfwXGBES06SgOK9D/iZFn5EOtD
	 wVTNk10nrNzOows5chDIxXAQxJN5C3gPzRjMbv+8HPdUxlc/5SGDfSE09GG7INmhsSQJtc0iJiMS
	 DNjzLcb0LekJOuE8216HIUh4GUmIBk4vZZ67tpKAPHCnGq6Um+Jfp1ua966nkVzVI/3/hdENUG7Z
	 a/FXm8dUwUtabUarvp2yiEG6/LawGnL1faxfoMinrUFfigD1/0MehclNmzWEriKtvIFkasPAIy51
	 R2DMAosDcagciubKkQHpYZeisWGVtMqgjSK5Q79cZ5vnzX9QeNMDdktRsHM3Rmoze5fhRimzIh8t
	 VYn3djwE/O8L7I3+Iz3kdHeOwvThe/jcHsPpmM0futxa/aypeEQfTRFGE2SK3GUJUDPRGQ87t8KB
	 AL4Tjo8ToytmC7IXbxVsw3TvwmZnDxkB9iA7IgPWJzUuNES3/WJZRyj5LiyCN490Oiznru415/Qq
	 ZfNq0E9vbMMVvlx8phUxnpFOwIuXc4aQokW7E1f6f4UEjfaeAqwwGhLh71pXzjdGYKMuuqUYbTMG
	 Jhkb5rbRrSzbk2st8KoLyHXWVnkyE2eTKoyN7ag+NE9cu3Z1FyACnnrXK1LRzqMrXGqPj5mQomdR
	 1eaZrMIX155R8lOS2jtDoq7QObJGDk1WkL7Ty3T4OWjniCq9Fl8xnAF21QwQM=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Zhang Hewei <memoriaru@foxmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [RESEND PATCH usb v5 0/2] tcpm: make responder Soft Reset channel-aware and fix SOP' MessageID handling
Date: Wed, 16 Dec 2026 23:37:21 +0800
X-OQ-MSGID: <20261216153721.44395-1-memoriaru@foxmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Hi Heikki,

This is a resend of the v5 series. The Dec 6 submission was broken by
my mail provider (foxmail): every mail went out twice, and the relay
rewrote the Message-ID headers, so the two patches ended up with
In-Reply-To references to Message-IDs that never existed and the
series did not show up as a thread. Resending it in a new thread as
you suggested. The patches themselves are unchanged.

The series is the complete solution you asked for on Nov 30:

> It sounds like this patch needs more work. Please take your time,
> and prepare a complete solution.

It comes as two patches.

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

