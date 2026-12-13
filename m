Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197949;
	b=OE/shsYPQ8CU8/fyZ17pl9wmcv5AzAObAxImSY02lCYREThCdyZPxwwbFZDS7T4aeFmz
	 n/gAioq20el8fNfEVrX7fpChQ8+P1+10Lt5XkIJoPD5AKYZ4Wkpw6eS1VTsx7npjSBB0K
	 4ExMq2VWQ2FKx/DJ2NAQ+gyCkkXDHnmmIsIrlQ9BrKTQxy3qKLK9HN++l0BR/VQafvAeA
	 A82OWslQ8jhf8m+1XmQnOMaMsBvDC+lC2ZI5CorchnGWa/3eMAL0MVyeQ3vJG0QQrcoUu
	 NVO06DbNi0TfhYOdAXmIFj+97wo/o2T9LOm3NO1MPblCWPzIx24CPev0l4A6TpbJ2VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ok1SjJ39rKAMzPqZl8cywjp39BVIvEVesPRnB69PFaM=;
	b=m+YpXx9sZVixhc+pmIR7wJDbD+U6mNPO7hkyHUGDiVXVBPTUoBzjVs14JaC9VuZR7u6b
	 Kd/afl427Tl83Hew46cwj1b0AORnJ33Wbj6P5g/yxKtaZVLLLYBfGsn6vJp17uQwKyX4G
	 JMsxewsGTuCrOPKszWYwT9AUGlvkoxhRxNb6AXPSE8wNcESHsspuwuTCODnXn8RkowqH4
	 ExMFF6ZLU9wSJqnEsrs711nWF2mdCiqhgR2qqxJYSuPL2OCZQt40K0XXSlQpBrwxEu4uP
	 mD6Z5vgpSjfUkghLRTM0sk2mcqBGqKwE44q3IzxB51PxuU1miJwbFl9c1XevKE0+vBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkJ4BkN8;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0665606A31D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 21:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0665606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkJ4BkN8
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e647b688a3so1154866b3a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 13:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197948; x=1797802748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ok1SjJ39rKAMzPqZl8cywjp39BVIvEVesPRnB69PFaM=;
        b=bkJ4BkN8tj/Xq+hVe4C0Hwsvq1QYDJ0uDgmFK2w4VWVx4oEstRFB4dEyiznla7pXjf
         KrYo26wZvLCMD5EikDQZWtedq0ADQYqC0abaDBGihBMOEWAErHz9JC8FYTCVuz39eIoJ
         13caVA0ZCWp/K5nlf1YM+uc5xzkGpbeknhZx8J0ecC+nEej/+fk/FjsqyBTSud2s2JQT
         aRH7rBLCwEpYxeFjUdnicLXQ17IHFhyVDclim4PyM0hz6T9cSnT9wqrhLmGZylxx5chD
         Tysl51eq/pOut4BE/fpzuVX+nIla26xPsoeoo/pqFWzAPVPemT8Uw/OQ0hN+CWyIZsVx
         bmgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197948; x=1797802748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ok1SjJ39rKAMzPqZl8cywjp39BVIvEVesPRnB69PFaM=;
        b=n2mK+jA66zu+1aRHlq1sR8FM2tbN/5aR0GEBaKQt1m3mWuu84g0etPtGBRXQjefPxO
         mLWVB5deJ15Hs2yBXgBp/adPyFsy3MDfZQk9qlDHpLKBjTiQWIBg6GuwGasDBjQM8Bbt
         FiI18/Y3aHGfuS41E5tBHOFIq6r3GQfC3b7j+8qf9bwxAi7q9JqpZspZrdZ3mwcg4+Iu
         qO+RJIKku/Nb1H/UURU6L+mXiskqAkhhzUlvBkkDwBpxASm2IX8OqzTZH+7lY949z2te
         IJNmwvxfO0jswx51F7LomU0F/wlmftFqz5oodBV0+7nIPJpgXC88n4hWwnOP1ZskUgwB
         pQmQ==
X-Forwarded-Encrypted: i=1; AL+hErEVbLqQRttJSEB3kCASx9/+OQza924v80es6LkHV3MArCDBQuOEZXM6wZsIH4MvVlkXFtx6SUtBarpwr/BQ@vger.kernel.org
X-Gm-Message-State: AB4q+uF+Zqw66nruxSbjLDuLh8t4Z7OlZGrt1J0KAeoxgMW/xowyHUDV
	qL8uhswgJPuA/Ln31YUTlu4ChqgO8SIMpN1ohxS6okSA7ermJaeSCT9T4xS2ruo=
