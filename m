Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957233;
	b=zUYpay7S0fmCTww5tfLooL2eXjvBIeJvXmrtg1+nIjNAPPAw6fjvO4Txbda3RJmkuIVJ
	 1fh/Va1leHq70B5jKOKVTSagMttZJp6Zg2nJ0YPBwE18ZO7+kWdB9/gMYl5rW1EicFee3
	 JTUTX9fIqicb0CuahFryVO1eky5OtILoDm5pHKaGEIXv5Rt6hELClYXnLJO/oImY2Qzx2
	 qqbfTWEjtvYubRJxA63Jm8NKrHr5Xkhmez+VGIhLf7XoWQnS2lngvJgGY8h0KViTaiYYR
	 +I20+JEAgWRqe2LuHSA9+fNcvXzIiNur71rqX3TtYu0NQtC+t4vM6fMOOz/dfis4L+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8LnEqvWmRniMdzN5qBJsK1AlZx3LHZL9m4IARrHPXXM=;
	b=Bj+fqeVCC0Bs6w8f9nhIIlSD3YLC1XCqd2W4mrsiVXF2CHuwg7yuN49V7P0rO2+xQU9V
	 5n8yaf07qX5WlolOAA4g/B/6ZOuhECKi2EB0S+z3sTM8LAFiBDz/+aAC4QI/8xqoosUmV
	 gaize9W+ngHgcCNtQzWmiVrW/JhQG9OP2G+DcL7TQG6Avy+3NtaMz8LvDtvgDGtNNghxX
	 t85fXy0oRY/T5/Fsa6P9EWXaJLs+ZRK/70P/fGnkGV15r7C2UMyl+1ZHHcTyDu2CN4awe
	 qKafSdoh0WEAYWSdQYq3AC8wmQ2DxalLDFQZJ8MyhOYfzm6NueX+7x5IuNjdP2liifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6WXp1F+;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9382A606A323
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 13:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9382A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6WXp1F+
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso91113235e9.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 05:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957231; x=1796562031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LnEqvWmRniMdzN5qBJsK1AlZx3LHZL9m4IARrHPXXM=;
        b=c6WXp1F+p9s9niLI47cIvNDcBc5o+SNy02EjrGVFt9Spv8HzaxhSRAc57/TDEnlAp/
         KLeDZ+cIs2ggd3PkZ0RctK5VaMc9NciriFbKpJ7PjJPaSIKl+NiBN/UUIW9zWv43Ll+R
         FG++n+o96g8NKNaL0ugcuOu1M00BqCvuNLJbXN2V8rGIUOkMcuAxqQ5apMkeTBxIeMqI
         arq0CV0QnVBYxerAzP/OjxOsYYaV84tIIzssyhBh/ilJp4nMWcMKki68TznXJ4n9YJ6a
         gDY17jMJIF3hxTN2oeOaTXI0QW3lj7Y6nUuWLTpgVjGZDHg3RSdG9PYRm0/oNOxoHEZE
         353A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957231; x=1796562031;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8LnEqvWmRniMdzN5qBJsK1AlZx3LHZL9m4IARrHPXXM=;
        b=DwlwIWkKK2ZYwZSuoG2pJa+xPzDdBiwx8Ynz2S5kHKpQc84drfQj2K7VN1ba4Vfani
         nEIDtTSIuj6v5Sd4T+kGbGHllpmmie5phZxcQvSxTlaF7AmPXmUnCozfkPGKqgzKKxie
         OeTwh9Yzm23E61NwgBZn7E26+/8KNs62dG7qtz0TQutpXhgmTfGayP/e71tZWEHUabsK
         y1eeYCtOGLgrCva5akGKQZfMWTeiAi3RQcj56B792B+xBmcweY3Z9Tm/u4XhfA+uaiYW
         /Tk4MB0uG8iiGlonqw6flyO7Y5iZKn0Shhb0fUZTgQMzz+bUb2PN3uhOGn7ABy4Um0hT
         ONUw==
X-Forwarded-Encrypted: i=1; AL+hErF2NsKYgh7KuognbpbMnj0ramH4vUA24A8pipXeflBf91aoHq7KiZdJebSm4dCtcXlA5eWylXOVd8rjfavx@vger.kernel.org
X-Gm-Message-State: APuU4Z/BccgzUyzevhD3Ytx2j1NMoQsZGQ35exq4NGadQgCqH9BoluPI
	iWT1eOCLVWFWd+U88awSrR63Vez8t+i3FNPV7gRTbVz2+7cGdvg2hjEV
