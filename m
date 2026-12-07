Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661435;
	b=rduH5eE2c5hz1c/TWVmVwsebW9VNhxlvC5v4Y0HWTvXDcO4u8wesY8Ajea3z4k2cytik
	 k6t+CkquZpPrMzq13JYlsR73QEf73rRmORbWdFseFdsjkhpuqPmcmbIz/M1+XVyFLPvnv
	 pGKVBDq3W6WPsBv1P9i9PYQgvq5RlO5nUkIUooE5taVwJSCj+xgjW3NXd/X6nHiYfKF8o
	 aXfDXicxouORF+cLaleReFyzFWyrnauebGaHZ3nWs3wC1laaIm/M4X35iSxaOLb6tqMFW
	 WgoKoyHmml6VBnHgOEWVNyn/r1eYWfxsYowukYYKAAY6jqOmqYGa8IVCOsadd/F11OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661435;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RwVEJpvIvRW32KFdi0E3azUicpvpGGMAprMZneejoaA=;
	b=2OdKUcALfQ4d8Xb38XDcI4vyK1t2ItoPBaLyrnn00kq1Fm0dNcsHrqNbAtvLFk99JAyM
	 LiAMJtcMmM0H7Q8r1v8tSOu3yNCj2knyWTBzBGASJ855CJ64HYN130th19lWuNRB/5h0G
	 QMg4tA3CLAgycWETuxplk2YgJKzjYDLcW4+II6MqH67hy6WD8Kosabr3qZMBL6X8IgoAz
	 /Mw9uDApl2ZlDv9ngMJzPgqwsoz+OzgHxd3kF/PGcuN0OwQiNS3AaubHD6c6mBPOYO8Bt
	 ovsQ8V/urKVns/f8frfYI/Nmt32MKpT11dCxUbSNRCMyQGfajteCqZb6QXfHdqHGC4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBIQNv02;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7141D606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 16:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBIQNv02
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD531F00A14;
	Mon,  7 Dec 2026 16:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661435;
	bh=RwVEJpvIvRW32KFdi0E3azUicpvpGGMAprMZneejoaA=;
	h=From:Subject:Date:To:Cc;
	b=MBIQNv02dn8FlxmjgC9cH64Dgrp9MMJKopKRIDa1dB9e+zhiC+pfQ6pFvqmFP4b0j
	 OYU8Ff8MVfLFld5xzMUrIOn0vUfv+DtIwEw57gwHvR5oPKCif1/4Nln0PTfNsF008M
	 fPIX1a6VH3nLPqCI8wicdQStOetfmVUcQOzMiWY1+aP7vQq1jQly1kXxvtuV+7bWpA
	 kqd/eU3v+7ORMG9WUG59fy5o3oCc0bMZLcejGm7dPdqptjNg3s1eNfinrobkyFwgCX
	 zHgsWlHQXHJ2Wzn5Dt9DkeQ+rGTTDqFxpnO/MDrGiowfpd68Ngx0EDp6G2ULrwx2+b
	 AqlieqLBD3mrw==
From: Konrad Dybcio <konradybcio@kernel.org>
Subject: [PATCH 0/2] PSR hack for X13s
Date: Mon, 07 Dec 2026 17:37:07 +0100
Message-Id: <20261207-topic-psr-v1-0-e6381af51d34@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDVpZ6G4ilhQU8aCpoNIxN0Vy
 5f8/AuEIpNAnV0Q6WDhdUkweQZu6paRFA/JgBoLg9qqbQ3sVJCotEesrPGF1SWkPkTyfH6vpv0
 tez+T294B3PcDGT5qOW0AAAA=
X-Change-ID: 20261207-topic-psr-0f22971f6708
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Paloma Arellano <quic_parellan@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796661430; l=602;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=v9v1jUZq2wrt8V9FQbNsaSoyGTeV1U77rE7DLYSJK+M=;
 b=wQYt/xIpEmCLOrB+fkPIAHJl9yetJta9jtcwbhmRnDR/2ReijkZDvFecPts88uy1JoFKUSAsf
 bogBrWKtCg9DnSQUDQIwiQSrc97rdTmOrasjrBsASC5/fMZyJIcvLwH
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

Patch 1 is a fix, patch 2 is more of a "please fix" ;)

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Konrad Dybcio (2):
      drm/msm/dp: clear flush mode before setting it
      [HACK] drm/msm/dp: use UPDATE_SDP flush mode when PSR is enabled

 drivers/gpu/drm/msm/dp/dp_ctrl.c | 15 +++++++++++++--
 drivers/gpu/drm/msm/dp/dp_reg.h  |  4 ++--
 2 files changed, 15 insertions(+), 4 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-topic-psr-0f22971f6708

Best regards,
--  
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

