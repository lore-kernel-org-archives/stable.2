Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797766220;
	b=fVnlYR9u6AoF4kfYFt2G8aB+Als0bq+rTBIH4g7Dr4Pkn2Q6twseaAa1RaeKeVE45qI2
	 4FZWfDqrr3d+ZMu5ny8je0/5P47o2PwDP6ZNVhiM4qMXRLg1KfqBQA8dFWLUtrdFx2ayG
	 RTUoD6iIVhEAjmMLU5SjItm4WARKFNK7Ywmcgvyk5y9ZE0nAVCfilNC3X7lS75mK3ek04
	 xjLgXUlGhJo8s8dF+xlQ5mbO94q/DxmoNSZ/1GUE1Wg7zVl+Bwhf6QsX9+9bLJ9ZDI9jY
	 R9NBo7bJh5elzvORejV5RkkESEm+QVyYAkL+2jXjG/cd6Ae0NUY4iNvcnXdyqUAOnnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=OuemmWJjG8MZMDn9wNYHNmfZZApxygrDr27R02Mq6ko=;
	b=Ytbcx7BKPnHca5q4iGd9UBx4TC6b6czFY1xV8XT2eR7UH35A0Btsva7nBrTehR08spU2
	 DM7QigE9+XQf2qdQ5Baq7lLFLczV7KyhUiellIh4hKisIaTdBIexn2glXhmRKfaW+RG7a
	 VjH4KHTekhPyJ5oBmJd65a304ks1cDX8f9Y4rrvoQ+VMUrmXgvssnLKI1LmZrqQ+9PJxA
	 xZvEEJdY2YvCnhVtm63FiJZhFdRnsKuD6chFoV+RXvw7cOd++Dj0QJccp4/GzdbYiedUZ
	 mmmwrJIUye5Xnl23/2CehzWLbk5ZxmHfhZAMpMs45e2ssE8Saythd051toYbwG8kJag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEmTbXw3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3436606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 11:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3436606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEmTbXw3
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681d486e02cso1059476d50.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 03:30:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797766219; cv=none;
        d=google.com; s=arc-20260327;
        b=Td96paXRddZO7zIjUA7H0pgOBpDs3fZyq12oTOifdpWzJb8J1H6oUjtN6Nq/ii+ZJW
         HzW3sMdwJNgxHUYs0T4/ylx4guwC9IFrY6yZafA4U+N4JnN66j3ujOnHXOD/ZFlNL2cL
         N8Vl72ogbhr9L16IH/7OK+DfmCCc4Fnr4QZlC28O5oGGB6aOEQwp5JUTrvYjqj9AqVce
         gsPBpfWeN/7oyXip0wBxy5PoDMcsHdiJEgBx5ACYuE07nqHX9SZBtv9DD++scKRtqIov
         BbuWm9ZAF3y28EIzvKYbE79y+oTMYbzpUvWNjkGdqdX9Wm/VM7WV6q8Vx2I4Nmzzrg8V
         1UIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=OuemmWJjG8MZMDn9wNYHNmfZZApxygrDr27R02Mq6ko=;
        fh=EHQA0X9+STUdhasBYLHLnBIr5tysMbd4eRKlGVRvfYc=;
        b=Ne7pnax1eTHP0uEpkrpRjuMltcpXh6Sr/vJsPgvpd6w8RmeNNX+wnECH/viKPgWsmM
         G5j+OjEmNkTZ9TWdGQHrHHAgYcQiuaaveD+cTXSBC/0bCzMLOpd2fbBGoGPmJtMS16Pl
         a9X5aRm6HmYq7fjH0Hp7d8l0YFTv4fbdb2gpZCUVFWfuzAPuwZBCC/aL2TTbdvW38MOn
         5GQJ4+nvgOkByWDpoPTi0Hhfr+23804/XR1DXuUfWRToJh/EdRNyu9yHFAfOSAGXRJwp
         zt1eF+kj2jj8zRJ62BCjj8a3dCdpJIJZLH6kqDWkqZ1J2sQ1dnDbh2hxHInG0Da0fSsL
         nseA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797766219; x=1798371019; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:mime-version:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=OuemmWJjG8MZMDn9wNYHNmfZZApxygrDr27R02Mq6ko=;
        b=UEmTbXw3Nxex51WLuafWmAHuxaalrv+ia3ZjvSEoKU0fJkRDaSxspK6I6jM2b5LPvC
         JTMnOx4U2zHdHS4CK6IRtyaQTPhOvE1TqhIa+Yc8RcEllmKBZ9yyYXAa92is+dqC4S7/
         2tnf5I6TAhip14q2Mf5pKOdswDMrhZjjNXjghhmBCZgANXbYLCSGLJL/B3ZPR2wd9ltU
         dqun6bhHEy3aKC2i243aq+bJmO33/oFmD0TXODR+SjYfCV0LQhPdin5YGF6uFWmNf9va
         1RM/bP9DFgXFuuPKVPDo9SKFzqyxZqH4CU9R4KIGv0blKS1Kac2V3qMeNcVzOFEgoz4x
         uO+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797766219; x=1798371019;
        h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OuemmWJjG8MZMDn9wNYHNmfZZApxygrDr27R02Mq6ko=;
        b=quELSu0EwDj1GWbbu6dnHcgND99EjxrvrdD2Mm7ZIVRkql5aYXqx+r/UXSTsZ3qGQK
         YxtNCe5T4CWshYn6lB12pXVCDDPkVYKX3OevKG4QU8IlEXCNC+RXEbxT2mbUjfg3Djpi
         /71QxKB4hMKYe0y9BJTK6dF7D22tGk/Mlwgjpv4MjaMsUGyhJ2Ej/kt54kIArgFZSYkt
         CV4esMDhX21OKMqiXCtixN33F2000rHb82BIqcXLW6oNuDY4djP60YTNE5HVvjx0xaZp
         DVWnfaNIEuwK23DS9m9VBYRyJZssJtysfxGhAsr3D8+l5JMY3XvgTiVtQ+Tqr84eqpg5
         DuVw==
