Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840560;
	b=KRxLAFYb6DFuXFjLWue0RH1WDxuXl3VGDnh5XyuYu+JtdIpsv1sOLo0fLveBVwJMQboV
	 +VTscDjS25XP43R5Gu/7cDW1dVwxjPM98aYZj9bbjx9j1jRJpaRj3kuzJBtjGAY4Ng2mh
	 bGS6twsNUgjYOhkj6DW1ZBETJkJ6d5fA8OX9DTXK0D6fo8kUWjbO0jMbfXSy8xnBxCNS5
	 ooa2iMzeKt+mqeZtEhY/x1LHOvh2OnzV41EfRfBYl4arletrPwgcoXu3DMpLrmygwZgxV
	 n1fiwMyZzVwo1Ny79NReRGaQew1ypcIn9g16h3LUO6IR/ITzkbh7nexy8w7JW7j3tAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sDZDiyBgDNHeEXamKehQqCie8l+AHpBmlqxxNaFi9cg=;
	b=zwwwfKcaGo52046QGKRBW8rczvt5pLHV94JOxhZltkXxJw2hFpUEH9osAwRRTi5zi4W9
	 lYspPFFiTlJTSc4iCiCZ+j4FVeLAMB8oFbSZF/BvOatOY4Q+JIfCkc0C0kKUlj0fYbci7
	 7pX+yhzcjiKpOsN55OZmv7FZ8pSNqmq7WcQ781zqz25dQnfK8QwBmvhwoR6AWtmXTRcTX
	 rI5/quRGgB3X18PVT7kOpgB6e1drX2YjW2IwJKukDcMD3ltX1X+dLvJXAQ3yIoaQPXtmr
	 z3DCc1nD08dbA0bm0L6huMxbAl7+Lu+5QsP+ur12F+nHQI9Q3VOA/S2Kol6zJ3MCjUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asdRA92v;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17126606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17126606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asdRA92v
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so29755775e9.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 00:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797840558; x=1798445358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sDZDiyBgDNHeEXamKehQqCie8l+AHpBmlqxxNaFi9cg=;
        b=asdRA92vY9vmHEeYF9RkOARwt6ir0uUqSYwovZa+Okbj2nmkzwE0AVvHt2TlFAzvkX
         CGAc7T4uLSnF9HOFjyYk9SxvsWSjrokriuvWop6I/AiavYJWVwQDopwMAIlblowKXzVb
         iioC1U0RBnD7UapjwnJ3mRi61ZrQXMQfNkOYemo8ggnz5d8U5TUituTQf9Ao7BrtAYTw
         w/zbmNH0z2AvLkzUrEhYcOzwGtTR0e9Z3gTk2P1hJTPZGR7CEewpC4sCICHbiFNqeYdA
         6xLIsfLqXsW1U+RqOJm5SZJ3WgnTk6ggRqERv//SliRR0hUme2QkkqSXWy7321JFKVCI
         +A1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840558; x=1798445358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDZDiyBgDNHeEXamKehQqCie8l+AHpBmlqxxNaFi9cg=;
        b=SqNl0pr10gtZc3W7r1xml9Yux22v0JDwjycVr3brdSkTp5dMO03Q0Z9Ry+xbNYtXGJ
         JRPYGns6xTFdkS5WoNKcXoHj18sOvEwngQ+i9vgtVW8AzkmzM6Sua4mDAF0AKVjpB6uI
         5No0Q/pr8WJrXjohIpx8wEIcNdTklqcikEXI3tGW8voVKpqnB5NNhMS/P9XrPIbzrbvA
         T8trzUg39JWao6xuF3+I+7BGpT4wnEDjzDDxAd9idjf8VB6SVOGke7kQSHtxMu3+d6BX
         HCp/KHk97gbFx/q8pNnXRX+IVBrm2SYbfWw5iFQy2U0E9wVLxSNR6ue7PU3xB+DLJtDN
         JBTA==
X-Forwarded-Encrypted: i=1; AL+hErG1aDZywqwyRzOXlzHMxtfpzl50cilLhfjm4BAtd3hoi+U9GF+QzxsRd/2dx/VxyaTxzCXqpkcAFH/4qbke@vger.kernel.org
X-Gm-Message-State: AB4q+uGvHCdUtcL5aqu3fSr2kCA1nPP/AII6hXZ/WmfU7iFEr4HxH6tQ
	HNblF701pI95hErWlfFMlk1DV/1hrTaOeQesqrNKu/kuWtRs0tQejuYo
