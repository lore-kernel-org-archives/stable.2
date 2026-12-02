Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195101;
	b=tbYsw54BYDJbxPt3DDkCz84B2aErB4XSnNsYmsr8nVWTumeKklk9Wn5F98lLooe2zc7A
	 XBjHfCsAm4jAhtc68adWCyATkQ02eKlt25XdmHla6gxVXV/KxevZ2SHv9Z6GIVPcb6IGK
	 oLnnDNNVgZ1wbeI6Qy3M8U1s1B2vvJCD0k0rf9L98IRRTV+W9r+BjACYgJfkqY+1kn9YH
	 lEAUrjJku5/tpqhxQKMwmmf4Uu4gJuOsGCRW1d6upeok2LUwXXRn+sjAr/qPrtW8dy3hR
	 xlLc0Q+sG15P9T9qI8VgymGFkMP8smINidTcxhOEWN/nJ3AlKOw77habi3rOn+vDURA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uaHx3MckG8qW2LKyDKndEYw6wBgEqz9MXaFHvH3CknY=;
	b=whTrz6TU2bAQBVIAGj9n/14VZsio3IZBSwAVULwOQ/PgCy942sEEJv3cYPN/p3bPm3XH
	 qM5vb6XyTSa/+5PdNPfQEFH31Yi5kRpLd8YrS6lPY3EnIKnA9MI7wvPnIfUQeKMnUURXZ
	 tr+/hhHvcUb+NhFb3DHP1cKIp4+EIjNyk6qC+2h0N5Hxzmmdgg2/vkh5NK6qqWvmjQrcO
	 eftRdGYxVRLYp46wQh9isv0jjj3SrTYwKTVkbBsf8Ft6hB6uTsWc2vj27IbnIjuYd/4VZ
	 DpydUpljVTBQ/ILieaC2vLsNoD3W+2HxZfNHN0Fud0yXUTaWZ+N6tb2DPoNwbcKLm4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9t2drSa;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6AB606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 07:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F6AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9t2drSa
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386cf1041cdso13398657eec.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 23:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195100; x=1796799900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uaHx3MckG8qW2LKyDKndEYw6wBgEqz9MXaFHvH3CknY=;
        b=k9t2drSaXQa+z64BvP9z22SiJrMuIL0ojTmJ32HR9OxhwvIiG910p8Cj1bnZVbXIoQ
         HSq47le5+3qHZ8STlQIWOxcaIy04jXCj7rq7piXNjCRGg+zuAvN2+JG95xLN2YE8ZBUW
         EZQipze8t4EcAO9s8MVvnf9R9FmDa90WexkY0tt7yIOFVCU8rn2hbdTv8W2k/s9dbYKZ
         XLZAbhNM6z7DvvZUfx5tT2v8xn+BlVWz/yTLPriL5p8gVEvUdL2c4/thmQT/Tb4h5WZi
         cURTjd3UDaLqeI7Kvd90ZP0YJEn2X9fsPkhNkelEqMFtex2F8hClEAmVXP2QFB/ZU9ZD
         YGNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195100; x=1796799900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uaHx3MckG8qW2LKyDKndEYw6wBgEqz9MXaFHvH3CknY=;
        b=qNr04MJzH1B3qcm7lzwEl3nOH19y9q2DQh+kF67JE5tEPGX2y4LIkebiSqp+dc/ohg
         rY71LH52akJMhv0hiLs37qF9J/Tw1ZOxaZEfTmBKD6WLA3yfM3LGSvSWvBcYJIkof4uL
         ICdAmG/MhEbwFVI7bmPnmPvruooBfxMjoFJZQBp4fU8oUVbTfl74EUDxVYIGQfVHNChZ
         q5Hl8+nVlkm67PYDZEjWxImLkF3AzqKBD+XEyKSiBFkQvt7e54FBV/y2hEp5Bv87IavQ
         8jRrkttZT9q9vSv15NuOPMvjHp649gpF+mpdfRledAO7wSbGb64eqO6kkmvxKI9DNlG2
         H62g==
