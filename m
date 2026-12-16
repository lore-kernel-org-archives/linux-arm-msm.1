Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408245;
	b=tTJSnuF4K5R+CM17Ta0xuJjnwaQTFVIE/tRpazl9gGcTBjRxF0Arf3cbb2m93Q+BEnOL
	 GaJx57ZNi8pikVRhvufl9jrB8Fn/ck/V8+eja1VOltRsFoW0EY6x5tAy+GZpzv2yQ5tC5
	 Tic7nwtBPsKUFtMnwVLou4PbLoKJQrgiFzIgNMq8xkZI8B6S+5XJPcRnRt6Emuy/MrouJ
	 +zSiMIr9dXP+SXYBrTmJyLhSgopQCvLa58/gz/ShniOIJd0i1BoNXWUnkJIcxotayzkGw
	 dapLi5dCOl6/FRf1Ysy99oBOTGYRHXBwwSwIRqu07EZFqSR408g/8U6LJ/+Ce3TxKmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408245;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gOMBzyzE98DhTdFQn9pGnLTdg2xzI+Uir4mJA4sHes4=;
	b=y1tLpoDnNmhvv9HWeczrYwEGdEdeXOMaGG+ttlTY/Iaa59OZP+4UbweoYfZbNtYrHZpn
	 nAhHfprTulDNTnCEOFwVWHw5WTElgxSScs9IDeMi4k43Jr0QJfRM7z+wl/MnPDc/8bbWx
	 zOiwaOq7bWmGgV5rI1D3QSp5y/Vv5HCRc1PEbyiqzHzSyZ3vJSpu145XCV6+C6tKhWE1J
	 yRMLHey6vyu5GSkt94g0yD8VDzYVlGcy8OZs8tmnyLd4sJ0CZQiFZHPIpUGPLKLsQpNUm
	 oX0rNPflENEcQUafbJO3KBAxMNA2Nun0XWzPAXBwIQbSP1kt9iTADt3iwGzf8d5NuyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPzwpB7o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ODD6u9UV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B30606A682
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B30606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPzwpB7o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ODD6u9UV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7mBql977902
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gOMBzyzE98D
	hTdFQn9pGnLTdg2xzI+Uir4mJA4sHes4=; b=XPzwpB7o5scWuM30nFd8f2Y+RJt
	9XX9u9DeUCQHGlWEQL8vsDjFf8+kI2QTbsTZnMKWzm1s07vaQYexcBRNjeaP9Jx2
	HW/dnwSdahfebuL1ubYserVn7sfK2VN+xp4MuFxrYm8+5Tgw+Vl1GaJlfWehZ1/E
	aoqLxszRBZ4kAhj0E05THiNfvmz+8Ru4Sx6+Hxa8tkjQ4OW/BL2/3ZcoGB4gcgRY
	a78qUqgzRGj0fx1/FiVw/XxpEnxhQHLv0JrYJjbtvFTNP3pwYV9sPrxnGCRdVQ4B
	RXHu4rcbBIJ9LUGcWiOZmmmZfORa2EnFqF8ZyHlEjzJTVLBfrQ7aNym1q9A==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn52hq6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:04 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2c415bb8fso152738137.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408243; x=1798013043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gOMBzyzE98DhTdFQn9pGnLTdg2xzI+Uir4mJA4sHes4=;
        b=ODD6u9UVDl81DIz5AcpWIUNw2SHQyAJkI0o2EzALw2z0SVcqsyQ4D7fBsOhm0yipBl
         8WLTQBstvhuL/Ioo6JsJ9sTyOwUeGLzmWbUe6jBW0qemZhrUz8wjg/rF/1dw32TgGMc5
         pft+NrzZ5CW78cPz7BB30rvqI3bDK/eXApeZ3fRKCQme0UpsPWRvUUMAShlV0k67bFaZ
         8bCLebO1pLEEZ4y9iJBDljPYgPEU/MLrmxWdzIaCtGjnWGPVPZf3hBx/KDA6jTiWlv6B
         ESDrKVoJPcrWe4RpKw48SGaVGj0/srsED+Bwy1CY0vXuB4euOy4SvynlPMrkUYL/K4PM
         SBpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408243; x=1798013043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gOMBzyzE98DhTdFQn9pGnLTdg2xzI+Uir4mJA4sHes4=;
        b=X8lD+VR7OzVaONHLTUzB63HRK9zNqTdsjX8fspVYQnFF21oDjWckcwpQfzdPPG/XXI
         dkwazgi5NWt6cXNQVbU/O8+dojGB/GISK7KLsD2IOpcwu/1RKdSzWTH2RMLLgZqKf4iY
         Rz0WQ67dNjVgarLKn40EG4RGwhHJyXNx1DaMBqAb5PU2na6no45Prr8Zf8pHhXUwFDjf
         GffY9+jKP2zFFMOqlW47NWdQGJigBM/hwZkja9uwGPjDOZxSbFTwAiIvDFPjwMOv+e5o
         RAoPV3qcnTSsH40DvsBEk2ewjM/re0NwRHGE7ktApXsJMwQlYDZsHagK0j/l0GE8ruNb
         o6mw==
