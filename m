Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847149;
	b=VpArqMxAatatdFgGsEI+ey7vDELgTbYTz16V5cCxU9AzqWWHL38dv3Un6Wq5jxALJ94h
	 28OJVrTjKrQ4EmXSx8zfYH5732U/0z4yXwZTfzt6kCSecA6lkaQa68njQJ5qOHVhCKrYg
	 zevfaG/sCbpalumhwhB7fNzfECYTwk25EYop0UrHzRs2aNyLxbJzgzbZcirr/eihgKGs1
	 HkFuY5KNTerMtyan6CmsCVorsCL+L+3/GcIkuUzzt1xq3SFjnXFEa2RMYEnARj8E/bEKB
	 RpBCwfQTPfXhpR+/Zu2UGjzYn8jQBRGWKdexCu6vYJgmhFpSjE0G5qF15NuDHuUM8fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847149;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=UTZIXSYoWsU2mB3c9TD+7aT9TNiUFd+/zqfJ7V66m4E=;
	b=KhPG7V7c2kpvSJLxKtNqcAnqeRS1geuKDAUoq4rkR0b52IV9j74NB0k3gwCs575BqHt7
	 ST0UGSldlze0xDXkRpojf+Onieu4F9P+nAKr9Vh7VTcm5XzL31SRo4WF5RKe4/OxjByKw
	 66mDaKbFzPK4wDgLW6jYzy4/i7ggyVvrlB5GVEJkpRjLxVjARuji5AHCkMrJqdtx9xoCx
	 RlgP0vWNneJJSJ0F1nJe7+NL5QanuIoig1nW6v/KxYyI7tbW0izY4/PMGhdKE70LPTqOU
	 nFSXAWwQVNXQgQUuBy/4U3QV1AN5KfXsYFD3XHMzw8J/60d2VgXdhGNEOv6cH3Oxmkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Nk6R/KM2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E18606A31A;
	Wed,  9 Dec 2026 20:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nk6R/KM2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796847149;
	b=mbxLx6zq0DMffUbPepU1KkVdl0Si0dyt+75aKDgVxeMkqLMcilgXJqbNpGf+VC1Lwp8q
	 kPTcc5G+nGqfE12DM9G5LhQzlhSWVZRSfxA6HCEXR7F97i4U1ELie081ryHvN/2joGh4d
	 BBsjYPfHxVYeQD1rcYrvC1VAHEWsV3bpHDqzH9Y5Giw/Lsn21ly15z7cbcevIUYUBJ1u0
	 JqpU4ft1i3Jaz809TBfGA64vQNEz0xSUcmpBXJaAQSgXbyK5l75lwCNTGMOEXPMmPxEey
	 7jen4ASpZk0rUiG7d722Ifi8T8GB7U67IWHqPHTyXoab/TbRUgpxgKPlp4TOsABOcRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847149;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=UTZIXSYoWsU2mB3c9TD+7aT9TNiUFd+/zqfJ7V66m4E=;
	b=RYzVvuzcS9O94cgi2h5ounIUEnhObVSWifKKwPxhOOn3SzYjAoOHTqS94d8aIf3LUOW7
	 e1bqYN/235oAF+q791fCee2GsNeuvwTW5QDcubgyOSbEqssMFQP/07zTjK0PjY7+WNz89
	 DVA9129M0JdDEsyl74BCjgE76LESYLkvsTJS7q/jjPCWiaVvwd8zTcQ3VPM4VYFrRi69h
	 N1i9yr4cDeJviyQNf2sjkdpmgMsha9oAuUA44vqQjXJUWXYEZ/1WJTWIsAsOl84JEc+0R
	 g6oGgT5jb28G5RCm9b+8W3qqs8R8pozJ2iakAx4swa6gGNg0mqqfCs9UgcKlU9wcemA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB3D91F0092B;
	Wed,  9 Dec 2026 20:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847149;
	bh=UTZIXSYoWsU2mB3c9TD+7aT9TNiUFd+/zqfJ7V66m4E=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Nk6R/KM2RIKufPqIu4n7Gt6GBtZK4P+UjqzoJj/KCtu+MfMIJ+HoYVINw5OxOVY97
	 G8uygwBI32+YNehix3DdDwR5kVQeuwI2BR891GkXax1Bdzygn9roZDBeoehlJD8A0W
	 fBiZKxkzfjKSQcZWRg1o1PGeG6T2KpYx5GH1FSXtjN9TMJir3D490QQqoF/qi4XFXk
	 nQYEYzuDw1YFEyOVoIm3z2yVUWQ7Tb5mOmlPPr2nl2w9EZ4lgcNXiHhAjdKKCzVGlU
	 OnV3UX918lWD1D2niqcPJo0lwseYD0gJXwApa+j83KrRGP1hq4XPXNnhKYlkt1Au16
	 c5iGvDB2mUPPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3EAC951B66;
	Wed,  9 Dec 2026 20:12:28 +0000 (UTC)
