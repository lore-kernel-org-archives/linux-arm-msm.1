Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635192;
	b=YMJjvtZXtjx9f6ck+tIaQPy1nSUWMZZlcOC/hoE43OavU7lIvHc5jJOp3dlhuTyLzlkC
	 gxu1/jFmqXQ0gR5i4NYgAStb1UqdXtsITgMxpjOd8KHzOSNlxwbXpL8Ar6H8d+lFUadAj
	 hh5LBBNEXBeqXMIyaPLWJvjvW6BjS5EWSKwYhNys01pWY/aIHzOac3L1y7lo5vgYaKqRj
	 9jzm7hxjb4uDETTZImEgIgwsjBSdhsXZ64/c0+6gwepq90YcSGSQ4CPW1VylLZ2mSXZNz
	 oBmPgHEfQwfyyEI/Ul1yyfNTDf8iyqjhEzjJCj4pdw4U5va5oLwCTn010rbOGWKObBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635192;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=;
	b=JKU3EcudWt17jJE0K+hgGUfKdbveJMAl1RJVK72hF7HNDyTcKYDiBom64eF8yglKMBgQ
	 VVFi3Aw9NWpwWvJXzkU5AVcpGWsag+oHp+q/EQNcFqzB0/tWGYFyENh7Fe8aXgIVHL1lj
	 YALevIlIY1FthqfD5KpRYQI4HQf8lN/1ZmkYWZf0+V70sSXuJJxrDwlp0bvjD65LQ0ARp
	 mFBjxM49lA16cR0ylocgX0CEqLule98vaeM2ZIEdq8WTJ5s/xyofSIHOyH8WZ/nk6BOsM
	 RxjNsmUVnm7Y8Q+gXuTQcW+6qmkY25gIV7GOQWfZvYQrjGju4PcZ0x8i3Cenb9sUMkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULw54aDo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlHprJ6k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57284606A33A
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57284606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ULw54aDo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GlHprJ6k
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQXPa331589
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=; b=ULw54aDoJCdRWaL8
	E2hNzbMj9mvKUg8iM+lgbng4bo5OpS4eMlbqjVrd/MjCD5jZtwZDxJHJnzViKn22
	lFUk/xE6aXB+Lq3z7X0/aVQsu0wXw0RbTkoR5ApZNaApk2huizhPvxOwVolhW2MZ
	Qa5oGcBuSnoBJaERzuDbwAGwY1XWjs7woygSiWWvTmkbuu4pae71+13r0Hpjf529
	GuvDEqMKE1F6B3pmYjf0hwFpUsM+390CQAx7cpd8WoB1c6ze/OTNQ7reTZAseZ+F
	AtCky2lJyncJy4+TD0CULt1DolboyZq71t+6Gs8fZq7hNz75iS2lhHausGOoVoqi
	hpvWkA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrkn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:29 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94ff1ac3a60so234244185a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635189; x=1798239989; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=;
        b=GlHprJ6kW8rBhKDpAI/x2BDA67eMN5wJFiE4ueMUEeYr1gJplr3J4MRjcFGYqaECK9
         VE7Yc7QyVocNHyGGObg2V/g1dxCTSd8j9e4Yvm1wI4+FwxCXoOAC1yhSXZ8s8X1bcHjK
         P1fiG/5vwT9lnag6a+iYtuQ+qRkP8kp0gv3m0v5yglbWiYs16pJ16x6kAvnp1cbK/u5C
         aeQJOFwMCHk8wMD6sU+6xqxNMytF8y56SK/dzIwcajS5YOyqhL9GACXkeJXCxifZK0Km
         UKT838CpwYqXpPeGXeq6iUb18V+cT9kuj2RjGC0UBBAc1UNNHZ3vffzoT+Y8sBc7179g
         SUvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635189; x=1798239989;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O72/QeThFJCqDxBF4o5QWmGwnA9wje6WEOJvUmM2nRo=;
        b=iEwqFNr7TJuD0Hg45PmOJ0GoB/0fbSgyrlJsd0oN72PGnFZ5OSNcFLGgymrXo90I67
         4LyrY7Qtp2ZNstCs/NT7L7LR3J3K9J9ejiqEAvgjzj+idX9hI84lmb8W2T/VpuntXTgS
         MsRUib3fDxwGsfWMi5cXiiXAS6r1Ou8LTmXlo3STQRnxdSaeNQZb5oUSkfJGwgihrVXq
         TkznSOo0tXAB+6QH9DTVerny5YSIFmYLeFoQ/puhNYAglZVcEEqE1fS43dSmdUWpUOYP
         DhInv1GZKos6KkHWpKy4NBg1h/fSPQ6+mD4zoyCYqT7xvsDxnE6xKSDufgXOAVolC+02
         wUJw==
