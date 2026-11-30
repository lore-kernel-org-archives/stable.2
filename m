Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796077492;
	b=E/Vy7WKB/gj2W6Se7xSaFlPCIRYIqPqTXhjmrLtOFf4vlMmSnEO/RY8TO01XvBIOQDBZ
	 4ni57LxwRQE46A5LTTQMLZuglCJS/Dy+QhZhGG/gaHMOfzg+SknZ4pfQnfQoJk4lr1hR2
	 XQmazF02WAK4S7qdwVkEGSfktrfpEu//W5wWS6As0ZsbFb3yV60RgE09ZJWrcptkcN/iN
	 VWzxwuya4XGBlZFtfRdthDR+M0WDH1ONYyZFWpME4PZEhf5oqekC4H+/GPp3lRosXBokh
	 vPYlnojtcH6C0hyjzYpdLuLno3OnQWMIIwc0PTaZvAQMQv91CR6q/41SQePmwTKz0Ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077492;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=hBLqM2/dhwvkOu2YofzGP7LEczjWXVZFBRG3W/NAQOM=;
	b=4y7/SIErxzpKEUnhHh94WBDMVrHE49mFHFZvH3Pal5h2fs9vK24dNBStdiO1PkW7Zk71
	 eG7EJTvXVuoW9OQ3euJ9nfuCVSPwR96ujFB/fK/3vIdBWXClAKaurLi7YLwluyHHSAsm9
	 3zghlVJ/GLoNK2nooqaVru6wAIs7XTvVBQEXaXeojAccw6+OLLA/8cK8O8SkN9ib/jJxW
	 a0wpS0mv6kAjsAstArtkKyeX1t3tWooZG1e8ASbhwpOr7zZWhhmpegjDQSmieWHslEyMG
	 kD8t1tLWGBk9ZK8Arw1wzG5t027X81IZO64+3R+pYvrXjD3xoViNU4YmAyrJLZV3LqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bE7bAurP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83311606A325;
	Mon, 30 Nov 2026 22:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bE7bAurP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796077492;
	b=Jyq/6xT0DR8Oj8WCHNSMeXa72hf0DOi1T5kmWABUHGZu6Glh6eVgUnQk++LkgfAaaIQB
	 pE/8gOzAIP3CB5SFB4p51shSlqho4yDfwF+u8kA2IwRHcezi2fUcBRlTRBu9BdoD576zr
	 AAmdHPdk2Q/v6iMSeDcaXiYpZOLVncY/1oMhaaioQpfMVSBo694HYAedf4QZ3xBQnjQps
	 tu0Gp+0qQkDkLn7lE68X0UxSFbwV1eH9Zg6hUzYjrevP2NscGqFcF+WgllH1LL6LuoHl4
	 oZhtYcJHhqOmW//xQCENf2QyyONlNAeo/rOAM1VUh0589d75yIB7EkaxMHnuHF8YhdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796077492;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=hBLqM2/dhwvkOu2YofzGP7LEczjWXVZFBRG3W/NAQOM=;
	b=D9zZX52FfFkoL6XtPbbbBn1vedIpOsw/2M06Oja6NgC//v1Fong5/+CC9LEMZiugT1sq
	 jdHYZRMMrYupyM7hOsMvTyKgMCbubZs1G9QXFM5Ch9U/C16zdkzsIZZyAhjKXrwGCq11l
	 yFCwjvndToEh+0JGet1+T/MARcxbuZHCYd2FoG5JIbxdKgH/OjCRC8WNWF5Pq5vHhBBI8
	 KuqpyG8KKG2NEE6lwG1vQZ0apstolbOGVR7iAA+91iunjFLMPwzfOJjZTEcZSU9mDCJ/m
	 SnBvcKoCw6D4xP5+GaCCNXy5a0xxZDFxilAOMOMbMsKad7KSPW1Tt0/RtbKtH5amijg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5EE8B1F0089B;
	Mon, 30 Nov 2026 22:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796077492;
	bh=hBLqM2/dhwvkOu2YofzGP7LEczjWXVZFBRG3W/NAQOM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bE7bAurPXNA8fqTQN61Lomdg8Sld0cGIk3rrLuki2KbSFWxgnVu6cZLJc9S3aD3/k
	 h5iKw7gF4/4ghxnNNsOEVDZUqBMSpB0Ljm2CdLDgpnwvB7RvhHLEteuP15VTUi0tK8
	 mKUqs6fHe8H2ZCgPCbSTXUmz3G+yhdLxzHDUlR3a2lkmX/lyPscdSkoKRrRlqVocKf
	 KSH5pamg3JnxKWpZF5ql4FrK0LcH1aA8P7L2fLEISD6lGtC4tw5Iq6f8ZcaoXPs+lC
	 RdNW/IZRmvWRfsmRZ4gZ4GpHOl/EOSNLhMcrnBvclBASbZ7lUAWlYmtArhUP2QpW0A
	 gm7C8hUnujSuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8EA14EA8A;
	Mon, 30 Nov 2026 22:24:41 +0000 (UTC)
