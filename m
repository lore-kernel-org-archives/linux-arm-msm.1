Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205613;
	b=kt+iPNQ1+ih0aurkE6udWa9TNeypz+ddZoQHVjfBReAHJiZISz5g5jIJWWzh6eZqUTOd
	 rERMZnMFkJFBm+jhkTerjkcndiVvSRoBEyKogAVwYkxOO/ZvfElHgw8bjWixbpQin+p6v
	 7zRBsq43vqrqIYsnS2v8/5aPropRFs7A7b9xNPXg/k9lM5Pj4RyElYNmgehsx4ugKrtZd
	 NY2utzNTB70367saO8bfhOsDvlGN0OuCzhMjqyctThHVRqpKVQJgs10kKzI34fjLqh7eW
	 bOOBbii+6i7tdV0ZjxTDWnZp8EHsKmZ/w6o7d9e5lRCaboYcWsQkAiPtQ4eNryfGhvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205613;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=12itSJoNHZmXsOyz0pOfVHIA6BT8Max8dEVNK169yi4=;
	b=1nJ37LpExUE2v43cm/btBsLUKPKsRH4eVRNdAixag1N1/zZFVmMSy9/2E2x3CdZu216B
	 7Rufm4LIz5pfbvxuNAVoNxgpqTLDvV4LU1/ezoDvIUsvUhy8t2MciJ+yVz2H4UyPNYT2Q
	 WyHoXL1u3Nwx1C1asDn90O34ODcALEpH6AYMSsU5mdixG+ombadG7HIAmSbSixzjgo7Zg
	 2t4ef5GxOGUZuhUFTveAoHc1Ytj97Xa+6X+uE6l9WsvdYCmjNSjTYau+oBktxBuEYG8wt
	 z8KBDxQg7r1Vj8OtlNsNuKT2mLcbCZRWy/gO2f9SjxBWf5u/D4jo5jscT2vGmHoBGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PjVhVkbS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvJkIdHO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C02D606A69B
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:00:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C02D606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PjVhVkbS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fvJkIdHO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pe0F4111526
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:00:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	12itSJoNHZmXsOyz0pOfVHIA6BT8Max8dEVNK169yi4=; b=PjVhVkbS1FgVSF8T
	iTWy46wuZEORJk45qD8FTioIzcgonnJjtHV0+tAcrhLR4rv/j9tBRI1Qu+gzDkMT
	dPdEZdCcsqt2WPu918o5spFCOreu5O5+Mj+AbjXfxR/4re+sZ+50HXQRA/sPbhqK
	Ssp974tjsCE0ZTPoUZAD9DkXTesc8SbgbyWHJNiJ4avJcNPyxsWn5/Au75ifTuLi
	LYdfUnC7RxN5q9LyPSFl3J+D2Q6DVkLd1LsWJR3PURcYaGy4Do3th8I0aLLKS9Y7
	ymJVZcSIH/PJgHSk9qZ8eYNa0I2Iq4bN2ey7DEDjmEnSTD3roHdV6Z5hawfXLZH2
	TR4ygw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkpxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:00:11 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c78aa0dbso15820535eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205611; x=1796810411; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12itSJoNHZmXsOyz0pOfVHIA6BT8Max8dEVNK169yi4=;
        b=fvJkIdHOF5VIQSlnwfjZJtZvlQhMwK2Rk2LvEIdN7VVhwfpRWJuSirR1rzCh7n5FOe
         jeFyBbF71bsg0kemCTPu97fZIttvefWoY48aIiObfv8fpR2R4WR6OmIJTZqLa7Y4bGni
         yxiOm9acXZv0zwZPO0irpPJuDX2alBr2+zKMX3NNR8f33bLKq4L7OQdTA5YL6guhGmeC
         q+LXr6PLzF85WWZzXWXvS+Ks4pWBeJH7I06ngqOeZPkdYhqR1DcXE35cqSRRwSwulFAg
         AMpRlXOe1BkgYru5muo0JTs1CFH06Py4dSvvZspI0ch5eYi53kb8kh48Y6nCwNGWt8X9
         TZ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205611; x=1796810411;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12itSJoNHZmXsOyz0pOfVHIA6BT8Max8dEVNK169yi4=;
        b=EU20YxtBIRWXwQeeuu2yfUIvPTAGm41AQDKt+TVse5FQLNKMp+89MR72rdJovG4SP+
         2JLrKm0UgkbhlED0nkDLFKct/yRursCnPX5LEMfDEAxp8MGqSPjs62hC7U+DeXkG96pQ
         MteN86Kar8NT+HvUIPW+i0UruLgEXXLvA5iUx2k+9MtKvb5x+w5pIuH78z5zI71v6oyq
         zHGWu5apn608oSG/5e5c5cLsOfW8GkHnhif8SIwjHNlchfBUr16fSI9NcdwCV299wKGi
         5kBZ3eNCDEya98W5ZHDT7pPhGhIR1Sgzj5JFO4WNF2ZTj1P0grOC6MP/S392+76F+REK
         Ngng==
X-Gm-Message-State: APuU4Z8p4h0Neib1/fu1NfJwcgwIPgqVhGHTNbjtuHKO9ctaFFCicF9a
	HB+pB55jlxpq5WnRGjuWPkEtoDv3ALmYC7P7NSGF4ruDxBnxeHiHEn78epVwWoNqwy379i15VFW
	IY4wIIhZOWHb+XMGOJgBuYcLzHAJjEWK5YmGTwhaFFz+rutvaoUbZ7uxX8ArS43W6mLHY
