Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620853;
	b=A/licz/z1SwRmNGbiqVK1zVjiRfF/s/VAHfxG2Rv5Kfk/jKQkkg3TgBoLLKSCtaEI5kY
	 Z3ADP0GeuWfirungdsFPkI7hmd8plZ4fo/cptFvLY7V1NqzMIXCrEVWlVu7GpDpV8a/oj
	 JCq/RB5BepFFKHK12GKidF30Y62TIEFD1fLlIbe1/0RKnO77Ky2icIregC4xhyiIaShQJ
	 OwGUmgmC8xIb047EkZFM2wLHkt0Jfor0tTN6Iv4P/8bUHwHSFoQWUIxcOghuX4l958cpw
	 wrdSp3Ie0yYRdoun+LF5sp8RFD+pVAgPTt7SiUnI7t8UiBrnIEAUo8cq+CV1/ZWcvpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620853;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Bz1Mo3JS50lW9oaH+9b4rC1xzXF5hQYjpvHrc3390JU=;
	b=E50+0oOu76ICTwu7zV2B5EpuVChWl7PRUswKGrcqz3W2YO0A1ulNxknCxE2AxB63XwWd
	 p2jw/qP41MjNUX5iDEIk+PGShc0bkBta6jrFeB4wz+wdpTC3uEsz/QcJFBKuBvDbukJzc
	 KumQzMJVrbbhyCB+vzt30bsQhGEoBFg4+runMZNAyMVtFZOC5WQzioVR7tbQhLS21zXW7
	 j+6ajIDuiNxdXseDwC89tIuJwd/BXjSHvrbxR6nn/PxzWSn7VSoWJbKukQZxdRc78lHj6
	 A2m8pMH7AkTTULnYvB2soX8SavOp1xE0fpae9IC3+ccLOV5FajNaFgMFqRRJsSzOx0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="lmb/+clJ";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB88C606A31F;
	Wed, 30 Dec 2026 08:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB88C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lmb/+clJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=Bz1Mo3JS50lW9oaH+9b4rC1xzXF5hQYjpvHrc3390JU=;
	b=lmb/+clJKKcCEYL08cuzSAxoy4PQpuPVUC2qEt2pqgwsMVol4RafKbBNyboBVm
	RTKK/dvqf/NC186umMl6OoTsA2cKtbhD26+tJTnSX7+61ezLdZdeQQYdy2mhPx8C
	WKVojG3D0ghUFWBdHDVUDf2xyV4AZO9GS72AyDNJ/O5pU=
Received: from NUCI9.lan (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgD3ZS9jxjRrgInuOw--.58131S2;
	Wed, 30 Dec 2026 16:52:52 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com, hverkuil+cisco@kernel.org,
 gregkh@linuxfoundation.org, sakari.ailus@linux.intel.com, j@metarealtyinc.ca,
 i@seaslug.moe, arpit.saini@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v5 0/1] drm/atomic-helper: hold modeset locks while resetting
 modes during resume
Date: Wed, 30 Dec 2026 16:52:51 +0800
Message-ID: <179862077168.10052.14401117456112254056@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PigvCgD3ZS9jxjRrgInuOw--.58131S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XFy7CrW5Kw1fWF15trW5ZFb_yoWfKFc_Wr
	yDCFWDKw4rtr48Kan3KrsFqa4xKw17Wwn5Wws7Xay3XFyDJFsxGan3tr9a9r97XFWSyayU
	GFyqqwn3CwnxujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnf9N3UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wSytms0xmSXagAA3r

This is v5 of the remaining drm_atomic_helper patch. v4 was sent before
sashiko-bot's review of the v3 2/2 arrived; that review found two low
issues: a missing Fixes trailer and an outdated kernel-doc locking order.

v5 adds:

  Fixes: 1494276000db ("drm/atomic-helper: Implement subsystem-level suspend/=
resume")

and updates the kernel-doc above drm_atomic_helper_resume() to state that
the helper grabs the modeset locks first, then calls
drm_mode_config_reset(), then commits the state. The code change is
otherwise the same as v4.

The v3 1/2 "delete timeout timer when encoder is not busy" patch remains
withdrawn; it duplicates Jun Nie's September 2026 patch and Dmitry
Baryshkov's review indicated that approach is incorrect. That work is left
to Jun Nie/Dmitry.

The patch applies to current linux-next and passes checkpatch --strict.

River Zhou (1):
  drm/atomic-helper: hold modeset locks while resetting modes during resume
---

