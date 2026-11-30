Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025235;
	b=pADqkAwrj4AGo913Ms/QRCMkuHi3CWl+LcmEszo2/K9phs/5iw4+X5reJg57TawdiHqM
	 /R3FNWCoz+EDfbltWUBRgucOdR9UhJ4U4vrSmuiJBBr2fNM5F+8ytI7NNjstcBT7+XWe0
	 gLXvXBpixJlZ1T8/y6p3zHySjk7cxPJnECSHCmd3lR8FjdXWue7Vmexuz7KnInd0F8Tc7
	 KE2EMAzmWsb2BBW7BNxovy7MVJWDDqvzkM4bhk2+JsTUXu+u/6+Hi+2lu0xSzb3kdbcIK
	 O1UzSlnS6jkDOo4HaO1UcVotUsg3dBZcZvbZIZgYA/MVKQKdE0HtfCSXfIw/KtQCwrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025235;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cdXqh7/u7KNrxTyhTjJo4MSm30iaT4TYV+ZnHOSBPfI=;
	b=K0bGx0hzt8yZvRjp/yDKYI1s5BkkOk5o2DYgCBkae4dABMI69elvgkbD66MaDW/R99cj
	 OVxkeq/ZOMdKxua0GzGrDI+XaraxA1Ct+zX59TRXhLgD7FkdVH/N7uLF/eP4uK6Y/I/H6
	 IzC0NAGYEIo7UC/J9/Q7GU7YfZgJQhxPW36xn73iAHQIo3lekoKppVbxV+Q776J5SFxwW
	 DJO2qNtpxI2OfdfffqSjpnUx2yhOlqbcKx7fTh0TnHdep8I4Ed/q8aMSL9nQHie1vkl8J
	 0y8Pp+U8K0tyJRaQz+6oiLUiVu6IkEIqvNb+AeG7ywoQHBXfaSSeIo5nTmVyxFeSJTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dpq4D97v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aytgav0O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE54606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE54606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dpq4D97v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aytgav0O
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GLkW2653317
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:53:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=cdXqh7/u7KN
	rxTyhTjJo4MSm30iaT4TYV+ZnHOSBPfI=; b=Dpq4D97vPVC/kv2FPEC3muMEVQ3
	VK/jwbituWj/SbjhaXpmbIeLgE211rNxh9+lJWUKUwkao2SK+kzjjcWS3UvflTUK
	E5DWD+nLjMsBxfFVrVmV0aLF0z6cIPmQJOUksmo2su//VYJFm6Fcx9aRS8GGZsuN
	xWB12oYsePyAoCxfV++0gvgd0UZjztijJvYnwomVWOc+NvbB7yIdB7NDVkoxQTpe
	GFnpa1A+6G6FQes0um8VPiYzkrpWOqhQRgNRt05O01yMLnziJWF6bgzJogOINcK4
	4TXVkNGKjcijYrwqNsIlPdvtucCLALKqC4y4MqiS+3KkTt0Bmy2gxTQGF5Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnenjhe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:53:54 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3854627c1c8so13222720eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796025233; x=1796630033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdXqh7/u7KNrxTyhTjJo4MSm30iaT4TYV+ZnHOSBPfI=;
        b=aytgav0OVugxOaoP1M8WiLQp8Jmu46KACxTytBy9VTVgbjkPj8bl9EMDEgl+weFsyw
         ut/1OnR/rTjE1Tti63jO7OqpHlBvLPs5rWk2dYIUkOn6r+cIPJZxpVjvee2BD9tKUizb
         EFSOK/B9E4Pvu7dNs7MiLyRzshVEfDzSqdzMggXs6rt6Yg18ItmH+djs40xozDml+dtT
         tX4ANTOCVYRUu/QyvBUc65DDYglZJZ9GCP4jP2pHAkNtRaAM7dR43mhIy+v3luauWrTf
         3HWmOGC8nAJnLfe9j2yzNUf6oci7EXa2oNGQ7OYhmxBPpASfhtpMbqV5nNKszZsix5D3
         QwNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025233; x=1796630033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cdXqh7/u7KNrxTyhTjJo4MSm30iaT4TYV+ZnHOSBPfI=;
        b=1wBAbbgp+8BdvU/NfmaHESGXxSC+4HTKue44aa5dThvV1FtVmbx5NykZHyRymSFTvL
         c4l4dRR4pWuyIo1Hmi8cs1Kfb0jx9hp0ENHtJa52EqJOqE2r8+6Lx0ZE1YOxTr088Sw6
         NfAybyrqyWcnNm5fCCSO3zbA6FIf7SQCQ8r7x54W79Ut/656mqW9OJz38emc7CRiuO9M
         kQhBLq1U4ywblqj+E21hgSBiHw24eKIxyhS3hP1E7BX/diDu9CADGTmaRn029RCRuG4B
         yL/XtrGRBubhqNaBJKDcBdNt81VvTDuiXiRJwoxUrfVI4yMZWCvlNIyOkI7HbKf2nmK9
         +CWg==
