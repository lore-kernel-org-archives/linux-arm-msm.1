Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073827;
	b=0SPEn2/e9wED/PAwca9KsTWr8n7zgKhbpoHVxN6gducYZ7R3XdbOEhhEveVRgQ+DCog+
	 PBT2/TIJhBdPLBh2MKIfUyn3ANJu2LjFNFS0guxRggXH70E3LjX7zI3R9fzt3efkwJi5T
	 Qd2DqbEx6Xb+EtdgvpO5FVOM7LhA8ETq5MMEhW1y3rGn4Aw/1tv8owWHBIZ7PTWe+VHd8
	 T916J1wdgr0Ufu5ETtnYHkjiorbyfl1DLiC+9PR8Xg46YHct/btGwf7KChpE9Z2niqqZ7
	 yVnvPgV40xTCHCNv6th1fyjGoSrihNA2E24G1Z18XhXGLlkrhpc7ELO77doUVcOjaeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DPSuZBKEHsBttV+8gV20FedpN+Hq/mAwMV4aFDPfRZ4=;
	b=oAAugzCUDFL3B80vyf0DiBg+TCYJOQXqAABqJsy9YA9ogJBmdCaiYGLEJEls6wD8x8Fq
	 xuYRDbpItYnoXKIGOQvc9lfWMAD7FlYuXzngAsGrpsQ0MTxCW2P0ABtF5BeXu/t9EhI1+
	 cX35g/Bk1F5kOvOQRHZw3DVrImakcEFnIFdF+EIHEwej0goH1/UefOK2LQmd+JQGz8nHZ
	 0Tsdz3gs477KJ2Yy34sEF0X5LrRE/IRlAzT+A8gPVLyl06oOKNBX9zPkQjTWKTtBozJ61
	 RxA9PKMm8LZEmy03YteIa1+MJFW/e74IsYfj6ZBgtyEpg9Dp6b9WQOd613PYDAZtsXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kEBWxSdv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WF3LLB6s;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DAB606A69E
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9DAB606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kEBWxSdv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WF3LLB6s
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQEK92820238
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=DPSuZBKEHsB
	ttV+8gV20FedpN+Hq/mAwMV4aFDPfRZ4=; b=kEBWxSdv+J6vdSO2P2KvMRNXY8z
	d9DNbt2EHfDbVa74VRTyH+0YfPkDfTPnaYSr96Ds2kdUGcXdwtfP7KPepquOTmnz
	ImSHLMpM6PFcu2+/LCawP2a/xYPEVB9ApR2H1uW0eO7kUGsj4dTapnZ1KIlM7Yql
	jB0MpZcW76Tg670XumJKxUG9cdkNqMhA9mWPzbyvgxE0zh+Dhgl7utg7dVCxMdh0
	IFwQ3k1+IKnzsuLC9tEN+T9sbSeyTdmYo7jGMuYFf7Q4U+XP+ACLICzdSDi/h0ab
	OBbLY3JPjiCuRYaD1T9AJpdY/K5IkE5ba2+y+BREzl4QLwC+KDNUQpHL+iQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dtpq7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:46 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a1db3cd3cso527847585a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073825; x=1796678625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DPSuZBKEHsBttV+8gV20FedpN+Hq/mAwMV4aFDPfRZ4=;
        b=WF3LLB6s5CYgA42wEUL0cQKs2J5xlxhXD+o3zlcgooqcE7E0Q8MJMnHFOey5mpWWkN
         g5UHdnvVyjIeTKusYhPKxcIKLrjUWdhoA1NR8C6LN1tWWAtaL2FA+5gfpshRATAt5wJa
         LqkR54hkwmpD6gGkumMFwIfLjOyxmBY1bhHPq37SqZOCVH5I8w7DGnajCxgDWR+ik9FW
         KjTL02tEgQKYR0yLOBOdIpDbVo0NLN6WQF2qc6t66tzOg00lBae4qK4WO3pgByLmKL/F
         xOg/RDlTUG99pRs/kAsfwAbLthN7NR6S3bFMhYCEEFEBxubfB378Ur5m5VZ0c++5lN/b
         LB+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073825; x=1796678625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DPSuZBKEHsBttV+8gV20FedpN+Hq/mAwMV4aFDPfRZ4=;
        b=VRJbcEoAR/kppsinUfsZjhfMUekMHD6wZ6OEFM/N6NNfR+ZPvSzGWMAsFHhF32NBS1
         4WAt3Ww6RnHNtyYX0B/cqF6yQO9/a1mqkGulE5F6ZIVy9XGDff4+nPiH5yjRWNOOdKRB
         4zR1LKtQoEsNQHnj/MahwoSJ12JuxN41tBYyGQW+xSpM3jws+oK9CUCEx2KxCSn5XoFh
         02gYO2KhsifYYdK5ySPu5QcgkkhL+WLaV35HM9+xLvMQYiiJL3COlBNYcYvXRi2Yu2RU
         Ru7TNcOtT0Ftp6kDKt/amtPfRUy81Uyw2OaoysZ1Lfz0eOabD1wMKLg4wFZiQ3410NtV
         T/Rg==
