Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798156338;
	b=ft9bUwp0tHE5dbDwS4ZCocnYXCB8o8IUklouhhqfU+JtpPJl1mQFjx90C7g3odLIvLNk
	 G9Y2qlviyOSGupRe59Nrs1TO08EXSU9SpSlPDRnfzA6Nn2s+1u5icXRmgHk7jhq8+PuGd
	 ANNgNmK6Zbcw87KiRVS2Mq3LXPBy0GsMghdyn8dc4jElWkFIElgBSj3maTzqdZJEogqiw
	 O6mBKXiy1ibfcqQRYAgx/fJPaVYdx/wW+L5qHYdiVOjMmWIR4EWldYa6IMlxFxMoPPVaL
	 YSnj0WGxubuVNR9xE32WqKwQ9ZSnxhR5L/0gTKOErR8tp4dQ4lmlxaLg36iSfBhxlJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798156338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2FMRhbZcsTkEO5O5L+BzvYdQmdJ26BZ6MDsq4Jw5Kf0=;
	b=O9pop13Q6lI6ilcFFvoInS4hgalMJvxvpQO/WU8Z+Lo0dSxIV7Ut8lcMKFG+VzuGvcHt
	 ii+m3Wa8Rfi0aI+7tiMpKmReiZtPiGQU8Uygwo+v/dDwekM6c5nmwPjlqIDkr2ToxrMKe
	 5SqSsMVlaGDSvslo12UKDJvEUyc7nTotMtk+J95CD/Z5Y5WZWgj+p5ogWzJlEv9RHwweG
	 wAOawRNnD+ckfuSl+WJ3pQbxivMsZEZ++/WoIu2+7zkrHd7l98o4OIn2lCMTMhRQXIL92
	 PmPic8c39/Z5mOCdR+W9GiZF0A2TyC+xst1Rug5YhtoP+xA3H4iWv5rJaDUFtoojLlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="ov/sSzDq";
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCEE606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCEE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ov/sSzDq
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9248f394562so31602366d6.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798156337; x=1798761137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2FMRhbZcsTkEO5O5L+BzvYdQmdJ26BZ6MDsq4Jw5Kf0=;
        b=ov/sSzDqJuXc2xGCs824/8g+RQWDQAYzmHYy8HWsRmkmJhrJkF/fcZj8+Azqemhfju
         nSD/cKrjWznk4+RSsNrSU2IiNfDKoe2P5Plp8s+2/pPsnpSCct683hdX8FMHo5mm8gn7
         zQcytvY+hwDN5ZnGAsm+aacDbMezX3aOVN0am6VIWNTPC0M/W9YUVO99BnlYPvTw12JV
         LTAqDQWA8vlF8hYnWS+gFImapatyJSK76khHaxlzWj0UGcqVscPIexHHB5Q2AgCn7GmF
         /4m6JIX0DGuMu9sryGK7s5kYehu9rF9vdq64AorAIFtJ08fHm1nYzBqk4uWNZSfswaxu
         USEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798156337; x=1798761137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2FMRhbZcsTkEO5O5L+BzvYdQmdJ26BZ6MDsq4Jw5Kf0=;
        b=eXMoaNseOUT5XdUAoNizGJ47Zlg+gm2YJCWQTpII3jBqPQ3aFRgUOXBe0T+pPi+bAu
         f9mS/76aafDBwUSPwVRLl3g0XeTSyNZ/KL9wuV23r+4v+AxRvuc2zCRvef73XkDskzew
         bE6OwyT9kal+0FFUVKKrre4ixfIM+39XyAER5rVuvoeJpswn83DEc1RPlfRQ0HijJPcF
         SIkUWY1Jfm4NwHRwYFVKW2vhC8ChP8ElLNKhZloOyacHhW7E9aOmFKF0ihkSq+2seQmq
         6FH/nVUzVOp8e+BnMI27E1ffXG4nvEE0Jmup7gjtZNnDe/2IU91Fp1wgonTfld0iKy8L
         tvmA==
X-Forwarded-Encrypted: i=1; AL+hErGIujLJLmzOctQFEoeFCwvi563emrdmLreR19JvQjDmy1IbtF7TNud3d8Dj8VjNYmk0QYQV3kgIN7V4IiPk@vger.kernel.org
X-Gm-Message-State: AB4q+uGh4JLbs4XDfNRpBVheEnrt0RF3U/FZP+h+7MaHTGGF8pNsvqnS
	hiinreOrUsp2ncEmmR+EhqZ8vRQrqQfVZ1Hg8v+qb6hnTBel4ynntfTw7aJRXGcRsNk=