X-Forwarded-Encrypted: i=1; AL+hErGjb6Wgp32LTYDW6u1GDVtQj9cMzkYGkMRLSIxXIAL1Yge1inlYi6DZEoLkFSadsS+ik7VuDyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzeH13y6nnx0IWjRd0weBM0Kwv1eows9j3K/son90k0+l9Pq8P
	BZkdHE73MgFFqAvnz0raD8uJMkpJ0hHJsruUevTXuPmK23SdIEda64hc0G6tNUq9t7ZWMO6Wngd
	PKXHUx5Uh4+GDkOiCv/qEVIasnR6s6LA=
X-Gm-Gg: AZFdTZcGuJkbvrVbR5fA9KfBJhLqtMXHvurVIeOeekorR8bwGmbbZjTlzaalUv+sjF/
	dec6+IbXq1ieN78aHA9cC+cYact0DaIbb1KJKhHys4qdxMGqGXhTptoPp9W97SYdG4kPb/JhZr+
	DWeQ1vViTk5s5ZKvQXMA/VVw5s/c/0wvzsk7GDmjt+9NK9cbKlGTI2yNhQF61U3Fh9R4DNF2mv2
	vluQHbGMeRUzU3K/885eJ6OFrVlfcOSmDZyEXpZiV6DdqvgKNwEFTC75snKQ3O8UTpXAW/CHPHX
	X4n77KpK3ENfKAFiDUZOGsfovDNwkbNAZdf3LESh8VW0SeQMrRi4Q00Nyt5zy/212pXDfpJODJk
	e5iXz0B4GXlwu3Wu09zPSRlgWB32Htrtk0tCr9bArF1/KXWmFTWqsk4d8iMSn023WG+MttgGFwf
	YzFrJyCM8FZSPxIbGGD8KovhGdqK9b+heEhOwa
