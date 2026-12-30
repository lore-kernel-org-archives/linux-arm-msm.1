Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656703;
	b=jjHZqzxH+vSOS7/KQgttucm18PGLxaeiTy4TZZx0wrK4fdF9tZrcltuN61/N2SAGa4Ji
	 zSBaN8ZD//BnZ6vVTZvAZ+/Xf0PTWg+5dusJVcB30JDaSTHP/8cPxxhKTi7ck2jXmASuC
	 CXNSTNVoId+eMNaaqC88WNjorirUtg4bwvioug8Swwd5Ft1kdA9QX7YdbcDewBXjYnUPT
	 zkTK3OyO0tuPDYiAYUeqTZduYoUmKxJGb2VxKaf/ILLpvXef5IbifvY9/ha2R9flqxjuu
	 IftJnXQ6WpEkx/0fD0DRskiuykvzB5eCN824xqMOYfHh4tO/SE26CcDpQWbvRmUUrug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4RoIIMnqRWzTuGRNi8jq3SIjgR2oABnyNdfDr0UpcfU=;
	b=P/ib4dUXCfDfGoAdTiVpZDKdOhEvfRHr6QybwY4HD3LnHYBaZQt3I/dU1IauiEDhgoY1
	 1jwNVsAHPiuEYRvBRbDD+w7+8CXOb/HYIb344yrL7jEBmOhzbRJerBrQYzuzhfJtE8ZQN
	 vWEdieLhtgoMQpqcqCKhznWIIRmBKZyyKK393blrOqPxmw9WHsw80cBWipoFQAvGa1r+x
	 KWPKrXjx5Vcj9bRyH2p3U62bIYIgqbC84TJC1D6FV6JBEtpJfZeOrrBKHPeTnJt0wxzko
	 9F92pUrNWxGKUWwEeOXhgKVxLG9TlOk9UHxbAzVgOZYrVGwAwAlF4JMaDO1crGimhRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=fireburn.co.uk;
	spf=none smtp.mailfrom=fireburn.co.uk;
	dkim=pass header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=raWz65js;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEF7606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AEF7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fireburn.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=fireburn.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=raWz65js
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efce145bdbso4417048f8f.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fireburn-co-uk.20260707.gappssmtp.com; s=20260707; t=1798656702; x=1799261502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4RoIIMnqRWzTuGRNi8jq3SIjgR2oABnyNdfDr0UpcfU=;
        b=raWz65js3zEZlKIQW4ZgzqBifKx2uKRSd0KmjZgSTdK59h21k4mjIaAC/pAuu3liy/
         lvhCd4ez7a9JVoLdeuUJjgMdmHBY8GZM6Twn2WZpXxdfbCoXLp31uykX26KEmmcqCo4r
         jqMnjigEQ2pgGx6Q2+It2U48aKPNkEB0af3CGNcgpGs8DTzCHIP5hNd8uo5D2G+SNGTt
         51eKYQ08UMntFeJhIECeu5xwUkJgLzzIKf0E6Ln/vEB2x3Guff4sXbjqhn8k3/cxPSd2
         ArD1SHwgc13y7nrdSkwH7HcCFStY5/TV/yReDds7D69exxpxhaAU4Pzi5prn3Mi8mWue
         0hEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656702; x=1799261502;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4RoIIMnqRWzTuGRNi8jq3SIjgR2oABnyNdfDr0UpcfU=;
        b=bp1F9E6cVVgxB00Xro+FsPFNMhY8N9HYAABkpO95IRpgoB6ATbH3MjMWcoQs3WCKT5
         qCHNP+1wUOvCBBx2knSOqt0Rk0mcne+dII6z+IaBRCMwqktBigOSDFGTUsRu+o90NWpv
         YWQ/3lMEVx5WLp0mgYK4CXzOHoPQpB7gQr3mhBB3wANFfNnSjioaorp1v9xVlhGb9Zwf
         1WPtmpSHEYzrMvQJ58e39MgGmP9+Ydp8a9Lk+emAXGWGVVPeh/sPadRWssV6fZARr5zw
         OUXf5XftjZizKmnYzkrvfl5RGwlqJ0tfb6msy1E9Q6QyArhOqMC1bfbkNRUaBj8zISPz
         1bXA==