X-Gm-Gg: AZFdTZdJD2mH+Om/s/jIvIhzlowZfMXnOoYGWKn7j85XjsONiqSnxwpuWvNP175oIth
	aP8R91wXsKr1w56pxUEuEzW7On7KNTgLhcQfQvmulWiSr/kwm2Hau8gBykiFkDUIfwylFyQgEIj
	7jr3mqgrljEZwFAO30OMeDTuoFuUlFgQweAZuqFOhafsdo3JTHnNv4WG45EOTYtbaS+oSQb7Qrq
	UcvRSrMnzt6k7RMzCTrX4VyFi3k+TprQDc43do4tvw/GbMiIPLehEVYXZihlRpyuM2x69GgGLDQ
	yFR/Ei8XgYIMHZFawstx9ISUArkRNwbS11sCBSGseASQDrs7nABMEpNRcZJnaPcMZZLf+2AV/jC
	cMsJSvGu0C5yuQXi9KKVDMBX8U7EVrVeQeOfCE7Ll2PhqQT9D2KNAmeucfRR+8+DVbGa7MuWFDP
	xVWG2hq0F6ZvxoCNiNEggSEn24JFDIKoCJyzXxPZf+ZEWUqFfBoZV4agykaUJoLQ7I+9uYqNNRa
	S/ZocWl/sI6+vvyUlRUQ6K+pgmaSC4Ydd0gN7NH5RV0wAFg0yrkNFHDL0xuBsjgoQ4kKY7KsNJA
	4Gk0J6gFAsChGchf+M/BaFWfz6I2mRgoLu8OHFHucf6igiAeMiIeFF2MNLbe7N9JG8Ah
X-Received: by 2002:a17:90b:3ec4:b0:3b5:7d57:11ca with SMTP id 98e67ed59e1d1-3b8dd377acfmr3034507a91.37.1797197947886;
        Sun, 13 Dec 2026 13:39:07 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e413sm1896206b3a.22.2026.12.13.13.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:39:07 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: nabige.aala@oss.qualcomm.com
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm: serialize cross-CRTC SSPP reassignment to fix underrun
Date: Sun, 13 Dec 2026 13:38:58 -0800
Message-ID: <20261213213858.1490372-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com>
References: <20261201-underrun-fix-v1-1-23af33abd2d7@oss.qualcomm.com>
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

On Tue, Dec 01, 2026 at 04:29:02PM +0530, Nabige Aala wrote:
> SSPPs are shared hardware resources. When a virtual plane moves its SSPP
> from one CRTC to another, the reassigning commit can take the async
> (legacy cursor) path.

Thanks for this patch. I see these underruns on an ASUS Zenbook A16
(UX3607OA, Glymur) with a 120 Hz eDP panel and a 60 Hz USB-C monitor,
also without the legacy cursor path. Your patch stops them when I move
the mouse pointer between the displays. Both of Sashiko's points do show
up here, though.

Moving the pointer under Hyprland, which from its source sends one
nonblocking atomic commit per output, with the underrun counters from
debugfs:

                    pointer left     underruns
                     DP     eDP      DP    eDP
  no patch           51      50      14     13
  your patch         38      39       0      0

Without a patch, most moves from the monitor to the panel visibly
corrupted the monitor's picture. With yours I saw no glitch.

First point, the wait on every update: the panel drops to the monitor's
rate when both displays are busy. vkmark (fifo) on both at once:

                     eDP       DP
  no patch         119 FPS   60 FPS
  your patch        60 FPS   60 FPS

A small KMS test program shows the same: eDP stays at about 60 FPS with
your patch, even when no plane moves, and at 119.7 with the patches I
mention below.

Second point, a handover within one commit: the same program turns off
a cursor plane on eDP and turns on another one on DP in one commit. 50
such moves with your patch gave 4 underruns on eDP. With no other DMA
SSPP free, they gave 7 on eDP and 2 on DP. The numbers vary a lot
between runs, so they only show that it happens.

I have two patches that cover both points. I'm sending them as a
separate series with you in Cc, since two patches don't fit well in a
reply. The first one uses your atomic_commit_setup hook. The cover
letter has the results and the test program. Anything in the series is
free to use in a v2, and I'm happy to test one.

This was on one laptop, with v7.4-rc5 and out-of-tree Glymur patches,
including patches 1-3 of Dmitry's "drm/msm: fix SMMU fault dumps" v5.
The kernel with your patch also had two M31 eUSB2 PHY patches. I don't
expect them to matter here.

No Tested-by for this version because of the frame rate.

AI coding assistants helped run these tests and draft this reply, and
wrote the two patches and the test program; the results are from the
hardware runs.

Thanks,
Burke
