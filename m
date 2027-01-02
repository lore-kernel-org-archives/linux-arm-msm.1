Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798858661;
	b=tvq6cmUK3os4XGtuhZhDQNjTI4yEQYOS6eqRFUO9cUZ2fa95+9L4RCSgQuvfd9nVpAb2
	 /9u6FTjNKB9Z1kJGlZahg2UUIAkRza8MTKVV2Nm5AlqzDcfTUct0aXtFRRuvKICUEPfLO
	 dbrkeLpLSB0aNsx1j61+1U8WlZc6gwIZiLgNH+698kqYmTifLQF1VHvG0oukulcBWA3i3
	 ZUUbjsSuMMj3xj9CWNReJqj9OCp+GrK1TGTey9F/3ubIxeoy1YuPFZn5wpmQLKDvCnyLt
	 QXmin/J2HxlGaLESjKt32WQBkjSfv3AlI0Zcue4MRU+Pzxz/KuB0shx0smIlw2zJqIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858661;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=iBXIHLYFlqxT12nglDy7YMYtIPKI1QaVXiqN/ZxkAxc=;
	b=Cs2PcWFMWbhnN3H5anlO92sgvxJty356E8ZMFeksJoGDQmP0iHgpjwI1Xt1sT70vXctt
	 nSYiceSePbbkH6PShKtxTWPsiao6ruz9eFbFHmiGc9YmuJDb7Njev71ovgop8i/VSNV9E
	 +Pwb5m/jMAcr7qwA3OK59M6Hibjl43EsQ5lUbfskIMm+GGQrawaKZxbx6XGkObzc8fAJO
	 8PIMtEhLHLPjzzRZTBtvYthnzn5r7LiXQ/wH0DxnL0KpgPAxgDsUjavVOCwA48+qs4TUB
	 Kt0U4tbgw/9AkKBYrd7k4Gqv/sF5ixdSXrq1uLqZahCog910kJtkR1A9EOCQbwFob6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=tc5WyROY;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=hNd30dGx;
	arc=none smtp.remote-ip=23.251.234.51
Received: from e234-51.smtp-out.ap-northeast-1.amazonses.com (e234-51.smtp-out.ap-northeast-1.amazonses.com [23.251.234.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2683D606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 02:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2683D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=tc5WyROY;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=hNd30dGx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1798858659;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=YUh1+RNbGmmgLurep3sa5ZwHL6Dt2BzNd5RvKGgg8Fg=;
	b=tc5WyROYK9oNEjjvRWXHE5tEuy12FfxsBLWkMcjq//nw9QVy40J/qHPH+WuAXx+v
	ee8IwjWbnrsMxzL7fRF74iITJNjeBRd+MapEcNAS3ZT+ufX2jy1wJj4Xd8VccSJ4cvQ
	dUmMVM+nU1j4bf4IVWk5SM3dAEvTiHq96CRbtepw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798858659;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=YUh1+RNbGmmgLurep3sa5ZwHL6Dt2BzNd5RvKGgg8Fg=;
	b=hNd30dGxQYePBkniKAQNHUscf7ehzdP4OXFgKr/KB+iR1W9Om3UZEqW/mtR/K7xm
	assZh+2jwQv0LT3Nq/dWIULvOA3KvDZh8NA9j9jHvW2v6oxvaOEfxPFDp+VCzgyWFAQ
	ZiKHQQTkdAr3uVtTi+GN+4enmZ7v3mdqJmTYAI64=
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: ekansh.gupta@oss.qualcomm.com, anandu.e@oss.qualcomm.com, 
	gregkh@linuxfoundation.org, arnd@arndb.de, 
	loic.minier@oss.qualcomm.com, zeshimengxin71453@gmail.com, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: [PATCH] misc: fastrpc: Skip remote heap release when setup fails
Message-ID: <010601a2d454d6bb-e9797d63-08e0-4e5d-aaf0-891fcc62b6fa-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 2 Jan 2027 02:57:39 +0000
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2027.01.02-23.251.234.51

fastrpc_init_reserved_mem() caches the ADSP heap size before mapping
the heap into the remoteproc IOMMU domain or assigning it via SCM.
If that operation fails, the probe error path sees a nonzero size
and tries to undo an operation that never succeeded.

In particular, a failed iommu_map() can lead to an iommu_unmap()
of the same range, even if an existing mapping caused the failure.
On the SCM path the driver tries to assign the region back to HLOS
without having transferred it to the DSP.

Skip heap release on =
initialization failure. Keep it on failure to
create the context banks, =
which happens after heap setup succeeds.

Fixes: 5bdab8e3f765 ("misc: =
fastrpc: map ADSP remote heap into remoteproc IOMMU domain")
Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
I tested the probe and =
removal paths in an arm64 KVM guest with
synthetic DT nodes and mocked SCM,=
 IOMMU and registration calls.
Before this change, injecting -EEXIST from =
iommu_map() triggered
an unmap of the full range. Injecting -EINVAL from =
SCM triggered
an assignment back to HLOS. Neither happened after the change=
.
Context bank and device registration failures still released the
heap once after successful setup.

Jialin's CMA v4 [1] caches the heap only=
 after SCM succeeds on a
base without the IOMMU path. Lo=C3=AFc's SSR =
series [2] also splits
the error labels, but still calls =
fastrpc_remote_heap_release()
on setup failure. If [2] lands first, I can =
rebase this fix to
remove that call and the then unused helper.

[1] https://lore.kernel.org/all/20261222-fastrpc-reusable-cma-v4-1-061ab02e=
6c56@gmail.com/
[2] https://lore.kernel.org/all/20261216-b4-fastrpc-ssr-def=
er-v1-4-f8c02fdbc0e1@oss.qualcomm.com/

I used OpenAI Codex to identify the=
 error path, prepare the patch
and commit message, and build and run the =
tests.

 drivers/misc/fastrpc.c | 5 +++--
 1 file changed, 3 insertions(+),=
 2 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc=
.c
index 283521a70e..563bf8baf6 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2917,7 +2917,7 @@ static int =
fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
=20
 	err =3D fastrpc_cb_devices_create(rpdev);
 	if (err)
-		goto err_free_data;
+		goto err_release_heap;
=20
 	switch (domain_id) {
 	case ADSP_DOMAIN_ID:
@@ -2987,8 +2987,9 @@ err_depopulate:
 	fastrpc_channel_ctx_put(data);
 	return err;
=20
-err_free_data:
+err_release_heap:
 	fastrpc_remote_heap_release(data, rpdev);
+err_free_data:
 	kfree(data);
 	return err;
 }
