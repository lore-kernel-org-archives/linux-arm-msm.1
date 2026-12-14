Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223019;
	b=uVgIWIQo2Vdmba0+PHRTY4hTxNDBxudMOdtosaSdA7ivbdxDDLa/1CeZbwTTk6GXuJb1
	 PMX0I6VXJwmZq9u5HMYJpxL7L0IFHSUYMHZrpmADI4ldze5XII8rVUvowTOPQFerC1L7M
	 GypXDF+wzL06CMC32RL+CyWdumI3Mz/4vNUrHcsaPnLcEln4wOzv50ur8Oze/OtrZbz3s
	 ejD83SjZFThgXdPSJpsQ3Yz9dx691ImJRIroTHbZSyOg/z2ljmVV/52ur+bYDihz8Fbnd
	 W+U5mbY8DY4SNW5koCcQAHnMRH2OZTaXE/yO+/CaoeLBq87F79zcMMTdVUbeZqNi8cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zJlal0vyDP7D1FRjhOGj+3A8N9zZkjtkylirFbmoWqI=;
	b=flb9/qmQ5iXZuQIA1YgQwN3L/N0ATs9YfBVx1VvJ7YkiwKBcVDh99KeWT0mkzmgwtScL
	 QTUQdJ1281jtmud6w3AEa2lqS4SLM3mzpbMU4kMUOZ4eyaE7s0L//JA8fpG7W/0L9J+7M
	 Q+9QL8civd+pC0E2HkNZS8Rs5j0ya4jwql+9SfuF2v5WB7V2AbhP7fW5GnCSYPGfGU2OQ
	 SISg9YF1LNw68nAmv5L7aD2U36tkFnf1o6lwQP4ASydGBYKcrJ22OovBeL1gtP/TCK37q
	 4AIk/Ql8V73RCa8h6tSeHuN2FFgk9PNL7pU1uMZKcx5+9Nuar5JyI7+h6zvB5VOEpqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6XAVjY3;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57ED5606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57ED5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g6XAVjY3
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso5378557eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 20:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797223018; x=1797827818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJlal0vyDP7D1FRjhOGj+3A8N9zZkjtkylirFbmoWqI=;
        b=g6XAVjY3OD1EmWi2JDxnr+kT9zvOF7AsqrqrflEbzI0E2YuHwkAGd9xrtGvFsjIt/r
         C06tpjTh6QE1Ghc+oCxfbPGThJG+udCl4Wl8kck0n+F779b7jhvFQjdyUOYRY53z0rPk
         /2WWW3U5U2d+/0UgsHiEkkg7sJKa33/1enizi/67Hz+0YcuGdM6ZXIiRxA2K/F87BnoO
         UE+w0k5qbBEI8fMAILGJcH2kU+8q3bm7bClohEV6S98URxLXY4ywpmZvfYbgaMFSldXZ
         PpHTeMqUIMrk3Gp4XNKVUfR1n7pxeMBOZ0u7oyaAQ++JrNE9o0o7x0OGhs7wkA7EZOYT
         H2dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797223018; x=1797827818;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJlal0vyDP7D1FRjhOGj+3A8N9zZkjtkylirFbmoWqI=;
        b=v971BT4tSfTXvjvZhGsGcpX2nqfCZ/cWdWo3G7TQhk0ZMifdqIs5uD7YKZd4zt4zkC
         5gMHJ9Iza1kDx3hQI/iD1gknluVKk27C4PuORsUbXRBxeo1ucN7UAqcupwKtHZfIc5Sl
         geB2qFs0CJ9UCdWMlaKMtDsBnuAXs8YjSOBbiHisLYjmTLfHjaOjEw0008Gjo21w8qWN
         TuV9Qts6OI/jTBf243AbGslLVco5aQ3+wDi6Z44zV1Vuu19uzcuMLQhc1csxx8SutlbI
         1JPl12LFj+SjXICAkrajg4nK+hmJMO7EqHQ9xi1Wo7wnG4cqMhnTYkZO04Vye61Qt2F/
         TZaA==
X-Forwarded-Encrypted: i=1; AL+hErEuoLYsos6ub9dxnKclALq2kOLTVYZwJdZgCKtuMhb5nOrUrsPreCaxsldmJfA+mMYVfQQH2d225oB9M/OL@vger.kernel.org
X-Gm-Message-State: AB4q+uFZfKYeIogOyWjCdmD8GCri+fDZuzdkWlaDsIZv9UHSXo1VNk8P
	k0yY5DlqFbdisQT3v1CPHS2N3KNDS1YoNL088XOrs/60UoKKHS+wWeBF
