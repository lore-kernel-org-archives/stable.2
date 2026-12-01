Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113624;
	b=204FAImyOCJoNIDgsmclZA0UPDe+4b0pvU735OKa9KD+dZif/eicT9Iq5C3p+eTD8bnE
	 Pkq1t8+bBvGevORnFpjywGlYCsPCFIAgkTR0wERGUDEjOTIAkLSIaDExpQbW3XoD5Ow1P
	 CLlRs8cjZI37nrMjpF69f0w1hPFP/VXTd2wVzv/yJCbTTGkOJmgySwCYg+A7vuv48FLQ5
	 LPzXWbInx7d2CcnK+xfQy16Xqd3iqyyHssARaI/uYBC5Qk/duMOfFdXt+8rOuKPAV3O6w
	 K5GJAwMrGMCXQbtj/BPEpnga2sHA1hPbhx7EWrlDMi6W5vE/W9BZoRda6im8QYTCj0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113624;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QijLOL/OXfD30RZe2I/zLDDGNq6NY1KwhBLImd6FWDk=;
	b=uvWlHc8G7qrPvdhurE7F0FApItYMLT7mtk8S+o6CED5JDGJq3tGUs9roqsuXS5ucGUP4
	 vie51kIMbkeNw4pqPJSjUGNfaC+blFoxG9299GM7yAE0pE6XXKxHd7oRUj4M55a3JOHza
	 x7R8Di5LmRnT1EURuct0ymHo52MNFY7KJqu2/n01XrSccrp+cK7xApIAanM5rCiOR81Cz
	 I1tVegbQN/wooiVjjN43vN0623totFAtlT1lmPOuSopXJADRivqBpusylE4L2t2nww5PM
	 f3yJ5skLx85Rgcfw+oT2mMwvjKscg7j0mEWNvLpiHezzpomGibBdD3+CpPmj/19CGuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCbLq1UL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC09606A31A;
	Tue,  1 Dec 2026 08:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCbLq1UL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796113624;
	b=ZNZBHBaenPEOc93kfU+4Fc6mkLAQ57uDY0jzCk0e9LgZXLFsQt2tRTLgdnIE08qMKv3R
	 P0uxRtfSeGtgXb8vFv+ZYBHTCBnPvavbfNSbwtA7+6CI6bkc4Dz/N1vKpEv+JkyJdgx2A
	 i7ze2/71CrNzGTZgVFE/1tjeBGNmQ9bu1YzQXuPb00g9ceWdpzxD/qoBI3WxysgwKk6Vz
	 D3BOzqGu4bR1RRf3ufb/UaoirJovD8XXvwkJCQRvTW1NBJOSnfDV19cEUc968OgzxgZrh
	 +SIOrr6ZwEHAUb/ie4wsa9qkkfcxoAz1Utp8ku/E5jfLvL/rf9VjHIjSjlCQAMo5mjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796113624;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QijLOL/OXfD30RZe2I/zLDDGNq6NY1KwhBLImd6FWDk=;
	b=wzkfy5CeY/RwBxrWYRPoXINADIT9VEUUcjwvw3vadbcNWgBDhv9oDcL5Lm5SIgACO5Ik
	 lrmjyFs1xzZpGXIYvvi8hjPKY6+FtysH3w/X8+I0h2HcxtZN9kFyAXxissVoPJGWDdrr4
	 Hf5DmihY18+IkStymGLB78oOAb7Ksvz6sbiXOTZ5H2DNrHvtkB2UC3u3ih/EXkibJzoWi
	 XSuxeScvxbcjbQhk0VITVF3WczEI1wdYmqJIYMCbsndAxasZL0z+fL5v02rhc7gPJaGJI
	 PngsnzhZ8IUwEpwuFce+rpxEpVD0Qa+LHyq1DHj/AYtzsyDIU0PrBSNkfD3ctnhfzpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A6A351F00897;
	Tue,  1 Dec 2026 08:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113624;
	bh=QijLOL/OXfD30RZe2I/zLDDGNq6NY1KwhBLImd6FWDk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bCbLq1ULGGVomZNilufXe4AQTpRY2LvUcja2Re+mOOtarct3minFrno4rkKZ6RuGT
	 wlogk4o0QPfJMSUo47T86oe9/4hetPGX0rZHZCM/Feth+S4d3i4x+VzSM3gFXnCpZi
	 bCxkbqhJfNPnVlCV2CRifGDCB92eNpIFixuPh5fOU39KBRWt7CqNZoQPqZIcO28f14
	 jIhK6CQI1c2zteRrRYywOvyhFHJis8d3/6hNxGrjwZINkQYanKtD2QMyd5p8iEfQdS
	 SzRuhlv4u32CCrZAb3uSyXGpkAAwyKaFmSYrGUS1ES+i5e2QlkV73Xejk4z8wXq6h1
	 sosYSxwmi7A6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3411F4EC55;
	Tue,  1 Dec 2026 08:26:53 +0000 (UTC)