X-Forwarded-Encrypted: i=1; AL+hErH+xX7u7RZhER+aUqeTHnFnglvtXoBOOJCHVCDtyUz7U1nN+rI65bjm7jW9KRQL9xHGJTt7W5ylLZaN3TgQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGn5Sa0QeGAYqfq/2D08ZXWtFZiR8QH0lg3etC8JTrdskY7FQcF
	P/cJAEAP9scvxAwns7gEBRVgc3ptuR5NBKM/R8qcgKzPpa7Up+s2Y9yfJ+dvZ0tcW/ajUfbQz1H
	KxKm7KuYhO6Eh7fssy64vHx/s8ECIyYbUXR+GMylqvP2TcYxkECI5j4NuYHdt7scjGvEl
X-Gm-Gg: AZFdTZdPyRIcOJGjUbJE9SZVYW5YWrhN+WTnHc1thXMNanIYB9FmcboDUYI5b3gk1Bm
	jHwfYP1szhcbB9eIREiroMOtvrBJ1Zwi3PLZEkZA/e3Z5NtjDNe6mb5yd/ipV1UqT0DEFYr4GoT
	i7GKUp1a+YtdxR6HmLVGawxue423yGAjBdNJU3ABjCHA0o6kX0WxU5C4SEWGSSNEUK5syI6O1Jj
	dAvUhV86Uqzt4s7ewLXjjRF/uFxy7T2mb6jUTa7Fk18urvWV4sGhMaMjvyDTyuqheFNohl2LPfE
	ibzg5Z1PEtPyvUKXxJYxLEBXe77rmXDekAaGhyeNFTVJsyvIJbthNrq9yP9VhnCR/vTTo75UUpL
	hOqej/uAo17ysf2qetc0xpXawLE1sqqFEg+Lx+PAiXxrWpq+HfyHYSj/1Hj98SOC8Xhlk/HzZZ8
	o=
X-Received: by 2002:a67:e257:0:b0:7cc:9d82:ae17 with SMTP id ada2fe7eead31-7dbd02f2e99mr719515137.11.1797408243054;
        Wed, 16 Dec 2026 00:04:03 -0800 (PST)
X-Received: by 2002:a67:e257:0:b0:7cc:9d82:ae17 with SMTP id ada2fe7eead31-7dbd02f2e99mr719499137.11.1797408242591;
        Wed, 16 Dec 2026 00:04:02 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:01 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 13/25] ASoC: qcom: audioreach: cache VI calibration results per speaker
