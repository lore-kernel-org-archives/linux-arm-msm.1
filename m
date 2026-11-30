Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073813;
	b=imsEyAI0G8RJqJKtFqwShaNMSC+/XuOCXEHXQYZC0Rbyx4nC9s0gKDewNc6ysuuJ1bEU
	 KBjFmaB0zBjH/VLmzUVJdKnD29m0akmbw0gXUJpkEbE7JwLKR5xA8FkKfnuX5nTJgZLP5
	 KiTajWS+/4WOEs27ikMEiRn+eE4GgvfWDqdv6xw9pPOlCK+yJ6A+xEJkZVrCsPu/o14vY
	 w0MY+0aXUQwhfi1qMazvrAWVC2mMbhd9TFtQGgOcgwN0USf/9K/cVWKpDcTCsz3ea91PU
	 VboBpd/5z+P8mNsG/2gD17Y1zbP1UzPKRw/IPt7JlT6jjR/WdK6EPuH6A4sWQ0eVCYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5z4Ablit6pC23zEnkKYSCYAF5WTDtAoAJVgPlJ6vnXE=;
	b=4LG+R3CHblRJ2zYXwwEngZPII/nVOAxvnoiOBNdgrpYBD6sHvivN028KD9RSTdcagCji
	 05lzUxSkjVDsZ4LFTcyzy1N0VdwrJhVwKGxwNHzvZc5xqonjr2p0usIKoZHvO07ulanuA
	 NG2g6hy9654Jb4+X++oDywoeWHXAnYdtFFD9uHfHy9K873f8c/K/Q3Fyz0W+REk5KmOJ/
	 GhIQ9hBYpI436HJtLgZ9majkqQoRsDpIHAsdC58HxIe5DJT9mXW0Rm8bHf1TiHbqgYgYB
	 cwq1fU/TsH8PurAEWMvdmASJqY4yfVNjcy8N2z1aLLgPtJSd0d/DH+VQ0T6vrbqmgMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RK3k6nts;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EgJoMB5G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA32606A333
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA32606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RK3k6nts;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EgJoMB5G
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDds486462
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5z4Ablit6pC
	23zEnkKYSCYAF5WTDtAoAJVgPlJ6vnXE=; b=RK3k6ntsvSXf9fX/NESMwBvUykv
	04NsIMoSqCL7dtZnQkQyiSmbDzNdKpFoPxjhcBfFhiFiLea6FrviULfxTlCjDkkv
	a+6bOvb1Hksc75Fwyx1A6a5j7/76FBNQRT+g5gG1PILfHxPbVl9cGTa7gUYtUTPk
	AAD1L6eF1CRVruIU/SoBzax54RualGCrkgfxw3ygdCuvl9RscPK1augTb+/5NIb4
	7DQixrIl+cAl/Fhc7SI2FSrtlz1f3zYeF56wj0pqky0uISux+IqK7AlSzAy6mVdx
	IG9cJ2RHTfezJfME5eHZ93LMq7bewSdKAPla5W4pNK07GbIpucLt7Gt/jjA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyjf4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:32 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f33438950so1791047185a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073812; x=1796678612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5z4Ablit6pC23zEnkKYSCYAF5WTDtAoAJVgPlJ6vnXE=;
        b=EgJoMB5GSrVoqAWVvNVGQhk73EoKJd2aA4ovVW/dEZRHFXSL7+WzHkPXk9bqPKbViU
         6s8zYn/ahQuUdrCIicazoq/YfHiMBCmAxxNAxq6aLFlpenBT0XdUVl6ls8fywFkFHZU8
         ZRnUBr7h+iWXo/H9XW+38uj1fz+F4hf5L9imuVS8rl7JTN4mf/znR9EwOU7dVRCYYUAr
         rRXCOYUrmVYVxe7tPz3XK+zBKbJx4GX05UOdeNNztccdS1zA4YaI9pn3IM8eeMrgkXiD
         xWhT1ctOS8TjThK/WxcSICw3rpvAlQgsP20Lo3E61xRKJQejFAeHvyKac9E4h9xLFxoL
         we3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073812; x=1796678612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5z4Ablit6pC23zEnkKYSCYAF5WTDtAoAJVgPlJ6vnXE=;
        b=Z8GiX+xNS9HIauNzq8kT4jN9o8DKgqVGMiAibJDjaBNv+dXGICIjyhUE6E4/Ca7KnJ
         6P6bZs/TQSP0jCqgtA/os84jVdkRSY0urEeNSFwuTFpZ2g2VE+BwgwdOzZie9n/MErS1
         5CeRm1nmbZq1iVyRbaieXlO7cQi/PFfYXVHY2aL+6i1nv315mE5mFXAcvjwdjChIaggv
         6wes2yOHI0cHPxmuBE3kt38kcr1BECHU4tW7OgoZ2hS3wlK3v2Fc/VYFUV4Cv1EgUxvS
         KoATU60oCBBYIvwS5Hy3sK6gBbGUniJIyKLJNFyv/vNgHxI3gOPXJeaNkfQW7XXU9VSX
         resQ==
X-Forwarded-Encrypted: i=1; AL+hErHmycdEcreZHsddhWFeEAdsjYOzq9qlkDmVXZmNbtyv5ifXYBA0V0byXvUM66el9FuML3FaBXeUpPpgyfSv@vger.kernel.org
X-Gm-Message-State: APuU4Z9B3UwlJ72gDEqcALAOIPqhhjYoUTMCwnPAOOicay5csohqp9RF
	scTRM3vBTbcXVkz4lBA4lQ+La4hVTWkaEQFo2pdmpntleS1vbQeSHTXHukmCfRseAV0drC58H1M
	78YQekm6PXM5r/ak7/LceIZyxwPbyiBsEQ13CMAoulqie/TlCZR+9YxsAhpwWZSIAQxqa
