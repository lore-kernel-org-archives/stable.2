Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747617;
	b=mhqxiPPwQ1srUwbqncqVqNnKIpWD1fe/O2rCPEtdZvFU648iZ+ZGWFAS1P3xbQbIo/nh
	 bvr5aVyzcqifDE5MhFE14+1Wdt470maFryR7t4Rfs+oe+GxyjnBMNmbMnzNcKNsju1++c
	 zQIRyOTSNnNDRjkFRspYJaic9gFikVP1pbVZDMMznARG2LxxK6EDPcsbOUtJvaay7Z7jU
	 hpEkg1E7cyS5FhB7DO7ulKsz9s2jJru/d7tZcbOt4DWAzQRVU+l3YLXVQsR0cSEvFjHOF
	 4IhyM38ac9um8iFLx5E7oEP9FkWLOyaxMFJKmrEmkEGXGEFCcuX+9lNmUSiUc2Lo0aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747617;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vFCCspIKXh96RVKg0Ah1N2S5MGsUPpmPs3V1PAzFNAU=;
	b=xKfkTw2joFmhv1zGFCtLLA0s+zpVzmoVSuDbGmT5Pf6TuCA9uI9NvrRnBVm+FbA1Y268
	 BI1ARc7rUFwJ/DIOk+bWy6kb0VvWA470AMvp0vGfyA9FUsQJ1ub922CTz+ONYDQbpmTKn
	 WfKNl5dndJTUT+A7ctmxYUkpTxka3sJsjtqZq7w7Q8Dl9NKfifOEVEHMBZ0r7HApEBKU/
	 zJza+5+EPa/Dj9o4wcYq196VREAS4AfDhkAaYmy2rGbS8IZpZW7h0vgPosa14gsklleHO
	 xw+mlvX/egdrGRMkcl2sX+dieHxmlPMyFPTvooHBYN0nh+p+T3cukBvn0izKeEj3GZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=M7OJeWW3;
	arc=none smtp.remote-ip=43.163.128.53
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09CE4606A33E
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09CE4606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=M7OJeWW3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796747611; bh=vFCCspIKXh96RVKg0Ah1N2S5MGsUPpmPs3V1PAzFNAU=;
	h=From:To:Cc:Subject:Date;
	b=M7OJeWW358eaZxcc9KaIqiebqozKp0cXs8iD8/lP9fcJjQT5pElW71yjELngpGOmK
	 OVJkAu8G9osb9qAIngtMBoh3EYOz1fi4h0/SDZBII9Bfulr3SI9zjJgedNBxW0JSH/
	 Gb/0qeKaZxdpRV/Xs4HsNEb8IkVmnX+aXGsjrEjo=
Received: from doubao.local ([182.90.205.23])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 85E38836; Wed, 09 Dec 2026 00:33:30 +0800
X-QQ-mid: xmsmtpt1796747610tfdhe13su
Message-ID: <tencent_8717C34820D427024CF9BAE1DDEC82C2060A@qq.com>
X-QQ-XMAILINFO: NmRjDopJZVxOX/LiLmbjQLOH9mS2ath31o4kwBgE4SuxESfrFcovdj+ZOkEWYs
	 9AHXCcCC6eyfZ1+E1ibZJLjw0P3x99jQ3Dk7OAVzy5GxqJ7YOcO3M5wnEv5JnTtbtlYpz/sabUQg
	 nfrMQeZ/PQ5wmD61lkH0LWLMTB64a7BxjhKaN57QOfeV2N22OEmYg2asj/xohWpJ6Hb0x4eWq9EQ
	 Mi3lpesmwv86U/QlN/LyXeJyqYxD4+28CgByYbyB5iBrTLaoOlLZ3t1kEXwbrtcxvp7jhklA5kVe
	 NpKJS9it5oj5Phc9KRjyB3/LaVxRaUmDWnbqI+Fy0fnNi82nD5e7Er7yOhtK7iFX0EWeZpcXmRJI
	 e0SUarTfRHU+MOGRmTfRRtlccbGl4sDybTFKflKOhjLpTe5Gwa9jWK0iPtZL5V/NXMWSsd83F9gB
	 i0ifJlssRlJctnfmNrl0tieEM9478kryvxvOmjRKwnLvQFJwJzMblVMpG0A9a5d9BxM2lXm6DsNJ
	 g62y0BE2lrNOorUE2ijTWtuCOpT4AmKDMqwJY+zQg1LmcvSAZE7QYiCotEK/lxTsyGXJh3HppE3T
	 Ajx5Ghgyl9xTvnLsaejWmnBijLpedTdnDWN/2ZI1av9P60cmzABSkCyyyOAyj/+WZC8ueqqzXOEd
	 SyCwkuod1Aau2GrWEhSmdRgwN5SCB1YOSdyhOfF5YupqDP9JMYLQuREguorNCPjUyhXHaoid3qBu
	 7rTRvp/4Nq0Sdq5Bt/ryjnFqWDhSOmCL5XFYV5jLvvBOW6NuHNisMsStPIfaK3eL2EXon/142Ygv
	 Gi2b/mNVlk+GevbZByAQfBLTNZm9Cs+CJRKFabb9d84TPR0SEcpQyXPxnMwcjg8T35F3lLoSWR1h
	 0rcUhbU+8zOKg4gTbjc99Z1VBhegMQMnWic9nJZC7DWxIoTyEnuza+TZ6UsP7oSLcSvABrxvJ+zg
	 SjPsGdDWqEpPFQWz24FWXg8BiPbsD2iSdtSZxUWuw=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: kkU1444 <1691565877@qq.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org