X-Gm-Gg: AZFdTZd8smtx0Za9tSN5VbJtP1O3PHNPWRXkmfcucFhmXIkABC8gNVzO+3vbzhFCfCX
	Eu500TwsxS6fPu+6KAiLSDN2RQiXsbK0evqzR1qzSEFzUcxVdQUbz4YpN/xHv30rREUT/zeH47+
	KxnR1QeubcQAovoPhsOguDHs8op3OX0Ft4J3N5kdLttWJdQDQwN76XaFLBT9xqNbITsS/A1dh8y
	liI9ifusECcI8GyBBVpTMka7EvCDdJETqjG3HJqM18jgQd5kjo7s3vsI+RRmDlz/Bpe/zo8csBq
	CJSK3UyTKcLzhyXTwJN7dEOuETFsuPVUfnulS3/uCMUPnVLzjOxFtP58DMENPtAqqrqFmguuMZ9
	OOyMXF/TA9+u3hX+1QmGjVNr5DBO1f7AGz3NWH4vtdOXHRkNy1kyWNFcGCmiUjHjt/KXnDqHAsO
	XQdniB9VQXpA4ZqNuc2Ufxz2YFXJh5oDxUYLzxYL9yEmu33XtBcwdOFh+RlhsRWsasf3mUkrCk7
	BF8i4hD9BpjZccMJqU8Lki6gAPKP2eUVfZalCl3zOUTxv8dUNW9Ce5nkWfrdaI/NM9HupmDwib4
	g7WFi+IMyidTbu4TpaA9sgBUwE/9DNJRT3jiYvxebGYG9zVTIm1ngMl+/jf3pJjdtY9YHwg=
X-Received: by 2002:a05:600c:a46:b0:4bd:a1a5:451e with SMTP id 5b1f17b1804b1-4bdb26a58d0mr98762315e9.0.1797840558393;
        Mon, 21 Dec 2026 00:09:18 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.32])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm169693285e9.3.2026.12.21.00.09.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:09:17 -0800 (PST)
From: zzz4android@gmail.com
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Sean Paul <sean@poorly.run>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Maxime Ripard <mripard@kernel.org>,
	Joonhoe Kim <26rote@gmail.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Teguh Sobirin <teguh@sobir.in>,
	Abhinav Kumar <quic_abhinavk@quicinc.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	=?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
	Rajesh Yadav <ryadav@codeaurora.org>,
	Sean Paul <seanpaul@chromium.org>,
	Jeykumar Sankaran <jsanka@codeaurora.org>,
	Chandan Uddaraju <chandanu@codeaurora.org>,
	Sravanthi Kollukuduru <skolluku@codeaurora.org>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	Archit Taneja <architt@codeaurora.org>,
	Jani Nikula <jani.nikula@intel.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Peter Zmanovsky <zzz4android@gmail.com>,
	stable@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH 0/2] drm/msm/dpu: avoid division by zero from drm_mode_vrefresh()
Date: Mon, 21 Dec 2026 13:09:12 +0500
Message-ID: <20261221080914.4731-1-zzz4android@gmail.com>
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

From: Peter Zmanovsky <zzz4android@gmail.com>

drm_mode_vrefresh() can return 0 in more cases than one might expect: for a
mode with a zero htotal or vtotal, when the calculation overflows, and when
the result rounds down to zero because the pixel clock is too low for the
given totals. Two DPU encoder paths divide by that value, so division by
zero is possible.

Patch 1 changes the frame-done timer, which is a watchdog, to fall back
to 60 Hz when the refresh rate is zero instead of dividing by it.

Patch 2 makes the tearcheck setup take the same early return
that already exists for an invalid vsync clock, which leaves the tearcheck
disabled rather than programming it with a bogus value.

The two patches are independent and can be applied in either order.

Peter Zmanovsky (2):
  drm/msm/dpu: avoid division by zero for a zero-vrefresh mode
  drm/msm/dpu: avoid division by zero in command-mode tearcheck

 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c    | 18 ++++++++++++++++--
 .../drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c   | 10 ++++++++--
 2 files changed, 24 insertions(+), 4 deletions(-)


base-commit: 1e61db4fe7c354e8414e0ea90424301678ab0d41
-- 
2.43.0

