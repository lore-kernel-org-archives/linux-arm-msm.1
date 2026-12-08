Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755394;
	b=fRPQ0q9TerZswXb+KjjbfI33X2nGsDsRhv6i14ny+AYchS9DgKP7Qk+KWFh0wW+aa8gg
	 +roWGK59GgC4d8nvCySlslAhvwM6smvUAsgm8d4WFJ2EZbhkRUv44Fhy7rq3pSCEHDuD0
	 1wXadVWBtTe5jYiosk87DqfR55Y+CSmohOabN6IKPjLOEVNLW2/IzdHDjUJYAJ89t5POn
	 FPGnAP76tN2qN+3UMRuvae98rIQaic0Meym39I2s3GwkUbH8tgGsN9mgJ5WWMuhMwu2Wx
	 NGGVPN5t93vZYMGoB919Xh4/DJD9uADIckpNPFJCtfyEI3PlCKid8k0eV1PWBwZvDAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dxArxLWUBa0JoKatWnitt1+PuV6WlKBvWIJx95qS0o0=;
	b=JN6jMviIcKPdNsd9Z1LB1i0Sm+hp8PF6MaSFleUPf8MNlzTWhOq3CWG+LrFsY3vlRDKY
	 C2Y5s/KraMEJnZffCviD8tc2aZysi3ra3hm8oH7Oz8mRXZZd9lmvBYi1ya3vb5Dz465vO
	 c5ynJasBazG4uA0ds+TVJJBDFY9Zo3Bch+QyEBMObWktFOaSP9ZbJVo63SlGSEUswBu23
	 HkKTg9boIVRTErTtSWn9LzmUiNSK5OdGGw4+Njs5KeJ2UDmMVtx/7Sd5cpRruMI7hcla7
	 vP0ZvB/k5VpWqpmE44Mp5StuqzkN3oYZMqqaDtm+oKmp1nEx1noVykLNhsst/Q87YEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUhbovxx;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93304606A69B
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 18:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93304606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUhbovxx
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so140060f8f.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755393; x=1797360193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dxArxLWUBa0JoKatWnitt1+PuV6WlKBvWIJx95qS0o0=;
        b=xUhbovxxGUaxG7eUyUUM4FEpCOLCKJG0pyXt1MQoKdrGJuiVYt+hZGxTK+kUI/RTqv
         dowMBWhusN8kwOQ+g3BMjH7wjUGk+IPao0aooLztYp1lS+Wbf7vIMPYExLks0BpBWsZr
         epKx42XQZXkOjP/FDYnbAMcWYq4skay6zB/m/IMHw4E7NxO2zbQKQlojpKID0KGs5ktt
         2ejelv11cK7i2djl4rJksv4IY0cCHHPx/974VH2syqWlbsjwYUAoh9nK2i4KTUp04qR2
         rEhprrN+hbyNt1rQkcjZjnOqfkpy6bHhHRm4EtubcqBiVua4x5/32Ksv9lfS25pMLPtb
         i1UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755393; x=1797360193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dxArxLWUBa0JoKatWnitt1+PuV6WlKBvWIJx95qS0o0=;
        b=skuRfbZ6KIktl/xyfPUzWCenY+Ri62qxNr0+QhWWNuvsy7QaqKHU+P419qzsM5Ok+K
         EyeQl9iU0uoKsEsz6aFyL8zEcoyLW+7idJqxgG/glehXgMOvaKDKPhGk+gjnQeg229hv
         dpw02sxR3PUgQRuNBPSVk/0KmRkIFHtgzNJk8zroJ81RpSthdRVxlVyqrA3Un30UnTIU
         a41Mnrw3I1Qj7JNTg2JndtVSPb4C2SPPhyt4PmydEhUxwzIVm1nHU1dWgiUMEn6l2u3s
         f2v2irbfUm3tcofQ7JbAdhW4rcHc0658UUfbchQoJAe+vvef8/M0E8BQ6ME+wmxEwXPv
         Yhqw==
X-Forwarded-Encrypted: i=1; AL+hErFG2WHBcL1EPHPUO2jzJJ2HFoR3YgQke4RF1pp+OWfZrnP3YF+Db5hWQscUhtgkasF5NTfb53Nvg4ukMGzq@vger.kernel.org
X-Gm-Message-State: AB4q+uG1MFgUvnsOtLNCGBwNRgEzaMW8CzracneqpR9cTSJl10pFsonN
	iOqIWClAkj7Rhia20faqwSCZ3Fshntxw8nbPftVqiq5xi0nhq8cHB32V