X-Gm-Message-State: AB4q+uHz+Iv5iC8ap+NOJ5XD21w1lY+mMaGxq5hffXa78e/2sVDPvHaE
	XKx1wEKZWjWRmAzM8ENYViR67M31jB2GLa23GyGtTFbjHVcT52qcnrkcrS6MxDn7L7f/QMhMUgW
	4A7tuczL2q0rC/dmlpxa6fYDqRTEhFPHXQCQLgRwSlUCJrBuD3ihJkDzXQ3flTuxseHyw
X-Gm-Gg: AZFdTZehjmmE5TL4I6/7ByB32HoJWrNE9kQkL41bRfsJwLGzG99Uz7KCJ+dgGPDJMx8
	OPcyqcRLEK3T7HQCvZbOrrX5t4u3AmyKEAFuyTcKGgZkq8QGuCEPXiBBAQn4LZLhGnvgxcn+Ixs
	El6K3BeQGNULYPzsD+RWowdkeOg7CY8JG5UM39kikYe5svQ/ZxO4BeLntfmOEsFVJcctd7Ig/Rj
	TebzFCbtOhj/YrY7VEp3Alhpn90jYwV3coOE4Cem23y0+m2nG9u3hfgsibvyc08hBuPNAOHE/7S
	XZmuu9eMwD70Q/Ri8fdinboSUPSlTaGV5ueZ1dsUkF421ZyxjYPbCX29/Iktr/PNJHBe4eGB93s
	icmEWH2BwiFFeEl31shAQtoGFRBfOcvjIjM6qR3RAPvrqHDUfr0vOh6jFS70lRx6it+HIDAnvSL
	azEC3GS8MxjU+xgXGy3XSJQDPemc/tt78EJvHMuwsA8/qIbKzCxkmRLiSq23FaIthk1DLVs58A
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id af79cd13be357-9515ca08759mr308923185a.33.1797635188602;
        Fri, 18 Dec 2026 15:06:28 -0800 (PST)
X-Received: by 2002:a05:620a:4621:b0:94a:7620:2b7d with SMTP id af79cd13be357-9515ca08759mr308915085a.33.1797635187969;
        Fri, 18 Dec 2026 15:06:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:55 +0200