X-Forwarded-Encrypted: i=1; AL+hErGnUR4bx37oEm1kuBuFOKqgyQhyn0SYIFH3olm5L/KoDA0CwSViZM/beI+6zD4wAVyhWOmil7PGqlYDqzro@vger.kernel.org
X-Gm-Message-State: APuU4Z+iLZKU+IQabUGhfz1KThLRsgU58KyMPo+Ac9wQXdEKLjN9A1wR
	9gOdF9AyYix40LHap/TVRiX4mar907NSAKJm+DLHa0eKzoP1gKgcjgy87k9nG2u4iRcixRvYckP
	PTLPAvBHaX8ZK/8KQkPPPeqbpn22fR/RwveudvevNUEZhmNCpVeWDWTn8sBQBw/+nsiHi
X-Gm-Gg: AZFdTZfpNLJagvuO1fFTyOYbQ70FdA5CQHQ3Tx+L04FKlTWKiUiy01C8WQ7OCWPAgC5
	AE0zcqt5RyHkQw0l9IkFX5x9CORq3gCrFjJryCyHqJnES+dZ5uiY4I85szCbJM1g7bDvQok0jDz
	Uw7bNb2Cnan4fA7bkTn4UsZDQ6VgUoxyDOfnnt5wobjWEJbtsoVAdDkB4RzaRrHDNvV/X3//hu4
	NApQ/m/ENoxlWvXN8+OMdayvH0zBQSplk4pvpYqI2coZ6EtoAXewvuvCroNukaIpGEmR5DgnWCA
	Uzf678E6ndb7ZeS9/FJ6kXdkCRi1Ms+BBegB96y8AMwKPFgJ0PmK6nk0ES8GYhoge/H4L3PMyhT
	fWrK8EpVo8LqztJTm7ttQNGeYK1JQ7RgLfl/YPPGY5k9exQ8DgdbtPxL3pEDS8myK
X-Received: by 2002:a05:620a:4551:b0:93e:94f2:ada5 with SMTP id af79cd13be357-949ba965b93mr6195350385a.25.1796073825124;
        Mon, 30 Nov 2026 13:23:45 -0800 (PST)
X-Received: by 2002:a05:620a:4551:b0:93e:94f2:ada5 with SMTP id af79cd13be357-949ba965b93mr6195347285a.25.1796073824633;
        Mon, 30 Nov 2026 13:23:44 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:43 -0800 (PST)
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
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 19/24] ASoC: qcom: audioreach: add speaker protection calibration state control
Date: Mon, 30 Nov 2026 21:22:53 +0000
Message-ID: <20261130212258.7376-20-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: XWqLNLt2UIxiBLH0qFESJeh6Nnf7kkkl
X-Proofpoint-GUID: XWqLNLt2UIxiBLH0qFESJeh6Nnf7kkkl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX4ake2gn2aYAK
 SiDH+ROoN71Ue6pAm/CFi34MoEs6jpL0gwF2qcsFqbUADPlUZNxKVFy5O1CiHIzTnAarTPMtIEI
 SMJYlomE1aSr6opeHSFUJRTS7dd2FbEH3GU9+A0lf9AszPMNUNkOBRddL9ZLlSNLSU3nwabcZ87
 VxJD2Pt1uavigJF0sw+lEWvMBbyNKL4GvrShKDe4l7J9CkM3nX0xjmLAhfuiUUxwOViymT0aGYC
 LJR3K3RTSL0U0OUU38SUJSvH1Murr+6D/C/jVrcqZM0u4yGLFdxzUk92BczzBNs05ft5LfXcqr+
 6hluf8pArNm9Zy7eVgzv1ubeiRfx1/7M/2JGedH12qTLf3QvkhzzG69R2k13+Vnf2sUQms3JxAY
 vpJLXhXNl8yAj0k4vj65kKiW6AQ4VeUwK0hhoeAXY4mZ0O5Wo08R26ecSrilbNHud5C4VrWmOpN
 FyfoMYhkPcn0ToYlFNg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8f7ffmbeDXqT
 rYEzWy4r6hX93LNeQzEGP+u6p8gAhuu/Pmq6nKmL46RX7QNmtXSTQixzh9s6On4moD8Z50tUOm5
 CW77dLn39zT9LX1JaVtg0L3rf9bunpw=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0de962 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=w_sgUqFDBmVKUPfu87UA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

