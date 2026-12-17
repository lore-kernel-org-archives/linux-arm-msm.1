Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489049;
	b=rTMg74Yu38p7FXwrzoV9z9vKFgZ8aOZNbMcx0GpMi9s/i7+wBIh/9rnrBwiRW0jBbbf2
	 NpULJ4YtNbhzrEMhs1BOYiDElcBjzEvf7iZ7piwmX2pipiPL848oTiX/opqJbQJXXUgFc
	 i0vPxaM9BtaB9Tqs/k+LPl9mxAu5xERgXQOu3n1al6TR2Cr1B/gGz4H2L3Q+blxs4qm5Y
	 46mBkX096BzUh+o1atNC6yLs2GCKgwHQZPV155VKv0o+zZtHQlPqw56pNYjXGOce0Y8l5
	 U011Dobv8z8xSN3LKr2Xs+vwnZ+bw8ZwIvrHN6XREpA12M9DrsXdb7K7bZlC3LKWkEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QlCUoKvai7ghuk03OOzSowvqbFQNTjgB93dIxz3uYtc=;
	b=HQeWQrQQB2qaJB9o57hWJqgeATVdX6WcEHWtp5rLy970AVn8i/yfcfbZSuYnVi4VCZHf
	 ZVXwoAZNOL7k2r2UpbUUgVFSNOiaaeQtJJlGZ9KNYNLGmz7q+267sJAMa2DgqPDC5I0fj
	 s2av/bguqM+PpqSbYWur38bycN8KdwkY+lbMiemHgoXJUOoTFnyoXIv7fmUPRUB/ExEvf
	 FDBmnOl22oorfXHLiFIVVNDjK8GVf6GMCLibgLi7MDdcUyilGMfGvPgAv7QVTHncXpeSU
	 6jvugYfJ/8OMCSvXYPB/0DcwypzAfGbE7hK8g1sn3+K2J9mfNu5lMf9vgdhVytvodGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDX4KJMO;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEBC606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CEBC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wDX4KJMO
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so292529b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489048; x=1798093848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QlCUoKvai7ghuk03OOzSowvqbFQNTjgB93dIxz3uYtc=;
        b=wDX4KJMO9BfvfhpIUc6fPVQBFPiC3EniWfMy5pKnmhHGj609OYZuuJxIJEeGYi7+zk
         Z8y+A+LyTfKH6fHLzDf8ZoIg9ytvF5gMOdN6XbdFmgfstZTpCA9usMHwkY+QWkzt7yMk
         QNbm63L1UINXtvIEZa+SNC/HccVf/f3XLL5WZ34BDVgTi5sgQVPXtbnDrHpu/M8JPpxS
         GIfdrkfBBaY6c7gprNFZTTwVGEpSLU/4gOnJEMX3HnDE4aNcXr2lpTlK/xSygfDRnhXz
         JEPRltagyR6skXiMOSdcnqyGWwqb5nSn+SvZU5FhCHvgXA2SQhXwL65xam2UON7/zPJS
         zC3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489048; x=1798093848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QlCUoKvai7ghuk03OOzSowvqbFQNTjgB93dIxz3uYtc=;
        b=chML19Iy0A+MaAnwDvy0YIr6DlgnZ21FQ0qO8GNpr/hOEucQx8pougWarKlLSgshv7
         SQ39IF3DdGy+c5yiCO+rUv5FHhbgowjNPEU01GdLrGiDrJoX1ehDrbFFdUy+9kXw3QRd
         oQYesYMqCAfXZD16g02p5Skst0yUzxGXMDu5/iBZIBecHrLeLo2sUJazUIrP2wOuJEx+
         RZ5Oj5ypauPKpzsrx5qJWa1Htbqlve4XLwIasZfQSng5lDKuaOJ6v36iv0CENEvD+3ZY
         zlnAPKHyJSJXW92h/BNMIDs29Sf8sjDDUN8k5K+9Opz5HF3X79rIDEzPW0sSBpRSjUIX
         hTGg==
X-Forwarded-Encrypted: i=1; AL+hErGhJaR2CLO0h0k6zvbvnpF/KoHLV/UZxg0fjIF/hRmcdXTRqHXYO2zFkqRuX3u+vl4O6qSF/hDUZBFwDtoW@vger.kernel.org
X-Gm-Message-State: AB4q+uEOVEH0jVQ1V4/I/mZ/fuyIa/o0y6WbY/CgXaQngdAq8Jp9la5P
	We33bkaiRrZZQfq1qsEwN71S3SeK2z1VBz1P3F70OfwKFEWhlhMT2Jw=