From: Mateo Amado Ares via B4 Relay <devnull+mateoamadoares.gmail.com@kernel.org>
Subject: [PATCH 0/2] media: amd: isp4: fix stream start failure and
 deadlock
Date: Mon, 30 Nov 2026 23:24:28 +0100
Message-Id: <20261130-isp4-start-stream-deadlock-v1-0-9bf5a6647ef9@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywrCMBBG4VcpszaQiUWKryIu0uSvjpe2zEQRS
 t+9UTcHvs1ZyKACo2OzkOItJtNYwbuG0jWOFzjJ1RR8ODDvvRObW2claqlVxKfLiPkxpbvzHdr
 AGT13THUwKwb5/Oan89/26m9I5Xukdd0At4bnfn4AAAA=
X-Change-ID: 20261130-isp4-start-stream-deadlock-08e421deb181
To: Bin Du <bin.du@amd.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 linux-media@vger.kernel.org, stable@vger.kernel.org, 
 Mateo Amado Ares <mateoamadoares@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796077480; l=2496;
 i=mateoamadoares@gmail.com; s=20261130; h=from:subject:message-id;
 bh=wenfyPjxejA/1iQ06YM9nab5NhOs7bT+9mfsK+d5SLM=;
 b=u/hamra5akPVkMNH1afTsHPUvqHiZNFT3/7IJTu/YqF6HSE5laltzM+IeeI8J2jYjjCJtvg04
 9KQ1rt8eF7SBA0wNSoCRNaDYTsbkmnQjzkYtADMeEQpzfSLj+5ruaws
X-Developer-Key: i=mateoamadoares@gmail.com; a=ed25519;
 pk=H39pWupQ8AzWlWDq2wp73pvcRDIYI/xM7zPT3ovEvos=
X-Endpoint-Received: by B4 Relay for mateoamadoares@gmail.com/20261130 with
 auth_id=1706
X-Original-From: Mateo Amado Ares <mateoamadoares@gmail.com>
Reply-To: mateoamadoares@gmail.com

On an HP ZBook Ultra G1a (Strix Halo) running 7.3.6, accepting a video
call in Chrome froze the camera until reboot. The hung VIDIOC_STREAMON left
unkillable tasks behind, shutdown could not finish, and the next boot
needed a forced power-off.

Two bugs combined:

- Patch 1: isp4sd_start_stream() calls isp4sd_stop_stream() on its error
  path while already holding ops_mutex, so any stream start failure
  self-deadlocks. Same pattern as the isp4sd_pwron_and_init() fix in
  ef46d80a7015.

- Patch 2: the subdev format is only set by S_FMT and is cleared when a
  stream stops, so a STREAMON without a preceding S_FMT (including a
  STREAMOFF/STREAMON cycle on the same fd) fails with "fail to get out
  prop". This is the failure that hit patch 1's deadlock here.
  The subdev has no device node, so the video node's format is the only
  one userspace can set; patch 2 propagates it on every stream start.
  The alternative, adding .init_state and no longer clearing the format
  in isp4sd_uninit_stream(), is fine with me if you prefer it.

Testing, on the hardware above with the driver rebuilt from v7.3.6
plus these patches:

- A small V4L2 test (S_FMT, REQBUFS, STREAMON, DQBUF, STREAMOFF, then
  STREAMON again without S_FMT) logged the same "fail to get out prop" /
  "fail to setup output" as the original hang. With patch 1 only, the
  second STREAMON returns -EINVAL and the device keeps working. With
  both patches, the second STREAMON streams frames.
- Both patches also build without warnings (W=1, sparse) against
  v7.4-rc4 headers.
- Not tested: an unpatched run of the test, because recovering from the
  hang needs a forced power-off. I can share the test program on request.

I used Claude (an AI assistant) to read the logs and driver source, find
both bugs, and draft the patches, the test and these messages. I
reviewed the changes and ran the tests above myself.

---
Mateo Amado Ares (2):
      media: amd: isp4: fix self-deadlock in isp4sd_start_stream() error path
      media: amd: isp4: propagate the capture format to the subdev on stream start

 drivers/media/platform/amd/isp4/isp4_subdev.c | 15 +++++++++++----
 drivers/media/platform/amd/isp4/isp4_video.c  | 10 ++++++++++
 2 files changed, 21 insertions(+), 4 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261130-isp4-start-stream-deadlock-08e421deb181

Best regards,
--  
Mateo Amado Ares <mateoamadoares@gmail.com>