Add a read-only "Speaker Protection Calibration State" control with
each speaker's last calibration state, so userspace can follow a run.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 60 +++++++++++++++++++++++++++++
 sound/soc/qcom/qdsp6/audioreach.h |  2 +
 sound/soc/qcom/qdsp6/q6apm.c      | 15 +++++++-
 sound/soc/qcom/qdsp6/topology.c   | 63 +++++++++++++++++++++++++++++++
 4 files changed, 139 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 789f9fc3c979..0a6c881f5cd4 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -23,6 +23,7 @@ enum sp_vi_cali_state {
 	SP_VI_CALI_RUNNING,	/* Events arriving, none decisive yet */
 	SP_VI_CALI_FAILED,	/* Run finished, no usable R0 */
 	SP_VI_CALI_SUCCESS,	/* Run finished, @r0_cali_q24 valid */
+	SP_VI_CALI_ABORTED,	/* Graph stopped before the run finished */
 };
 
 struct sp_vi_r0_result {
@@ -32,6 +33,8 @@ struct sp_vi_r0_result {
 	u32 num_ch;
 	s32 r0_cali_q24[MAX_SP_VI_SPEAKERS];
 	u32 seen_states[MAX_SP_VI_SPEAKERS];
+	/* Last calibration state per speaker (enum vi_calibration_state) */
+	u32 last_state[MAX_SP_VI_SPEAKERS];
 };
 
 static struct sp_vi_r0_result sp_vi_r0;
@@ -1658,6 +1661,21 @@ int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
 }
 EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_t0);
 
