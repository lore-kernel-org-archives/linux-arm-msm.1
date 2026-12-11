Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986486;
	b=ljRXnhQYHxPhOxZzSSwCQ9wi7KZBkBUveIoKBVMPGDsy1Pg+4IsBcAdOnWEO99cA66Vl
	 ++wvITQM5VWmlqc5nHlDKgnkvv4h4kqu6LphrGObnv+yR7EtIyinstvVaa9H2KNyjFFRu
	 nZfhJTMj/MZZmWnl8rPMzxX2LAnkx7hyz7vMfQH8WGSPjgFc1ttocJs5gxqwret2/AxiR
	 UZrpWDcmYDtShLGUoFJaq7W8TPx4Ns06R1p/moUKupdgCsPYeS0me3I+2JAxkRVCy+d7G
	 s2ie8mL1YO8zpg5zbDxzoZZ7ZSXC7hrL/y7hWa9+qxOxX4YwT9VRJJ1Pne3VJCwd/xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986486;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
	b=zbifj6FYJBdaVPXOImFuu8XXxZUicaoo10jv859ZBmtVZ9fucNUWNTrmSQNWjICaBuAe
	 zJBI990YWEeCBMKpE9THbFyO6nwNpEClLT7lLTYxn4nrvQxfYslxinBLYPHzz1vDSqoNh
	 RKG0CQ95jp9Hd/FZUaqccpmBmyXhyX3Tc9Hma6yeyIiTo0pu9kkJYm3DjJcAtRfRhJK+D
	 d34wFdQo6SFs/331031/y6hblscIjp7EU8GY4ACnombZD9z+9PggdaN6eL0sE3HkuWX5a
	 /UUz+uvWbi4uG+ydcKEwHmscFMjs74fBZsLC4NXpNnFVMsmY6ZXlYtvnEi81RC4KpWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljV7gIyF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMub8WYt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB3C606A33C
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB3C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljV7gIyF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMub8WYt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pB0m074129
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=; b=ljV7gIyFh7go2JqT
	fOYsXWt2bsoLKO+n4cYYbA1Y/s4Nr86MbILAWXO3l3njaPrQnKHmfbiAB71VQ8eM
	dP2ul9Zn6KGVNKZN6NGLu4Bo1TRh+lko3EcOfZh1dNgs6Qmhwq5Dy0KM2jpm9Tpc
	4DoTwKwXnU1sKmKakQ+kYpE2LX8cKWAuOnbZkwP2aPJX9hpQSESDRJN23uBeJLRz
	hHC1vOU8iabDV9L2baddHtF5dI0G49g79oIKUvy6L+KGC+STu3k0UAofjMLH6DIa
	Lya/qOxnzDEjvIi8xJbqY/S2JD5qQ+pjm9nzZyz7NdsNeZrdopRqt0SE+1aRhdPi
	jXTHFA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91042-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:44 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso769521a91.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986484; x=1797591284; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=aMub8WYtUH7Mgj/Pmhxu10iHyoYzFp7XsQqSHvQNvCUp4RYR5TcdH9lqrwnMJq6gri
         2jHmL+I6UBwAp/50j06aXsJq+mlweYCmsQQpycbrFx+nF8aCNm2l9CVXpNo6Zm/oN62k
         pQyDm1R9YZyHjk1v4fUQlH9V2xZMYZI2LetCjJasU1cD9PsP7OgaqyouotU2U13ohege
         23E79cWp4AcFNbqJ8joH6qTY7g1AbX15l0UZ5zkuMbJqXH6E9OLtNu/JC33ZV6dpJcuI
         xGgxARDU4RRVIDaIX2OThgn+oMVOhm9wT/+T64XjMu2HnHIhV4z91SrqdeifV4MciVYq
         7jaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986484; x=1797591284;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=uxTcpWSDjO1OOWpbdEia+3EgmuNWMX7olcM/WCy7fUr9y7XgYRIM7JUrS/YUIjsFul
         sYdZXXpE1Yjg1hdlRqHuzVPsrnmK5ftUjxmiyRKH0ysmcdejLPQqpQf5iPpFpW79wQo+
         iMqzVR6Mx5dckX2bwjWEt+XuZo3Bj05QxVFVoIEiSpC0fVLdUpvSTVy4F5EyxaUVEZyh
         OjiT7rT6r6tEO11FImqAOnxjxWpPIzw/Y7VRS2VO7mfaHo8uzo7ggJGHRonBVBgNY3M8
         EvVQTIout5/Go3PWrUORmZ63ABZXzdM4xZAYcYjWBbLVL5Tk4w0ivbwY+uyqYk8niZBu
         dNsA==