X-Forwarded-Encrypted: i=1; AL+hErE9wuVkaoi9j5egk6XhSO6qpG6ylZ79c20TgWhAWnbe4/fgYBjbpSTof8aLagaS23en0QPnTq4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/6g11F+tTuO1teiSX0SuESDqq+qqMHXhjwonh1ihfQyqshVo2
	gxkqg2GgL5204tmgQGvqFQJ68K3/i3rZuljGAjdu2lSC8g7gcRTKYgYz
X-Gm-Gg: AZFdTZfhRt1Qi2WziYdc6gThFFleXWBVj4QhTnCpOfn7egBkbb5pGz10NRxEMpKdhgD
	aKmVo6QiqAU6St6+4TNARuA0EwB3LAVTsnLqJav4+BPZWKnOIz8aqQBwOcEHZQv48WoRDd6e1dh
	t9x2a7U/mMsPakxIq1ZJekqULqjdf+rNJk+kna9JNCq05EoiHuFbQZfqOEnrRxEYUNBMFh3sAQW
	vwJcpqogGi4j7k0lNE52BoPcwkpzkdngqdTQtlvRUlELgXfsN16it08oFD+w/CYzmxeP5I35Cj0
	JAHRUgSC8bBIPBCYgVGKkrrHs3743xs4eiMLTMJ7IwBlQh9UENVw/8ZS72XcaB2WPxtYKLCPnSr
	5HPuWLATLwxdJyHVbjqVHc268zIVzXr8r6Dts4ypiaeS///KuOiGHZYmgM9oSg3ZH5QIu/Ixntj
	fDqMjEocFlMdB1ZckjlzUkoM7h2s7G6b7nxzG1uvdosm2bubV9c6e6qZbFxxPtL8yU3WZA3sxGT
	FexdnGNmT8DGYZS/06MN6Tluoctl1lcnMi78LuQpo9N0I4Gf8lbnJiSzb8i6qi0kEqnbXqpDlh+
	Stl+FG424WNeUNoz0eLat/Af5nl4bKPtc+5egij2VoS9QYW43AePlA==
X-Received: by 2002:a05:7022:130d:b0:136:c443:80e5 with SMTP id a92af1059eb24-1b5568a15b7mr34001564c88.6.1796195100153;
        Tue, 01 Dec 2026 23:05:00 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm89425931c88.1.2026.12.01.23.04.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:04:59 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Clemens Ladisch <clemens@ladisch.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/4] ALSA: bebob: bound the channel position walk to the response length
Date: Wed,  2 Dec 2026 15:04:49 +0800
Message-Id: <20261202070452.732525-2-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202070452.732525-1-maoyixie.tju@gmail.com>
References: <20261202070452.732525-1-maoyixie.tju@gmail.com>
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

map_data_channels() walks the channel position response by the section
and channel counts in that response. Nothing checks the counts against
the length of the response. A section of 128 channels can read past the
256-byte buffer.

Take the length of the data from avc_bridgeco_get_plug_ch_pos(). Return
-EIO for a section that does not fit.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: eb7b3a056cd8 ("ALSA: bebob: Add commands and connections/streams management")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v3: No change.
v2: No change.

 sound/firewire/bebob/bebob.h         |  2 +-
 sound/firewire/bebob/bebob_command.c |  5 +++--
 sound/firewire/bebob/bebob_stream.c  | 11 +++++++++--
 3 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/sound/firewire/bebob/bebob.h b/sound/firewire/bebob/bebob.h
