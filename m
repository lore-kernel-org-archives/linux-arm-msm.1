Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128126;
	b=eZrqo8J0AA2MzfsI9TwqFuGt7eKGLZ+EVC4tNxyw9TL6SruwYOeNxdY5cBp49QnVeyQY
	 hIZvI+Oz0Rd7WjflqY3Wn6vad6Yi8Z2DeS3WQvD8PtPCjq+4umXNakKxBCGb3R0KOCHwc
	 ZcuraGzY4dM9ZhmNbgwsWCTGrzIOIH89VrrgWA0y8Ogg57MFjpAo/qykT7GEIzG1pfUmc
	 4J3xJXxOHIJDL2nT+dN8OabQ9PWB0M0RLaAY/P3Q6IVUFuwza9invYSoyciX7dm5iHKK8
	 +w5pcIWxSp0p7wotfLLgqEvbzx75+4KIYAj0tleRUaM5n1bjoWwYKb7HcTW7fOUyl/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KhuHuSD9Txn7esV1YCdHUZUb5SfbBiAX06ctA/Rjoqc=;
	b=y5l443D//9cIBDLQMctHJJY4r41fTa7XU23ifejV6dK99OOs4cIoq8AVnsfcNJNJYPAO
	 Kvr8SKzoLdZmqcQ3T9GALeK0JpNfalIy6iJBKdnN33RWoYs8fP/dH/5ecdPy4F2UHppbp
	 8kLeQPbgM9WVGMGvwBtESqvahNCleAmefGnwtDK3rnyoiB7HLJHl1ptOhEQWm2bpbVFjK
	 Ljk95vCYfs44s6qhVNpQawPZnGCN+xH/fzo38rsARWQNjBP5eYb6cz3ZVVVCVNSY2/Zvt
	 lHox49Rndn2zH/HhUg9Lxkx1X2843J7IKj0VGrxgmN2/g7cHY3jRxc8A11l+jGfNb0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwK17j7I;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76BD606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 02:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A76BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwK17j7I
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1269769a91.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 18:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128125; x=1797732925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KhuHuSD9Txn7esV1YCdHUZUb5SfbBiAX06ctA/Rjoqc=;
        b=UwK17j7IobjQcllrMhW55FwGM1W59/mdX3a0k+FitJ0uI+NKBIi92rDxhqFC2L7uq6
         2UEGdFU89SNcw4lyFm+jFZF2UieiFaWsfnmC6Sw88d7brIa5slG7u0N0wA8PNsm4kuQ+
         QMEBCxOILydScWpQT+z/Cl2jfaWfDezYA6g2JvvDm5PbYr1DNQK9ZEaj+efrHIUVTUAx
         irP3aVAb0Gbfs1tQfKmo7/Qe2fuFQzXNXcr99K/xQ7aDRKEQI3di6Men8ZClsZimPH16
         1mLsoe5f+ElUEISlHTAE96L/P/WbivUNOppEnNONHjsUgc9gTkwwVYB7KEpb53ScuAhd
         WHcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128125; x=1797732925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KhuHuSD9Txn7esV1YCdHUZUb5SfbBiAX06ctA/Rjoqc=;
        b=r8+FdQUo21kTTjMNqffHvrQHYxQ5Ecnpmk1LMn+yYP12//g/yFADl1ClJcL/kOkDkZ
         UhdpeqwxTLEKWhg5+mn7O86hWzH2FZ8PgPE+uV14sdPvpDRz+AK380sNbh5BMdQYCRpn
         6j1slAJ8QyaGQ6u4CrbOzM/hxwpfNH5ZIpuN0pNRrqr+T441rH02t+IRp0v1BPt9ZCK/
         e+z3ehFzEmyfFfjYYZ5rJc564DagSy6Yf3lHp+7TFF6ohNZspcMlbwXmFKmVcnXLK3b3
         D7i0+GHzYCALKtl/QlRdi9a39CjKY4nBOgCu3wIzSJSShRNywHYwVEThPTKOxpLhRcBM
         f8mg==
X-Forwarded-Encrypted: i=1; AL+hErEeEP4+3DzHgyGhHF+An970e8noEESYjR6J86pKIit7MdnKIDqVlkz02jLyqMJZ4qY+hN0GbQPgQjBwEJ24@vger.kernel.org
X-Gm-Message-State: AB4q+uG8Js0llig7+JYKaQAL0w5x2nBB+HTRLk7JoH4lT0urqrKhcQVk
	dzkYuKI2c3TBf8GuYhPcCtxFRWMa93e2VywEzu/VhRzRVV4qI+BIzg0=