X-Received: by 2002:a05:690e:b86:b0:67d:bfa8:5d7a with SMTP id
 956f58d0204a3-681d9e7f9b2mr1607546d50.91.1797766217931; Sun, 20 Dec 2026
 03:30:17 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 12:30:17 +0100
From: No Thanks <lord.xidious@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 12:30:17 +0100
X-Gm-Features: Aa3M54qFcNWsz-xZUC6h7teqAvsUbSwIZ_ze14hFxe1R-Tl9MCAvv5kC5F2mmyM
Message-ID: <CAJiLh+2J2TeOaEHVBtwy=v0Z0OpogxXT6eda87CzOjqpoVHn5A@mail.gmail.com>
Subject: Re: [REGRESSION] ntfs3: delalloc support reintroduces infinite loop
 in ntfs_compress_write
To: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, regressions@lists.linux.dev
Content-Type: multipart/mixed; boundary="000000000000cf5ad306630f10fe"

--000000000000cf5ad306630f10fe
Content-Type: text/plain; charset="UTF-8"

Hi,

I ran your build_hang.sh, patch_hang.py and hang_write.c, unmodified,
against v7.4-rc7. The hang is still there, and a small patch fixes it.

Setup: truncate -s 64M, mkntfs -F -Q -s 512 -c 4096, then your
build_hang.sh (truncate the trigger file to 8192, dd one 4 KiB block
into the second cluster, leaving the first an unwritten hole), then
your patch_hang.py to flip the compressed bit in $DATA and
$STANDARD_INFORMATION. I ran hang_write against the resulting hang.img
in a QEMU VM on two builds of v7.4-rc7.

Unpatched: hang_write prints its pid/path/off line, then pwrite()
never returns. I left it running and checked back at 90 seconds; it
was still there, unchanged. That matches what you saw on v7.3.7 (R at
99.9% CPU).

With a patch that restores the dropped guard: pwrite() returns -1
with errno 22 (EINVAL) right away, and hang_write exits.

The patch puts back a check in the SPARSE_LCN branch of
ntfs_compress_write(), guarding against the next valid value failing
to move forward. It differs from the original 27b75ca4e51e guard in
one way: it tests "nv <= valid" instead of "nv == valid". frame_vbo is
the frame aligned floor of valid, so if clen were ever 0 with valid
unaligned, the computed value would come out less than valid rather
than equal to it, and an equality test would let that one iteration
through before noticing. I looked into whether that is reachable: in
attr_data_get_block_locked(), the path that can leave clen at 0 also
leaves lcn unset, so getting SPARSE_LCN out of it needs the caller's
uninitialized stack slot to already hold that value by chance, not
anything a runlist or an on-disk layout can force. So I am not
claiming "<=" catches a real case "==" misses, only that it is no
weaker and happens to read slightly clearer to me. In your trigger
the new value comes out exactly equal to the old one, so this run
does not tell the two forms apart; either stops it. I have no
objection to carrying the original "==" form instead if that is
preferred.

Patch:

Fixes: 10d7c95af043 ("fs/ntfs3: add delayed-allocation (delalloc) support")

--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1046,8 +1046,16 @@ static ssize_t ntfs_compress_write(struct kiocb
*iocb, struct iov_iter *from)
 			goto out;

 		if (lcn == SPARSE_LCN) {
-			ni->i_valid = valid =
-				frame_vbo + ((u64)clen << sbi->cluster_bits);
+			u64 nv = frame_vbo + ((u64)clen << sbi->cluster_bits);
+
+			if (nv <= valid) {
+				err = -EINVAL;
+				goto out;
+			}
+			ni->i_valid = valid = nv;
 			continue;
 		}

It builds with W=1 and no warnings, and checkpatch.pl --strict reports
no errors or warnings (one CHECK about the double assignment, which
was already in the line before this change).

The analysis and the patch were prepared with the help of Claude, an
AI coding assistant. I read the change, your scripts and your report,
and ran the test myself.

Tested-by: David Fisk <lord.xidious@gmail.com>

