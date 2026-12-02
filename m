Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217168;
	b=EyX3dHtlzUXfJQkPlrKoKzc0WXmceeoTekXc3JQGoYHV55Y5PklSx6knxvnEtsN4JmWr
	 im8wo5jRRUy2F8aqQ+oZHkpu3zgpMnXTDQUB8wzGIdxiguQqO3PWVYqijxVGQEu0mm2T1
	 1jQ0yFNs5IeOYg+nFVSn1MOj2BQ4J5ZFiVMPVrvgtdLsUjZV7PNaSkXitm4G8tpT4LO3c
	 YTJ2Xr8be2tJO+y/kuRdcWoD/3WY41DmCUl8Bl7ocnLAi+bFW/8ptuFEuEft7Hep0lL59
	 7TbAP7Fl6H9sZHy/Pj0eX9r/gwq6gVadDQdPWsCS//Qog5LNbUogfA1m5tlYWHff1Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Xgv3xGWlY/UeP9gmfyjGY97Z1zxVRXq14pK83aHdU4=;
	b=t8Yxpdj5vS6n21zw+LJhM/zHFqmjRM0kCg2BtHHIm/lM7ZCP5Sydu7rIc1dGC3hicRSI
	 rVKXLo7wgb9QWIqEZdMQhywtGE/6sg5nRJGgR9N+KLE4HSDGo63THKE6q3W/jx6hHZuSc
	 fBTziUrMPQ9qzzm5ZhSbKA3JtbpP3w4CcRc+Ek3bu2vHqTTg3hH9K4zs9InyenGZYDec7
	 HfaiPE2Fth/+9NdFPTRk6uTzTrHNuIxeo6D5wIKKgs9sn+s34GN/LshPKAU1uODvZJbTW
	 wTPTr4Do4Pc2DHEL4ODfjmQdtKWMRsag31YK77kT4pcMKiRuRmu5p0zvbfpLKFmk5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YD9g126O;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB5A606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 13:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YD9g126O
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93a40a9a01aso1596739285a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 05:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1796217167; x=1796821967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Xgv3xGWlY/UeP9gmfyjGY97Z1zxVRXq14pK83aHdU4=;
        b=YD9g126OdVjnhGG+FFphbunUY/Vmdo+i1ifKaW+U6R2lfB14m9O4TicAGCyTlyo4t8
         mvs5qhTsuIkOKiz8hGe+YVYPS+/AGekJ1WfrGeziqGny4hF8ZgQtqf8vFbKgDJDk96PI
         qQ7g7iSZMmhO59zK9judcT91LJn8mlfrz6032vHTAaiCOjWKhGmGJNC/gtjjfpb/84Y6
         A8TlLBjJ4sjRcMqgUS9vEnHqwR00bQmdVdqKftqCgRpCOk5QOGRCj/9x2arNPNhIR6nk
         ZE4WUnuRPQFJA6rkznXruSMC4B9Cg/hkrVzffB/vPDsE+lF5krOu1YBATlAou7yTI1+W
         KWcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217167; x=1796821967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Xgv3xGWlY/UeP9gmfyjGY97Z1zxVRXq14pK83aHdU4=;
        b=sUb/y2SjQ3EB8RXV4XFCwTYqOOurGwA+xztN2OXAUy+O5aNY878DlDnSalDQCcOCEt
         pHi9E0hJoVhXLq77ASQT9CeoGwaw8JW2Q+nRbF10kAQivM93lm9tm5Ye2mkAY8WCzWP7
         ksA3skZGKbrJ0ppLdZnxM54QHmsJk77aIr/2gfdLL2Pd/92XjrsvKZkjUnUfUulvjmqn
         ZeA4CgHfInH40stNB4CCYyvdeXwoXles+s2PXCmSFnPTKDJuEAt04be1dWT8paikwUGM
         avXRzzUBctF3eLOT3ZA8g7yI1SipHgSiYZ+MC3MhWGkD65WJx2HSuAxYYpO3G3KZfxUb
         DKrA==
X-Forwarded-Encrypted: i=1; AL+hErES8HcusAE88GeI6l6lfo74o/oxQCqmhZlmwzSzcjsQTEgTdnz4wyA/6Tp3R2Ns8uOnHaqKBN1H7KAMLC1I@vger.kernel.org
X-Gm-Message-State: APuU4Z/zgLyGnYW5fqmDDcjvTFIEqqg4cwMI2jMw+L3UmMypDI4EHyp9
	8SPjlLb90DxhenYk2BoxT9p1ujzjFc5epEOOGJ4nH0BsnqaQVxDTAHT1kEGByErpG+b93ddxDvA
	R9OXbS281Mw==
