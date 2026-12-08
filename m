Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755388;
	b=NMHSuWVzU2JytxHTIyEXNou3VGiXWU7S+UM4wFI/bZJg/h5cMRTCFXkaHba2FgM0N+Ra
	 ODGgYzgd2pGycq7boNt1+UaAIMMeX+lpodNc7R39/2QoOZ+g9bT08+ohok/vv1r20QBEm
	 itj7gXDpu1xtQEOZFDH2f+QWYZmApBqJT0c3GkXzWPbXf45JZHLW60qMPmLgjWS8bM8xS
	 9mUJcxNrNlJTvrnbnVLzRRF4dQatYIQCzLS7mGaFqYh1H+MW2mpVGM/MR7NJcRbz+8Flz
	 bx1cBhoSqUEdk7Y288lx27a9lGmSv3cJKcOWeX5KRIGErywTNOFXVgNPSfs29+N0I1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/t4ahsCIn/ouQgjH7n0Qf2oIIviYlxuixCYqviqy9No=;
	b=zHmT/PPbTB3CCl07RIkiOGqQ3wgJCCuYWm/vRzLxj3CHRHDt8joE7EGeOJqZSFu8Mu8J
	 FFeGPyo6KTiGbbBD7sBMnkkZ2xpMZmRTh8zZb4zXy7OqVsMs/IzD53nojqwNrQIKT0YNL
	 3Wx5Tic5/FvXcgnF64CuuajxAh7v1cgKqgwoj+12TS414iQldIuWFk40n7+18Cdu+HPAX
	 UUgm1I9uFIEvwrbuDkIf140KxVuiB1VdUNp0jCGJ0R9raBck7MeZytNrHQ07B0ymUma0y
	 WzYQUJVNqJcTWqsAZDzLYtwgcK4t9E6+Zwz8s2P18YCLazpIp+b3rR5i5HBAJxrhcUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zROAvrey;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF2C606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 18:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF2C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zROAvrey
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so165252f8f.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755386; x=1797360186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/t4ahsCIn/ouQgjH7n0Qf2oIIviYlxuixCYqviqy9No=;
        b=zROAvrey+VO8T3x8A4kN3jem31lrulRAZuzMiAHtTjCw1J0SdFQJ9rYGaVPPaNIU6A
         G/XsfjFyYT5WQnLhNp1LVGSVqTL71D0g/mvWWWR1igE55HMV4Vrgt2VSrsrwdfwlw3zh
         dZLUVzSTutF+E21GgZixUmCEQKrlsozNxfc+h7+wvE/Y8ifgfIMK0+L023sf07h7iQ6D
         G4EvlCh/HRJ4Rxlcf2MfpdbPh1k3uUoNCaVj+ekFKFaosaEWdYmrndiCJvIiFdMRO8ir
         ZmOr11HTmScVXIg4IxPZZWpVhZLKxYnKLqHQWCiC+xohcroCsel3GXwUrcQibDLztR5t
         4TKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755386; x=1797360186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/t4ahsCIn/ouQgjH7n0Qf2oIIviYlxuixCYqviqy9No=;
        b=NoZPPL1XCYu4LXy6gpdsAkQsIcdt8J83VYNel5nvnvFR8YDKcnQ19WCbV6aBjyQbMC
         hfnu8cp+LZlX578CWrDsjr3/COUlrtQsgeAWQTH6T0Xu1f0C7b1yGg4WXlNC1LFFZpTG
         Ip9mFRrDDR6LfcGcIgfg5Xv4o5z8bq2lVtpUwmVxsC9lOOL6M+jhODyCJ6j67/XYXxpa
         AKFmmB+b3DQw5we07sGrSIe76nWW/qLDLyQ8s1ASvrGGeS2TBblVWh7JyV0/wEK7k+8Z
         4fdoASD0xl5Nq9Au/r1+EMw68+5RsDHZvL7v4zl/tYAlFRYGuxO9yG78alWqpr4dFhOM
         xdvQ==
X-Forwarded-Encrypted: i=1; AL+hErExrDYiiqWN7wVlWtE93rtGzxTE6zVAE7zqxzja7NAqelNt4ibAadupZxnweWxXpC2p+tBr3v+TZw+cd391@vger.kernel.org
X-Gm-Message-State: AB4q+uGZq8z7FDLGV1s/4pj7y8LsEUWYsKoDfMijHYJ6SjzoxyPwbV3G
	ElsbK9jDiDVx3//P92krcSk+f9TD20w9h6co+dk7J6nijGGTYkAUucGs
