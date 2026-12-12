Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070810;
	b=HLii+Yfhj+48twb9VdGZPjWqVxYiuMyANZ2urUViyyQ6Z0eLt6Lzi58f4O2r3Qpf9jKY
	 moSETe4Shxt8gXYYV+GzH8Zm5sCvIswtRgaMt8VJ8h52qVAD8JdeSSlxpl/14pq+sPybE
	 WPWrgBejc5Uu1l++VsEX5G5xpeo3LLXdqykNoXjRCwRAuTAy7ucEqYby76DhfmMkV3bkS
	 eFGFkejnR8OXjwG2syB6uYpwVBMP+FcQQSQIha9hIB9XFILbdhY4amDu767+yWHysecy/
	 lcaaJNrD+ptVOjq0CsvHIkzb8LQd4ZIpuNM5jRSO5D+aslotY5UzsR7SBUAY46e1tew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IftQX3ZhcKEUPN5btFAGHce9QOEgA8dclWrouMNnALI=;
	b=mtSR484DKIj6l9mHrb7zsdUpG4UhKBSm1xcMt8qYTtuczbJUs/d83dJzl43PTz4x10hG
	 4PZVQvfdNWUKtjWDrEocO9he2fxDDk2QBmiVoj/ND7ybBxNrG/N+bhfnyx3A2CiOw4fw6
	 FvC168ZTBHnynwpdOs9SsUL3cz0bjLftw0NwCr3qXyQb+riWpKVNz6g7jHcJbSiZIMPmb
	 v0Agz8zouLUAZjiTtABeuliU9jdybVjKpTdZkYnzdpjIFcRxo+WABthEjs3NGhGSkjAT6
	 yemvqh2EjkggjDDrXQ/VKj1PgbsVU+Sbz8TZ8Ik/PhznGqDqLoxqQAeEbYe/tlUyywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tCqdKrP;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06150606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06150606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tCqdKrP
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f05bc71e01so10509515ad.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 02:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070809; x=1797675609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IftQX3ZhcKEUPN5btFAGHce9QOEgA8dclWrouMNnALI=;
        b=0tCqdKrPph9Nv4opBR35PeHAclfO+2rMrXxHCuv1mHeQllQ6epvTSE7+chmcUTXOhM
         zvMf+oH6Z5b1EGy4IS8j5uhJdK9h0Ydz52mcxWlx78U0CpU9bLkHgjK/8oDyjmqfP8/c
         CAQEGnZVhUuThgUC3SF0n3vBCnT/6yuwSIAMujkLZ2oFwsHVd7N7AEIS51mCwBI2XGup
         eV8nzB1SAq+H9o9AFcX48Nx4ekS2quWZFnwhOTWyArlYMmb54QEf1h3bq5OOOx+lRfbQ
         Lh5LSnVbyU87qu7iIti1Fzk25a8tS94ESJy9hPt9skhbLt8Qmt8Cj7TOMWi8j/ANhA4i
         KEcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070809; x=1797675609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IftQX3ZhcKEUPN5btFAGHce9QOEgA8dclWrouMNnALI=;
        b=fYR4tjpLUdClpviJtiXEGAxrjhbHb0sxa2HwZoAr/oZHX7C1SQ219UJ0Z2d0GZP3CX
         rXvOM2EKBZCTgXIk5AqZbLvspPvrttpZcDbcyC3U6P+xeVVQDwF5JfdOOV9RGDUwr/sS
         4xgAbAqrq5WWPyaRH6i3M2ud478aBn/PCOgv+dfm8JMI2OqL+mLhqcwDFTxPPxhmbtD7
         2sPB8sIhcN9Katfy5ux1fEowy1E+7vtHJFw7q9DvBEwky3NCa1T8z/9irpz6V6hBAGax
         Cr/HbZFrzt+NsmS+vCDLQ8wCoX7Uk7JPTRgHtH8Wkg7/WiDH8sYdKZieg2RcVBij9Dzf
         66Vw==
X-Forwarded-Encrypted: i=1; AL+hErGloarn8BJZDyIqOkfM2dEt17ZXxqXkn4uHMrl0InE7iAO6rRg05vwfamaAAYLFSs6f27J8UnrzP8r3KOzo@vger.kernel.org
X-Gm-Message-State: AB4q+uFtuGKzdqv08fy9g8nGl3LRWWpNBP73VaqIca5d/JzzORHRPbM7
	dx7sdVtdha5wW9IhpJ98u9n7rMEme+RTV4O7/IIAna1lDY401Be9cc77