X-Gm-Gg: AZFdTZcOzVc2X/Wt27lNM5r6JGu/GXMpg3liLiebhGwjd8Kl0wcUb6rJx34cochnRaS
	4yIJq1rowZERaPZWVnlgXXN2/tixNHliNLf01oliNlmSnlEMmUSL0Axjf1WciRQGs34Led2Jx3k
	7WSBlGjW0MMC+koWPkTCnemdMVvBu02ufeSAElMR6tY4Klk22zEFj1jxNs+4Dem/mQvK1Js7HsZ
	XdPcffmHe6QQuMoE2twUIRLv+kuJKSKmomSyuSu9ajGHEQAsGAJxW1sk//CSn/mxN4pz0jyo9AQ
	wm3L4lzPvcyst12REsST1JZpPmxBb7tSisj64sjzJ0hGN+oG2mBmN3IDxQTqq5q/EbGIz3znf8M
	4SrqOlmtHjOOK7naUXFEiP4gc9EF7ApKYXzBtvnh7uaht20Hr8CyiMDZXBBIXBq78P9Nv+d35za
	aHfwSflA2DNEhkFcHy+9jhwwOeyWn/kALjUHsaM8PcfI2Fhk8wNYoIL/OUzdUmGzpbsFvybzsFX
	dXuzfagtMSfPAsC6dJ4Dr6ysl5Eg3Co7v4qwuHnncGuxwlnRrg6dSMmyHysEg5+vKywIH+0wPF0
	JSDw6YvKhjz7aPsyPQjuJ7Sg8cBlLLrylFgvhkUhV590t2AaR2pB1dttLTcjlTmCz9HA
X-Received: by 2002:a17:90b:4acd:b0:3ac:7842:bd50 with SMTP id 98e67ed59e1d1-3b8e0624563mr2597260a91.15.1797128124967;
        Sat, 12 Dec 2026 18:15:24 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3078d56sm10822585ad.13.2026.12.12.18.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:15:23 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Antonino Maniscalco <antomani103@gmail.com>,
	Kalyan Thota <quic_kalyant@quicinc.com>,
	Federico Amedeo Izzo <federico@izzo.pro>,
	Helen Koike <helen.fornazier@gmail.com>,
	Vignesh Raman <vignesh.raman@collabora.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 03/10] drm/msm: release scanout framebuffers only after a vblank
Date: Sat, 12 Dec 2026 18:15:17 -0800
Message-ID: <20261213021517.1295531-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261024-fd-kms-fix-smmu-v5-3-a5b0b284aead@oss.qualcomm.com>
References: <20261024-fd-kms-fix-smmu-v5-0-a5b0b284aead@oss.qualcomm.com> <20261024-fd-kms-fix-smmu-v5-3-a5b0b284aead@oss.qualcomm.com>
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

On Sat, Oct 24, 2026 at 02:25:24AM +0300, Dmitry Baryshkov wrote:
> +	if (drm_vblank_work_schedule(&unpin->base,
> +				     drm_crtc_vblank_count(crtc) + 1, true) == 1)
> +		return true;

With patches 1-3 applied I still get SMMU read faults and visible
corruption when the compositor uses the legacy cursor ioctls. To
reproduce, with a single display:

  - from a text console, start Hyprland 0.57.2 with AQ_NO_ATOMIC=1 in
    the environment, so that it uses the legacy DRM interface
  - move the mouse around; I moved it over things that change the
    cursor shape, but plain moves should do

  arm-smmu 15000000.iommu: Unhandled context fault: fsr=0x402,
      iova=0x00019f00, fsynr=0x3d0023, cbfrsynra=0x1de0, cb=35

On an ASUS Zenbook A16 (UX3607OA, Glymur), with only the eDP panel
(2880x1800@120), about two minutes of this gave 728 faults in 22 frames.
A normal atomic session on the same boot, with the same mouse movement
for about as long, gave none.

This is Sashiko's second point on this patch: the async path in
msm_atomic_commit_tail() queues the unpin before the CTL flush. If a
vblank comes in between, the old cursor buffer is unmapped while the
display still reads it. One case from a trace, in ms relative to the
first fault:

  -4.01  msm_atomic_commit_tail_start, async=1
  -3.71  msm_crtc_queue_fb_unpin
  -3.59  vblank interrupt
  -3.20  msm_atomic_flush_commit
  -2.81  msm_gem_vma_unmap
   0.00  first of 128 faults, over 1.9 ms
   4.76  next vsync, where the new cursor takes effect

The trace covers 20 of the 22 frames, and all 20 had their buffer
unmapped before the vsync that latched the cursor update:

  - In 13, the flush came after the vblank interrupt, as above.
  - In 7, the flush came before the interrupt, but already after the
    vsync itself. The interrupt was handled 0.9-2.0 ms late, so the
    vblank count was still the old one when the unpin was queued.

In all, 21 of the 4747 unmaps from async commits were too early, and all
but one of them faulted. None of the 4005 from normal commits were. The
async number is that high because this compositor imports the cursor
buffer again for every update, so even a move retires the old one.

I also saw this with a USB-C monitor connected, on both displays.

This is v7.4-rc5 with out-of-tree Glymur patches. I don't have patches
4-10 or the KMS init series. From reading them, 4-10 don't change this
path, but I haven't tested that. I'm happy to test a v6.

AI coding assistants helped run these tests, analyse the trace and draft
this reply; the results are from the hardware runs.

Thanks,
Burke