X-Forwarded-Encrypted: i=1; AL+hErFteH98Cno4nGgV6AwP/J3wy44rH4RkRS0DIjcrssboS3VXbUSjIjMVl58COpvZ/7i6l7ErQ/0W7ahGbs62@vger.kernel.org
X-Gm-Message-State: APuU4Z/Aaoact8IoTd7JRRfEpaJl3nGTJzARIpKoei+6xIC2WHnz/Ljk
	ZYpA0lodetzwHHMUAoHEaQMa7601RjLpO4J4FgsVOxyRS6BczeXmWbK9YbNQhLnKcubFZ8Nc4tK
	HPpiLTn8YlS6g6EmGue8CdPY266cgSyz0d7p8FAQOGt2pW6NsM5hBACLtHiBcp2L3nLCb
X-Gm-Gg: AZFdTZcnD5dpFs78rinEKklXkRz+ny/9GCL4PMMzaC+5b52dxHjVkCuH3BBQ/SN13gu
	30xCp1H8Wu4wjuLcRkqH91z0/xbaoAsK9ra7vJNGWxdaEbEhvfIOM84tXBllogguCYCFuKi8nMo
	IwQAoVpUvXeipU0U8WrRK5G6Hg9NTlD8M8VwffWBhkXtgz+dOdQmo63FzufFoLrrjrGOL0W1u4w
	qNJExOyfwodikS+/qKC1EsW1aami5g271wMrS/xAfN+dRhEtFCDVaV4TyykLAExR7pGG/Cg1BYY
	nWlCkOK9QCoJGEO6c47g6h0S5gU6fYiN9bVwbhHWP0unUqQAg2GExFkDu4sufOICv9rFZ7AL08X
	DgF0d/qEfey5DZGnOlOKlCwZG90AIYrGf99cky4IkME7kRQz0IIFW29nNRLe7DQ7Vj2epDPkgAz
	Jzijp+usiyAnAKTwoURfpGaEHpLQknQv7I
X-Received: by 2002:a05:7300:8807:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3856ff5bb62mr33282468eec.28.1796025233360;
        Sun, 29 Nov 2026 23:53:53 -0800 (PST)
X-Received: by 2002:a05:7300:8807:b0:369:5583:bf4c with SMTP id 5a478bee46e88-3856ff5bb62mr33282438eec.28.1796025232805;
        Sun, 29 Nov 2026 23:53:52 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm19865156eec.4.2026.11.29.23.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:53:52 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 2/3] ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after a DSP restart
Date: Mon, 30 Nov 2026 15:53:32 +0800
Message-ID: <20261130075333.43354-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: -ATpBDXY3rpFvSUM5zN8M6V6XrMi_yyU
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d2b92 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=ZRQYKWXtZuY-NXeCwRUA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX4UqvmTfhffZe
 kGVoWmFYxc1EGNngslknR981D2paDdcLV6HaUMnhMEjCPEKcvRfDI8OfENHh0PGugkhukT2S/ta
 WaUqr93jZ0MCtsQVbeYr+s87Tzpky/Fi1LCLPUpP8OJ2NEX0mnIm182Y7JyzZnAhuBensYRdauZ
 0LMp7IISztTTry5bf6yk9i1UMdBdirruszKgcshyaZbEJDKw3h70j0niRLkqLnG/f2XbwzEHO6L
 ToDLHRZwXGPtp4t0T34x7nzQ7I4/3K8l5Nl546Wsi1KVTH7xh+pCeqpiVlM7Zp7G/5m6HDLFAGP
 9PhoJOSovK1p5wgM/LvB/K1t4k1RG67QSrgKOtb/uI5KLyDKPUwlqw+0+J0IyHik1vVHu/KcNo+
 RQoOcpzPyhp6Lsm966MTYBdIa83rNMcGc5lVNeZnwS1/c/rF0WuhM4jwi6xZ3CPUtAwXtvivgTl
 bUa4XOdjff3phwye8Sw==
X-Proofpoint-GUID: -ATpBDXY3rpFvSUM5zN8M6V6XrMi_yyU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMSBTYWx0ZWRfX/raEEZoCRZ6d
 I7p6ZwsZVnG6zCDWxNZantTA2DN9YbANte+CL9aobsG/FBs04rxtSgSyFm/iqJKocvuNOtveeUg
 gKSAlPGSZ9qbzfAnROCea7Eua//zZtc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300031