X-Gm-Gg: AZFdTZfcUQR4vpMHK8lupHD8RBJEIOqX8hJ3Rjkea98gRDQhciUVNUrxWxZZqkOVfuo
	7qvMCgNw8tnqDaQdK42OFKBr5ga7XpoV8tcktgnxttsQP7QDAONFeLr7O+71rx4lm/c+r+dB/Ig
	L9q8pPTPxWX1cvwAq/8yR+CkaZkGLOxjmkhgdowTA69WZ0V961J+t3f/Mw3suwCMVuq6G5T878j
	b4JrQ++x4wXBxSvnYvVZp6SUZBCah0HjcGrAgQrS/yLS9na90/v9isrbzLB8G7M6+NREcyrmz83
	z2tJ+isi75unELxAuLUgf3Rorn6fKeiI0XhhocFeGAyAwx5mLQrdN1U7DrWqZyRdPa8YZX1CVCN
	f2pXz1K1WYzgAOsdp4teJCan7iFjfecZ6Jhm+fsqq9vCRLsrikIfNJCkAhXZcnBUeRr5lHazCPC
	W194p2HesM14NmiR5w4pU=
X-Received: by 2002:a05:7301:391c:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-3856fd59fcemr38842120eec.15.1796205610724;
        Wed, 02 Dec 2026 02:00:10 -0800 (PST)
X-Received: by 2002:a05:7301:391c:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-3856fd59fcemr38842049eec.15.1796205610001;
        Wed, 02 Dec 2026 02:00:10 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm30896170eec.22.2026.12.02.02.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:09 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 02:00:04 -0800
Subject: [PATCH v5 2/3] phy: qcom: qmp-pcie: Add vdda-refgen supplies for
 Glymur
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
Message-Id: <20261202-phyrefgen_1202-v5-2-0b2b82abf684@oss.qualcomm.com>
References: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
In-Reply-To: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205607; l=2038;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=Ws2o6BOAQXaLQ+79iwlKvE/3u1Qm9pI680hmI/LxQtE=;
 b=c/RU7UzQvAOB8QqR9YyK+qMST4+o1r/giZjur3OIWKXTTNISZWJfFOTIqIfy+hkALiVshjlsG
 9ESwDhda4l+ArF3B7MzCcn408dys5rmqSXbAnu8lYkYpkJYzWDEsUwB
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6WxrfxqnjDI9
 ja/L1ue097nHYbI8Gvnp17DHMarHFZQ6G6WUIkyAw5QAXr1ZYom+9Hc3sUpQoCZKREhuAmFlMdn
 RWEP61bkcRZI3W5lvmh39pYpagGwoKF0OYfBXCYZNDfSciAv8SYe+ZEZZi+K+Txh305tPccNwAX
 i4b52eHAHYGN4gRN3TBvQaLH2PpQ6AnDG0llTJqnoNooxiSlfhgRYHKniD7RVXc9eiftWVvcgMN
 vt8oQVWoemom4jpNKPuTkqQ/yBZy5HrBqrn9VuRCqNLNqLfZyceyEOPM0L5urPVOkMK/chDaEGS
 jpfytwyQyeKWETais4uNiopKK4xmQ2anw3VMrSEWq0Azg+AxZaPWzh1mVCt2mLcAMKKJAfV0Yao
 E7JsYTXEoD3EcXmRCNJzWELiBuwpsL//mp7fqEXYEvJ7yWiYHqcL8IhqVD3g6d6mSaarbwPcTNc
 0YR8GzZmJo8b/kiYtiQ==
X-Proofpoint-ORIG-GUID: wdOcex2P3RKiLKqG2aKhU5g2qOmn4JNW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXw29Sw0rFicW0
 Y6pFcjNz0SJ4Y+K6oDtWKLYGpfQpCMvTwRNTKIU+RE2VNSGX4ClOUGpC5ip0M3NrzkOalkmGj1l
 b1Qau7a4Ytgw9tASKh2pHCS4ADoeJTI=
X-Proofpoint-GUID: wdOcex2P3RKiLKqG2aKhU5g2qOmn4JNW
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fec2b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=m2jQVEIWa0EwQwJFt7gA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

The refgen providing reference voltage for PCIe QMP PHY on Glymur requires
two power supplies independent from the PHY's core and qref rails. Add
support for vdda-refgen0p9 and vdda-refgen1p2 supplies with a dedicated
glymur_qmp_phy_vreg_l list.

Update both Gen5x4 and Gen4x2 configurations to use the new supply list.

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
index 85c04c506743..e01791ab9267 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
@@ -4106,6 +4106,10 @@ static const char * const sm8550_qmp_phy_vreg_l[] = {
 	"vdda-phy", "vdda-pll", "vdda-qref",
 };
 
+static const char * const glymur_qmp_phy_vreg_l[] = {
+	"vdda-phy", "vdda-pll", "vdda-refgen0p9", "vdda-refgen1p2",
+};
+
 /* list of resets */
 static const char * const ipq8074_pciephy_reset_l[] = {
 	"phy", "common",
@@ -5555,8 +5559,8 @@ static const struct qmp_phy_cfg glymur_qmp_gen5x4_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= glymur_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(glymur_qmp_phy_vreg_l),
 
 	.regs			= pciephy_v8_50_regs_layout,
 
@@ -5571,8 +5575,8 @@ static const struct qmp_phy_cfg glymur_qmp_gen4x2_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= glymur_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(glymur_qmp_phy_vreg_l),
 
 	.regs			= pciephy_v8_regs_layout,
 

-- 
2.34.1

