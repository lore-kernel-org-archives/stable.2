Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240261;
	b=47qC0mGXsQA2LLc37RFwZeIaxesdyfXGdhyAyMLKlgrgBefO+aV7mSBjxWvNPPNPBoBq
	 o8AeACre6QYXYoY6tz6pUx7t8HQN2Wk25io2I0Jug02bl0tQAKdtdnBMEoMPmOtKMEut7
	 U9yil3J0eOrO+Nj6CGL/yv9MLcYXllCVp8Y4gcyoI8ninlDy+txUflQjhVbSzEWaScFsE
	 p8rNw1e9opHcFI12oq90RqVJBlTtkoOuhJCSSOUEA/I5+uVMQpePBYQq6+fXiVJnhSbCt
	 7adYfMho8S42ubVnZzuVDEBhGmsJ4wvbfCO6Vtntafhdx1uv3Y3OMbzR7BOJ/2ughkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240261;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TNWJkqbMWzBnk/OODCbrk/72frTUH/9RDAZ+nQXJTS8=;
	b=AQuruLudLzRO6iElGXm3COgLT0krJRW4IUZxhFkkOQ8Tt/u75FaZug6nEYrRSfAV57yT
	 IcTEAQnz2TSAb4R6l8ls5icMmVp4Xfwevgdbza2gDfPuCaP8KAuEMN0jrKeXfkuhNmMGU
	 v0ecpXxx/qQB6LyBpWTZnOcMxYdcNavBwt8EiklGElgmDcZtudIxT1SuP8mpUHOxWMQBX
	 EgDeBMLxmiBqRw6LDdpCWsO1kenqNFuqOe365qLnls/gqJ2EBH59ArdOgeqTyFg/v6DOY
	 yu91assy1xB7wmek6RMHvT0mesL8opjngzfHONt+grrV2CtzHEs+a1vvbUNf7ljrsWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=Fb+451Ou;
	arc=none smtp.remote-ip=79.135.106.27
Received: from mail-10627.protonmail.ch (mail-10627.protonmail.ch [79.135.106.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F930606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 19:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F930606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=Fb+451Ou
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1796240256; x=1796499456;
	bh=TNWJkqbMWzBnk/OODCbrk/72frTUH/9RDAZ+nQXJTS8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Fb+451Oud8BWpRLp+rvtcYQrdwHqcTz3cnWyNFEa8anJgsJxDzilBsfcAVOU5R0Um
	 BZwycXeL5LY8g80GZOf8VWXogSlThj4zWuvauDe62rBdlgaEi+kd4rHQC1ialgIj5o
	 56w1rd4UyFL5GVVFYjYcQOe7X+RPx0AkOd63ye89SmYNvhh5pP8JlUK86nngsMo8QU
	 4e4avjagv54e2c39ggvbMrjy6csxyzWmsSd5oBCs/BhiDe6ASeWVMLw7zUoFiVTZp+
	 fvifICT4dUEQvh0u7ttBhxiN9gCIR6bMDtv9QJmA6QkQm3yB+PwOi80S34sYQj77Lo
	 Mfb29aC7O3XUA==
Date: Wed, 02 Dec 2026 19:37:32 +0000
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
From: Nico Schmidt <nico.schmidt@pegaprox.com>
Cc: "hch@lst.de" <hch@lst.de>, "axboe@kernel.dk" <axboe@kernel.dk>, "joseph.qi@linux.alibaba.com" <joseph.qi@linux.alibaba.com>, "heming.zhao@suse.com" <heming.zhao@suse.com>, "ocfs2-devel@lists.linux.dev" <ocfs2-devel@lists.linux.dev>
Subject: Request: 38273e7b153d ("direct-io: remove IOCB_NOWAIT support") for 6.1, 6.6, 6.12 and 6.18
Message-ID: <a6_KAB8dr0nt5Rr12p7PC4oQGAoMGRbPSMJtzv8LX1g0lNo9wUL4uPv_6TIcs6K3-Rwu494KFDwYk9kSlrd0eNrSmnrfr83BPAsX4hUBoww=@pegaprox.com>
Feedback-ID: 208290179:user:proton
X-Pm-Message-ID: c2ab6fdc979ca4bd60335193dc7db1d25c703e29
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

please consider 38273e7b153d ("direct-io: remove IOCB_NOWAIT support")
for the 6.1, 6.6, 6.12 and 6.18 trees. It went into 7.1 as a dead code
removal, but it also fixes a real bug: O_DIRECT writes through io_uring
fail with EIO on ocfs2 when the device is dm-multipath.

How it happens on the trees above:
- ocfs2_file_open() sets FMODE_NOWAIT, so io_uring first issues each
  write with IOCB_NOWAIT.
- ocfs2 uses the legacy fs/direct-io.c, which sets REQ_NOWAIT on write
  bios when IOCB_NOWAIT is set.
- dm-multipath does not support REQ_NOWAIT, so submit_bio_noacct() ends
  the bio with BLK_STS_NOTSUPP.
- dio_bio_complete() maps every status except BLK_STS_AGAIN to -EIO, so
  the write fails with EIO ("ocfs2_dio_end_io ... Direct IO failed,
  bytes =3D -5") instead of returning -EAGAIN for io_uring to retry.

Writes that need new clusters return -EAGAIN earlier in ocfs2 and are
fine; writes into already allocated space fail. In practice this hits
QEMU guests whose qcow2 images sit on ocfs2 over multipath with
aio=3Dio_uring, which Proxmox VE uses by default for directory storages.
The guest sees write errors and remounts read-only. A plain SCSI path
supports REQ_NOWAIT and is not affected.

The commit message says that no filesystem using the legacy direct I/O
code sets FMODE_NOWAIT; ocfs2 does (since 4.17), which is how the
removal fixed this.

Reproducer, any ocfs2 volume (cluster or local mode) on a dm-multipath
map:

  fio --name=3Dt --filename=3D/mnt/ocfs2/f --ioengine=3Dio_uring --direct=
=3D1 \
      --rw=3Dwrite --bs=3D64k --size=3D64m --iodepth=3D1 --fallocate=3Dnone

fails with EIO at offset 65536. With --force_async=3D1, or with libaio
or pvsync2, it passes.

Tested on a two-path iSCSI LUN with dm-multipath:
- Proxmox VE kernel 7.0.14 (7.0 based): fails
- next-20261127 (contains the commit): passes
- 6.18.66: fails (qemu-io growing a qcow2 with aio=3Dio_uring, cluster
  and local mode, and the fio run above)
- 6.18.66 + 38273e7b153d: passes, same runs; libaio, pvsync2 and
  RWF_NOWAIT behave as before (RWF_NOWAIT still gets EAGAIN)

The commit applies cleanly to 6.1.y, 6.6.y, 6.12.y and 6.18.y.

The testing and the analysis were done with the help of an AI coding
assistant (Claude); I reviewed the analysis and checked the results
myself.

Regards,
Nico Schmidt