index 41e019b9e24e..7891a5802f1a 100644
--- a/sound/firewire/bebob/bebob.h
+++ b/sound/firewire/bebob/bebob.h
@@ -194,7 +194,7 @@ avc_bridgeco_fill_msu_addr(u8 buf[AVC_BRIDGECO_ADDR_BYTES],
 }
 int avc_bridgeco_get_plug_ch_pos(struct fw_unit *unit,
 				 u8 addr[AVC_BRIDGECO_ADDR_BYTES],
-				 u8 *buf, unsigned int len);
+				 u8 *buf, unsigned int *len);
 int avc_bridgeco_get_plug_type(struct fw_unit *unit,
 			       u8 addr[AVC_BRIDGECO_ADDR_BYTES],
 			       enum avc_bridgeco_plug_type *type);
diff --git a/sound/firewire/bebob/bebob_command.c b/sound/firewire/bebob/bebob_command.c
index 022df09c68ff..2e5a43e24615 100644
--- a/sound/firewire/bebob/bebob_command.c
+++ b/sound/firewire/bebob/bebob_command.c
@@ -181,14 +181,14 @@ end:
 
 int avc_bridgeco_get_plug_ch_pos(struct fw_unit *unit,
 				 u8 addr[AVC_BRIDGECO_ADDR_BYTES],
-				 u8 *buf, unsigned int len)
+				 u8 *buf, unsigned int *len)
 {
 	int err;
 
 	/* Info type is 'channel position'. */
 	avc_bridgeco_fill_plug_info_extension_command(buf, addr, 0x03);
 
-	err = fcp_avc_transaction(unit, buf, 12, buf, 256,
+	err = fcp_avc_transaction(unit, buf, 12, buf, *len,
 				  BIT(1) | BIT(2) | BIT(3) | BIT(4) |
 				  BIT(5) | BIT(6) | BIT(7) | BIT(9));
 	if (err < 0)
@@ -206,6 +206,7 @@ int avc_bridgeco_get_plug_ch_pos(struct fw_unit *unit,
 
 	/* Pick up specific data. */
 	memmove(buf, buf + 10, err - 10);
+	*len = err - 10;
 	err = 0;
 end:
 	return err;
diff --git a/sound/firewire/bebob/bebob_stream.c b/sound/firewire/bebob/bebob_stream.c
index 449cb17717f0..5850357cb3da 100644
--- a/sound/firewire/bebob/bebob_stream.c
+++ b/sound/firewire/bebob/bebob_stream.c
@@ -255,7 +255,7 @@ static int map_data_channels(struct snd_bebob *bebob, struct amdtp_stream *s)
 {
 	unsigned int sec, sections, ch, channels;
 	unsigned int pcm, midi, location;
-	unsigned int stm_pos, sec_loc, pos;
+	unsigned int stm_pos, sec_loc, pos, len;
 	u8 *buf, addr[AVC_BRIDGECO_ADDR_BYTES], type;
 	enum avc_bridgeco_plug_dir dir;
 	int err;
@@ -274,7 +274,8 @@ static int map_data_channels(struct snd_bebob *bebob, struct amdtp_stream *s)
 		dir = AVC_BRIDGECO_PLUG_DIR_IN;
 
 	avc_bridgeco_fill_unit_addr(addr, dir, AVC_BRIDGECO_PLUG_UNIT_ISOC, 0);
-	err = avc_bridgeco_get_plug_ch_pos(bebob->unit, addr, buf, 256);
+	len = 256;
+	err = avc_bridgeco_get_plug_ch_pos(bebob->unit, addr, buf, &len);
 	if (err < 0) {
 		dev_err(&bebob->unit->device,
 			"fail to get channel position for isoc %s plug 0: %d\n",
@@ -311,6 +312,12 @@ static int map_data_channels(struct snd_bebob *bebob, struct amdtp_stream *s)
 			goto end;
 		}
 
+		/* this section should be within the response */
+		if (pos >= len || pos + 1 + buf[pos] * 2 > len) {
+			err = -EIO;
+			goto end;
+		}
+
 		/* the number of channels in this section */
 		channels = buf[pos++];
 
-- 
2.34.1