X-Gm-Gg: AZFdTZdPAkd1qWeKDCFThAwiIKwfW8dQKgaZbt6opDWHcUmzhgKHCjG02x1I41THRvD
	5noJcwM+swg10WZC4VObq8OSKcGLeExOujx0hJ5t+dkOvtEeCvt1yx8dB5MszB0duyhSSB65FlS
	xgOtZpEl9/mAbCmSRnzk5RomntWA409v+KuIZ4Y2TVpIQYYH6jugKKKYJDbMo5kkGl7TvEgLGoQ
	RnlQ27Fxe/ZeqEffPnAgQAqVE6GWhF2v76Z/VL4sxb05XtMwOejXFeFmhrsuVXXUVkViCyCZ5wt
	oVuKS+D3VP8sdXGtTjIbbDgSpT9KrD+CWUV8ZUvUWAJNDgKRcvsYZPXs9g9dKHYCNtTqS4DIQfa
	mNfjblpoqTmrj2rVCkgc7f+nkbj0YefMmUYsio5pwOFmHqmYRX45hlrS/pGGnXwTPdeAohEXiTy
	CNB+9spq2+qy+mAEMu4iL2zLGIww4GAhUSJNz3zzPIx4cR32yydkM2VI3K8bSZ9lJdY3zozqD92
	6SHDnDCNpqSqJ11XTLs9M7DKv5JRKZk/gQh0dthP486EzYj+46tD8+hvwotFBni3thnnZ02eYb4
	fzolklpJNBgqZ/ZlYSDAb4JFZ9ltV9qTAGg5TbF6pUiOE6qra6XrhzUuc/uNFbUAlXm+/cv46e4
	MmRmbbSYBAUmyUgCSSjrTGfG+AERB2SfSG7BC9chYHfs=
X-Received: by 2002:a05:6000:4545:b0:4b3:f000:1bdc with SMTP id ffacd0b85a97d-4e04aa168femr270078f8f.45.1796755385927;
        Tue, 08 Dec 2026 10:43:05 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:05 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH 0/7] media: iris: decoder state and teardown fixes
Date: Tue,  8 Dec 2026 18:42:46 +0000
Message-ID: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

This series fixes problems found in the iris decoder while making
hardware video decoding usable on a Surface Pro 11 (X1E80100) with
FFmpeg's v4l2m2m decoders in mpv and Firefox.

Patch 1 returns buffers queued before STREAMON in the QUEUED state when
the instance is in error. Today they end up on the done list from
start_streaming(), vb2 warns, and the next STREAMON adds the same buffer
to the done list again.

Patch 2 queues V4L2_EVENT_EOS only at the end of a drain, not with the
LAST buffer that completes a source change after a seek. Clients that
honour the event stopped playback after seeking.

Patches 3 and 4 fix a deadlock: iris_core_deinit() and iris_pm_suspend()
hold core->lock while iris_vpu_power_off() waits in disable_irq() for the
threaded interrupt handler, which needs core->lock. The deinit case was
hit twice while unloading the module (a task stuck in D state; the
system had to be rebooted with SysRq). The runtime suspend case was found
by reading the code and was not reproduced.

Patches 5 to 7 make the source change and drain sequences follow
Documentation/userspace-api/media/v4l/dev-decoder.rst: restarting CAPTURE
completes a source change even if the firmware never sent PSC_LAST (it
does not for VP9 and AV1 after a seek on this platform), restarting
OUTPUT aborts a pending source change or drain and resumes decoding, and
a CAPTURE buffer that carries a stale LAST flag is returned instead of
being lost.

Testing, on a Surface Pro 11 (X1E80100, HFI gen2), with the same changes
applied to a 7.3.8 based kernel:
- mpv, 40 consecutive seeks (keyframe and exact): H.264, HEVC, VP9 and
  AV1 (1080p) 40/40; playback across the loop point;
- Firefox, 12 seeks and a loop: H.264, HEVC, VP9, AV1 (1080p) 12/12;
- decoded frames identical to software decoding (timestamps and md5,
  120 frames per codec) with patches 1-4;
- with patches 1-4: s2idle suspend and resume while decoding, paused
  and idle (9 cycles), and 20 runtime suspend/resume cycles of the core
  after decoding; patches 5-7 have not been through suspend yet;
- this series builds without warnings with W=1 on media-committers next
  (arm64 cross build); it was not booted on that tree.

Not done:
- only X1E80100 (HFI gen2) was tested; the gen1 paths touched by
  patch 6 (SM8250) were not tested;
- patches 5-7 bring no visible change with FFmpeg, which already works
  around these sequences; they were tested for regressions only;
- an AV1 720p stream still hangs on seek: after CAPTURE is restarted the
  firmware does not report the source change. Not addressed here.

The problems were traced, and these patches and messages written, with
the help of an AI coding assistant (Claude) working on the device: it
used dynamic debug, kprobes, ftrace and strace of the FFmpeg decoders,
and ran the tests above. I reviewed the changes and the results.

Ramon Jesus Miranda (7):
  media: iris: return pre-queued buffers as QUEUED when the instance is
    in error
  media: iris: send V4L2_EVENT_EOS only at the end of a drain
  media: iris: do not wait for the interrupt thread with core->lock held
  media: iris: do not wait for the interrupt thread with core->lock held
    in runtime suspend
  media: iris: complete a source change when CAPTURE is restarted
    without LAST
  media: iris: abort a pending source change or drain when OUTPUT is
    restarted
  media: iris: do not lose a CAPTURE buffer that carries a stale LAST
    flag

 .../media/platform/qcom/iris/iris_buffer.c    |  4 +-
 .../media/platform/qcom/iris/iris_common.c    | 65 ++++++++++++++++++-
 drivers/media/platform/qcom/iris/iris_core.c  |  9 +++
 .../qcom/iris/iris_hfi_gen2_response.c        | 39 +++++++----
 drivers/media/platform/qcom/iris/iris_probe.c |  9 +++
 drivers/media/platform/qcom/iris/iris_vb2.c   | 12 +++-
 6 files changed, 121 insertions(+), 17 deletions(-)

-- 
2.43.0