X-Gm-Gg: AZFdTZe1xEdgjRakwVgiEwf9rSgqYPafdkFJeMz45Sxl0Dwc2FUoxN2v0+rn4asuMWI
	owWbXTztAQ9PMTJXewt0phElYqgo6Z3Y7g2CcoXxmSEOcnHrYexkE5ZF8M95SxITcrep+ljtbJ+
	v/DeXCu6W68O9KuTUK2WPkqlZdYepigrUziY9PIRhGgTacy4UNQZ+MDolKi0d5FHLM9skWPlAZQ
	LCOkCzi3Uz7rUwxhP/KOlAAehheJRXp80s0wkapAT+SzzBXJkOMF3O00nEtOS99QSf7ldfnH6V6
	fmhzrl3f5e4VWxtVRiAXZA8hD4y1lCaO2MNptNrin6emBzYvq0ak1gp7bwUdMgmKT8a7u60YwZM
	/ZHW16oSqwM1R7ZRwSTN3Uf0FSPuUW/vRIc7RMPXP31g8vWWzMZboG2DXkV983YJb
X-Received: by 2002:a05:620a:46a9:b0:949:730b:53e9 with SMTP id af79cd13be357-949ba98d292mr6224024185a.31.1796073811621;
        Mon, 30 Nov 2026 13:23:31 -0800 (PST)
X-Received: by 2002:a05:620a:46a9:b0:949:730b:53e9 with SMTP id af79cd13be357-949ba98d292mr6224018685a.31.1796073811085;
        Mon, 30 Nov 2026 13:23:31 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:30 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 12/24] ASoC: qcom: audioreach: cache VI calibration results per speaker
Date: Mon, 30 Nov 2026 21:22:46 +0000
Message-ID: <20261130212258.7376-13-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX5O0Ha8jopaym
 pFznkDY3EISojhIbw0bSN3wLhINHd0Pw1bktOwb2w6QWBBQoRaVqhZVQBot6Q9T0CQTsNfsT7H4
 OCYsOjqBlf1HKg1AaBtV7WupUVm1/Z0qJxga/7Edel2U0ovp92wGrvtHWe98Eb4gENmczZhKUWk
 y3gFOg9IbuwW0JiIcG6NTiF5mv9c8OUUd1zOOEuzvTvaHnGYX+3kYXzp268/7KuNCWq9hjVEej3
 7CvPhA/8sXn0fma0g7dn53bj6CKbM6rQF1HB2ILYGZ36RtZ5F/+ByQFcEYYpgYlTaGAoIE6oep9
 FerFYgi2Wn+PReuY6X3QmXGAD1CPbkpt/ngkAQM03WfMSzVjLhS9BeYb+EAdJNQooUVNf+IsRFv
 YYYDuBE4MLpjCUPROun1FWogDHJrmm7Ry0cf5toxcghyMCVCHaUrhUf29Yn7YjM/WkUojOan+52
 utOuISy/0l3YxaSjptg==
X-Proofpoint-ORIG-GUID: kbRAsqc8-jF_3IS-9n4OpgljPLSkrudB
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0de954 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=9ZV4jQrK44SIZejVWmoA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8N/zn2IGEOQ3
 4cGEtHKa6TZdbQnC5mhSRDzAIiFFxXBjZ4kg2yml2DhLB3VLYtZaSNMJm7QOVrV3c/IUoYFuYdN
 34bV8EbRB8ny0gGpRiWXSzmIxo0QAOw=
X-Proofpoint-GUID: kbRAsqc8-jF_3IS-9n4OpgljPLSkrudB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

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
 sound/soc/qcom/qdsp6/audioreach.c | 134 +++++++++++++++++++++++++++++-
 1 file changed, 130 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index fbb9e3c4b84a..2b5c083b8ae5 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
 #include <sound/soc.h>
@@ -12,6 +13,25 @@
 #include "q6apm.h"
 #include "audioreach.h"
 
+enum sp_vi_cali_state {
+	SP_VI_CALI_IDLE,	/* Not calibrating */
+	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
+	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
+	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+};
+
+struct sp_vi_r0_result {
+	/* Set when a calibration run is armed, cleared when it ends */
+	bool armed;
+	enum sp_vi_cali_state state;
+	u32 num_ch;
+	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
+	u32 seen_states[MAX_SP_VI_SPEAKERS];
+};
+
+static struct sp_vi_r0_result sp_vi_r0;
+static DEFINE_MUTEX(sp_vi_r0_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1462,16 +1482,112 @@ static int audioreach_gain_set(struct q6apm_graph *graph,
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
+	if (!sp_vi_r0.armed)
+		return;
+
+	/* First event of this run: drop the previous result */
+	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states))) {
+		sp_vi_r0.state = SP_VI_CALI_RUNNING;
+		sp_vi_r0.num_ch = 0;
+		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
+	}
+
+	for (i = 0; i < num_ch; i++) {
+		u32 state = cali->cali_param[i].state;
 
-	/* Raised every frame; keep the per-event log at debug level */
-	for (i = 0; i < num_ch; i++)
-		dev_dbg(dev, "VI calibration channel %u: state %u\n",
-			i, cali->cali_param[i].state);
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
@@ -1511,6 +1627,14 @@ static int audioreach_register_events(struct q6apm_graph *graph,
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
@@ -1538,6 +1662,8 @@ static int audioreach_speaker_protection_vi(struct q6apm_graph *graph,
 		return -EINVAL;
 	}
 
+	audioreach_arm_vi_calibration();
+
 	rc = audioreach_register_events(graph, module);
 	if (rc)
 		return rc;
-- 
2.53.0