X-Forwarded-Encrypted: i=1; AL+hErGcfT7wfRNWLbVcRS5pDu3+wIAAzncKhoAWsbTmG9ZsbMImDWl/FBsrz2LbJVgzdLhDJJ9vWe8Sal74AgBA@vger.kernel.org
X-Gm-Message-State: AB4q+uHYqaamCfXPzWZuESsjYlKpmE3BzuhRRKyi3+xhpW24YcnWL4Os
	lWsdIYUTminQEbidL1pIph+hahTNUwgp8XfPgDS15g18Fw3YU9AuBmfCn2tBLpp3Kwmcaq3jSWP
	JWQTl7oBwI99OoXjvn5W4bGHs7TeJTIW51/bikpQ4vmeDcDD9ur36BNa6t1kqyO6WLXD7
X-Gm-Gg: AZFdTZefn9cgNFpWfoJsfdKht0JTjpjd08Oe+vlTRMIb2VfDsvM2BXCvIrgR48x1dFd
	1NXoPEmcBhgniT9KFibVZ6jxaajga1Ig2WH2LCjX+vVl1SbkLglhQdhEzPz+jpmOiBrxC/VbyqQ
	n70MVEuiTsdlBR2/XJ47eqS7FBE3Dg7dJuEagSXkbC74z5T/xsQSsfU205Z4WzHSs3pO+04MnbW
	SZGYg+m2UlI5l0UoVuPuE4me4tWGPZXL0Xz+l/yAS+U33AYkhBUHVdG8GKT9ZlWBx2T9w6dcQ5n
	aLDS1o9SzRyohe7NOCH5C54o475aTczOFs5+HeKj6buxEDLNQvmzyB+Z1DFi1GquhbEwVoO6Pc6
	QELEL9/q6MyxeybdU7RXLOlsXGdUEdePsBCons98BQNEFJw/UNI6B0e42hniru6tgYVV5prVyGi
	A=
X-Received: by 2002:a17:90b:2681:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b8ba810f43mr1849040a91.18.1796986483928;
        Fri, 11 Dec 2026 02:54:43 -0800 (PST)
X-Received: by 2002:a17:90b:2681:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b8ba810f43mr1849028a91.18.1796986483493;
        Fri, 11 Dec 2026 02:54:43 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:43 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:49 +0530