X-Gm-Gg: AZFdTZfihlpAzzJO7EWBMEQ0j0CFfU11tVahGd9HLxz74q8/5JS8+Y2Ra+ZRO0IFV9Y
	bsphnZ5F4EcaxCWOSnj/zPerBaEkRx5Yl9B+8MoNOazkBZ+uxK6KVD2ClUag3lUa87+OTgJbgyt
	gyF+MDL71qAJna6LV8HBbw759wmHefWBADaJ3HNhLkqDWX/Z2cnZe8jaF5EypC94Qb8/J4fU0tz
	bpi/nYIgFqVwQ53y0TMmD7ZxvAVtg3Mxy+irBNW0d5ae1efkzMkFwHJjVFfTZh58ukmvJgsxzJg
	SGKaJngUQ5ny5f4Lh5CRkF2z5fiuDiv8nMdm7+43SINVhOtnGOVG0VABtDbi2fPxxI5JTxABYNW
	8b+/9e7Ra9An7Mi0VRmopEIpPK06d2zDikLj9BOn/tRrEtAOqbzV00AdFzvXTmP1BcK6lh92xbu
	eT9tr9OIWP78lWVhEA6j4xbPvkXCZFUU0FSZnw27KoZX5MBZiV0oDsCscx3sTZFGy2ddnrUAVCR
	KSA8Yv2MR6f38m37pnOR/eFhiYEd17ZTM2MJkLKloz6XFcTOQa3BE76hgZn0McIL68D7bFZb/zo
	l7TtFMeli0wnpaFYAto5ArJjGTGOAuoU6DAXMgrw7CTQuvPhgnT/tCmU/io=
X-Received: by 2002:a05:7301:3808:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-389f6455f8emr6639132eec.32.1797223018321;
        Sun, 13 Dec 2026 20:36:58 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:95c:2128:a1b3:c700])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm39438817eec.14.2026.12.13.20.36.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:36:57 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	yongxing.mou@oss.qualcomm.com,
	kumar.singh@oss.qualcomm.com,
	srini@kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-sound@vger.kernel.org
Subject: drm/msm/dp: audio playback fails with -EIO on modeset while DP audio is active
Date: Mon, 14 Dec 2026 13:36:42 +0900
Message-ID: <20261214043642.2558980-1-asai.6265@gmail.com>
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

I am encountering the following issue and would like to ask a question.

Issue:
When switching display modes while audio is playing via DisplayPort (DP),
the application currently playing audio receives an -EIO error and stops.
Furthermore, the mode-switching process itself is delayed, as it waits
for the application to close the device (up to a maximum of 5 seconds).

Environment:
Radxa Dragon Q6A (QCS6490), kernel 7.4-rc6 + the Radxa Dragon Q6A DTS
series v3, BOOT.MXF.1.0.1-00549-KODIAKWP-1 version firmware.
I have confirmed that the relevant code is identical in linux-next
(as of 20261211).

Reproduction Steps:
While playing audio over HDMI using speaker-test, switch the refresh rate
from 74.97 Hz to 60 Hz using modetest.
Commands (hdmi_dp is card 0, device 0, the HDMI output):
  speaker-test -D hdmi_dp -c 2 -t sine -f 440 &
  modetest -M msm -s 36:1920x1080-60

Log (with drm.debug=0x100): Mainlink turns off -> speaker-test terminates
with error -5 -> Audio disabled (0xc0) -> Mainlink becomes READY (total
duration: approx. 1.05 seconds). When no audio is playing, the switch
takes approximately 0.11 seconds.
dmesg (drm.debug=0x100):
[  374.523768] DPTEST: modeset to 60 Hz start
[  374.654478] [drm:msm_dp_ctrl_push_idle] mainlink off
[  375.656487] [drm:msm_dp_audio_enable] dp_audio_cfg = 0xc0
[  375.664774] [drm:msm_dp_ctrl_enable_mainlink_clocks] enable link clocks
[  375.701005] [drm:msm_dp_ctrl_on_stream] mainlink READY

speaker-test:
Write error: -5,Input/output error
xrun_recovery failed: -5,Input/output error
Transfer failed: Input/output error

Switching back to 74.97 Hz after speaker-test had exited (no audio):
[  384.569174] [drm:msm_dp_ctrl_push_idle] mainlink off
[  384.680340] [drm:msm_dp_ctrl_on_stream] mainlink READY

Relevant Code Analysis:
From reading the code, msm_dp_display_audio_notify_disable waits for
audio_comp for up to 5 seconds before stopping the display.

Note:
This thread might be related to this.
https://lore.kernel.org/all/20260616151252.3599089-2-kumar.singh@oss.qualcomm.com/

Question:
What is the expected behavior for handling DP audio during a display mode
switch?

This inquiry includes information researched with the assistance of Claude.

Thanks,
Shigeaki