From: Andreas Paul via B4 Relay <devnull+a.paul.paro-it.de@kernel.org>
Subject: [PATCH 0/2] ASoC: amd: Enable the internal microphone on ASUS
 Zenbook 14 UM3406GA
Date: Wed, 09 Dec 2026 21:10:54 +0100
Message-Id: <20261209-um3406ga-mic-v1-0-97c74a00ea5a@paro-it.de>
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
X-B4-Tracking: v=1; b=H4sIAM61GWsC/yXMTQqAIBBA4avErBPMTKirRAvTqSboB80Iwrtnt
 fwW793g0RF6aLIbHJ7kaVsTijwDM+l1REY2GQQXqhC8ZmEpJVejZgsZxq2sVV9pUw0WUrI7HOj
 6dm3324d+RnO8D4jxASAF1FNwAAAA
X-Change-ID: 20261209-um3406ga-mic-0d496b5ac5fd
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org, 
 Andreas Paul <a.paul@paro-it.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796847147; l=1491;
 i=a.paul@paro-it.de; s=20261209; h=from:subject:message-id;
 bh=9HsKnWOOMhcvXN2N5kMF0orY5HLiY/elQphfcq5KGFo=;
 b=BMAuXW9XCiAjvvzIv8eZnjz9EKkD86NkMnqxImnNIxD5FRPPiej0E1h42awFEFzcfvpHi9qsR
 pQYOyMnUAfzD9Eseb6p6mLOnPsDtoee1RzhDJJk1CoKeGIRpWKvClcH
X-Developer-Key: i=a.paul@paro-it.de; a=ed25519;
 pk=KG07upv+LR2MEemqgVSnOGPWu0JR7Myy8ga0suQL5UA=
X-Endpoint-Received: by B4 Relay for a.paul@paro-it.de/20261209 with
 auth_id=1815
X-Original-From: Andreas Paul <a.paul@paro-it.de>
Reply-To: a.paul@paro-it.de

The internal PDM microphone of the ASUS Zenbook 14 UM3406GA (ACP 7.2)
is not detected. Two values in the BIOS (version 305) get in the way:

- acp-audio-config-flag is 0x10, so snd_acp_pci takes the ACP instead
  of snd_pci_ps. Patch 1 adds the model to
  acp70_acpi_flag_override_table, as already done for the Zenbook S14
  and S16.

- _WOV returns a constant 0, so snd_pci_ps does not create the PDM
  device. Patch 2 adds a DMI table of models on which _WOV is ignored.

Both patches are needed. With patch 1 alone snd_pci_ps binds, but no
DMIC appears; without patch 1 snd_pci_ps is never used.

Tested on the device with both changes built as modules for a 7.3.6
kernel. The series applies to asoc/for-next without changes.

If you would rather handle the _WOV value differently, for example
with a quirk flag in struct acp63_dev_data, I am happy to rework
patch 2.

As noted in the changelogs, an AI coding assistant helped with the
root cause analysis and the changelogs.

---
Andreas Paul (2):
      ASoC: amd: acp: Add ACP70 ACPI flag override for ASUS Zenbook 14 UM3406GA
      ASoC: amd: ps: Ignore _WOV on ASUS Zenbook 14 UM3406GA

 sound/soc/amd/acp-config.c |  7 +++++++
 sound/soc/amd/ps/pci-ps.c  | 24 +++++++++++++++++++++---
 2 files changed, 28 insertions(+), 3 deletions(-)
---
base-commit: b7355a9f207f2dd88468d094a1e5318a56e96f0a
change-id: 20261209-um3406ga-mic-0d496b5ac5fd

Best regards,
--  
Andreas Paul <a.paul@paro-it.de>