--000000000000cf5ad306630f10fe
Content-Type: text/plain; charset="US-ASCII"; 
	name="0003-reply-ntfs3-reporter-test-results-73544700.txt"
Content-Disposition: attachment; 
	filename="0003-reply-ntfs3-reporter-test-results-73544700.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: d968cd39b4eb1082_0.1

PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PQpUSElTIElTIEVNQUlMIE5VTUJFUiAzIE9GIDMuClNFTkQgVE86IGFsbWF6LmFsZXhh
bmRyb3ZpY2hAcGFyYWdvbi1zb2Z0d2FyZS5jb20KQ0M6IG50ZnMzQGxpc3RzLmxpbnV4LmRldiwg
bGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZywgc3RhYmxlQHZnZXIua2VybmVsLm9yZywgcmVn
cmVzc2lvbnNAbGlzdHMubGludXguZGV2LCAxNjkxNTY1ODc3QHFxLmNvbQpTVUJKRUNUIExJTkUg
KGNvcHkgZXhhY3RseSk6IFJlOiBbUkVHUkVTU0lPTl0gbnRmczM6IGRlbGFsbG9jIHN1cHBvcnQg
cmVpbnRyb2R1Y2VzIGluZmluaXRlIGxvb3AgaW4gbnRmc19jb21wcmVzc193cml0ZQo9PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
CkVWRVJZVEhJTkcgQkVUV0VFTiBUSEUgVFdPIExJTkVTIEJFTE9XIElTIFRIRSBFTUFJTCBCT0RZ
LgpDT1BZIEFMTCBPRiBJVCwgRVhBQ1RMWSBBUyBJUywgSU5DTFVESU5HIFRIRSBESUZGLgpETyBO
T1QgQ0hBTkdFLCBTVU1NQVJJWkUsIE9SIFJFRk9STUFUIEFOWSBPRiBJVC4KLS0tLS0tLS0tLS0t
LS0tLS0gQk9EWSBTVEFSVCAoY29weSBmcm9tIGhlcmUpIC0tLS0tLS0tLS0tLS0tLS0tCkhpLAoK
SSByYW4geW91ciBidWlsZF9oYW5nLnNoLCBwYXRjaF9oYW5nLnB5IGFuZCBoYW5nX3dyaXRlLmMs
IHVubW9kaWZpZWQsCmFnYWluc3QgdjcuNC1yYzcuIFRoZSBoYW5nIGlzIHN0aWxsIHRoZXJlLCBh
bmQgYSBzbWFsbCBwYXRjaCBmaXhlcyBpdC4KClNldHVwOiB0cnVuY2F0ZSAtcyA2NE0sIG1rbnRm
cyAtRiAtUSAtcyA1MTIgLWMgNDA5NiwgdGhlbiB5b3VyCmJ1aWxkX2hhbmcuc2ggKHRydW5jYXRl
IHRoZSB0cmlnZ2VyIGZpbGUgdG8gODE5MiwgZGQgb25lIDQgS2lCIGJsb2NrCmludG8gdGhlIHNl
Y29uZCBjbHVzdGVyLCBsZWF2aW5nIHRoZSBmaXJzdCBhbiB1bndyaXR0ZW4gaG9sZSksIHRoZW4K
eW91ciBwYXRjaF9oYW5nLnB5IHRvIGZsaXAgdGhlIGNvbXByZXNzZWQgYml0IGluICREQVRBIGFu
ZAokU1RBTkRBUkRfSU5GT1JNQVRJT04uIEkgcmFuIGhhbmdfd3JpdGUgYWdhaW5zdCB0aGUgcmVz
dWx0aW5nIGhhbmcuaW1nCmluIGEgUUVNVSBWTSBvbiB0d28gYnVpbGRzIG9mIHY3LjQtcmM3LgoK
VW5wYXRjaGVkOiBoYW5nX3dyaXRlIHByaW50cyBpdHMgcGlkL3BhdGgvb2ZmIGxpbmUsIHRoZW4g
cHdyaXRlKCkKbmV2ZXIgcmV0dXJucy4gSSBsZWZ0IGl0IHJ1bm5pbmcgYW5kIGNoZWNrZWQgYmFj
ayBhdCA5MCBzZWNvbmRzOyBpdAp3YXMgc3RpbGwgdGhlcmUsIHVuY2hhbmdlZC4gVGhhdCBtYXRj
aGVzIHdoYXQgeW91IHNhdyBvbiB2Ny4zLjcgKFIgYXQKOTkuOSUgQ1BVKS4KCldpdGggYSBwYXRj
aCB0aGF0IHJlc3RvcmVzIHRoZSBkcm9wcGVkIGd1YXJkOiBwd3JpdGUoKSByZXR1cm5zIC0xCndp
dGggZXJybm8gMjIgKEVJTlZBTCkgcmlnaHQgYXdheSwgYW5kIGhhbmdfd3JpdGUgZXhpdHMuCgpU
aGUgcGF0Y2ggcHV0cyBiYWNrIGEgY2hlY2sgaW4gdGhlIFNQQVJTRV9MQ04gYnJhbmNoIG9mCm50
ZnNfY29tcHJlc3Nfd3JpdGUoKSwgZ3VhcmRpbmcgYWdhaW5zdCB0aGUgbmV4dCB2YWxpZCB2YWx1
ZSBmYWlsaW5nCnRvIG1vdmUgZm9yd2FyZC4gSXQgZGlmZmVycyBmcm9tIHRoZSBvcmlnaW5hbCAy
N2I3NWNhNGU1MWUgZ3VhcmQgaW4Kb25lIHdheTogaXQgdGVzdHMgIm52IDw9IHZhbGlkIiBpbnN0
ZWFkIG9mICJudiA9PSB2YWxpZCIuIGZyYW1lX3ZibyBpcwp0aGUgZnJhbWUgYWxpZ25lZCBmbG9v
ciBvZiB2YWxpZCwgc28gaWYgY2xlbiB3ZXJlIGV2ZXIgMCB3aXRoIHZhbGlkCnVuYWxpZ25lZCwg
dGhlIGNvbXB1dGVkIHZhbHVlIHdvdWxkIGNvbWUgb3V0IGxlc3MgdGhhbiB2YWxpZCByYXRoZXIK
dGhhbiBlcXVhbCB0byBpdCwgYW5kIGFuIGVxdWFsaXR5IHRlc3Qgd291bGQgbGV0IHRoYXQgb25l
IGl0ZXJhdGlvbgp0aHJvdWdoIGJlZm9yZSBub3RpY2luZy4gSSBsb29rZWQgaW50byB3aGV0aGVy
IHRoYXQgaXMgcmVhY2hhYmxlOiBpbgphdHRyX2RhdGFfZ2V0X2Jsb2NrX2xvY2tlZCgpLCB0aGUg
cGF0aCB0aGF0IGNhbiBsZWF2ZSBjbGVuIGF0IDAgYWxzbwpsZWF2ZXMgbGNuIHVuc2V0LCBzbyBn
ZXR0aW5nIFNQQVJTRV9MQ04gb3V0IG9mIGl0IG5lZWRzIHRoZSBjYWxsZXIncwp1bmluaXRpYWxp
emVkIHN0YWNrIHNsb3QgdG8gYWxyZWFkeSBob2xkIHRoYXQgdmFsdWUgYnkgY2hhbmNlLCBub3QK
YW55dGhpbmcgYSBydW5saXN0IG9yIGFuIG9uLWRpc2sgbGF5b3V0IGNhbiBmb3JjZS4gU28gSSBh
bSBub3QKY2xhaW1pbmcgIjw9IiBjYXRjaGVzIGEgcmVhbCBjYXNlICI9PSIgbWlzc2VzLCBvbmx5
IHRoYXQgaXQgaXMgbm8Kd2Vha2VyIGFuZCBoYXBwZW5zIHRvIHJlYWQgc2xpZ2h0bHkgY2xlYXJl
ciB0byBtZS4gSW4geW91ciB0cmlnZ2VyCnRoZSBuZXcgdmFsdWUgY29tZXMgb3V0IGV4YWN0bHkg
ZXF1YWwgdG8gdGhlIG9sZCBvbmUsIHNvIHRoaXMgcnVuCmRvZXMgbm90IHRlbGwgdGhlIHR3byBm
b3JtcyBhcGFydDsgZWl0aGVyIHN0b3BzIGl0LiBJIGhhdmUgbm8Kb2JqZWN0aW9uIHRvIGNhcnJ5
aW5nIHRoZSBvcmlnaW5hbCAiPT0iIGZvcm0gaW5zdGVhZCBpZiB0aGF0IGlzCnByZWZlcnJlZC4K
ClBhdGNoOgoKRml4ZXM6IDEwZDdjOTVhZjA0MyAoImZzL250ZnMzOiBhZGQgZGVsYXllZC1hbGxv
Y2F0aW9uIChkZWxhbGxvYykgc3VwcG9ydCIpCgotLS0gYS9mcy9udGZzMy9maWxlLmMKKysrIGIv
ZnMvbnRmczMvZmlsZS5jCkBAIC0xMDQ2LDggKzEwNDYsMTYgQEAgc3RhdGljIHNzaXplX3QgbnRm
c19jb21wcmVzc193cml0ZShzdHJ1Y3Qga2lvY2IgKmlvY2IsIHN0cnVjdCBpb3ZfaXRlciAqZnJv
bSkKIAkJCWdvdG8gb3V0OwoKIAkJaWYgKGxjbiA9PSBTUEFSU0VfTENOKSB7Ci0JCQluaS0+aV92
YWxpZCA9IHZhbGlkID0KLQkJCQlmcmFtZV92Ym8gKyAoKHU2NCljbGVuIDw8IHNiaS0+Y2x1c3Rl
cl9iaXRzKTsKKwkJCXU2NCBudiA9IGZyYW1lX3ZibyArICgodTY0KWNsZW4gPDwgc2JpLT5jbHVz
dGVyX2JpdHMpOworCisJCQlpZiAobnYgPD0gdmFsaWQpIHsKKwkJCQllcnIgPSAtRUlOVkFMOwor
CQkJCWdvdG8gb3V0OworCQkJfQorCQkJbmktPmlfdmFsaWQgPSB2YWxpZCA9IG52OwogCQkJY29u
dGludWU7CiAJCX0KCkl0IGJ1aWxkcyB3aXRoIFc9MSBhbmQgbm8gd2FybmluZ3MsIGFuZCBjaGVj
a3BhdGNoLnBsIC0tc3RyaWN0IHJlcG9ydHMKbm8gZXJyb3JzIG9yIHdhcm5pbmdzIChvbmUgQ0hF
Q0sgYWJvdXQgdGhlIGRvdWJsZSBhc3NpZ25tZW50LCB3aGljaAp3YXMgYWxyZWFkeSBpbiB0aGUg
bGluZSBiZWZvcmUgdGhpcyBjaGFuZ2UpLgoKVGhlIGFuYWx5c2lzIGFuZCB0aGUgcGF0Y2ggd2Vy
ZSBwcmVwYXJlZCB3aXRoIHRoZSBoZWxwIG9mIENsYXVkZSwgYW4KQUkgY29kaW5nIGFzc2lzdGFu
dC4gSSByZWFkIHRoZSBjaGFuZ2UsIHlvdXIgc2NyaXB0cyBhbmQgeW91ciByZXBvcnQsCmFuZCBy
YW4gdGhlIHRlc3QgbXlzZWxmLgoKVGVzdGVkLWJ5OiBEYXZpZCBGaXNrIDxsb3JkLnhpZGlvdXNA
Z21haWwuY29tPgotLS0tLS0tLS0tLS0tLS0tLSBCT0RZIEVORCAoY29weSB0byBoZXJlKSAtLS0t
LS0tLS0tLS0tLS0tLQo=
--000000000000cf5ad306630f10fe--