Date: Wed, 16 Dec 2026 08:03:11 +0000
Message-ID: <20261216080323.19893-14-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: xLlSLpLMXyh83J84KFk3hJBqnjpprBHT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX5xnBnGZ17VcN
 3uj+5PV0txdYmUx6Uc4vPiA5hs4gypwPtwCWqqkB0RstOzeusbJyVUeRzBLrz7NzKCZ4IEZ2Hsf
 4YksvB5BFFnsjairfKCkfpscAMCp1nk=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b2245f4 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=9ZV4jQrK44SIZejVWmoA:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX352ReYxvw4E9
 fOrQeYE+4sLhy9U7r2i1hpAvKEzO6LVop8uPPZtmXXglDT7ej9r7x+UUy5xKHzKnk4VsLl7WRft
 2zTcdqsut1XxcLTjfAjlU8oKNVCAvGGmZ4Z0CacDlzvyNJ2k2DR/3QQwP4RnNmmQp7YQvkcwzGu
 LTdyoYDRMBwZuI99yrixfK7x2jY+IRW2FTZlV1k/9rIMlbxIfUF3/8Xu9mBWor9ckqroR1aO1Ab
 WnYTmPHbnaKxQjbcp3RVrqC89GTCMR7Wke0WA/q9Xijwm6TFZUj7DjLDdoloi3skaXZ0dc8E872
 2sTDXQH49KqDs2uRPfVM3UAA37OWG1iPi282MEIVHp7cn0Kd6fZ/cJ1pg3iC2m3q44VoC8opIrQ
 43k2vibufQqBIXijLD1eTkdEUAk72NAfSUE0/jjoG9y1KYPhGSn/ZRmsXb3tPzxXbURj/DL1cFc
 W6ZlpTjknkzn3jf4e0A==
X-Proofpoint-ORIG-GUID: xLlSLpLMXyh83J84KFk3hJBqnjpprBHT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The VI module reports EVENT_ID_VI_PER_SPKR_CALIBRATION every frame for
the whole run, which lets the earlier simple handler flood the log and
drop the measured resistance.

Keep a per-speaker cache (R0 and seen-states bitmap) protected by a
mutex, log each state once per speaker, and record the measured R0
once every speaker has reached a terminal state. Log R0 for a
successful speaker at info level and for a failed one as out of range.

The cache carries an explicit "armed" flag that is set at the start
of each configure of the VI module. The first event of a run clears
the previous result, so a graph prepared and stopped before the DSP
reports -- for example a sound server probing the PCM after a
calibration -- does not wipe a successful result. Turn the
pre-existing state names into an sp_vi_cali_state_name() helper and
add a Q24 formatter for the log output.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 140 +++++++++++++++++++++++++++++-
 1 file changed, 136 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index b7a5b1625e66..c132610a8391 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
 #include <sound/soc.h>
@@ -12,6 +13,27 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+enum sp_vi_cali_state {
+	SP_VI_CALI_IDLE,	/* Not calibrating */
+	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
+	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
+	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+	SP_VI_CALI_ABORTED,	/* Graph stopped before the run finished */
+};
+
+struct sp_vi_r0_result {
+	/* Set when a calibration run is armed, cleared when it ends */
+	bool armed;
+	enum sp_vi_cali_state state;
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	u32 seen_states[MAX_SP_VI_SPEAKERS];
+	u32 last_state[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0_result sp_vi_r0;
+static DEFINE_MUTEX(sp_vi_r0_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1444,16 +1466,116 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
 	return q6apm_send_cmd_sync(graph->apm, pkt, 0);
 }
 
+static bool sp_vi_cali_state_is_failure(u32 state)
+{
+	return state == VI_CALIBRATION_STATE_FAILED ||
+	       state == VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT;
+}
+
+static bool sp_vi_cali_state_is_terminal(u32 state)
+{
+	return state == VI_CALIBRATION_STATE_SUCCESS ||
+	       sp_vi_cali_state_is_failure(state);
+}
+
+#define SP_VI_CALI_UNKNOWN_STATE_BIT	(VI_CALIBRATION_STATE_LOW_VI + 1)
+
+static const char *sp_vi_cali_state_name(u32 state)
+{
+	static const char * const names[] = {
+		[VI_CALIBRATION_STATE_INCORRECT_OP_MODE] = "not in calibration mode",
+		[VI_CALIBRATION_STATE_INACTIVE]		= "inactive",
+		[VI_CALIBRATION_STATE_WARMUP]		= "warming up",
+		[VI_CALIBRATION_STATE_INPROGRESS]	= "in progress",
+		[VI_CALIBRATION_STATE_SUCCESS]		= "success",
+		[VI_CALIBRATION_STATE_FAILED]		= "failed, R0/T0 out of range",
+		[VI_CALIBRATION_STATE_WAIT_FOR_VI]	= "waiting for V/I",
+		[VI_CALIBRATION_STATE_VI_WAIT_TIMED_OUT] = "failed, timed out waiting for V/I",
+		[VI_CALIBRATION_STATE_LOW_VI]		= "V/I level too low",
+	};
+
+	if (state >= ARRAY_SIZE(names) || !names[state])
+		return "unknown";
+
+	return names[state];
+}
+
+static int sp_vi_q24_to_int_frac(s32 val, int *frac)
+{
+	*frac = (int)(((s64)(val & 0xffffff) * 1000) >> 24);
+
+	return val >> 24;
+}
+
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
 {
+	bool decisive = true;
+	bool success = true;
 	unsigned int i;
+	u32 bit;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	/* A zero-channel event has no per-speaker payload to advance the run */
+	if (!num_ch)
+		return;
+
+	if (!sp_vi_r0.armed)
+		return;
+
+	/* First event of this run: drop the previous result */
+	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states))) {
+		sp_vi_r0.state = SP_VI_CALI_RUNNING;
+		sp_vi_r0.num_ch = 0;
+		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
+	}
 