From: Mateo Amado Ares via B4 Relay <devnull+mateoamadoares.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 09:26:53 +0100
Subject: [PATCH v2] media: amd: isp4: keep the subdev format when a stream
 stops
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-isp4-start-stream-deadlock-v2-1-7e654e81e243@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ6CMBBFr0JmbU1bEcGV9zAsSjvAKKWkrURDu
 LsFL+DmJy/5eW+BgJ4wwDVbwONMgdyYQB4y0L0aO2RkEoPkshDixBmFKWchKh/TelSWGVRmcPr
 JeIm5FAYbUQpIgsljS+9dfq9/HF7NA3XcjNujpxCd/+z1WWy/v0KzYJxVTXtWRZFfsK1unVU0H
 LWzUK/r+gXV+2dP1gAAAA==
X-Change-ID: 20261130-isp4-start-stream-deadlock-08e421deb181
To: Bin Du <bin.du@amd.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Sultan Alsawaf <sultan@kerneltoast.com>, 
 Mario Limonciello <superm1@kernel.org>, linux-media@vger.kernel.org, 
 stable@vger.kernel.org, Mateo Amado Ares <mateoamadoares@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113612; l=2381;
 i=mateoamadoares@gmail.com; s=20261130; h=from:subject:message-id;
 bh=7zb51xDaQPcSl+wbehNPNWTLnK8mdGp7sCAf+FOlSEw=;
 b=qiurPCmJiQC1m1TpNtpPaTw1uwXW2CVc8ZN3rOXslEutmOraKVsNdncNPZrQGV/G80Reupw2A
 49eRU85oxPwAkwHi5jtCvrbws6uFikv2tAcPxPeGq1/0AjntrdoGuzy
X-Developer-Key: i=mateoamadoares@gmail.com; a=ed25519;
 pk=H39pWupQ8AzWlWDq2wp73pvcRDIYI/xM7zPT3ovEvos=
X-Endpoint-Received: by B4 Relay for mateoamadoares@gmail.com/20261130 with
 auth_id=1706
X-Original-From: Mateo Amado Ares <mateoamadoares@gmail.com>
Reply-To: mateoamadoares@gmail.com
Content-Transfer-Encoding: 7bit

From: Mateo Amado Ares <mateoamadoares@gmail.com>

isp4sd_uninit_stream() clears the subdev pad format when a stream stops,
but the video node only sets it at probe and on VIDIOC_S_FMT. Restarting
a stream without S_FMT, which Chromium does during video calls, then
fails:

  amd_isp_capture amd_isp_capture: fail to get out prop
  amd_isp_capture amd_isp_capture: fail to setup output

Keep the format across stream stop.

Fixes: 4e5e7a7ddb4a ("media: platform: amd: isp4 subdev and firmware loading handling added")
Cc: stable@vger.kernel.org
Suggested-by: Bin Du <bin.du@amd.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Mateo Amado Ares <mateoamadoares@gmail.com>
---
Sultan, if you already have a fix for this, I'm happy to drop mine.

Tested on an HP ZBook Ultra G1a with v7.3.6 plus Caspar's deadlock fix:
STREAMOFF/STREAMON without S_FMT now streams frames instead of failing.

Changes in v2:
- Drop patch 1, a duplicate of Caspar's fix [1].
- Keep the format on stream stop instead of setting it on every start
  (Bin).
- Link to v1: https://lore.kernel.org/r/20261130-isp4-start-stream-deadlock-v1-0-9bf5a6647ef9@gmail.com

[1] https://lore.kernel.org/all/20261028-isp4-start-stream-deadlock-v1-1-babd80273148@proton.me/
---
 drivers/media/platform/amd/isp4/isp4_subdev.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/drivers/media/platform/amd/isp4/isp4_subdev.c b/drivers/media/platform/amd/isp4/isp4_subdev.c
index a108d90ac..5b63909d3 100644
--- a/drivers/media/platform/amd/isp4/isp4_subdev.c
+++ b/drivers/media/platform/amd/isp4/isp4_subdev.c
@@ -354,15 +354,6 @@ static void isp4sd_uninit_stream(struct isp4_subdev *isp_subdev,
 	struct isp4sd_sensor_info *sensor_info = &isp_subdev->sensor_info;
 	struct isp4sd_output_info *output_info = &sensor_info->output_info;
 	struct isp4_interface *ispif = &isp_subdev->ispif;
-	struct v4l2_mbus_framefmt *format;
-
-	format = v4l2_subdev_state_get_format(state, pad, 0);
-	if (!format) {
-		dev_err(isp_subdev->dev, "fail to get v4l2 format\n");
-	} else {
-		memset(format, 0, sizeof(*format));
-		format->code = MEDIA_BUS_FMT_YUYV8_1_5X8;
-	}
 
 	isp4if_clear_bufq(ispif);
 	isp4if_clear_cmdq(ispif);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261130-isp4-start-stream-deadlock-08e421deb181

Best regards,
--  
Mateo Amado Ares <mateoamadoares@gmail.com>