X-Gm-Gg: AZFdTZcLuWSitBE3MQhh0d4cwPi8C6UdKIXml5AG7HOzf3IzzZTAcPYjX9kokIlPBER
	xfNp7K29FgIDzxJJ/xu2jempuOHNdsDiHuxvBPDINhRqUx0rc0x4ZS5DlX5It/hMINQzoYQ2bQc
	kLlH0TvYx2MVjzEhKwDKnH7/GfohsCeA/cQzCvKXToCuX08B+FiqxFh8LISkzPWQVtCv1G8J2q3
	0a1f6t4zim8zZ1ZSNXe2SAwBYJ2hsEqgl0GlKmL2+CDJYAA5VyFnZUm1v1Q3YRwZ9npmluFgylC
	k9IIVFe8X1yrJkX/kaaOylHpJz2Cw/eI8hMD6tIURpYfJIuXS1+qqxh0qAVRL/iLaxsvK5N03AO
	D6b4/2m81C34ME2PiWsCGf6TsDFlhT36pnT/Rml0iEQYZtV774O60rbwdTjU7dWPQlduyjgi90O
	MlqnQlN1IwXc/tWHHmrz5weLdJ1H4WYmNQLRk5PbldVl8KKV33yPQ13sGAB4VJRSrRsrjKMqbyZ
	NTSzLjG23vSsIJmW1WF82ZtzFmEaDIxLehtCnB592F/nfJ5jCwH7RTUanBoploWBYUwRzJoyD/d
	QkveDHGRBuAloN8/yGrXcKBcIEY=
X-Received: by 2002:a05:6214:4b0c:b0:924:975d:52d0 with SMTP id 6a1803df08f44-9249fcca468mr196603066d6.11.1798156336707;
        Thu, 24 Dec 2026 15:52:16 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm139890546d6.9.2026.12.24.15.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:52:16 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] usb: typec: mux: ps883x: omit CONN_STATUS_1_DP_SINK_REQUESTED on DP Pin C/D/F
Date: Thu, 24 Dec 2026 18:52:10 -0500
Message-ID: <20261224235210.29073-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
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

ps883x_set() currently sets CONN_STATUS_1_DP_SINK_REQUESTED (BIT(1)) in
REG_USB_PORT_CONN_STATUS_1 (writing 0x87 instead of 0x85) for DisplayPort
Pin Assignments C, D, and F.

On a Dell XPS 13 9345 (Snapdragon X1E80100) connected over Type-C to a
Dell U2720QM 4K60 monitor in 4-lane DisplayPort Alt Mode, live hot-replug
consistently fails when 0x87 is written: DP AUX EDID reads fail, LTTPR
link training fails (-6/-104), disp_cc_mdss_dptx1_link_clk gets stuck
off (-16), and the monitor's internal USB hub disconnects in a loop
until the monitor is power-cycled.

Omitting CONN_STATUS_1_DP_SINK_REQUESTED (writing 0x85) resolves the
failure completely: cold boot and repeated live hot-replugs across both
cable orientations attach cleanly at 3840x2160 with zero DP AUX, LTTPR,
clock, or vblank errors.

Sending as an RFC because I do not have access to the Parade PS8830
datasheet to verify whether BIT(1) is a UFP_D/sink-direction flag that
should never be set for DFP_D hosts, or whether other PS8830 boards or
docks depend on it.

Fixes: 257a087c8b52 ("usb: typec: Add support for Parade PS8830 Type-C Retimer")
Assisted-by: LLM
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---

Notes:
    Tested on v7.4-rc5 on Dell XPS 13 9345 (X1E80100) with Dell U2720QM (4/4 clean 3840x2160 attaches across cold boot, same-orientation hot-replug, and 180-degree cable flips without monitor power-cycling; regmap 7-0008 verified at 0x03/0x85/0x00 and 0x01/0x85/0x00); build-tested on linux-next.

 drivers/usb/typec/mux/ps883x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 988c7a6b259e..e93be3ebd246 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -277,8 +277,7 @@ static int ps883x_set(struct ps883x_retimer *retimer, struct typec_retimer_state
 				cfg0 |= CONN_STATUS_0_USB_3_1_CONNECTED;
 				fallthrough;
 			case TYPEC_DP_STATE_C:
-				cfg1 |= CONN_STATUS_1_DP_SINK_REQUESTED |
-					CONN_STATUS_1_DP_PIN_ASSIGNMENT_C_D;
+				cfg1 |= CONN_STATUS_1_DP_PIN_ASSIGNMENT_C_D;
 				break;
 			default: /* MODE_E */
 				break;
-- 
2.56.1