Subject: Re: [PATCH] ntfs3: backport 859d777646b5 to 6.18.y and 6.12.y
Date: Wed, 09 Dec 2026 00:33:29 +08:00
X-OQ-MSGID: <bd68d9194b604dbe9f81f3e2b5230012@qq.com>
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
Content-Transfer-Encoding: 8bit

Hi Greg,

here are both, one per branch.  They are the same hunk; only the diff line
numbers differ.

[PATCH 6.18.y] ntfs3: fix OOB write in attr_wof_frame_info()
------------------------------------------------------------
commit 859d777646b5 upstream.

attr_wof_frame_info() reads the array of 4/8 byte offsets that precedes the
compressed data of a WOF (Xpress/LZX) file.  For each offset it needs, it
loads the page holding that offset:

	u64 from = vbo[i] & ~(u64)(PAGE_SIZE - 1);
	u64 to = min(from + PAGE_SIZE, wof_size);

'to' is clamped to the size of WofCompressedData, but 'from' is never
validated against it.  An image whose WofCompressedData.nres.data_size is
not page aligned therefore reaches from > to: 'to - from' is computed as
u64, wraps to 0xffffffffffffffff and the subsequent ntfs_read_write_run()
writes a full page past the end of the single page folio.

For example data_size = 0xfff and a frame whose offset entry lives at
0x1000 gives from = 0x1000, to = 0xfff.

Reject the range instead: if the page start is at or beyond the end of the
attribute, the record is corrupt.

Signed-off-by: kkU1444 <1691565877@qq.com>
Cc: stable@vger.kernel.org
---
 fs/ntfs3/attrib.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1500,9 +1500,15 @@ int attr_wof_frame_info(struct ntfs_inode *ni, struct ATTRIB *attr,
 		pgoff_t index = vbo[i] >> PAGE_SHIFT;
 
 		if (index != folio->index) {
 			u64 from = vbo[i] & ~(u64)(PAGE_SIZE - 1);
 			u64 to = min(from + PAGE_SIZE, wof_size);
 
+			if (from >= wof_size) {
+				_ntfs_bad_inode(&ni->vfs_inode);
+				err = -EINVAL;
+				goto out1;
+			}
+
 			err = attr_load_runs_range(ni, ATTR_DATA, WOF_NAME,
 						   ARRAY_SIZE(WOF_NAME), run,
 						   from, to);

[PATCH 6.12.y] ntfs3: fix OOB write in attr_wof_frame_info()
------------------------------------------------------------
commit 859d777646b5 upstream.

attr_wof_frame_info() reads the array of 4/8 byte offsets that precedes the
compressed data of a WOF (Xpress/LZX) file.  For each offset it needs, it
loads the page holding that offset:

	u64 from = vbo[i] & ~(u64)(PAGE_SIZE - 1);
	u64 to = min(from + PAGE_SIZE, wof_size);

'to' is clamped to the size of WofCompressedData, but 'from' is never
validated against it.  An image whose WofCompressedData.nres.data_size is
not page aligned therefore reaches from > to: 'to - from' is computed as
u64, wraps to 0xffffffffffffffff and ntfs_read_run() copies a full page out
of a run that does not exist into the single page folio.

For example data_size = 0xfff and a frame whose offset entry lives at
0x1000 gives from = 0x1000, to = 0xfff.

Reject the range instead: if the page start is at or beyond the end of the
attribute, the record is corrupt.

Signed-off-by: kkU1444 <1691565877@qq.com>
Cc: stable@vger.kernel.org
---
 fs/ntfs3/attrib.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1482,9 +1482,15 @@ int attr_wof_frame_info(struct ntfs_inode *ni, struct ATTRIB *attr,
 		pgoff_t index = vbo[i] >> PAGE_SHIFT;
 
 		if (index != folio->index) {
 			u64 from = vbo[i] & ~(u64)(PAGE_SIZE - 1);
 			u64 to = min(from + PAGE_SIZE, wof_size);
 
+			if (from >= wof_size) {
+				_ntfs_bad_inode(&ni->vfs_inode);
+				err = -EINVAL;
+				goto out1;
+			}
+
 			err = attr_load_runs_range(ni, ATTR_DATA, WOF_NAME,
 						   ARRAY_SIZE(WOF_NAME), run,
 						   from, to);

Both apply clean here (git apply --check, no rejects); the 6.18.y hunk
lands with a line offset only.

Two deliberate details:

- The hunk context stops at attr_load_runs_range() on purpose.  6.18.66
  calls ntfs_read_write_run() on the next statement and 6.12.y calls
  ntfs_read_run(), so keeping that line out of the context lets one body
  cover both branches.

- With the range rejected, _ntfs_bad_inode() marks the inode bad, so
  pread() returns -EIO and logs the inode instead of writing a page into
  the one-page offs_folio.  Same observable behaviour as 7.3.7.

Reproducer image and the static pread helper are available; I can resend
with them attached, and I can run the image against the patched 6.18.66 to
confirm the KASAN report is gone.

Thanks,
kkU1444