Subject: [PATCH v5 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=2859;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=gtsGUoS6D+p7iTLeYP8bYkfdrmRXnzW6DorfdZshJHQ=;
 b=j3qpfY8NvCPMnu+C9c5hUrzZ7lcEKbWprRYaImHlsPePTdwp9veSsBlndFPq1EyT4sp/XfPon
 sv92h5SFb7iBNDMixWAcxY+F0BHMOeAluIGMrUlmZ7WcrfgQmBuuhlC
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXx8nMIumAI7Oj
 vrECZ9QzUo7TtcddcfLomCbwYTwiNZdV0OypG4jUuq0ASMesG8RI/T78eBnkq+fbk3d9irMV6aV
 orIOiAkUALXDsfxJc5XLARxyZcII1oo=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bd674 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: 0xPyuD8cFFjevpleutHgl2kKK7O27bMZ
X-Proofpoint-ORIG-GUID: 0xPyuD8cFFjevpleutHgl2kKK7O27bMZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX5wVz/HSuKOda
 wxf/HKCaVTH/6pPDdsYKxNneI8vRhcVLT+YQRFIIY/kP5ZCDCcl1t0tpfFdG0ekANDUNynsW8Dz
 oYSz/wvZOQMjYlk1gGAoTQRuBPuwYhn1Gi5dkLbQApUayytJe/akn/KcIQj46e2ZiXHJp/6Ry1a
 ttfkoTwMzlKbQeMPBI/ha88NHhZP+7VnODsw/0btNCgaBp//nfm9Ef8psHtc86dsbN00WeSKNZe
 mQ33KH6gvZrm4Tv47A6ouS6kuLHG7lpb/fL1SoGpxKvu4xKPri3dvU0flcd4L70DMQ+kDE2kFuO
 SsA5lL2XG6MS+paz+TnsHNc84g3Wx1uvVJeQ18zGL+UGVGNm9OZdq6Gv9aiho+nrKjcGaLtmlhJ
 NEV2i7KMO10slnHrq6ZX+YbPltFQ7mmhtoE7d0IyTqRw6STd5lYXyao0nqkGDKEhtIup5hrNphO
 fQB41rrNSlh6B2VisMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

Add INTF_9 and INTF_10 support in the DPU interrupt tables for newer
MDSS revisions used by Nord.

This adds:
- INTF_9 and INTF_10 to enum dpu_intf
- matching MDP_INTF9_INTR and MDP_INTF10_INTR enum entries
- interrupt register mappings in dpu_intr_set_7xxx and dpu_intr_set_13xx

The dpu_hw_intr_reg enum keeps MDP_INTFn_INTR entries contiguous (0..10),
which matches how MDP_INTFn_INTR(intf) derives the index.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
 3 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
index 5b7cd5241f45..c9c297ca080c 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
@@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
 		MDP_INTF_REV_7xxx_INTR_EN(8),
 		MDP_INTF_REV_7xxx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(9),
+		MDP_INTF_REV_7xxx_INTR_EN(9),
+		MDP_INTF_REV_7xxx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(10),
+		MDP_INTF_REV_7xxx_INTR_EN(10),
+		MDP_INTF_REV_7xxx_INTR_STATUS(10)
+	},
 };
 
 /*
@@ -282,6 +292,16 @@ static const struct dpu_intr_reg dpu_intr_set_13xx[] = {
 		MDP_INTF_REV_13xx_INTR_EN(8),
 		MDP_INTF_REV_13xx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_13xx_INTR_CLEAR(9),
+		MDP_INTF_REV_13xx_INTR_EN(9),
+		MDP_INTF_REV_13xx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_13xx_INTR_CLEAR(10),
+		MDP_INTF_REV_13xx_INTR_EN(10),
+		MDP_INTF_REV_13xx_INTR_STATUS(10)
+	},
 };
 
 #define DPU_IRQ_MASK(irq_idx)	(BIT(DPU_IRQ_BIT(irq_idx)))
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
index 142358a105c5..7b8a04f8d209 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
@@ -27,6 +27,8 @@ enum dpu_hw_intr_reg {
 	MDP_INTF6_INTR,
 	MDP_INTF7_INTR,
 	MDP_INTF8_INTR,
+	MDP_INTF9_INTR,
+	MDP_INTF10_INTR,
 	MDP_INTF1_TEAR_INTR,
 	MDP_INTF2_TEAR_INTR,
 	MDP_AD4_0_INTR,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
index 0e65bf5ddc4a..7eccb4d2c65e 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
@@ -226,6 +226,8 @@ enum dpu_intf {
 	INTF_6,
 	INTF_7,
 	INTF_8,
+	INTF_9,
+	INTF_10,
 	INTF_MAX
 };
 

-- 
2.34.1