+/* Latest calibration state per speaker, 0 before any event */
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count)
+{
+	unsigned int i;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	count = min(count, MAX_SP_VI_SPEAKERS);
+	for (i = 0; i < count; i++)
+		vals[i] = sp_vi_r0.last_state[i];
+
+	return count;
+}
+EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_cal_state);
+
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
 {
 	struct sp_vi_r0t0_cfg new = {};
@@ -1744,6 +1762,8 @@ void audioreach_vi_calibration_event(struct device *dev,
 	for (i = 0; i < num_ch; i++) {
 		u32 state = cali->cali_param[i].state;
 
+		sp_vi_r0.last_state[i] = state;
+
 		if (sp_vi_cali_state_is_failure(state))
 			success = false;
 		else if (!sp_vi_cali_state_is_terminal(state))
@@ -1806,6 +1826,46 @@ void audioreach_vi_calibration_event(struct device *dev,
 	audioreach_sp_finish_calibration();
 }
 
+/* A run cut short never reports a final state, close it out */
+void audioreach_vi_calibration_abort(struct device *dev)
+{
+	unsigned int i;
+
+	guard(mutex)(&sp_vi_r0_lock);
+
+	if (!sp_vi_r0.armed)
+		return;
+
+	sp_vi_r0.armed = false;
+
+	/* The DSP never reported on this run: keep the previous result */
+	if (!memchr_inv(sp_vi_r0.seen_states, 0, sizeof(sp_vi_r0.seen_states)))
+		return;
+
+	sp_vi_r0.state = SP_VI_CALI_ABORTED;
+
+	for (i = 0; i < MAX_SP_VI_SPEAKERS; i++) {
+		u32 state = sp_vi_r0.last_state[i];
+
+		/* Slot never reported: not part of this run */
+		if (!sp_vi_r0.seen_states[i])
+			continue;
+
+		if (sp_vi_cali_state_is_terminal(state))
+			continue;
+
+		dev_info(dev, "VI calibration channel %u: aborted while %s\n",
+			 i, sp_vi_cali_state_name(state));
+		sp_vi_r0.last_state[i] = VI_CALIBRATION_STATE_INACTIVE;
+	}
+
+	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+
+	/* Edge-triggered: the mode auto-returns to Normal on abort too. */
+	audioreach_sp_finish_calibration();
+}
+EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
+
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
 					 const struct audioreach_module *module)
 {
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index fb3f2f61e2b1..4db93c7f8829 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -1141,10 +1141,12 @@ int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int
 int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
 				       unsigned int num);
 int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_get_sp_vi_cal_state(long *vals, unsigned int count);
 int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
+void audioreach_vi_calibration_abort(struct device *dev);
 int audioreach_compr_set_param(struct q6apm_graph *graph,
 			       const struct audioreach_module_config *mcfg);
 int audioreach_setup_push_pull(struct q6apm_graph *graph, phys_addr_t bphys,
diff --git a/sound/soc/qcom/qdsp6/q6apm.c b/sound/soc/qcom/qdsp6/q6apm.c
index c410e2f6e6a3..35daf763287c 100644
--- a/sound/soc/qcom/qdsp6/q6apm.c
+++ b/sound/soc/qcom/qdsp6/q6apm.c
@@ -815,10 +815,19 @@ struct q6apm_graph *q6apm_graph_open(struct device *dev, q6apm_cb cb,
 }
 EXPORT_SYMBOL_GPL(q6apm_graph_open);
 
+static void q6apm_graph_abort_vi_calibration(struct q6apm_graph *graph)
+{
+	if (q6apm_find_module_by_mid(graph, MODULE_ID_SPEAKER_PROTECTION_VI))
+		audioreach_vi_calibration_abort(graph->dev);
+}
+
 int q6apm_graph_close(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
 
+	/* Covers a graph closed without ever being started, e.g. on prepare failure */
+	q6apm_graph_abort_vi_calibration(graph);
+
 	graph->ar_graph = NULL;
 	kref_put(&ar_graph->refcount, q6apm_put_audioreach_graph);
 	gpr_free_port(graph->port);
@@ -854,6 +863,7 @@ EXPORT_SYMBOL_GPL(q6apm_graph_start);
 int q6apm_graph_stop(struct q6apm_graph *graph)
 {
 	struct audioreach_graph *ar_graph = graph->ar_graph;
+	int ret;
 
 	if (ar_graph->start_count == 0)
 		return 0;
@@ -861,7 +871,10 @@ int q6apm_graph_stop(struct q6apm_graph *graph)
 	if (--ar_graph->start_count > 0)
 		return 0;
 
-	return audioreach_graph_mgmt_cmd(ar_graph, APM_CMD_GRAPH_STOP);
+	ret = audioreach_graph_mgmt_cmd(ar_graph, APM_CMD_GRAPH_STOP);
+	q6apm_graph_abort_vi_calibration(graph);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(q6apm_graph_stop);
 
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index 0e28c68c735d..a19efbb889a8 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1548,6 +1548,45 @@ static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
 	return 0;
 }
 
+static int audioreach_get_sp_cal_state(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_cal_state(ucontrol->value.integer.value,
+				       MAX_SP_VI_SPEAKERS);
+
+	return 0;
+}
+
+static int audioreach_info_sp_calibrate(struct snd_kcontrol *kcontrol,
+					struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_BOOLEAN;
+	uinfo->count = 1;
+	uinfo->value.integer.min = 0;
+	uinfo->value.integer.max = 1;
+
+	return 0;
+}
+
+static int audioreach_get_sp_calibrate(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	/* Trigger reads back as 0 so alsactl restore of a stored value is
+	 * a no-op; writing 1 arms a single calibration run.
+	 */
+	ucontrol->value.integer.value[0] = 0;
+	return 0;
+}
+
+static int audioreach_put_sp_calibrate(struct snd_kcontrol *kcontrol,
+				       struct snd_ctl_elem_value *ucontrol)
+{
+	if (!ucontrol->value.integer.value[0])
+		return 0;
+
+	return audioreach_trigger_sp_calibration() ? : 1;
+}
+
 static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 	{
 		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
@@ -1557,6 +1596,30 @@ static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
 		.info	= audioreach_info_sp_t0,
 		.get	= audioreach_get_sp_t0,
 	},
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibration State",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		/* Last calibration state per speaker (enum vi_calibration_state) */
+		.info	= audioreach_info_sp_t0,
+		.get	= audioreach_get_sp_cal_state,
+	},
+	{
+		/*
+		 * Write-only edge trigger.  Writing 1 arms a calibration run
+		 * for the next (or current) WSA playback graph; the mode
+		 * returns to Normal on its own once the DSP reports terminal
+		 * state, on graph abort, or on the watchdog timeout.
+		 */
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection Calibrate",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READWRITE |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_calibrate,
+		.get	= audioreach_get_sp_calibrate,
+		.put	= audioreach_put_sp_calibrate,
+	},
 };
 
 /* Kept apart from the topology SP controls, so FEs have them without it */
-- 
2.53.0