Subject: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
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
Message-Id: <20261219-cpr3-gfx-v16-11-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1998;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jd8Lb37q9OnsShQq78U+mn6GW96V4daOP09QZnIGV7E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwjasgfsm/3fhy2MbKTi+RGz7Y3gmC+ojVGf
 RGAsLRHn4uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IwAKCRCLPIo+Aiko
 1SsJB/0YrC29T05/jwqsYEGh1IM3cxIfP1oL7gUnob3UQnKbHhnftKYcLrdlpI3/YTlLDb4Pj0S
 pBAZgLbimz5KobR3JFMvJiwMzdH4xVEVJLf7qwPilYaoBy9sZ0N+IEDGSxx/sBjUdUTvnfqHPGO
 qMfUfX9+qLiRst+W+2uqxvlGPlISQN86cL8oExxKb44stDqZlpflxeGy+ZkuiF29qbP/cBtNZgE
 iGEZfbLqd7JHE3dpB6GSsjEFcBAOSt+YGmeKfT5cuiqd9vGcRiKcC2GE3xui+98lSp6Ru97Vxzx
 z6OwRDa2cHk5eYKx6qTA00gkTzqz80DA82VdIsvMHw78Gjdz
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: eVNjDxnZqRfFfM9Xblqx4keF24VT9de_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX2H/ZYn03moAf
 XPHY4uAFkpbYmfSsIa3NQU9rpv60dig+yqCGXbViUuR+gGEvgV3XtlfkS1vV3lEaM1qDE7LHUVM
 +bpEvKOXl0weOCUvhbBzFLuytjSLlzw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7d6v/CQF9FvN
 rN3XElcSVrD6Flp1F9e6yp8Laly7AP4L9LWsoGWWI8c7Hh2ZXYmVpwrNQ8U/O/VVYuPNxOZzkbA
 SurCZ6k+gUsymZ/+QD51jUWqQTeW0jLha2a6WHRsg3PivItwB6Pu2CX57YFl8sgUj+T+c6r4tnP
 w/tX2rJcYwJVbjYWZ5iRSOEFrwJ5+zWsOeuXPgrnHXz+urFpVk5skNlfc6yVkCvgcp60ptjyDbK
 /jo1uPc0XTPcCYOxLjeIa6MbNbb13vz9XNvCLhYgVqhiDhFh1qPJDWxlDvMp5Df7HI/z7jZsSv6
 J1Pv4ixR9COSxB/vCDk1itobov/Cqgax8FqgW3H9ytIROLuBvpPzYVZLA4ZWYgmdJFOA9W7HgOX
 0cBEFmHfZl+R3dB+Nodj5n2wdWGblAX0LbqYSuyxtf6ZvG1J6q2FJVy9gNog/QJGnQI8/TMocQP
 fgOsKnXhMoBD5M2qjsA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc75 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=yFs_bUkeSZloGyPmVYIA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: eVNjDxnZqRfFfM9Xblqx4keF24VT9de_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

Drivers can read the SoC ID from SMEM, but not its version, even though
some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
do for the GPU rail.

Add qcom_smem_get_soc_version() next to qcom_smem_get_soc_id().

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soc/qcom/smem.c       | 23 +++++++++++++++++++++++
 include/linux/soc/qcom/smem.h |  1 +
 2 files changed, 24 insertions(+)

diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
index 78b9d8b9229b..a5129cd6ba6d 100644
--- a/drivers/soc/qcom/smem.c
+++ b/drivers/soc/qcom/smem.c
@@ -879,6 +879,29 @@ int qcom_smem_get_soc_id(u32 *id)
 }
 EXPORT_SYMBOL_GPL(qcom_smem_get_soc_id);
 
+/**
+ * qcom_smem_get_soc_version() - return the SoC version
+ * @version: On success, return the SoC version here, with the major number
+ *	     in the upper and the minor number in the lower 16 bits.
+ *
+ * Look up the SoC version from SMEM and return it.
+ *
+ * Return: 0 on success, negative errno on failure.
+ */
+int qcom_smem_get_soc_version(u32 *version)
+{
+	struct socinfo *info;
+
+	info = qcom_smem_get(QCOM_SMEM_HOST_ANY, SMEM_HW_SW_BUILD_ID, NULL);
+	if (IS_ERR(info))
+		return PTR_ERR(info);
+
+	*version = __le32_to_cpu(info->ver);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(qcom_smem_get_soc_version);
+
 /**
  * qcom_smem_get_feature_code() - return the feature code
  * @code: On success, return the feature code here.
diff --git a/include/linux/soc/qcom/smem.h b/include/linux/soc/qcom/smem.h
index 3249cbd2016b..98908e426e2f 100644
--- a/include/linux/soc/qcom/smem.h
+++ b/include/linux/soc/qcom/smem.h
@@ -13,6 +13,7 @@ int qcom_smem_get_free_space(unsigned host);
 phys_addr_t qcom_smem_virt_to_phys(void *p);
 
 int qcom_smem_get_soc_id(u32 *id);
+int qcom_smem_get_soc_version(u32 *version);
 int qcom_smem_get_feature_code(u32 *code);
 
 int qcom_smem_bust_hwspin_lock_by_host(unsigned int host);

-- 
2.47.3