-	/* Raised every frame; keep the per-event log at debug level */
-	for (i = 0; i < num_ch; i++)
-		dev_dbg(dev, "VI calibration channel %u: state %u\n",
-			i, cali->cali_param[i].state);
+	for (i = 0; i < num_ch; i++) {
+		u32 state = cali->cali_param[i].state;
+
+		if (sp_vi_cali_state_is_failure(state))
+			success = false;
+		else if (!sp_vi_cali_state_is_terminal(state))
+			decisive = false;
+
+		bit = BIT(min_t(u32, state, SP_VI_CALI_UNKNOWN_STATE_BIT));
+		if (!(sp_vi_r0.seen_states[i] & bit)) {
+			sp_vi_r0.seen_states[i] |= bit;
+			dev_info(dev, "VI calibration channel %u: %s\n",
+				 i, sp_vi_cali_state_name(state));
+		}
+	}
+
+	if (!decisive)
+		return;
+
+	sp_vi_r0.armed = false;
+	sp_vi_r0.state = success ? SP_VI_CALI_SUCCESS : SP_VI_CALI_FAILED;
+	sp_vi_r0.num_ch = num_ch;
+
+	for (i = 0; i < num_ch; i++) {
+		int r0_int, r0_frac;
+
+		if (cali->cali_param[i].state == VI_CALIBRATION_STATE_FAILED) {
+			r0_int = sp_vi_q24_to_int_frac(cali->cali_param[i].r0_cali_q24,
+						       &r0_frac);
+			dev_warn(dev, "VI calibration channel %u: R0 %d.%03d ohms out of range\n",
+				 i, r0_int, r0_frac);
+			continue;
+		}
+		if (sp_vi_cali_state_is_failure(cali->cali_param[i].state))
+			continue;
+
+		sp_vi_r0.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+
+		r0_int = sp_vi_q24_to_int_frac(sp_vi_r0.r0_cali_q24[i], &r0_frac);
+		dev_info(dev, "VI calibration channel %u: R0 %d.%03d ohms (Q24 %d)\n",
+			 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
+	}
+
+	dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
 }
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
@@ -1493,6 +1615,14 @@ static int audioreach_register_events(struct q6apm_graph *graph,
 	return rc;
 }
 
+static void audioreach_arm_vi_calibration(void)
+{
+	guard(mutex)(&sp_vi_r0_lock);
+
+	sp_vi_r0.armed = true;
+	memset(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states));
+}
+
 static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 					    const struct audioreach_module *module,
 					    const struct audioreach_module_config *mcfg)
@@ -1520,6 +1650,8 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
+	audioreach_arm_vi_calibration();
+
 	rc = audioreach_register_events(graph, module);
 	if (rc)
 		return rc;
-- 
2.53.0