The DSP forgets all clock requests and votes when it stops. A consumer
that still holds a clock prepared across a DSP restart then holds a
clock that the DSP no longer provides, and its later unprepare releases
a request the DSP never saw.

Track which clocks are prepared, and add q6dsp_clock_dsp_down() and
q6dsp_clock_dsp_up() for the DSP service driver to call when the DSP
goes away and comes back. dsp_down() marks the prepared clocks as lost.
dsp_up() requests them again at their current rate, or votes for them
again. Unpreparing a lost clock skips the release, since the DSP holds
nothing for it.

Fold the prepare/unprepare ops of rate and vote clocks into one pair,
so both kinds share the request/release helpers used by the restore
path. A mutex serializes prepare/unprepare against dsp_down/up.

This patch does not change behaviour on its own: no driver calls the
new functions yet.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 147 ++++++++++++++++++----
 sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h |   2 +
 2 files changed, 123 insertions(+), 26 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
index c3628f90fdb2..0fa4be64489b 100644
--- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
+++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/device.h>
 #include <linux/platform_device.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/slab.h>
 #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
@@ -22,6 +23,10 @@ struct q6dsp_clk {
 	int attributes;
 	int rate;
 	uint32_t handle;
+	bool vote;
+	bool prepared;
+	/* Still prepared, but dropped by the DSP when it stopped */
+	bool lost;
 	struct clk_hw hw;
 };
 