X-Gm-Gg: AZFdTZfnRU7F3eWXJz3lKCHPvFqi+il4f1BBehcMDNJacXIJw4z/G/LM7VAXHXUZMxy
	AMZUDXiZCmd7humPV/oDzj4Nb4fduUHQzRDQ1YRoOCQ/Dy9+xq6xYkkF3+TLgo87rA/axChyhiy
	NeG2yNqmJ+CojzQFuVlgnaTnBsxA8SPQr0yOtY3au4KYO+1jK4cla+uInq/OE8SIciE8Q7VKDhN
	ofddiR3VhqV1wihJQ3YAIu0mcZ9HOj0EnQ9DH+EJFqKPNTmVA8Lb/zJTrgl40zWjNUkzqjKVVEt
	FQLqHdrdxs92578cCt09usEcaSKpkhB5jz5Xm6czJ95HsK2txdZKg2AdQCklFvu2HBkW8Bvx7S8
	CGWYnN+xNWqv7kNIvk/+NpA+5dEq/4dXJOAdGWqcpg8iQtCAuTvfM2IFtljCAApZkiAwWWUvCSz
	APYOdylWVnbgoiQ8jf/elfFKrHZWk5fNiMVc7CTiDr4UIn8raFP2c2AA0gp9CL4MJpwFqOBs3aX
	vzAuGhwbXbd6wejIq+6dnXOaa2O3Kv1AVQ4ku6qiPS5gNMZJSoKUbKLhP9Zb+2bTNLbXnKKGlrP
	DK+v4B/8Qg/fc35IceVdP4GzvvQbE4gYQylbzBnbdBgZQrme/QKD+IhaDt5sgAXru5Xdm12EeVn
	H
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr647839025e9.15.1795957230745;
        Sun, 29 Nov 2026 05:00:30 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm56442101f8f.6.2026.11.29.05.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:00:29 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Stephan Gerhold <stephan@gerhold.net>,
	Michael Srba <Michael.Srba@seznam.cz>,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 0/5] drm: mipi-dsi/msm/panel: add DSI batch transfer and s6e88a0-ams452ef01 backlight
Date: Sun, 29 Nov 2026 16:00:21 +0300
Message-ID: <20261129130026.581466-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series adds multi-message batch transfer support to MIPI DSI and
drm/msm/dsi, together with its first user: Samsung AMS452EF01 (S6E88A0)
AMOLED backlight support.

On video-mode DSI hosts that must synchronize command transfers with
blanking (such as Qualcomm DSI 6G < v2.1 without hardware DMA line
scheduling), each separate mipi_dsi_host_ops.transfer() call waits for a
full frame cycle (~33 ms at 60 Hz).  Panels whose runtime brightness
updates require multiple DCS commands (e.g., Samsung S6E88A0 sending
test-key, AOR, ELVSS, gamma, latch, and test-key-off = 6 packets, 80
bytes total) consequently take ~200-230 ms per brightness step (~4.5
updates/sec), making slider drags and wake fade-in animations visibly
choppy and spreading AOR/ELVSS/gamma writes across multiple frames.

Qualcomm's DSI CMD DMA engine natively supports chaining multiple
packets in one DMA buffer by setting BIT(7) ("Last packet") only on the
last packet.  This series exposes that capability cleanly via an
optional .transfer_batch() host op and mipi_dsi_dcs_write_batch()
(falling back to sequential .transfer() calls on all other hosts),
implements multi-packet CMD DMA in drm/msm/dsi, and uses it in
panel-samsung-s6e88a0-ams452ef01.

Patches 3-5 supersede the earlier standalone panel series [1] so the new
mipi_dsi_dcs_write_batch() helper is submitted together with its first
in-tree caller:
- Patches 3-4 are unchanged from [1].
- Patch 5 replaces the 6 separate mipi_dsi_dcs_write_*_multi() calls in
  s6e88a0_ams452ef01_bl_update_status() with a single
  mipi_dsi_dcs_write_batch() call.

Tested on Samsung Galaxy A3 (SM-A300F, MSM8916, DSI 6G v1.3, rev C
AMS452EF01 panel): 20 consecutive brightness updates complete in 705 ms
(35 ms/update, ~6x faster than ~200 ms) with zero DSI/MDP errors and
smooth slider and wake fade transitions.

[1] https://lore.kernel.org/linux-arm-msm/20261129002512.993570-1-vlwwwwww@gmail.com/

Stephan Gerhold (1):
  drm/panel: s6e88a0-ams452ef01: set prepare_prev_first

Vladimir Bely (4):
  drm/mipi-dsi: add multi-message batch transfer support
  drm/msm/dsi: implement transfer_batch using multi-packet CMD DMA
  drm/panel: s6e88a0-ams452ef01: move display off to disable callback
  drm/panel: s6e88a0-ams452ef01: add backlight support

 drivers/gpu/drm/drm_mipi_dsi.c                |  98 +++
 drivers/gpu/drm/msm/dsi/dsi.h                 |   4 +
 drivers/gpu/drm/msm/dsi/dsi_host.c            | 187 +++-
 drivers/gpu/drm/msm/dsi/dsi_manager.c         |  40 +
 drivers/gpu/drm/panel/Kconfig                 |   1 +
 .../panel/panel-samsung-s6e88a0-ams452ef01.c  | 833 +++++++++++++++++-
 include/drm/drm_mipi_dsi.h                    |  21 +
 7 files changed, 1165 insertions(+), 19 deletions(-)


base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
-- 
2.43.0