X-Gm-Gg: AZFdTZcFIb+Rb7TX4o3q5MaMJGPY5Wj4jwjNjz7+ooSjRX6QPJqPFQVvkOgNqSFoUuR
	NMrE7ySiiQ7Xjg5tdeivICeYa4+Wx+azf7HCwKA0+v/ihHAHpC9jlVnMgbjIbGfyeWNBJv5pD7p
	tSUj68oh0c0wahe7ilSPoKQQBNU0sBjybsFaT78KXzBxqY8YfjA61oB3GoG3wsTwcYDw7v72DIh
	p7S9dXtvlUyl2KGlER556uqesJyFdWyib55tPIeWgbCdlE6KeJdILhf6VLL5t5TaVNVvc0Iq/N4
	SWIcZ5g3bQnL+RDG4zHLggxkHGnZI2b/ILc/WWD9rZPGNk14ZJWrmJUVTmdoAySOBhLIeG6AnQ1
	7rPovz1xXAsGls5Ctg4zA2rtHCol4HoAz0FrY5XX1E3094eXj4s+TH8nkIKkRnWLpi7ixnrewGd
	ltgQT9UZBNrEkIHjd5JENKkUzngPEUyNckefzfAOIoCcF59sftE5I8MXSRC0PhIL0f9Cp3ObrDg
	m9Mdp57QdxWZBbpYXW7/4EMeHWiz2KlJrc/AjhW7BUTlOcc80z49/kYiGcgi/gRJTu7cXAQaA0M
	7rJifw==
X-Received: by 2002:a05:620a:2792:b0:93e:64ac:5dfd with SMTP id af79cd13be357-949b3402246mr6992834485a.3.1796217166542;
        Wed, 02 Dec 2026 05:12:46 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949c555faf9sm2986484285a.0.2026.12.02.05.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:12:46 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Burke Cates <burke.cates@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	David Airlie <airlied@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	robin.clark@oss.qualcomm.com,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Xilin Wu <sophon@radxa.com>,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Date: Wed,  2 Dec 2026 08:12:30 -0500
Message-ID: <20261202131230.26167-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <dadc3866-dbad-4990-accf-c662a5bcf529@leemhuis.info>
References: <dadc3866-dbad-4990-accf-c662a5bcf529@leemhuis.info>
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

On Tue, 1 Dec 2026 12:18:17 +0100, Thorsten Leemhuis wrote:
> Given that we are close to -rc6 (which is where Linus wants all known
> regressions to be fixed), I'm considering to ask Linus to pull this
> straight from the list.
>
> Dave, Sima: Or do you want to pick this up for this weeks -fixes pull?

Another data point for taking this in -rc6: this regression also hits
organically on mainline-supported X1E80100 (Dell XPS 13 9345, external
USB-C DisplayPort monitor) running v7.4-rc5 with unmodified
drivers/gpu/drm/msm (the only local patches are board DTS additions for
audio, camera, and thermal zones).

When the external DP attach fails to enable ctrl_link (-16) during
.atomic_enable() and the connector is then turned off, the unguarded
msm_dp_ctrl_off_link() in msm_dp_display_unprepare() takes an EL1
synchronous external abort and the machine resets seconds later:

  [   21.612656] disp_cc_mdss_dptx1_link_clk status stuck at 'off'
  [   21.612665] WARNING: drivers/clk/qcom/clk-branch.c:87 at clk_branch_toggle+0x180/0x1a4, CPU#5: tyler/1463
  [   21.612999] Failed to enable clk 'ctrl_link': -16
  [   21.613001] [drm:msm_dp_ctrl_enable_mainlink_clocks [msm]] *ERROR* Unable to start link clocks. ret=-16
  [   21.613013] [drm:msm_dp_display_atomic_enable [msm]] *ERROR* Failed link training (rc=-16)
  [   21.613024] [drm:msm_dp_display_atomic_enable [msm]] *ERROR* DP display prepare failed, rc=-16
  [   22.134699] Internal error: synchronous external abort: 0000000096001610 [#1]  SMP
  [   22.134828] CPU: 5 UID: 1001 PID: 1463 Comm: tyler Tainted: G   M    W           7.4.0-rc5-1.1-aarch64-ARTIX #1 PREEMPT(full)
  [   22.134832] Hardware name: Dell Inc. XPS 13 9345/0W8JXV, BIOS 2.15.0 08/31/2026
  [   22.134836] pc : msm_dp_ctrl_off_link+0x4c/0xa8 [msm]
  [   22.134853] lr : msm_dp_ctrl_off_link+0x44/0xa8 [msm]
  [   22.134888] Call trace:
  [   22.134889]  msm_dp_ctrl_off_link+0x4c/0xa8 [msm] (P)
  [   22.134901]  msm_dp_display_atomic_post_disable+0x64/0x190 [msm]
  [   22.134911]  msm_dp_bridge_atomic_post_disable+0x18/0x40 [msm]
  [   22.134921]  drm_atomic_bridge_chain_post_disable+0x88/0x260 [drm]
  [   22.134934]  drm_atomic_helper_commit_encoder_bridge_post_disable+0xf8/0x19c [drm_kms_helper]
  [   22.134940]  drm_atomic_helper_commit_modeset_disables+0x2c/0x80 [drm_kms_helper]
  [   22.134944]  msm_atomic_commit_tail+0x198/0x590 [msm]
  [   22.135032] Code: 9129c063 97f5b6aa f9401a61 d503201f (b9400020)

From the disassembly of msm_dp_ctrl_off_link+0x4c, the faulting
instruction (b9400020: ldr w0, [x1]) is the first REG_DP_MAINLINK_CTRL
read inside msm_dp_ctrl_mainlink_disable(), before DP_SW_RESET is
reached.

On v7.2.14 (before 1bda647ce61b), the same disp_cc_mdss_dptx1_link_clk
-16 failure hit six times in one boot without taking an abort, because
msm_dp_display_disable() returned early on !power_on.

I have not rebuilt with Burke's patch yet, so no Tested-by, just
confirming the regression is live on mainline X1E80100.

Thanks,
Liviu