@@ -29,17 +34,45 @@ struct q6dsp_clk {
 
 struct q6dsp_cc {
 	struct device *dev;
+	/* Serializes clock requests against DSP down/up */
+	struct mutex lock;
 	struct q6dsp_clk *clks[Q6DSP_MAX_CLK_ID];
 	const struct q6dsp_clk_desc *desc;
 };
 
+static int q6dsp_clk_request(struct q6dsp_cc *cc, struct q6dsp_clk *clk)
+{
+	if (clk->vote)
+		return cc->desc->lpass_vote_clk(clk->dev, clk->q6dsp_clk_id,
+						clk_hw_get_name(&clk->hw),
+						&clk->handle);
+
+	return cc->desc->lpass_set_clk(clk->dev, clk->q6dsp_clk_id, clk->attributes,
+				       Q6DSP_LPASS_CLK_ROOT_DEFAULT, clk->rate);
+}
+
+static void q6dsp_clk_release(struct q6dsp_cc *cc, struct q6dsp_clk *clk)
+{
+	if (clk->vote)
+		cc->desc->lpass_unvote_clk(clk->dev, clk->q6dsp_clk_id, clk->handle);
+	else
+		cc->desc->lpass_set_clk(clk->dev, clk->q6dsp_clk_id, clk->attributes,
+					Q6DSP_LPASS_CLK_ROOT_DEFAULT, 0);
+}
+
 static int clk_q6dsp_prepare(struct clk_hw *hw)
 {
 	struct q6dsp_clk *clk = to_q6dsp_clk(hw);
 	struct q6dsp_cc *cc = dev_get_drvdata(clk->dev);
+	int ret;
 
-	return cc->desc->lpass_set_clk(clk->dev, clk->q6dsp_clk_id, clk->attributes,
-				     Q6DSP_LPASS_CLK_ROOT_DEFAULT, clk->rate);
+	guard(mutex)(&cc->lock);
+
+	ret = q6dsp_clk_request(cc, clk);
+	if (!ret)
+		clk->prepared = true;
+
+	return ret;
 }
 
 static void clk_q6dsp_unprepare(struct clk_hw *hw)
@@ -47,8 +80,14 @@ static void clk_q6dsp_unprepare(struct clk_hw *hw)
 	struct q6dsp_clk *clk = to_q6dsp_clk(hw);
 	struct q6dsp_cc *cc = dev_get_drvdata(clk->dev);
 
-	cc->desc->lpass_set_clk(clk->dev, clk->q6dsp_clk_id, clk->attributes,
-			      Q6DSP_LPASS_CLK_ROOT_DEFAULT, 0);
+	guard(mutex)(&cc->lock);
+
+	/* A lost clock is not held by the DSP, so there is nothing to release */
+	if (!clk->lost)
+		q6dsp_clk_release(cc, clk);
+
+	clk->prepared = false;
+	clk->lost = false;
 }
 
 static int clk_q6dsp_set_rate(struct clk_hw *hw, unsigned long rate,
@@ -83,26 +122,9 @@ static const struct clk_ops clk_q6dsp_ops = {
 	.recalc_rate	= clk_q6dsp_recalc_rate,
 };
 
-static int clk_vote_q6dsp_block(struct clk_hw *hw)
-{
-	struct q6dsp_clk *clk = to_q6dsp_clk(hw);
-	struct q6dsp_cc *cc = dev_get_drvdata(clk->dev);
-
-	return cc->desc->lpass_vote_clk(clk->dev, clk->q6dsp_clk_id,
-				  clk_hw_get_name(&clk->hw), &clk->handle);
-}
-
-static void clk_unvote_q6dsp_block(struct clk_hw *hw)
-{
-	struct q6dsp_clk *clk = to_q6dsp_clk(hw);
-	struct q6dsp_cc *cc = dev_get_drvdata(clk->dev);
-
-	cc->desc->lpass_unvote_clk(clk->dev, clk->q6dsp_clk_id, clk->handle);
-}
-
 static const struct clk_ops clk_vote_q6dsp_ops = {
-	.prepare	= clk_vote_q6dsp_block,
-	.unprepare	= clk_unvote_q6dsp_block,
+	.prepare	= clk_q6dsp_prepare,
+	.unprepare	= clk_q6dsp_unprepare,
 };
 
 
@@ -146,6 +168,10 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
 	cc->dev = dev;
 	q6dsp_clks = desc->clks;
 
+	ret = devm_mutex_init(dev, &cc->lock);
+	if (ret)
+		return ret;
+
 	/*
 	 * The clk ops look up cc through the driver data, so set it before
 	 * any of the clocks can be prepared.
@@ -166,12 +192,13 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
 		clk->dev = dev;
 		clk->q6dsp_clk_id = q6dsp_clks[i].q6dsp_clk_id;
 		clk->rate = q6dsp_clks[i].rate;
+		clk->vote = !clk->rate;
 		clk->hw.init = &init;
 
-		if (clk->rate)
-			init.ops = &clk_q6dsp_ops;
-		else
+		if (clk->vote)
 			init.ops = &clk_vote_q6dsp_ops;
+		else
+			init.ops = &clk_q6dsp_ops;
 
 		cc->clks[id] = clk;
 
@@ -183,3 +210,71 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
 	return devm_of_clk_add_hw_provider(dev, q6dsp_of_clk_hw_get, cc);
 }
 EXPORT_SYMBOL_GPL(q6dsp_clock_dev_probe);
+
+/**
+ * q6dsp_clock_dsp_down() - Mark the clocks dropped by a stopped DSP
+ * @dev: clock controller device
+ *
+ * The DSP forgets all clock requests when it stops. Remember the clocks that
+ * consumers still hold prepared, so q6dsp_clock_dsp_up() can request them
+ * again once the DSP is back.
+ */
+void q6dsp_clock_dsp_down(struct device *dev)
+{
+	struct q6dsp_cc *cc;
+	int i;
+
+	guard(device)(dev);
+
+	cc = dev_get_drvdata(dev);
+	if (!cc)
+		return;
+
+	guard(mutex)(&cc->lock);
+
+	for (i = 0; i < Q6DSP_MAX_CLK_ID; i++) {
+		struct q6dsp_clk *clk = cc->clks[i];
+
+		if (clk && clk->prepared)
+			clk->lost = true;
+	}
+}
+EXPORT_SYMBOL_GPL(q6dsp_clock_dsp_down);
+
+/**
+ * q6dsp_clock_dsp_up() - Restore the clocks dropped by a stopped DSP
+ * @dev: clock controller device
+ *
+ * Request again, at their current rate, the clocks that were still prepared
+ * when the DSP stopped.
+ */
+void q6dsp_clock_dsp_up(struct device *dev)
+{
+	struct q6dsp_cc *cc;
+	int i, ret;
+
+	guard(device)(dev);
+
+	cc = dev_get_drvdata(dev);
+	if (!cc)
+		return;
+
+	guard(mutex)(&cc->lock);
+
+	for (i = 0; i < Q6DSP_MAX_CLK_ID; i++) {
+		struct q6dsp_clk *clk = cc->clks[i];
+
+		if (!clk || !clk->lost)
+			continue;
+
+		ret = q6dsp_clk_request(cc, clk);
+		if (ret) {
+			dev_err(dev, "Failed to restore %s: %d\n",
+				clk_hw_get_name(&clk->hw), ret);
+			continue;
+		}
+
+		clk->lost = false;
+	}
+}
+EXPORT_SYMBOL_GPL(q6dsp_clock_dsp_up);
diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h
index 3770d81f2bd6..e4655a0b77c6 100644
--- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h
+++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h
@@ -26,5 +26,7 @@ struct q6dsp_clk_desc {
 };
 
 int q6dsp_clock_dev_probe(struct platform_device *pdev);
+void q6dsp_clock_dsp_down(struct device *dev);
+void q6dsp_clock_dsp_up(struct device *dev);
 
 #endif  /* __Q6DSP_AUDIO_CLOCKS_H__ */
-- 
2.43.0