X-Gm-Gg: AZFdTZfsx8T5Lc99tO1A1OdfVN2mVW9oJcWFl6UyMH0LjoaqFbkYhZA22DxkvUYYarB
	scOnSCA7P5nTiwkFqm4GqQSGyyM37G1G6WyxZXz5pmFxpUzQldgE5dJn6yCASUc2URdt7ua3wlh
	CusubcWqnqZe35AKIVXTPcBBt0zvl0CeYD4IQSobr9iClEmiyqBqan70xAhCF1Gum+B4aY9CuUq
	MCvhg0pOViDwxcHO4t7neRrwd+P7DgpqEj3Dp+4zjF90dsSngsXyeryAeji91izVzFEEm63SaKz
	2Lh9AGlxQAudc92nW/mqZWjmiVqapwu5wEhp9um/DegnpvKhHJCrI16mmxWY9G86uACeq/pj++K
	RaaqkCLYMyXtyiZQ3Q5Q2xi37qN/AgY6bo24w7Ef1ZHoS+dh4oLTWtxzk9/fKEQbihXG0wDFrs3
	2nmKLRBeU3ZpxCI263qFdrj7OVn1NR/NL3cIsDPlBpwWO7qH8azvosfJ82892/mSGFrj00bUpJl
	Y12ZDc4uRm+lmMjhHHEPQ6/zca4ZEd2ojg9Ew187RXv5RFF0DqrPQdPEUcqi44LkSH7QH1Lsihe
	99cICjz0f1Nfs1RhPJcDWaEkZSfls3zv7128M9DryZ5IVRY+aHz9wq5KL1+r1sSLvkohUzxbQw1
	o/WtVZA==
X-Received: by 2002:a17:903:1b46:b0:2f1:6bb:55e3 with SMTP id d9443c01a7336-2f4a94f0e7bmr4664315ad.46.1797070809276;
        Sat, 12 Dec 2026 02:20:09 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:fc86:6903:8c67:e17b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71718sm180195ad.49.2026.12.12.02.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:20:08 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: piotr.oniszczuk@gmail.com,
	vikash.garodia@oss.qualcomm.com,
	dikshita.agarwal@oss.qualcomm.com,
	bod@kernel.org,
	mchehab@kernel.org,
	mchehab+samsung@kernel.org,
	stanimir.k.varbanov@gmail.com,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: venus: allow interlaced video streams
Date: Sat, 12 Dec 2026 19:19:53 +0900
Message-ID: <20261212101953.3589069-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <pmt7y732eidnjlzuolisfyk5xqfdsfkhvrke2rlkjczqqbwvu3@ru5mmhurfa6w>
References: <pmt7y732eidnjlzuolisfyk5xqfdsfkhvrke2rlkjczqqbwvu3@ru5mmhurfa6w>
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

I am running LibreELEC on a Radxa Dragon Q6A (QCS6490). I have managed to
reproduce the issue reported by Piotr using a specific file, and I would
like to provide some additional information.

When decoding interlaced H.264 (MBAFF) content in Kodi (using the
h264_v4l2m2m FFmpeg decoder) on the Venus driver (running kernel 7.4-rc6
without the patch in question), the firmware crashes with an 
Err_Fatal error. It takes three attempts to recover. The video can't 
start and Kodi stays on its menu.

I have included 6 lines from dmesg below (spanning from "no valid instance" to "recovered").
[   65.598688] qcom-venus aa00000.video-codec: no valid instance(pkt session_id:ff, pkt:21001)
[   65.598724] qcom-venus-decoder aa00000.video-codec:video-decoder: dec: event session error 0
[   65.598744] qcom-venus aa00000.video-codec: SFR message from FW: QC_IMAGE_VERSION_STRING=video-firmware.1.0-ed457c183307eff1737608763ca0f23656c95b53 Err_Fatal - C:/sagar/codebase/video_firmware.1.0/video-fw/venus_proc/venus/decoders/h264/src/vfw_h264_hw_if.c:1227:3e928
[   66.910641] qcom-venus aa00000.video-codec: System error has occurred, recovery failed to init HFI
[   68.158628] qcom-venus aa00000.video-codec: System error has occurred, recovery failed to init HFI
[   68.219334] qcom-venus aa00000.video-codec: system error has occurred (recovered)

How to reproduce:
1) Generate interlaced video using following FFmpeg command
ffmpeg -f lavfi -i testsrc2=size=1920x1080:rate=50 -t 20 \
  -vf interlace=scan=tff \
  -c:v libx264 -profile:v high -pix_fmt yuv420p \
  -flags +ildct+ilme -x264-params tff=1 -field_order tt \
  -an mbaff-1080i25.mkv
2) Play the generated interlaced video via Kodi

The linux-firmware version is 20261124 (the specific firmware version 
string is included in the logs).

Regarding "iris" (in response to Dmitry's suggestion):
On the Q6A, the current "iris" implementation is problematic;
- The video_mem is limited to 5 MB, which is insufficient to load the
"gen2" firmware (see https://lore.kernel.org/all/20261212074524.3544285-1-asai.6265@gmail.com/).
- When using the "gen1" firmware, playback freezes during seeking.
I have not yet tested whether interlaced content works with "iris."

The problem was investigated with the help of Claude (AI).