X-Forwarded-Encrypted: i=1; AL+hErFi5Dm3XGkVUDnyOiXcZIB89m5vCKC/SdoyeJSYQFd2UuarjXWaP9fDcIIPGHt8wjipKxaE+fDNScd/Ddi6@vger.kernel.org
X-Gm-Message-State: AB4q+uFo00omFRNBJa7SraPodVXF7ULv9SxWglqAKXkfVHG8AMeEm3mN
	zawBK64fQDRHisteAfjPewgui0UaF8Mfk0cnsFFX794BNI95pBhN7bOEKri+3W9JIg==
X-Gm-Gg: AZFdTZdL9vT36FdQNNqO/ZwqJ6yiRC1EsS7UbavDNarrr6VHErZv4504A5035Bv8ypc
	yGpXxQWE/1Fgk6MnBfIofnspILWY5HhxJV3FcG0dcR7qRBmyP14wcC3/Xs1QXLD6DImlvmWAs9D
	/w7/aKLqfd6Elunm+owyhtAW7om0rNHyCgCrrGYvyxYKj3YykYj5PPifAVPhixJHfyiuMqMvmFo
	LauYUJIxdm/NtZ8jn/T08ZPnMVEEHXWRkThkQoqE2rb9s+a/i+NBnpFKm+a6IKgC8Bn6/cRurnX
	KYofWxpbZW6lJCrUcVIirjjq8kQ1S7h1mf60w9VOtgribsjYthaW6B5f9iByCd8Po+QbTwZArT6
	A9CxhxDBxReiDg3AukuHceVA+OjmJWPhMW01CTAEGSSgEjilDEMwMRS4QxHQueWT6qZaXtwabRn
	mr8d7BuIMSuab8TAdL2Uzmg5YTC8wdtl0odn0Dyrtf2zJHD/R+Q7g+itqTFYw/zs6+2jJhyUXCb
	YMseyDFlf1+DT7MTu0zU27wCyGYoxEOCN2YTLUN/3Ukm93220IOQecxrqPlCxMKBsIVQ9CgnGQa
	6v9TCWN4qSPteqBfG0yldbfl6tFWoO3l7T/UQ8dDVnaK0trJpwLa55b9/ADUG/oXNGj1q3nsEBV
	27DNjddvTL471fSsThLJKjg==
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr380369425e9.9.1798656701424;
        Wed, 30 Dec 2026 10:51:41 -0800 (PST)
Received: from axion.fireburn.co.uk ([2a01:4b00:d309:1c00:caf1:6b20:8531:818c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm750079985e9.6.2026.12.30.10.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:51:40 -0800 (PST)
From: Mike Lothian <mike@fireburn.co.uk>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Anna Maniscalco <anna.maniscalco2000@gmail.com>
Subject: [PATCH 0/2] drm/msm: Keep hangcheck running after faults and recoveries
Date: Wed, 30 Dec 2026 18:51:21 +0000
Message-ID: <20261230185123.155823-1-mike@fireburn.co.uk>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The hangcheck timers are stopped in two places and then only started again
by a new submit. When the GPU is stuck and everything that could submit is
waiting for it, that submit never comes and the GPU is never recovered. On
a OnePlus 11 (Adreno 740) this froze Android until a hard reset.

Patch 1 fixes this after a GPU fault whose state was captured. Patch 2
fixes the same problem after a recovery that hangcheck did not start. It
was noticed while patch 1 was being reviewed.

Both were reproduced and tested on the phone, on 7.4 with commit
ee76c7bb34db ("drm/msm: preemption aware hangcheck") applied, and compiled
on Linus' tree. For patch 2 a test only hook called the interrupt's
handler, as I had no way to make the hardware report a hang.

Claude Code was used to find the problems and to write the fixes, the
tests and the messages.

Mike Lothian (2):
  drm/msm: Restart hangcheck after capturing a GPU fault
  drm/msm: Restart hangcheck after a recovery

 drivers/gpu/drm/msm/msm_gpu.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0