X-Gm-Gg: AZFdTZc+7dLhg8uBc1/VMlU7ULsfWBsPHZsW6m1hI5iKatH3wNUcRJBh/EhQnRaGZuU
	hyIgt+aqD2N2fIdzL/5iq020w5hygKvZ+J7icTBzvqjT87gDJFgxdHE2ZQm5VxVktkHeHFDJaU6
	hojxM523gVrKyiYQx0xXVPCB7K7SYA2jZzwRmgACv+fCV0ZWzFWPQNZLKmh9agKYLGu1gVtXC3J
	lHgtoexJw1XYjVmhPFgbts49Sf/+YGnfS0CJr5mgyWJHYJx4Wcc1Kid1/BIOQkg1oFda93yWjP1
	t3EjqU2Sp06/k0UsP0E2IPsPcaTBSYwVEF3R2nxhb26fkwskG24fCcABTBGbQ1Zg2ttriRHqXCj
	xFdsVQhZIem1S9/Sw7kLtDoDKbOTZh0+opfnYahzX/z1I8fJ8K8/KPx9RqenpORwq9T0Dpch5+8
	zEMTxyhQHOHOQ+1olucZXguVWN+ZG/dGvovk8UMqfY6N0nJ1w7h/EPR0qIQRs8euLWDWQT9jU4W
	xciLTOIuttFQVNJArzhck8avbPwpg4xBwun/MQBycy6BODGmMGS/Jay3GCdLBnAt8bUsCtbc120
	D8OH8Jy+D59uf2y6va39i4KxlgyCF//Hz6Ac9hVEwIMFq4vjsvHU0asdf+7SoAFkSvs4CGxFNv/
	IStHVNGLt/xy8lA==
X-Received: by 2002:a17:90a:6c90:b0:3b3:b61f:52a0 with SMTP id 98e67ed59e1d1-3b97013dd66mr460477a91.22.1797489048261;
        Wed, 16 Dec 2026 22:30:48 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm14477695a91.15.2026.12.16.22.30.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:30:47 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: robin.clark@oss.qualcomm.com,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Nabige Aala <nabige.aala@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] drm/msm/dpu: don't reuse an SSPP that another CRTC still scans out
Date: Wed, 16 Dec 2026 22:30:38 -0800
Message-ID: <20261217063038.2052621-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213214033.1491655-1-burke.cates@gmail.com>
References: <20261213214033.1491655-1-burke.cates@gmail.com>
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

Saw Sashiko's reviews of both patches and all of the feedback makes
sense, save for the one question. I will send a v2 in a week or two.

Links:
https://sashiko.dev/#/patchset/20261213214033.1491655-1-burke.cates@gmail.com?part=1
https://sashiko.dev/#/patchset/20261213214033.1491655-1-burke.cates@gmail.com?part=2

I plan on addressing the following in v2:
- patch 1: NULL dereference in dpu_kms_global_destroy_state() on the
  probe error path
- patches 1 and 2: dpu_rm_try_sspp() picks a free SSPP whose release
  commit is still in flight, so a faster CRTC waits on a slower one's
  vblank
- patch 2: the async (cursor) flush can read sspp_donor_mask from a
  newer swapped state and wait on a CRTC outside its crtc_mask
- patch 2: the inline donor wait in dpu_kms_flush_commit() holds back
  unrelated CRTCs in the same commit
- patch 1 (Low): dpu_kms_prepare_commit() waits while holding
  commit_lock

The one I could use some direction on is the legacy cursor point:
- Without the series: a legacy cursor update that moves an SSPP to
  another CRTC is async and returns at once, but the other CRTC can
  still be scanning that SSPP out: underrun.
- With patch 1: that cursor update runs synchronously instead, and can
  wait up to a vblank while holding the modeset locks, which holds up
  commits on the other CRTCs. Only when the cursor update moves an SSPP.
- Question: is that stall acceptable, or should v2 keep the cursor
  path async (e.g. never give the cursor an SSPP with a pending
  release)?

Since v2 is coming, feel free to hold off on reviewing v1.

AI coding assistants helped me review Sashiko's findings and draft this
reply.

Warmest regards,
Burke