X-Gm-Gg: AZFdTZd/RXU2/K5174wvcFW7Tp0zjEsb1GF3inp/JqnNob1B1TwUyu74gw3YVdiiJvv
	NVBT4GbF5fnPlrfn/7CDRes3t7VWr/fVAHQYeW8l0vWa3yoWCBKiT/N4fcMsEPWaSkciLsMHpoA
	kira8KVTEWtwbTcebbqnkb3o7UG7LKSrkzWqxH2nddfF/tTJnIxJZu8xIBjSRBnYAYuK/Qz0GuC
	Ha/lNOrau1oePzzkBwikf1vNWI6mwMnQrbHBzZgRIM2MBh4KrEAF4ZjEnIBvUqflwhMEQoZRBUt
	BOy8ztQ5YYtLn8rAqcaIUcyTVp3poxi+RHND9RbmkTA08yUvZNre0STI3nO4NUUl8yBmle3Huzx
	LBlbeHIanuqW4yCdTXQdqh2qM/8ucTIaCOvyBnNrzpyk9AJdhuYq/+HkWG7DfV4uOGqiq2+ueAA
	bvKHoHmlX5UskFIcgrHeBzjrlbZeZoyFy1uaVv5xmUsGAlaMDtijGNCDWnNe/ElbCGG7CqxknNW
	/uu0PKKaAWdpQmMZ1sVrbFL7nqOL0OpEgNPDvNzgtAEnKXig7Hb2W6iGrKCBbLf4x7SD+NZ0Mas
	h3H7Y1c4UA+PmqPWm4jqwFX6/23/cUumdS0A9e04vEhvrBmrE3Ru9sUU4269eetSGHToQX9anJS
	vPnasi6HA3sOYFCGvSiJFt1NzzrzRmMyfMUGeTFdNkc0=
X-Received: by 2002:a05:6000:25c4:b0:48d:f464:6989 with SMTP id ffacd0b85a97d-4e047fedd24mr537288f8f.27.1796755392817;
        Tue, 08 Dec 2026 10:43:12 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:12 -0800 (PST)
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
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/7] media: iris: send V4L2_EVENT_EOS only at the end of a drain
Date: Tue,  8 Dec 2026 18:42:48 +0000
Message-ID: <20261208184253.3579777-3-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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

The driver queues V4L2_EVENT_EOS with every capture buffer that carries
V4L2_BUF_FLAG_LAST, also with the one that closes a source change (for
instance the one the firmware signals again after a flush). Nothing has
reached its end there: decoding resumes with V4L2_DEC_CMD_START.

Clients that take the event as the end of the stream stop right after a
seek: FFmpeg's v4l2m2m decoders return AVERROR_EOF, mpv reports 'video EOF
reached' 13 ms after the seek and Firefox jumps to the end of the video.

Send the event only when a drain is in progress.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org # 6.15
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_buffer.c | 4 +++-
 drivers/media/platform/qcom/iris/iris_vb2.c    | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_buffer.c b/drivers/media/platform/qcom/iris/iris_buffer.c
index eb8de60c1177..c1b0384e740b 100644
--- a/drivers/media/platform/qcom/iris/iris_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_buffer.c
@@ -916,7 +916,9 @@ int iris_vb2_buffer_done(struct iris_inst *inst, struct iris_buffer *buf)
 		if (!v4l2_m2m_has_stopped(m2m_ctx)) {
 			const struct v4l2_event ev = { .type = V4L2_EVENT_EOS };
 
-			v4l2_event_queue_fh(&inst->fh, &ev);
+			/* only a drain ends the stream, a source change does not */
+			if (inst->sub_state & IRIS_INST_SUB_DRAIN)
+				v4l2_event_queue_fh(&inst->fh, &ev);
 			v4l2_m2m_mark_stopped(m2m_ctx);
 		}
 		inst->last_buffer_dequeued = true;
diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index f3be4cd35ad9..0b0ffb666878 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -325,7 +325,9 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 			vb2_set_plane_payload(vb2, 0, 0);
 			v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_DONE);
 			if (!v4l2_m2m_has_stopped(m2m_ctx)) {
-				v4l2_event_queue_fh(&inst->fh, &eos);
+				/* only a drain ends the stream */
+				if (inst->sub_state & IRIS_INST_SUB_DRAIN)
+					v4l2_event_queue_fh(&inst->fh, &eos);
 				v4l2_m2m_mark_stopped(m2m_ctx);
 			}
 			inst->last_buffer_dequeued = true;
-- 
2.43.0

